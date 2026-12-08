Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0800606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2+1yR+U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C11910E09F;
	Tue,  8 Dec 2026 08:08:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BA5710E4B5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:08:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5269B61E14;
 Tue,  8 Dec 2026 08:08:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB60E1F0092B;
 Tue,  8 Dec 2026 08:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796717303;
 bh=CYqyShMHBVv3zFz0HmEs8SqEdRbHeIp1owAcjFEpVyc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q2+1yR+UxDbQoumw3z96mElJrvK3tsKFwfaE2yc0m05X0ilX2l+p3fjq8sTL15bo5
 vUsbe/DhmTouaiI6u+n0aADIs/CJeySlsTB9GgkVGBCumHmebNzsdZC6dfA/8SVUi8
 8Wz0XfguACGA4KTeDoP/wiwEygGN+UAoQDl0mP04RL3FTwARdYEIZCe5lzs9BgDuwV
 BBDT6EtLaFyoM5HGGlAz4stC+qDoeFUMk67JA7+pPm28F0hgvztySHV/o8rRlzd9uo
 YnRndUAVxlLjn7UjQd6lOvOQ74XsL42McWn/PW/lPXUpIQ+ehXhOIlM8YePqade6DY
 E90tkHJNEtJIA==
Message-ID: <sashiko-outbox-255965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208075341.1718159-3-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-3-andrej.picej@norik.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 08:08:22 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: imx8mp: bidirectional DT/kernel ABI break on
  VIDEO_PLL1 update
--

commit 5c2c1fc151f84ceae14ebb0eb1f7b6a1e3fba261
Author: Andrej Picej <andrej.picej@norik.com>

arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel

This commit updates the assigned IMX8MP_VIDEO_PLL1 rate from 465.5 MHz to
506.8 MHz in the three PH128800T006-ZHC01 LVDS display overlays for the
phyBOARD-Pollux and Libra RDK FPSC boards.

> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph1=
28800t006-zhc01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-=
lvds-ph128800t006-zhc01.dtso
> index 418c8536e791c..ef1b2b855f4c7 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t0=
06-zhc01.dtso
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t0=
06-zhc01.dtso
> @@ -26,11 +26,11 @@ &lvds_bridge {
>  	assigned-clocks =3D <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL=
1>;
>  	assigned-clock-parents =3D <&clk IMX8MP_VIDEO_PLL1_OUT>;
>  	/*
> -	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
> -	 * 66.5 * 7 =3D 465.5 MHz so the LDB serializer and LCDIFv3 scanout
> -	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
> +	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
> +	 * 72.4 * 7 =3D 506.8 MHz so the LDB serializer and LCDIFv3 scanout
> +	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
>  	 */
> -	assigned-clock-rates =3D <0>, <465500000>;
> +	assigned-clock-rates =3D <0>, <506800000>;
>  	status =3D "okay";
>  };

[Severity: High]
Does changing the assigned IMX8MP_VIDEO_PLL1 rate to 506.8 MHz create a
bidirectional DT/kernel ABI break across all three overlays?

If one of these 506.8 MHz DTBs boots on a kernel without commit
"drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01"
(66.5 MHz pixel clock), lcdif_crtc_atomic_enable() calls clk_set_rate()
before fsl_ldb_atomic_enable().

Because 506.8 MHz is not an integer multiple of 66.5 MHz and
IMX8MP_CLK_MEDIA_DISP2_PIX has CLK_SET_RATE_PARENT, clk_divider_bestdiv()
reprograms VIDEO_PLL1 down to 66.5 MHz.

IMX8MP_CLK_MEDIA_LDB lacks CLK_SET_RATE_PARENT, so fsl_ldb_atomic_enable()
cannot raise VIDEO_PLL1 back to 465.5 MHz.  The LDB stays at 66.5 MHz,
triggering the fsl-ldb clock mismatch warning and flickering vertical bars.

Existing 465.5 MHz DTBs break symmetrically once the panel commit switches
the pixel clock to 72.4 MHz.  Since panel-simple.c and i.MX DT overlays
merge through separate trees, merging them asynchronously breaks LVDS
output in either order, and git bisect breaks between the two commits.

Avoiding this flag-day coupling would require dynamic VIDEO_PLL1
coordination in the i.MX8MP clock, LCDIF, and LDB drivers before changing
the panel's default pixel clock, or keeping the existing compatible's
default timing intact alongside coordinated tree merging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075341.1718=
159-1-andrej.picej@norik.com?part=3D2
