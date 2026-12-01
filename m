Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA4606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB+i6TfR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EB5410FABB;
	Tue,  1 Dec 2026 16:45:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87F7A10FAF5
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:45:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3D5104129B;
 Tue,  1 Dec 2026 16:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C88F1F000C1;
 Tue,  1 Dec 2026 16:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796143508;
 bh=NxJiHAy2Cx1KfmdAD3XAxYZxZlxgm4m5qKcOCmWjKZc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BB+i6TfR4+99K0tBhD/yyPo8U2BH9avTVxrogwKfM3uIU+B5d/4oNf/7rx1u8zw0B
 NnX48ZfngaoH52VDERTahFh80ri/2mZ8/8BWU59Dna0SL0ptI127qZP4LDczn5XGk6
 g9NomdfvXVTfHY9SV+OugKev9gDckpSRclDRbWvQf8HI8yDX6uvQniRs8VfcMw2rqc
 A8eB57V0TLXifW3tnG+vumpKhlyRHv8CA0tAQhB+GeIHtDJZrswiA2l3d/C0oEkFhq
 rIXgE//J6Bt086bQYf5Q7L9gwq/jeqlRQ99u/cU+lYRolecb5eS5T89H/XV9nZc1QH
 gyEsSfsrEqJ2w==
Message-ID: <sashiko-outbox-243734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: rockchip: use i2c-gpio for hdmi ddc
 on rk3588-h96-max-v58
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-3-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-3-a00c3e230898@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:45:08 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: non-generic i2c-ddc node name for i2c-gpio
  controller
--

commit 23cfcd903cbe85bb79703829fd7d94f24bf8eb0e
Author: Joachim Eastwood <joachim.eastwood@gmail.com>

arm64: dts: rockchip: use i2c-gpio for hdmi ddc on rk3588-h96-max-v58

This commit replaces the on-chip HDMI DDC controller on rk3588-h96-max-v58
with a GPIO-bitbanged i2c-gpio bus for the HDMI connector.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index 3811f9a73bb6c..da6282c105255 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -37,6 +37,7 @@ chosen {
> =20
>  	hdmi0-con {
>  		compatible =3D "hdmi-connector";
> +		ddc-i2c-bus =3D <&i2c_gpio_ddc>;
>  		type =3D "a";
> =20
>  		port {
> @@ -46,6 +47,16 @@ hdmi0_con_in: endpoint {
>  		};
>  	};
> =20
> +	/* on-chip DDC controller is unreliable on this board */
> +	i2c_gpio_ddc: i2c-ddc {
> +		compatible =3D "i2c-gpio";

[Severity: Low]
Should this node be named "i2c" instead of "i2c-ddc"?  Devicetree naming
conventions and the i2c-controller.yaml schema require the generic node
name (^i2c(@.*|-[0-9a-f]+)?$), so "i2c-ddc" causes a dtbs_check warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dw-hdmi-qp=
-bridge_attach-v2-0-a00c3e230898@gmail.com?part=3D3
