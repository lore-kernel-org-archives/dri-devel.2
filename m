Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92547606A339
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kneb5jsd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9BEC10F00E;
	Thu, 17 Dec 2026 17:17:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E64EE10F00E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:17:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1CC566062B;
 Thu, 17 Dec 2026 17:17:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99BF01F000D9;
 Thu, 17 Dec 2026 17:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527854;
 bh=+Nl7iu+uAYQLWRiFiUbiZvMelKIeu6S7Ei0N/VxipH4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kneb5jsd4ZO5+ABa9XzsNJt3n0G/vFTZNKlkvTU16xdcsBRdm7EG2ISdUWDvY+Phd
 e7f0CCUMY4QEwFhWpuoMpnZKKMdTJnafcJPHzKOsNJaXkXAz7qEqgWsqTw5DA/USZ6
 2Dz3d2uLWTTeugjXdLj5B8ZmUf8cZ6aNKezrs0J9iIin07/CYl5UFInEwqHSgbd9QA
 ccnGDdwR8se5lig8i+JpKwU0JancS8y9UB51s1QFAm7T2HLsREd+y0Sphchpga5dzs
 R3x2e0xw93F6wGQ4YhgPr3sQbwHrSwOQnwhD2ox4Vaa85g2Tv4KOc1lmGKS9/4aQcG
 OOsrYogxUIwVw==
Message-ID: <sashiko-outbox-275748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/10] arm64: dts: ti: beagley-ai: Enable HDMI
 display and audio
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-beagley-ai-display-v7-10-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
 <20261217-beagley-ai-display-v7-10-cc226a0642d0@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:17:34 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: ti: beagley-ai: mcasp1 missing auxclk-fs-ratio or
  48 kHz clock
--

commit 3f753a491afb6bc8b7b7b4e73e73ce580993d38a
Author: Andrew Davis <afd@ti.com>

arm64: dts: ti: beagley-ai: Enable HDMI display and audio

This commit enables HDMI display and audio on the BeagleY-AI board by wiring
up DSS1, the IT66122 HDMI bridge on I2C1, McASP1 for I2S audio, and the HDMI
connector and simple-audio-card nodes.

> diff --git a/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts b/arch/arm64/=
boot/dts/ti/k3-am67a-beagley-ai.dts
> index 8b4b3b80a29d9..ef5205232e5dc 100644
> --- a/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts
> +++ b/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts

[ ... ]

> +	sound0: sound {
> +		compatible =3D "simple-audio-card";
> +		simple-audio-card,name =3D "it66122 HDMI";
> +		simple-audio-card,format =3D "i2s";
> +		simple-audio-card,bitclock-master =3D <&hdmi_dailink_master>;
> +		simple-audio-card,frame-master =3D <&hdmi_dailink_master>;
> +
> +		hdmi_dailink_master: simple-audio-card,cpu {
> +			sound-dai =3D <&mcasp1>;
> +			system-clock-direction-out;
> +		};
> +
> +		simple-audio-card,codec {
> +			sound-dai =3D <&it66122>;
> +		};
> +	};

[ ... ]

> +&mcasp1 {
> +	status =3D "okay";
> +	#sound-dai-cells =3D <0>;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&main_mcasp1_pins_default>;
> +	op-mode =3D <0>; /* MCASP_IIS_MODE */
> +	tdm-slots =3D <2>;
> +	serial-dir =3D <  /* 0: INACTIVE, 1: TX, 2: RX */
> +		1 0 0 0
> +		0 0 0 0
> +		0 0 0 0
> +		0 0 0 0
> +	>;
> +};

[Severity: Medium]
Does &mcasp1 need auxclk-fs-ratio or a 48 kHz-divisible clock parent?

sound0 configures mcasp1 as bitclock and frame master with
system-clock-direction-out.  &mcasp1 inherits <&k3_clks 191 2> (the 96 MHz
main_1_hsdivout6_clk) from k3-am62p-j722s-common-main.dtsi, which
simple_util_parse_clk() passes to davinci_mcasp_set_sysclk().

Without auxclk-fs-ratio, davinci_mcasp_hw_rule_format() checks the fixed
96 MHz sysclk against DAVINCI_MAX_RATE_ERROR_PPM (1000 ppm).  With
tdm-slots =3D <2>, 48 kHz (as well as 32, 96, and 192 kHz) exceeds 1000 ppm
for every shared HDMI PCM format, so hw_params fails with -EINVAL.

Other K3 boards using mcasp1 as I2S clock master for HDMI audio (such as
k3-am625-beagleplay.dts) set auxclk-fs-ratio =3D <2177> here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-beagley-ai=
-display-v7-0-cc226a0642d0@ideasonboard.com?part=3D10
