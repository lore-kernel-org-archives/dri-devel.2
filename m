Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9930B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeflZzgT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01E7F10EB49;
	Tue, 29 Dec 2026 09:04:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 610C110EA46
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:03:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 97A68605D9;
 Tue, 29 Dec 2026 09:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E198B1F000DA;
 Tue, 29 Dec 2026 09:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798535036;
 bh=LNMo6VEewKLYj73bwMl0Y2or5Sx0h2xhOqirew4CZyA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LeflZzgT4FUmAR+jKszvyBVmIazS3/i7RlcX7L9exmwpWIrM7NKyhUXO8mG9zIg9W
 MKKCVqXpGFOWM7UCtejhqNkf3VxwluIqshviOXWXS7LvUa3R4qnIOshEbDPwLBT5ia
 VEUvMvN9gYukSRyeq49ofW2JVsKxHXXZjXi4hcXfqB5s1SSTf4rmdhA/Nq3k0bzIib
 5A/29dFoB3MAjVpT9CHatJWx7x9oRGLfYXbRula+Mx8Vc7aQWeNNzZiDdqD4tc52qM
 G/CEHo+piX7Xp2ySYbrFrHlOH3Jzo9hJO7vM6BQ6ajiOrW0m/pKCrHxMZpC5Vt88oH
 QHsclKxlp/AeQ==
Message-ID: <sashiko-outbox-291306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:03:55 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/meson: UAF of CVBS DAC PHY and meson_drm in
  meson_encoder_cvbs_detach()
--

commit e179dab1da350fd43fe1bc9348edd5d49030765d
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: g12a: add CVBS DAC PHY support

This commit adds the cvbs_dac PHY node to the G12A HHI syscon and
references it from the VPU node via phys and phy-names.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 434df25f6247e..84f2500a49158 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi

[ ... ]

> @@ -2176,6 +2184,8 @@ vpu: vpu@ff900000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";
> =20
>  			/* CVBS VDAC output port */
>  			cvbs_vdac_port: port@0 {

[Severity: High]
Can wiring cvbs_dac to vpu trigger a use-after-free of struct phy in
meson_encoder_cvbs_detach() when cvbs_dac is unbound while /dev/dri/card0
is open?

In commit "drm/meson: cvbs: switch to PHY consumer API",
meson_encoder_cvbs_get_phy() obtains the DT PHY with
devm_phy_optional_get(priv->dev, "cvbs-dac"), tying phy_put() to vpu's
devres group rather than the DRM device lifetime.

With fw_devlink making cvbs_dac a supplier of vpu, unbinding cvbs_dac
first unbinds vpu via take_down_aggregate_device() -> meson_drv_unbind().
With /dev/dri/card0 open, drm_dev_put() defers drm_mode_config_cleanup(),
and meson_encoder_cvbs_remove() does not detach the bridge.

take_down_aggregate_device() then runs devres_release_group(), releasing
the PHY reference via devm_phy_release() and freeing priv (struct
meson_drm).  cvbs_dac then finishes unbinding and frees struct phy via
phy_destroy().

When userspace later closes /dev/dri/card0, final drm_dev_put() runs
drm_mode_config_cleanup() -> drm_encoder_cleanup() -> drm_bridge_detach()
-> meson_encoder_cvbs_detach(), calling phy_exit() on the freed struct
phy and dereferencing freed priv->dev if phy_exit() fails.

Managing the PHY reference and private data used during teardown with
drmm instead of devm would keep them alive until final DRM cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-cvbs-commu=
nity-v3-0-04e920cf14ea@amlogic.com?part=3D5
