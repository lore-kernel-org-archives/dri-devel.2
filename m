Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69DE60A2627
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc4NMyg9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E0F8113532;
	Fri, 11 Dec 2026 16:29:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7773F10E9E1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:28:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5FD72418EA;
 Fri, 11 Dec 2026 16:28:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3165F1F01563;
 Fri, 11 Dec 2026 16:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797006539;
 bh=am0HaTjG8UfT1GShSY2SH4oZwH1NqtKUvdKoVB+yNDs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dc4NMyg9K1bT6eKVMRH5jTl9SzQXsS00ojyPK0ZcUM+36H7L8wajzQYIp6xeTwYFT
 FU99RyGzZanv6LGg8ax+gp1/1xOx/ShgNlXJ0s05e0Gi/8vqT+Rxmp8DUz+TvCEuTt
 UQp05SrRt6z7mxidFBk4+wrFksVeNidJe16dsa2btBMuD60uO321ynmRJ3kaZib4m5
 x5Qbw5uTGFUAVsOydDSHQkuA1RJI2284VZl+YT4LNu93EW3NH8hQMoY6Sl06SnfGNv
 oUlq27JCilt39gzp+bLOjCc7Qb+Ml4/cL+DWRwFi6pHf5gb5ElJcbi2FfZlyeFnWqY
 /1vWb6SbI4Sjg==
Message-ID: <sashiko-outbox-263954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/stm: ltdc: select the pixel clock source
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211161237.1651668-3-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
 <20261211161237.1651668-3-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:28:58 +0000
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
- [High] drm/stm: permanent -EPROBE_DEFER on ref clock lookup in
  ltdc_load()
- [Medium] drm/stm: ref_clk mux update skipped on same-mode encoder
  switch
- [Medium] drm/stm: clk_set_parent() error skips pm_runtime_get_sync()
  before MMIO
--

commit 867f3076a94b6967ed0f52544de3aa1f05c23bee
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/stm: ltdc: select the pixel clock source

This commit looks up an optional "ref" pixel clock mux in ltdc_load() and
selects either the LVDS PHY clock or the LTDC kernel clock as its parent
in ltdc_crtc_mode_set_nofb().

> diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
> index 5311e0b3e8dcd..8da0d5e2c7d50 100644
> --- a/drivers/gpu/drm/stm/ltdc.c
> +++ b/drivers/gpu/drm/stm/ltdc.c
> @@ -942,6 +942,20 @@ static void ltdc_crtc_mode_set_nofb(struct drm_crtc =
*crtc)
>  			bus_formats =3D connector->display_info.bus_formats[0];
>  	}
> =20
> +	if (ldev->ref_clk) {
> +		struct clk *parent =3D ldev->pixel_clk;
> +
> +		if (encoder && encoder->encoder_type =3D=3D DRM_MODE_ENCODER_LVDS &&
> +		    ldev->lvds_clk)
> +			parent =3D ldev->lvds_clk;
> +
> +		ret =3D clk_set_parent(ldev->ref_clk, parent);

[Severity: Medium]
Will this miss updating the ref_clk parent when switching encoders while
keeping the same display mode?

When an active CRTC switches directly between encoders (e.g. LVDS to DPI)
with an identical mode, connectors_changed is set while mode_changed stays
false.  drm_atomic_helper_commit_crtc_set_mode() then skips
mode_set_nofb(), leaving the SYSCFG mux on the old clock source.

Moving the clk_set_parent() call into ltdc_encoder_mode_set(), which runs
on both mode_changed and connectors_changed and receives the encoder
directly, would cover that path.

> +		if (ret) {
> +			drm_err(ddev, "Cannot set the pixel clock source: %d\n", ret);
> +			return;
> +		}
> +	}
> +
>  	if (!pm_runtime_active(ddev->dev)) {
>  		ret =3D pm_runtime_get_sync(ddev->dev);
>  		if (ret) {

[Severity: Medium]
Can this early return leave LTDC runtime-suspended with its clocks off
while the rest of the atomic commit runs?

In drm_atomic_helper_commit_tail(), drm_atomic_helper_commit_planes() runs
right after mode_set_nofb() and before atomic_enable().

If clk_set_parent() fails while LTDC is runtime-suspended, returning here
skips pm_runtime_get_sync(), so ltdc_plane_atomic_update() and
ltdc_crtc_atomic_flush() access unclocked LTDC registers via direct MMIO.

> @@ -2005,6 +2019,13 @@ int ltdc_load(struct drm_device *ddev)
>  	if (IS_ERR(ldev->lvds_clk))
>  		ldev->lvds_clk =3D NULL;
> =20
> +	ldev->ref_clk =3D devm_clk_get_optional(dev, "ref");
> +	if (IS_ERR(ldev->ref_clk)) {
> +		ret =3D dev_err_probe(dev, PTR_ERR(ldev->ref_clk),
> +				    "Unable to get ref clock\n");
> +		goto err;
> +	}
> +
>  	rstc =3D devm_reset_control_get_exclusive(dev, NULL);

[Severity: High]
Does this break LTDC probing on STM32MP235 and STM32MP255 with a permanent
-EPROBE_DEFER?

Both stm32mp235.dtsi and stm32mp255.dtsi bind the "ref" clock to
<&syscfg>, and the syscfg node is enabled with #clock-cells =3D <0>, but
drivers/soc/st/stm32mp2-syscfg.c does not register an OF clock provider.

of_clk_get_hw_from_clkspec() therefore returns ERR_PTR(-EPROBE_DEFER),
which clk_get_optional() propagates rather than converting to NULL,
leaving LTDC permanently unbound on every boot.

In addition, CONFIG_DRM_STM has no dependency on CONFIG_SOC_STM32MP2, so
even after a SYSCFG clock provider is added there, kernels with
CONFIG_SOC_STM32MP2 disabled would still defer LTDC probe indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161237.1651=
668-1-dario.binacchi@amarulasolutions.com?part=3D2
