Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3283E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZGkE7fc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96F2310E12A;
	Fri, 25 Dec 2026 05:28:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2EEC10E12A
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:28:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A14660A59;
 Fri, 25 Dec 2026 05:28:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5BB1F000D9;
 Fri, 25 Dec 2026 05:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798176528;
 bh=0xDEtnzx/oD5LsAvsgxoo1OZi3MR1RDifckQDq8M6VY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UZGkE7fcacsATsOTW2MEzQwyIm2mxtpvmQd+wciZ16ElUtZxDTVovGOZ7gFnAPZdc
 Zic4eEo93cHJ2UMdbJlLKJgBqSbkgorYyAttuGZkHa+VX2luiAPtod1tWe1wtT3HCT
 YBD439yCFPJEvVPNNjoJHkK35nggqpfSV8L40eMz2yJpPdUApP1bXycGxgjQuNJWfk
 Vz9QCFAf4voKCcxUWWZ0llIulyYAkRk5jckNaF6/fV5XQkXRBmNJaX4TWwqSBWlTYR
 Z+UY5DVtAqNZIZ3a1y0IloI4PPQBvtx+DQC2pwRatoKcPnox1FKQpXpNJhNKJt2EXG
 Pw5hOuOPMWxqw==
Message-ID: <sashiko-outbox-287926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261225045637.2132964-1-cheng.li@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225045637.2132964-1-cheng.li@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 05:28:48 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] arm64: dts: meson-gx: unconditional vpu phys breaks VPU/HDMI
  probe without PHY
- [High] drm/meson: undeclared priv in
  meson_encoder_cvbs_atomic_disable()
- [High] drm/meson: UAF of ctx->phy in meson_encoder_cvbs_phy_release()
- [Medium] arm64: dts: meson-gx: cvbs_dac reg lacks sysctrl address/size
  cells and ranges
- [Medium] drm/meson: meson_encoder_cvbs_probe() leaks bridge on PHY
  -EPROBE_DEFER
- [Medium] phy: amlogic: PHY_MESON_CVBS_DAC missing select GENERIC_PHY
- [Low] dt-bindings: meson-gx: video-dac@2f4 violates
  amlogic,meson-gx-hhi-sysctrl
- [Low] arm64: dts: meson-gx: commit message contradicts diff on
  board/CVBS changes
--

commit 5ad4fa36fbc24d87000acae52d45d7b2036bb3b4
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: gx: add CVBS DAC PHY support

This commit adds a video-dac node under the HHI sysctrl in meson-gx.dtsi,
wires it to the VPU node via phys and phy-names, and sets SoC-specific
compatibles in meson-gxbb.dtsi and meson-gxl.dtsi.

> Add the CVBS DAC PHY node to the GXBB/GXL/GXM SoCs and hook it
> up on the affected boards, and enable CVBS output by default.

[Severity: Low]
Does this commit message match the diff?

The patch only modifies SoC dtsi files and touches no board DTS files.  It
also does not enable CVBS output by default, since
meson_encoder_cvbs_probe() still returns early unless a board defines a
remote cvbs-connector endpoint on cvbs_vdac_port.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-gx.dtsi
> index c1d8e81d95cb9..3689ba8e78170 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> @@ -595,6 +595,11 @@ pwrc: power-controller {
>  					#power-domain-cells =3D <1>;
>  					amlogic,ao-sysctrl =3D <&sysctrl_AO>;
>  				};
> +
> +				cvbs_dac: video-dac@2f4 {
> +					reg =3D <0x0 0x2f4 0x0 0x8>;
> +					#phy-cells =3D <0>;
> +				};
>  			};

[Severity: Medium]
Can cvbs_dac use a 4-cell reg property under sysctrl when sysctrl does not
define #address-cells, #size-cells, or ranges?

Without those properties on sysctrl, dtc defaults to 2 address cells and 1
size cell, emitting reg_format and avoid_default_addr_size warnings on the
16-byte reg property (amlogic,meson-cvbs-dac-phy.yaml also uses 1-cell
address and size).

At boot, populating cvbs_dac under simple-mfd triggers two WARN_ONCE
traces in of_bus_n_addr_cells() and of_bus_n_size_cells(), and
of_translate_one() fails MMIO address translation because sysctrl lacks a
ranges property.

[Severity: Low]
Will adding video-dac@2f4 under sysctrl fail make dtbs_check?

amlogic,meson-gx-hhi-sysctrl.yaml sets additionalProperties: false and
does not permit a video-dac child node (nor #address-cells, #size-cells,
or ranges), so schema validation fails on every GXBB, GXL, and GXM DTB.

[ ... ]

> @@ -659,6 +664,8 @@ vpu: vpu@d0100000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";

[Severity: High]
Does unconditionally wiring phys =3D <&cvbs_dac> on vpu break VPU and HDMI
initialization when CONFIG_PHY_MESON_CVBS_DAC is disabled or when booting
an older kernel with this DTB?

CONFIG_DRM_MESON only implies PHY_MESON_CVBS_DAC, which has no default and
is not enabled in arm64 defconfig.  Because fw_devlink treats phys as a
mandatory supplier, vpu probe is blocked whenever no driver binds to
cvbs_dac.

On boards with a CVBS connector, meson_encoder_cvbs_get_phy() calls
devm_phy_optional_get(), which returns -EPROBE_DEFER permanently when no
PHY provider is registered.  This aborts meson_drv_bind_master() before
HDMI and DRM registration can run.

[Severity: Medium]
Does wiring phys =3D <&cvbs_dac> expose a bridge leak in
meson_encoder_cvbs_probe() on -EPROBE_DEFER?

In commit "drm/meson: cvbs: switch to PHY consumer API",
meson_encoder_cvbs_probe() calls drm_bridge_add() before
meson_encoder_cvbs_get_phy():

drivers/gpu/drm/meson/meson_encoder_cvbs.c:meson_encoder_cvbs_probe() {
	drm_bridge_add(&meson_encoder_cvbs->bridge);

	meson_encoder_cvbs->priv =3D priv;

	/* CVBS Connector DAC PHY */
	ret =3D meson_encoder_cvbs_get_phy(meson_encoder_cvbs);
	if (ret)
		return dev_err_probe(priv->dev, ret, "Failed to get CVBS DAC PHY\n");
}

When meson_encoder_cvbs_get_phy() returns -EPROBE_DEFER, the error path
returns without calling drm_bridge_remove().  Devm cleanup then frees priv
and drops only one reference, leaving the bridge linked on bridge_list
with refcount 1, a leaked next_bridge reference, and a dangling priv
pointer.

Calling meson_encoder_cvbs_get_phy() before drm_bridge_add(), or using
devm_drm_bridge_add(), would avoid this.

[Severity: High]
Does meson_encoder_cvbs_atomic_disable() fail to compile because priv is
undeclared?

Commit "drm/meson: cvbs: switch to PHY consumer API" removed the local
priv variable in meson_encoder_cvbs_atomic_disable(), while still
dereferencing priv->io_base and priv->venc.current_mode:

drivers/gpu/drm/meson/meson_encoder_cvbs.c:meson_encoder_cvbs_atomic_disabl=
e() {
	struct meson_encoder_cvbs *encoder_cvbs =3D bridge_to_meson_encoder_cvbs(b=
ridge);
...
	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
	priv->venc.current_mode =3D MESON_VENC_MODE_NONE;
}

Because meson_encoder_cvbs.o is unconditionally built into meson-drm, this
breaks every build with CONFIG_DRM_MESON enabled.

[Severity: High]
Is there a use-after-free of ctx->phy in meson_encoder_cvbs_phy_release()?

In commit "drm/meson: cvbs: switch to PHY consumer API", the legacy DTB
fallback creates ctx->phy via devm_phy_create() on ctx->pdev->dev, then
tears it down in this order:

drivers/gpu/drm/meson/meson_encoder_cvbs.c:meson_encoder_cvbs_phy_release()=
 {
	if (ctx->pdev)
		platform_device_unregister(ctx->pdev);

	if (ctx->phy)
		module_put(ctx->phy->ops->owner);
}

Unregistering ctx->pdev runs devm_phy_consume() -> phy_destroy() ->
kfree(phy), so reading ctx->phy->ops->owner afterwards dereferences freed
memory on driver unbind, module unload, or probe unwind.  Calling
module_put() before platform_device_unregister() would avoid this.

[Severity: Medium]
Is PHY_MESON_CVBS_DAC missing select GENERIC_PHY in
drivers/phy/amlogic/Kconfig?

Commit "phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)" only
selects MFD_SYSCON.  When CONFIG_GENERIC_PHY=3Dn, devm_phy_create() stubs
out to -ENOSYS so phy_meson_cvbs_dac_probe() always fails.

In that configuration, devm_phy_optional_get() returns NULL and sends
meson_encoder_cvbs_get_phy() into the pdev fallback, which returns
-EPROBE_DEFER permanently and blocks VPU probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cvbs-commu=
nity-v1-0-d672929ce26f@amlogic.com?part=3D6
