Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BC1606A686
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpYf6uqW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A29C110ED52;
	Thu, 10 Dec 2026 16:26:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBD0F10E8F7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:25:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 377B361B7D;
 Thu, 10 Dec 2026 16:25:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F7B1F0092B;
 Thu, 10 Dec 2026 16:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796919952;
 bh=xjOLscGCkTuysapbSf0RmSh+EgnTX4hA/9BvnpHRMco=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FpYf6uqWcnbkjab26Rw+jptC2nqFTeLRxJ3jRyXtkbA2e/JxN9Dckcp1xqCykZZaH
 B7IkdXBEM+WzR8suq9VPnOkmEa09b9mFiDAh6srwbbST5HP02rcQkkQ9atn68DrD8A
 D1UP8OYFSRotzlmLuGJWVslRHJRnYXGKoWGiKCSh66r8gxXKQ4+3Uy+XRz6HgVVC5e
 hI8y/Zi76gtBskERyb0MTDr09vxqfdyRiGl8aHwbc09b88TxNb4aPjgAO0eZEZFt3N
 LWtSdyhjEGYdqHhhTPN/cx6f1LRBllGlm3FUZlvY1tYb7+L731Q5sa33WGo0vPy6+w
 MrR+xgY2AUyNQ==
Message-ID: <sashiko-outbox-261600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP
 audio playback
To: "Riccardo Mereu" <r.mereu.kernel@arduino.cc>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:25:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: decimal unit address dai@18 mismatches
  SECONDARY_MI2S_RX
--

commit 952908ef9b4327fe57437c9caebf4241e140bbbc
Author: Riccardo Mereu <r.mereu@arduino.cc>

arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

This commit adds DisplayPort audio playback over the ANX7625 bridge on the
Arduino UNO Q by configuring the Secondary MI2S interface, LPI I2S2 pins,
and a MultiMedia4 frontend link, and enables DTB symbols for overlays.

> diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/ar=
m64/boot/dts/qcom/qrb2210-arduino-imola.dts
> index cc0afb63bb6dd..518e21323e1dd 100644
> --- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
> +++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts

[ ... ]

> @@ -340,6 +368,21 @@ &pm4125_vbus {
>  	status =3D "okay";
>  };
> =20
> +/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
> +&q6afedai {
> +	dai@18 {
> +		reg =3D <SECONDARY_MI2S_RX>;
> +		qcom,sd-lines =3D <0>;
> +	};
> +};

[Severity: Low]
Should this node be named dai@12 instead of dai@18?

SECONDARY_MI2S_RX is decimal 18 (0x12) in
include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h, while Devicetree unit
addresses are lowercase hexadecimal.  Using dai@18 (0x18, decimal 24)
mismatches the reg value and would collide if PRIMARY_TDM_RX_0 were also
added under &q6afedai.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210161459.6420=
00-1-r.mereu.kernel@arduino.cc?part=3D3
