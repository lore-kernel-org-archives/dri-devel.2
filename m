Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE4606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzcX6/9z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8427A10E495;
	Sun, 27 Dec 2026 15:38:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 577B510E495
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 15:38:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1BAFC429E1;
 Sun, 27 Dec 2026 15:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB0C1F000D9;
 Sun, 27 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798385925;
 bh=ZL9Kwnpndjs/YvwNKw4kySOZfmnar0IEzDsR4UK4Ebo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TzcX6/9z87bs+zg3HUOs2HqhSuO+Bh4AXTdzjy8agVQopDZ7GTBa0eMjMHBfp0+2g
 +XZ3sRatNHDVnDaV56zuBgusNMphtsU7DQrCHtn4lFe9KI9S3reGPwY3urLE9mKvMo
 cMfYGVE/tvTMoGV8TtoiGbTmJUjt+xeGSgmH7UEfZrrOWRj2uf3wqcibR27XR0fkyE
 th1G0cvQj6b5GLTIFu99giJHgLoJ4L0/VusWsLkvUdQC2HXMD8SuD8gcMZqht8HtG8
 07VP3y9Dx29S8dgOnhhkTmLKIcevZDsy2Y9fLZzuHOzi1fnxoGryP2Ug3qt0lbFDYG
 QIAQReeHkA4Xw==
Message-ID: <sashiko-outbox-289654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 15:38:44 +0000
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
- [High] arm64: dts: rockchip: enables nonexistent HDMI on NanoPi R3S
--

commit b3da5d633f8725b236b71ce2562b440ce90e958a
Author: Brad Fitzpatrick <brad@danga.com>

arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s

This commit adds an HDMI Type-A connector node and enables the HDMI
controller, HDMI audio, I2S0, and the VP0 HDMI endpoint in the NanoPi
R3S devicetree.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts b/arch/ar=
m64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
> index 840de1752202d..dc08ce0451ea3 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts
> @@ -68,6 +68,17 @@ wan_led: led-2 {
>  		};
>  	};
> =20
> +	hdmi-con {
> +		compatible =3D "hdmi-connector";
> +		type =3D "a";
> +
> +		port {
> +			hdmi_con_in: endpoint {
> +				remote-endpoint =3D <&hdmi_out_con>;
> +			};
> +		};
> +	};
> +
>  	vcc3v3_sys: regulator-vcc3v3-sys {
>  		compatible =3D "regulator-fixed";
>  		regulator-name =3D "vcc3v3_sys";
> @@ -157,6 +168,28 @@ &gpu {
>  	status =3D "okay";
>  };
> =20
> +&hdmi {
> +	avdd-0v9-supply =3D <&vdda0v9_image>;
> +	avdd-1v8-supply =3D <&vcca1v8_image>;
> +	status =3D "okay";
> +};

[Severity: High]
Does the NanoPi R3S actually have an HDMI port?  Commit 50decd493c83
("arm64: dts: rockchip: Add FriendlyARM NanoPi R3S board") describes a
headless board with no HDMI output, contradicting the commit message
claim that both the original and LTS revisions carry an HDMI port.

Enabling &hdmi, &hdmi_sound, and &i2s0_8ch here causes
dw_hdmi_rockchip_bind() to power on vdda0v9_image and vcca1v8_image,
enable RK3568_PD_VO and the HDMI DDC/CEC pinmux from rk356x-base.dtsi,
and expose phantom HDMI DRM and ALSA devices on every NanoPi R3S boot.

If a separate board revision carries an HDMI port, it should use its own
dts and compatible string sharing a common dtsi rather than enabling
HDMI unconditionally in rk3566-nanopi-r3s.dts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bradfitz-v=
op2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com?part=3D2
