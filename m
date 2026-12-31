Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBB3606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llvJv6gP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F5FB10E21E;
	Thu, 31 Dec 2026 00:26:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B9AE10E8B1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:26:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C3C42601C6;
 Thu, 31 Dec 2026 00:26:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418B31F000DA;
 Thu, 31 Dec 2026 00:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798676811;
 bh=8rttujKbLqrz0ugy1faiMIecoBBEJ4hfH3zt1kQ2Ba8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=llvJv6gPvGUm3qc0DpKTqLRyAfSdQpqwFu/bjBppR1JeD5l5/lZ1nMneOTMqmM0Bq
 Bg7o+Q+tqAHvdOMTPu6s/hoAKs18PEVkKEzKR03W4/idNni9lbcXXm7jaJHLNHTl+/
 aB3AJwX0XhbfWew66KcOZapuSOuwiwqEFUtEjkbhyRSpaCn8A6AjaKb5keQaV1NCPw
 GRme/NEcRohbrL2mAwupIjvR1mK0IcQWsnovZ6jUmUHp5i+3XxlqEeAemrZfg9AN4q
 /hy3D5vN9cve+2rzzaaK0X/r/EUgfb+Z7EHMvCGLMeJUz98C9RzlU+lx3ONcD3Yemm
 DIURToO2WlpZg==
Message-ID: <sashiko-outbox-293420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: nord: Add GPU cooling
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu1-v3-2-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
 <20261231-nord-gpu1-v3-2-85d21872d466@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 00:26:50 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: nord: 10 ms passive polling on disabled-GPU
  thermal zones
--

commit be2e3ec31e21288ea9ebad84dd183d423f8e660a
Author: Aastha Pandey <aastha.pandey@oss.qualcomm.com>

arm64: dts: qcom: nord: Add GPU cooling

This commit adds passive polling delays and GPU cooling maps to 16 GPU
thermal zones in nord.dtsi so the Adreno 753 GPU is throttled at 105 C.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ccbdf4c4381ac..ca5cc3d61a6e3 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -5680,12 +5681,12 @@ trip-point1 {
>  		};
> =20
>  		gpuss-0-thermal {
> -			polling-delay-passive =3D <0>;
> +			polling-delay-passive =3D <10>;
>  			polling-delay =3D <0>;
>  			thermal-sensors =3D <&tsens6 1>;

[Severity: Medium]
Does setting polling-delay-passive to 10 ms in shared nord.dtsi cause
unnecessary periodic polling on GearVM and other boards where gpu_0
remains disabled?

Although no cooling device binds to these 16 zones when gpu_0 is
disabled, tsens6 and tsens7 stay enabled.  Crossing a passive trip
makes thermal_trip_crossed() increment tz->passive even with no bound
cooling device, so monitor_thermal_zone() arms 10 ms polling per zone.

Because 10 ms is at most HZ, round_jiffies_relative() coalescing is
bypassed.  Between 105 C and the 95 C hysteresis floor, all 16 zones
wake independently every 10 ms to read TSENS registers and run
step_wise_manage() over empty thermal_instances lists.

Moving polling-delay-passive and cooling-maps into nord-embedded.dtsi
would avoid these wakeups on GearVM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu1-=
v3-0-85d21872d466@oss.qualcomm.com?part=3D2
