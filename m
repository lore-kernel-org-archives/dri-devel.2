Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50804606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXX8HKB1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B273910EA81;
	Sat, 12 Dec 2026 21:01:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7A4710F0BB
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 83A77419C9;
 Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0C81F01562;
 Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109305;
 bh=OB+MOVrPMSrFCqX6uMrqR2vvaWCTWSRKpQiitb0gQKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gXX8HKB1A9Sjqpn9OdFBhnOwJwVPGwcYOQaXBAM4pSQxr23kE5NQNvp57si9ccDth
 wEHKqByZ0Kvn2Bf6/aw7+nIf4r0y5ZhsCW68QJJbaycRs5EYlbu5KIKOGrEPqjEyQN
 umJepvoncbdoWJhidb6jY6B/kt4O/4aOriazE7DUZKyP8gwwRMovtmRvIGSn96QVWE
 U/RyjvOMbAsY0FyRwy9kcu8jOmaXQ0pZBNTJdRksey3v5VdjsyGdQC8fp7fjmYCXMM
 2ToAwNlcW6fltjqwyQT6c9KBaeLemDg0A8+HM8nUdePoHUkbTuZ2usgiHLKr+EbTM8
 bYvFsw22doSTw==
Message-ID: <sashiko-outbox-266014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 14/18] drm/meson: add legacy clkc provider
 lookup for old DTs
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:01:43 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/meson: legacy clkc lookup fails with -ENODEV on G12B and
  SM1
- [Medium] drm/meson: legacy clock lookup ordered after CCF conversion
  breaks bisect
--

commit 49b6f1d1f06c20a4fec3827b8eed5dc642b5b89f
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: add legacy clkc provider lookup for old DTs

This commit adds a fallback path in meson_drm_get_clks() that looks up
video clocks directly from the clock controller node using per-SoC clock
ID tables when the VPU DT node lacks clock-names.

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index 909b6f18a1a82..5cdebde0f924d 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c

[ ... ]

> @@ -216,7 +263,10 @@ static int meson_drm_get_clks(struct device *dev, st=
ruct meson_drm *priv)
>  	if (of_property_present(dev->of_node, "clock-names"))
>  		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
> =20
> -	return 0;
> +	/* DT legacy (downstream, U-Boot) */
> +	dev_warn_once(dev, "no clocks in DT, using legacy clkc provider lookup\=
n");
> +	return meson_drm_get_provider_clks(dev, match->clkc_compat,
> +					   match->clk_ids, priv);
>  }

[Severity: Medium]
Does adding this fallback after commit "drm/meson: vclk: convert to CCF"
break git bisectability on all Meson boards?

At commit "drm/meson: vclk: convert to CCF", meson_vclk.c already drives
the video clocks through CCF using priv->clks[], while no in-tree Amlogic
DTS defines clock-names on the VPU node yet.  With meson_drm_get_clks()
returning 0 and leaving priv->clks[].clk NULL, video output breaks.

Since this commit only depends on commit "drm/meson: add clock enum and
name table", ordering it before commit "drm/meson: vclk: convert to CCF"
would keep the series bisectable.

[ ... ]

> @@ -568,20 +618,28 @@ static void meson_drv_remove(struct platform_device=
 *pdev)

[ ... ]

>  static struct meson_drm_match_data meson_drm_g12a_data =3D {
>  	.compat =3D VPU_COMPATIBLE_G12A,
>  	.afbcd_ops =3D &meson_afbcd_g12a_ops,
> +	.clk_ids =3D &g12a_hdmi_clk_ids,
> +	.clkc_compat =3D "amlogic,g12a-clkc",
>  };

[Severity: High]
Will the legacy clkc lookup fail with -ENODEV on G12B and SM1 boards?

G12A, G12B, and SM1 all share compatible =3D "amlogic,meson-g12a-vpu" from
meson-g12-common.dtsi and match meson_drm_g12a_data.  However,
meson-g12b.dtsi and meson-sm1.dtsi override the clock controller
compatible to "amlogic,g12b-clkc" and "amlogic,sm1-clkc" respectively.

Because meson_drm_get_clk() passes only clkc_compat to
of_find_compatible_node(), it returns ERR_PTR(-ENODEV) on G12B and SM1
when clock-names is absent, aborting probe in meson_drv_bind_master().
Matching a list of compatibles via of_find_matching_node() would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D14
