Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7AB606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INT4HplM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3446210FD06;
	Tue,  1 Dec 2026 20:33:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98A6A10FA41
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:32:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 56F6140366;
 Tue,  1 Dec 2026 20:32:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65301F00893;
 Tue,  1 Dec 2026 20:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796157176;
 bh=KDgoBuop+SxDfrwbKbjCT0T6nt2tP+8dn+Y42TOF8Sw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=INT4HplM9N2NjqoxMtFoa/uYejgAQgR7FiRhG1qAWBHsiH/4btZNzAtHTYCUnFNkk
 bL+yqLUE2etut6ukyrDbr1uXIq+x4nTIxVc2USp7DD+smElXcmiuqXN5ZuxtR7oiIr
 AKb7Aykm9I5wUIPnyY1v/k1qv5rNxSL+f9PO5luw5BoR4p2nqAWzVdehlCThmpYs67
 9azb7mpw2tce4TiF9WP/ROOs90fJ6Kx2ghyeu6n7wiXzXxQ//4NeBT/neW70fMc0fE
 AzwTWRXUUbg7+OeP00uNB5t+L0vJravUzo//NEic4XykgRKptAY457MLY7H+RjFnA5
 LOMKh3m8WSD8A==
Message-ID: <sashiko-outbox-244207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:32:55 +0000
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
- [Medium] arm64: dts: amlogic: commit message does not match actual DT
  changes for GXBB
--

commit fcf18238b263f550f0b3a77c5b8cea3949082c54
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> arm64: dts: amlogic: Add HDMI TX PHY node for GXBB
>
> Describe the HDMI TX PHY as a child of the HHI system controller, with
> the amlogic,meson-gxbb-hdmi-tx-phy compatible and reference
> it from the HDMI TX node through "phys".
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boo=
t/dts/amlogic/meson-gxbb.dtsi
> index 5c2fe9dc4f807..1e724958f4c57 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
> @@ -316,6 +316,7 @@ &hdmi_tx {
>  		 <&clkc CLKID_GCLK_VENCI_INT0>;
>  	clock-names =3D "isfr", "iahb", "venci";
>  	power-domains =3D <&pwrc PWRC_GXBB_VPU_ID>;
> +	phys =3D <&sysctrl>;
> =20
>  	assigned-clocks =3D <&clkc CLKID_HDMI_SEL>,
>  			  <&clkc CLKID_HDMI>;
> @@ -324,6 +325,8 @@ &hdmi_tx {
>  };
> =20
>  &sysctrl {
> +	compatible =3D "amlogic,meson-gxbb-hhi-sysctrl", "simple-mfd", "syscon";
> +
>  	clkc: clock-controller {
>  		compatible =3D "amlogic,gxbb-clkc";
>  		#clock-cells =3D <1>;

[Severity: Medium]
Does the commit title and message match the actual changes in the patch?

The patch sets the compatible of &sysctrl to
"amlogic,meson-gxbb-hhi-sysctrl" and points &hdmi_tx's phys property
directly at &sysctrl, rather than adding a child PHY node with the
"amlogic,meson-gxbb-hdmi-tx-phy" compatible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D12
