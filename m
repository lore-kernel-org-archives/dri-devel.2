Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD49606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8m0HDdg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8182A10E475;
	Sun, 27 Dec 2026 07:23:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68CF110E475
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:23:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E1A2D600FB;
 Sun, 27 Dec 2026 07:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CC01F000D9;
 Sun, 27 Dec 2026 07:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356182;
 bh=HE2H85nJEGnVfv5kUppsYNCeITlz81KhqMI2ZJLKV1w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P8m0HDdgAXzT4Ujw9BV3z5O/mQFOIxyujRI7ClGIocTdCxpByAvUj9TjAX9rP7AET
 EEsupqDh0ra8solTJrRFEZ8ZP4drBbI5RI8MBt/Wz74sEq6pZfNeOLo/312JaTdUAo
 9Oekq5HMq3HRWt2ZtZ5F0+Ko0OfEGGv0PM0qGF4OliSQQTS/9jJjI41paq+ohnID15
 5e6HHQGVncZ9vEOoMCKEOpw/LfaL1CK5pY8kHO3gMDtfgzE1vJO4JQuWBvujIkLfo4
 HZEiJTPAPiQTym9HLAK99h0fV44hq1uYkDEl2WasmS/7wJIZ9UHSwRb6w/41zNLnV9
 s4GLO0XUrPYmA==
Message-ID: <sashiko-outbox-289455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch
 to usb_1_dwc3
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 dmitry.torokhov@gmail.com
In-Reply-To: <20261227071544.11513-7-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
 <20261227071544.11513-7-rofikcoga@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 07:22:58 +0000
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
- [Low] arm64: dts: qcom: missed qrb5165-rb5.dts cleanup and wrong
  commit message
--

commit 8368abe96284f06bf8c9bf95f846104722a5c069
Author: Abdur Rofik <rofikcoga@gmail.com>

arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3

This commit adds the usb-role-switch property to the usb_1_dwc3 node in
sm8250.dtsi and removes it from sm8250-xiaomi-elish-common.dtsi.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index f975c2183269a..51899cb144516 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
> @@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
>  				snps,dis-u2-entry-quirk;
>  				phys =3D <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
>  				phy-names =3D "usb2-phy", "usb3-phy";
> +				usb-role-switch;

[Severity: Low]
Should usb-role-switch also be removed from &usb_1_dwc3 in
arch/arm64/boot/dts/qcom/qrb5165-rb5.dts?

qrb5165-rb5.dts includes sm8250.dtsi and sets both dr_mode =3D "otg" and
usb-role-switch under &usb_1_dwc3, so adding usb-role-switch to
sm8250.dtsi leaves a redundant property there.

This also contradicts the commit message statement that all other
existing sm8250 boards override dr_mode to a fixed role, so the commit
message should be updated accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227071544.1151=
3-1-rofikcoga@gmail.com?part=3D6
