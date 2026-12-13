Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD42A606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTMPP2uv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3017810E3E3;
	Sun, 13 Dec 2026 22:26:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D41CE10E3E3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:26:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F1CFC60924;
 Sun, 13 Dec 2026 22:26:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93EFF1F00936;
 Sun, 13 Dec 2026 22:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797200802;
 bh=NAMITHm0yccnnACmT2lhhl26Fno3oL0qgBSu6BcBq/E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gTMPP2uvZs50ZnLUrSvZi3yhHPD7q95rsYXq+yqkU0272cGK8AuQws2osRQ+EcWyV
 M+xoNDD7izdMVBhutWrS+sBj/ZG9RUUvylIyVEJx/BwjCSwuaLTc0YDKwjLqPzVkdL
 YLC49H0IhyiZVuAICk24ciO4MF52XCuA+oZikhHygecCa+hPkXs/ML/HwEDEKAmpi/
 vVMyTNqpaYuLH5G/EmcWz/kA3MYiLgsg2PRUQHCmLhvC8jvC34Byob3pW9VY43icO1
 osSOYqr93pFplXRudTtwv17JWI5VfbVZU2EkF1VkEFbOYcIFfVzmP8kW5l1O8+Iolp
 pTf8hcuqCZLTg==
Message-ID: <sashiko-outbox-267354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/msm/dsi: reparent the DISPCC link clocks at runtime
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213220819.13993-1-zy349931@163.com>
References: <20261213220819.13993-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:26:42 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dsi: dsi_link_clk_set_rate_6g() assumes missing
  CLK_OPS_PARENT_ENABLE
- [Medium] drm/msm/dsi: dsi_clk_init_6g_v2_9() returns -ENODEV masked as
  probe success
- [Medium] drm/msm/dsi: dsi_link_clk_set_rate_6g() assumes
  CLK_OPS_PARENT_ENABLE
- [Low] drm/msm/dsi: dsi_clk_init_6g_v2() accepts partial clocks and
  mismatches DT
--

commit 3113195fd25fcaa47d5726e4cf13b264c60b653d
Author: Yong Zhang <zy349931@163.com>

drm/msm/dsi: reparent the DISPCC link clocks at runtime

This commit moves runtime reparenting of the DISPCC byte and pixel RCGs to
the DSI PHY PLLs into dsi_link_clk_set_rate_6g() for all 6G v2 hosts,
fetching the four reparenting clocks optionally in dsi_clk_init_6g_v2()
while keeping them required on v2.9 and v2.10 hosts.

> Move the reparenting to dsi_link_clk_set_rate_6g().  The RCGs are marked
> with CLK_OPS_PARENT_ENABLE, so the clock framework enables the PLL around
> the mux update and around the later rate changes, after programming the
> PLL itself.

[Severity: Medium]
Are the commit message and the new comment in dsi_link_clk_set_rate_6g()
accurate in stating that the DISPCC byte and pixel RCGs are marked with
CLK_OPS_PARENT_ENABLE?

In drivers/clk/qcom/dispcc-sm8550.c, disp_cc_mdss_byte{0,1}_clk_src and
disp_cc_mdss_pclk{0,1}_clk_src only set CLK_SET_RATE_PARENT, not
CLK_OPS_PARENT_ENABLE.  Without that flag on the platform DISPCC driver,
clk_set_parent() leaves the DSI PHY PLL in reset and fails with -EBUSY,
breaking display bring-up on SM8550 when these clocks are supplied.

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi=
/dsi_host.c
> index 486cbc53223e4..c186f9cf6fb9c 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_host.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_host.c

[ ... ]

> @@ -275,8 +276,35 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
>  		ret =3D PTR_ERR(msm_host->byte_intf_clk);
>  		pr_err("%s: can't find byte_intf clock. ret=3D%d\n",
>  			__func__, ret);
> +		return ret;
>  	}
> =20
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs run, so platforms that reparent them at runtime
> +	 * provide these clocks explicitly.  Older platforms rely on
> +	 * assigned-clock-parents and do not have them.
> +	 */
> +	msm_host->byte_src_clk =3D devm_clk_get_optional(dev, "byte_src");
> +	if (IS_ERR(msm_host->byte_src_clk))
> +		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
> +				     "failed to get byte_src clock\n");
> +
> +	msm_host->pixel_src_clk =3D devm_clk_get_optional(dev, "pixel_src");
> +	if (IS_ERR(msm_host->pixel_src_clk))
> +		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
> +				     "failed to get pixel_src clock\n");
> +
> +	msm_host->dsi_pll_byte_clk =3D devm_clk_get_optional(dev, "dsi_pll_byte=
");
> +	if (IS_ERR(msm_host->dsi_pll_byte_clk))
> +		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
> +				     "failed to get dsi_pll_byte clock\n");
> +
> +	msm_host->dsi_pll_pixel_clk =3D devm_clk_get_optional(dev, "dsi_pll_pix=
el");
> +	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
> +		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
> +				     "failed to get dsi_pll_pixel clock\n");
> +
>  	return ret;
>  }

[Severity: Low]
Should dsi_clk_init_6g_v2() reject a partial subset of these four clocks?
If a device tree supplies only some of them (for example due to a missing
or misspelled clock name), probe succeeds and dsi_link_clk_set_rate_6g()
silently skips reparenting the incomplete pair, leaving that RCG on its
reset parent.

Also, Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
still restricts pre-v2.9 6G v2 compatibles such as qcom,sm8550-dsi-ctrl to
six clocks and sm8550.dtsi does not provide these four clocks, leaving the
new reparenting path inactive on mainline pre-v2.9 DTBs.

> @@ -289,25 +317,11 @@ int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_h=
ost)
>  	if (ret)
>  		return ret;
> =20
> -	msm_host->byte_src_clk =3D devm_clk_get(dev, "byte_src");
> -	if (IS_ERR(msm_host->byte_src_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
> -				     "can't get byte_src clock\n");
> -
> -	msm_host->dsi_pll_byte_clk =3D devm_clk_get(dev, "dsi_pll_byte");
> -	if (IS_ERR(msm_host->dsi_pll_byte_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
> -				     "can't get dsi_pll_byte clock\n");
> -
> -	msm_host->pixel_src_clk =3D devm_clk_get(dev, "pixel_src");
> -	if (IS_ERR(msm_host->pixel_src_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
> -				     "can't get pixel_src clock\n");
> -
> -	msm_host->dsi_pll_pixel_clk =3D devm_clk_get(dev, "dsi_pll_pixel");
> -	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
> -				     "can't get dsi_pll_pixel clock\n");
> +	if (!msm_host->byte_src_clk || !msm_host->pixel_src_clk ||
> +	    !msm_host->dsi_pll_byte_clk || !msm_host->dsi_pll_pixel_clk) {
> +		dev_err(dev, "missing DISPCC or DSI PHY PLL clocks\n");
> +		return -ENODEV;
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Does returning -ENODEV here collide with dsi_dev_probe()'s unconnected-port
handling?

dsi_dev_probe() intercepts PTR_ERR(msm_dsi) =3D=3D -ENODEV and returns 0,
masking a missing required clock as probe success.  Because probe returns
0, devres_release_all() is skipped, leaking the devm resources allocated
for the device while leaving dsi_pm_ops bound with NULL drvdata cleared by
dsi_destroy().

If runtime PM stays active (for example with power/control set to on),
pm_runtime_force_suspend() during system suspend then invokes
msm_dsi_runtime_suspend(), which dereferences NULL msm_dsi->host.
Returning -ENOENT here, matching devm_clk_get(), avoids the -ENODEV
sentinel.

> @@ -387,6 +401,35 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *ms=
m_host)
>  	long rounded_byte_clk_rate;
>  	int ret;
> =20
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs are running.  The RCGs are marked with
> +	 * CLK_OPS_PARENT_ENABLE, so the clock framework enables the PLL around
> +	 * the mux update and, later, around the rate changes, after it has
> +	 * programmed the PLL itself.
> +	 */
> +	if (msm_host->byte_src_clk && msm_host->dsi_pll_byte_clk) {
> +		ret =3D clk_set_parent(msm_host->byte_src_clk,
> +				     msm_host->dsi_pll_byte_clk);
> +		if (ret) {
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to parent byte_src -> dsi_pll_byte: %d\n",
> +				ret);
> +			return ret;
> +		}
> +	}
> +
> +	if (msm_host->pixel_src_clk && msm_host->dsi_pll_pixel_clk) {
> +		ret =3D clk_set_parent(msm_host->pixel_src_clk,
> +				     msm_host->dsi_pll_pixel_clk);
> +		if (ret) {
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
> +				ret);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Can clk_set_parent() succeed here on pre-v2.9 6G v2 platforms whose DISPCC
RCGs do not set CLK_OPS_PARENT_ENABLE?

During dsi_mgr_bridge_power_on(), dsi_7nm_phy_enable() asserts PLL core
reset via REG_DSI_7nm_PHY_CMN_PLL_CNTRL, and msm_dsi_host_power_on() calls
link_clk_set_rate() before link_clk_enable(), so byte_src_clk and
pixel_src_clk still have prepare_count =3D=3D 0.  In __clk_set_parent_befor=
e(),
CCF only prepares and enables the new parent when CLK_OPS_PARENT_ENABLE is
set or prepare_count > 0.

On SM8550 and other pre-v2.9 6G v2 DISPCC drivers such as dispcc-sm8450.c
and dispcc-sc7280.c, the byte and pixel RCGs omit CLK_OPS_PARENT_ENABLE, so
clk_rcg2_set_parent() runs while the PLL is still in reset, triggers the
rcg update warning, and returns -EBUSY, aborting msm_dsi_host_power_on().
Either the affected DISPCC drivers need CLK_OPS_PARENT_ENABLE added (as in
0acf9e65a47d ("clk: qcom: dispcc-sm8750: Fix setting rate byte and pixel
clocks")), or dsi_link_clk_set_rate_6g() needs to prepare and enable the
PLL parent clocks across reparenting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213220819.1399=
3-1-zy349931@163.com?part=3D1
