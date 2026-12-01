Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F056E606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2XeSW1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 600D210EA8B;
	Tue,  1 Dec 2026 20:23:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC6E910EA47
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A6393436D2;
 Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DAA31F008A0;
 Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156625;
 bh=jFvAt8fESCLM/AQ9YDMM8VVPTUwSWIYteEa0sRhwx3M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Oz2XeSW10IX1sD2Jds9nOglF3tqWNPiIze7TprnP9giAmX4wZeBP+6CsrwuVvR4ii
 IfTqZVBWaCGik2HIV5jkVMUMgyUhKzD4g5Hl8mfafrQ11ZdnJQrPmfV6RguCpKuid0
 FlHen1s2XFAFxYcUHPs7UWMf3RliPa/tILyrH1Q1YVVKw9/1NMahHuRIRG6nrA5prj
 g00WiZkG0VAnVoh12XrV1R4Rftg643YSg7yYxokc6gDuORFcueLEMGW22hQ0Jipd0i
 vD8sVw9+5UBDN+cFxq7WeyZTrQfy9YUk1rnyd/IiVDMP3EvSy7OdX+/lDQfjhm/+p9
 cPsVEfKk4jpGw==
Message-ID: <sashiko-outbox-244185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/13] arm64: dts: amlogic: Add HDMI TX PHY node for GXL
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:23:44 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: commit message does not match
  meson-gxl.dtsi changes
--

commit 3490bf7a4edff94ae1e24c4db82e69d58e461eaa
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> arm64: dts: amlogic: Add HDMI TX PHY node for GXL
>
> Describe the HDMI TX PHY as a child of the HHI system controller, with
> the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
> it from the HDMI TX node through "phys".
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot=
/dts/amlogic/meson-gxl.dtsi
> index f257fe3860f78..bff4fed29c537 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
> @@ -328,6 +328,7 @@ &hdmi_tx {
>  		 <&clkc CLKID_GCLK_VENCI_INT0>;
>  	clock-names =3D "isfr", "iahb", "venci";
>  	power-domains =3D <&pwrc PWRC_GXBB_VPU_ID>;
> +	phys =3D <&sysctrl>;
> =20
>  	assigned-clocks =3D <&clkc CLKID_HDMI_SEL>,
>  			  <&clkc CLKID_HDMI>;
> @@ -336,6 +337,8 @@ &hdmi_tx {
>  };
> =20
>  &sysctrl {
> +	compatible =3D "amlogic,meson-gxl-hhi-sysctrl", "simple-mfd", "syscon";
> +
>  	clkc: clock-controller {
>  		compatible =3D "amlogic,gxl-clkc";
>  		#clock-cells =3D <1>;

[Severity: Low]
This isn't a bug, but the commit title and message do not match the change.
Rather than adding a child node under &sysctrl with compatible
"amlogic,meson-gxl-hdmi-tx-phy", the patch updates &sysctrl to use
"amlogic,meson-gxl-hhi-sysctrl" and points &hdmi_tx's phys property directly
at &sysctrl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D13
