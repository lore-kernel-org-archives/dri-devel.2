Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE908606A6B4
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EktMQz9s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D3FB10E24C;
	Wed,  9 Dec 2026 19:18:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4285E10E24C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:18:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 11C0045709;
 Wed,  9 Dec 2026 19:18:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B879A1F0092B;
 Wed,  9 Dec 2026 19:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796843923;
 bh=nwY5SunIgorePtoz2ZDbgcHmKmw31y26OZhH4SifcZs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EktMQz9sqWReeNF+PEkjOZ9RZnl0GvF79b1YdJFSRHRA9bhn1YgvX7MJleKP1CZgl
 XIaR7Vrk7Ejx5/w2r/iMB15L2m6DDWaHzpSJwKHGH+gTa8arbrLgrfE8PIHRiojhfa
 YCUa1iFyYKA9/tXqZCtABmQwm97Ug8PM6tbOZW1+WqIS1wzN/ClaJ95V7z3l9dmm/J
 Pmv8HG1PKJ7CRmmr9CDMQx7yGJ6GY0at8Mg+ShIEz2BP3Fb7MKCPoDGGhOvWe6xmTy
 NCSI1+SrNhWKjYH2PoSwI3SRlbPOe9d5G+xB+lGu62P8Gx10dUArzZD84q4ukNdplk
 kQByZsEld51RQ==
Message-ID: <sashiko-outbox-259435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/12] arm64: dts: ti: beagley-ai: Enable HDMI
 display and audio
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-12-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-12-191e4892223a@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:18:43 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: ti: beagley-ai: mcasp1 missing auxclk-fs-ratio or
  48 kHz clock
- [Low] arm64: dts: ti: beagley-ai: unnecessary McASP AFIFO config in
  mcasp1
--

commit 00e7482d2c25b150463e8d47a35f4d448acd36fb
Author: Andrew Davis <afd@ti.com>

arm64: dts: ti: beagley-ai: Enable HDMI display and audio

This commit enables HDMI display and audio on the BeagleY-AI board by
adding the HDMI connector, simple-audio-card, IT66122 bridge, DSS1,
McASP1, and their pinmux definitions.

> diff --git a/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts b/arch/arm64/=
boot/dts/ti/k3-am67a-beagley-ai.dts
> index 8b4b3b80a29d9..be3f5349345fe 100644
> --- a/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts
> +++ b/arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts
> @@ -159,6 +159,34 @@ dsi_csi_mux: mux-controller {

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

[Severity: Medium]
With sound0 configuring mcasp1 as bitclock and frame master with
system-clock-direction-out, can 48 kHz HDMI audio playback fail hw_params
negotiation with -EINVAL?

mcasp1 inherits the 96 MHz clock parent (<&k3_clks 191 2>) from
k3-am62p-j722s-common-main.dtsi, which simple_util_parse_clk() passes to
davinci_mcasp_set_sysclk().

Without auxclk-fs-ratio or a 48 kHz-divisible clock in mcasp1,
davinci_mcasp_hw_rule_format() finds a clock error above
DAVINCI_MAX_RATE_ERROR_PPM (1000 ppm) for every common PCM format at 32, 48,
96, and 192 kHz, causing snd_mask_refine() to return -EINVAL.

Should mcasp1 set auxclk-fs-ratio =3D <2177> (as in k3-am625-beagleplay.dts=
) or
assign a 48 kHz-divisible clock?

[ ... ]

> @@ -467,4 +598,53 @@ &main_i2c2 {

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
> +	tx-num-evt =3D <32>;
> +	rx-num-evt =3D <32>;
> +};

[Severity: Low]
Are tx-num-evt and rx-num-evt needed here?

mcasp1 uses main_bcdma (from k3-am62p-j722s-common-main.dtsi), which already
buffers transfers in DMA hardware.  Enabling the 32-word AFIFO adds audio
latency and makes davinci_mcasp_hw_rule_min_periodsize() enforce a 32-frame
minimum PCM period size.

In addition, serial-dir only enables a TX serializer, so rx-num-evt configu=
res
an unused RX AFIFO.  k3-j722s-evm.dts omits both properties, and commit
3b4a03357aee ("arm64: dts: ti: k3-am625-beagleplay: Drop McASP AFIFOs")
dropped them on BeaglePlay for the same reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D12
