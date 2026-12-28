Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8601A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKJV9LY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC9B710E61C;
	Mon, 28 Dec 2026 05:27:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FC9510E61C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:27:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61D4A433AF;
 Mon, 28 Dec 2026 05:27:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F000D9;
 Mon, 28 Dec 2026 05:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798435628;
 bh=+ShL2QuD/ILBGynb9Z6zUnKi7If4BxAzm7iGK8Oyk6c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eNKJV9LYAlWAmUyVsCG7ZKiWgAzamdO9JNCf4UpsC0DFU8qJhpJR5NHA+VWQe0t+7
 mZ07HWvV9hDw4d0iyjEqoQjXusv5u7Z7fFmIRevIvZBgCP3CRroaPcFW/VMb5WX98I
 zVJ+U/PyWVlhEtQpTQUEiKocHG1Q/x1B4NdWc+xba5mX6t6Iy7l50XuZ4+u7TsJUjT
 HC7enpJSNUYCty0hwHTFxNaj8BvZq3/Bn266f4fWei6n7ZBroKsxdTmJnX9EOHKvVR
 A64Bij1TP/QsbsOnLiH3fBmC2gW/MjRlqRtOjPt+xq1SiKHk2DHfI1V/mdXN+rGpXz
 xj+YXWoKNeUPA==
Message-ID: <sashiko-outbox-289999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:27:07 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: meson-gx: unconditional vpu phys breaks DRM/HDMI
  without PHY
- [Low] dt-bindings: meson-gx: video-dac@2f4 violates
  amlogic,meson-gx-hhi-sysctrl
--

commit 19e072f0a60dbeb3efa9d72f6861bc11b8099eb6
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: gx: add CVBS DAC PHY support

This commit adds the cvbs_dac PHY node under sysctrl in meson-gx.dtsi, sets
the SoC-specific compatibles in meson-gxbb.dtsi and meson-gxl.dtsi, and
references the PHY from the vpu node.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-gx.dtsi
> index c1d8e81d95cb9..fc824fb2fd1ed 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> @@ -589,12 +589,19 @@ hiubus: bus@c883c000 {
>  			sysctrl: system-controller@0 {
>  				compatible =3D "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon=
";
>  				reg =3D <0 0 0 0x400>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <1>;
> =20
>  				pwrc: power-controller {
>  					compatible =3D "amlogic,meson-gxbb-pwrc";
>  					#power-domain-cells =3D <1>;
>  					amlogic,ao-sysctrl =3D <&sysctrl_AO>;
>  				};
> +
> +				cvbs_dac: video-dac@2f4 {
> +					reg =3D <0x2f4 0x8>;
> +					#phy-cells =3D <0>;
> +				};

[Severity: Low]
Does video-dac@2f4 fail dtbs_check against amlogic,meson-gx-hhi-sysctrl.yam=
l?

amlogic,meson-gx-hhi-sysctrl.yaml defines video-dac under properties with
additionalProperties: false instead of matching ^video-dac@[0-9a-f]+$ under
patternProperties, so dtbs_check rejects video-dac@2f4 on all GX DTBs.
Moving video-dac to patternProperties in that schema fixes the mismatch.

[ ... ]

> @@ -659,6 +666,8 @@ vpu: vpu@d0100000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";

[Severity: High]
Can adding phys =3D <&cvbs_dac> unconditionally to vpu break HDMI and the
entire meson-drm driver when CONFIG_PHY_MESON_CVBS_DAC is disabled?

DRM_MESON uses imply PHY_MESON_CVBS_DAC, so CONFIG_PHY_MESON_CVBS_DAC=3Dn w=
ith
CONFIG_GENERIC_PHY=3Dy is a valid configuration.  On boards with a CVBS
connector, meson_encoder_cvbs_get_phy() calls devm_phy_optional_get(), which
only maps -ENODEV to NULL.

Because the DT phys property is present with no registered PHY provider,
_of_phy_get_with_args() returns -EPROBE_DEFER.  That propagates out of
meson_encoder_cvbs_probe() and aborts meson_drv_bind_master() before HDMI
and DRM registration run.

In addition, parse_phys in of_supplier_bindings creates a mandatory
fw_devlink dependency from cvbs_dac to vpu.  Whenever no driver binds to
cvbs_dac, vpu probe blocks until deferred_probe_timeout expires (or
indefinitely), affecting HDMI-only boards and older kernels with this DTB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D6
