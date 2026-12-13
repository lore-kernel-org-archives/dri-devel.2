Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82B2606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 19:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn4vjkFE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 149D810E0DB;
	Sun, 13 Dec 2026 19:31:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E51F910E038
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 19:31:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EFADD6061B;
 Sun, 13 Dec 2026 19:31:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9305E1F01562;
 Sun, 13 Dec 2026 19:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797190304;
 bh=uX3yrg25wy+1EjsCbfwJgbcQ5kwAYLlIac2AMQ6rHdM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Yn4vjkFEU2jLL7d7eZPerJ6jpmRZyBb6X4XTSvLexsEm0nPjzhY5RoXOZuMxEr0YE
 75t/hMpd2WFhDDcdA5Pz91VfN531G4+aCbfVjtO2BJBlViaAaS58jy4JvtJvx6Cnp4
 t6zAA1PTS8MXzUobl5gsGJl7Z3MY6iS4w6ln+FAzITfoGoQs1H0F9xop+6BDbdYSbh
 E7D53hFDPKYqyoT+6yg/6DC9kzMZG4k1OgmutclpI96LRrf+ZuV9tfS0tmftFv2m82
 eipljRdOUlsrWuEmjJR579e9v72CAHaGAO5pX9tZSrHMpXxm8PdBPvmZfb6msY3cjt
 GN4YP3037EcjA==
Message-ID: <sashiko-outbox-267193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi: reparent the DISPCC link clocks at runtime
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213191502.29168-1-zy349931@163.com>
References: <20261213191502.29168-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 19:31:44 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/msm/dsi: dsi_link_clk_set_rate_6g() reparents RCGs with PHY
  PLL in reset
- [Medium] drm/msm/dsi: dangling clock_master pointer causes UAF on
  clock master removal
- [Low] drm/msm/dsi: missing early return on byte_intf error in
  dsi_clk_init_6g_v2()
--

commit d07bd6aafb68818441deb8f24f8d3cbede87e22f
Author: Yong Zhang <zy349931@163.com>

drm/msm/dsi: reparent the DISPCC link clocks at runtime

This commit folds the v2.9 runtime DISPCC RCG reparenting into the
generic 6G v2 clock initialization and rate-setting paths using optional
clocks, and records the clock master host so bonded DSI slaves reparent
to the master's PHY PLLs.

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi=
/dsi_host.c
> index 486cbc53223e4..eaed5c7473a1c 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_host.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_host.c

[ ... ]

> @@ -268,6 +271,7 @@ int dsi_clk_init_v2(struct msm_dsi_host *msm_host)
>  int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
>  {
>  	struct platform_device *pdev =3D msm_host->pdev;
> +	struct device *dev =3D &pdev->dev;
>  	int ret =3D 0;
> =20
>  	msm_host->byte_intf_clk =3D msm_clk_get(pdev, "byte_intf");
> @@ -277,39 +281,33 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_hos=
t)
>  			__func__, ret);
>  	}
> =20
> -	return ret;
> -}
> -
> -int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host)
> -{
> -	struct device *dev =3D &msm_host->pdev->dev;
> -	int ret;
> -
> -	ret =3D dsi_clk_init_6g_v2(msm_host);
> -	if (ret)
> -		return ret;
> -
> -	msm_host->byte_src_clk =3D devm_clk_get(dev, "byte_src");
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs run, so platforms that reparent them at runtime
> +	 * provide these clocks explicitly.  Older platforms rely on
> +	 * assigned-clock-parents and do not have them.
> +	 */
> +	msm_host->byte_src_clk =3D devm_clk_get_optional(dev, "byte_src");
>  	if (IS_ERR(msm_host->byte_src_clk))
>  		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
> -				     "can't get byte_src clock\n");
> -
> -	msm_host->dsi_pll_byte_clk =3D devm_clk_get(dev, "dsi_pll_byte");
> -	if (IS_ERR(msm_host->dsi_pll_byte_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
> -				     "can't get dsi_pll_byte clock\n");
> +				     "failed to get byte_src clock\n");

[Severity: Low]
Should this return ret immediately when msm_clk_get() fails for
byte_intf?

Without an early return, execution falls through to the four
devm_clk_get_optional() calls, and an error from any of them (such as
-EPROBE_DEFER if the DSI PHY has not probed yet) masks the original
byte_intf error.

[ ... ]

> @@ -383,10 +381,39 @@ int msm_dsi_runtime_resume(struct device *dev)
> =20
>  int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
>  {
> +	struct msm_dsi_host *clk_master =3D msm_host->clock_master;
>  	unsigned long byte_intf_clk_rate;
>  	long rounded_byte_clk_rate;
>  	int ret;
> =20
> +	if (!clk_master)
> +		clk_master =3D msm_host;
> +
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs run, so this cannot be done through
> +	 * assigned-clock-parents at probe time.  Do it here, where the PHY has
> +	 * already been enabled.  A bonded DSI slave is clocked by the PLLs of
> +	 * the clock master.
> +	 */
> +	if (msm_host->byte_src_clk && clk_master->dsi_pll_byte_clk) {
> +		ret =3D clk_set_parent(msm_host->byte_src_clk,
> +				     clk_master->dsi_pll_byte_clk);
> +		if (ret)
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to parent byte_src -> dsi_pll_byte: %d\n",
> +				ret);
> +	}
> +
> +	if (msm_host->pixel_src_clk && clk_master->dsi_pll_pixel_clk) {
> +		ret =3D clk_set_parent(msm_host->pixel_src_clk,
> +				     clk_master->dsi_pll_pixel_clk);
> +		if (ret)
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
> +				ret);
> +	}

[Severity: High]
Is the DSI PHY PLL actually running when clk_set_parent() executes on
pre-SM8750 platforms such as SM8550?

dsi_7nm_phy_enable() holds the PLL in reset by writing 0x00 to
REG_DSI_7nm_PHY_CMN_PLL_CNTRL, and dsi_7nm_pll_restore_state() does not
start it; the PLL is only started in dsi_pll_7nm_vco_prepare().  Because
msm_dsi_host_power_on() calls link_clk_set_rate() before
link_clk_enable(), the RCGs have prepare_count =3D=3D 0 here.

In __clk_set_parent_before(), CCF only prepares and enables the new
parent when CLK_OPS_PARENT_ENABLE is set or prepare_count is non-zero.
Unlike dispcc-sm8750.c and dispcc-kaanapali.c, dispcc-sm8550.c omits
CLK_OPS_PARENT_ENABLE on disp_cc_mdss_byte{0,1}_clk_src and
disp_cc_mdss_pclk{0,1}_clk_src, so clk_rcg2_set_parent() times out with
-EBUSY and a WARN, leaving the RCGs on their old parent and breaking
display bringup or resume.

Either the affected DISPCC RCGs need CLK_OPS_PARENT_ENABLE or this path
needs to prepare/enable the PLL clock around clk_set_parent().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/=
dsi/dsi_manager.c
> index 531d4ff78f56a..289ea8c56689c 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c

[ ... ]

> @@ -103,6 +104,15 @@ static int dsi_mgr_setup_components(int id)
>  		msm_dsi_host_set_phy_mode(msm_dsi->host, msm_dsi->phy);
>  		msm_dsi_host_set_phy_mode(other_dsi->host, other_dsi->phy);
> =20
> +		/*
> +		 * A bonded DSI slave is clocked by the PHY PLLs of the clock
> +		 * master, so both hosts have to reparent to it.
> +		 */
> +		msm_dsi_host_set_clock_master(master_link_dsi->host,
> +					      clk_master_dsi->host);
> +		msm_dsi_host_set_clock_master(slave_link_dsi->host,
> +					      clk_master_dsi->host);

[Severity: Medium]
Can slave_link_dsi->host->clock_master become a dangling pointer if the
clock master host (DSI_0) is unbound while a command transfer is in
flight on DSI_1?

Each struct msm_dsi_host and its dsi_pll_byte_clk / dsi_pll_pixel_clk
handles are devm-managed under that host's platform device, and
msm_dsi_manager_unregister() never clears the slave's clock_master
pointer or waits for in-flight transfers.  Because dsi_host_transfer()
holds only cmd_mutex while msm_dsi_host_power_off() takes dev_mutex,
DSI_0 can finish unbinding and free its host and clock handles while
DSI_1 is still entering dsi_link_clk_set_rate_6g():

CPU0 (DSI_1 transfer)               CPU1 (DSI_0 unbind)
dsi_host_transfer(dsi1)
  if (!dsi1->power_on) ...
  mutex_lock(&dsi1->cmd_mutex)
  msm_dsi_manager_cmd_xfer()
    ...
                                    dsi_dev_remove(dsi0)
                                      msm_dsi_manager_unregister(dsi0)
                                        component_del()
                                          msm_dsi_host_power_off(dsi1)
                                            mutex_lock(&dsi1->dev_mutex)
                                      devres_release_all(dsi0)
                                        kfree(dsi0_host)
    dsi_link_clk_set_rate_6g(dsi1)
      clk_master =3D dsi1->clock_master
      clk_master->dsi_pll_byte_clk  <-- use-after-free

Even without a concurrent transfer, DSI_1 retains a stale clock_master
pointer after DSI_0 is removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191502.2916=
8-1-zy349931@163.com?part=3D1
