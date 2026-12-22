Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2916D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHKpy3Gz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E00310E9B9;
	Tue, 22 Dec 2026 08:29:23 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0D4410E9CB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-387486ad5abso1089744eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928157; cv=none;
 d=google.com; s=arc-20260327;
 b=YX3KqbsTaSbMsluENiTESvKrtmBILO7q8yS0Ff6dJ6pRY1nnKXmA5i/PwkGmECprk3
 BiIF8fuZkbLdujCndW6jITatEpMtCOPm2VTsRDAbYINEUDXoLUDhR2LfOuuNQTB4HYE0
 +9S9aEkeLhkW+SaT0GtI5xP43Y06O1FRwQxA8zCDBvROpCjH+v+XNZvrVAPIl8Hbc5XI
 rrkQ+7x154NIEm0b6C+I3KiIHu9Vry33F0B4OBdyP35IYl1ufUeUa04QB0QTXLdrariQ
 R4GY+Hl09xNDB1G6v2/NV3hkkKx4lKXk/DmNk6K0+Ybl7ZGe6C+4VYd6auCwW6i2VtmO
 Pl4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
 fh=7z05rlUiD4zYSV6Qr3+Y/KXqEIVshEzPRYHKMg0mUkI=;
 b=nkiPeLt9zCvhNFilTpnAlMkT126d6erFQWE+fvVngwIqsF5bA3jkN3UTIfpV6OLAgQ
 kalmT5bM0nr6YzBfjhhMy1nXTzXsF5Y7Gi87rkIbWzSoEBaOOHHmacU4uVkZsYP2o/h8
 oRY3HTYQc2/3rtUYsO0Ov3dBWTbvFQu15ZbDJVRxvDAQSBNvQ7keG5I0+OAgjIks7LEw
 L3qrlUEX9XkMUMYSKCBc6j2AA6FVeQtd/43i6o3kDIb7jAT+M4J3El6RGDL4p8G+mYUt
 3C6NVfjdnxeo8adUPlg4BgdDYDgYBgz8JNKd6SUJrMCDtjyF5hqG4t5jcmawVsdkSpwK
 yQEQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797928157; x=1798532957; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
 b=tHKpy3GzDVdCxt3mIqgaD0fBQgjofLiu5iwlbdqk0//3UwrCQjGPRQc1fkL8zTXkp3
 /LJrXpfxWTKR+SB3mlNz1U58QswTgtLnTD16vQwyxxW4zKMnxwXZ9jFVHG/7X4NHwd74
 MqtM9LJ2E1voL29Zvf71CdiyHVjT6xKw817qkJ/q96KB0/VdgsG7sqVudoGcdxs4rHc7
 P+DifiejYVYSzPtsBeuK2sm3dTV13QLlQG9XldXx6tmKrtSvf8PRnlGxw9thzI6AqAr3
 7ZPKQICwTaV8Bbk3R5GKmMFqAueUzgz/4hdQGJU8+l7ZGfoPpYDYTljo0ezMOBljVS1Q
 Y3cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928157; x=1798532957;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
 b=cFYJAVMQVgxyeAUGtxCQ6nZ4oeobyF8niwShZIfrpJoAx7yj4Bagviuph9qf7zAjWb
 9kTpk0yVA61XQOLYqPe95As3QZ9HlxlV1c3BH0XGTjYn0F7bYefVmgk8u7oem6zKmjKv
 akpE/SxKZfutDNLAtVWWtS6xi+b1GVFT/R+xRFP0+BW43PyazFanrvl1mgSV57AOPPR3
 Oue3LPS3gwyFYvLSkNvoQpfKaSzPaEbrNkSK7cz0kMIgoiRFSulfR+t81y2732fH+tL8
 4klewf7Jdm+TYq3rgUCmyttFSqardPLZeTMxQoskCZDhrfzHW4hqj/fdHQRyU5e6B/EL
 LWnA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgsEITWuDbDC6lj2RteufbIuci/+0WUqNYQ8YLYNyQRhcyzdGv7LubCjQdJ094AyHufg9i/EENbJQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+Mi1XmAnb/uDYUQxeZ/3O1Az+6p/Ft0SFS9w/YLCOm9luzyAA
 bR3KFy9wswppTf6zNB8b9xxNAX//hv64bGvCfTZSrxk+uT7ALb94mjhV8Nc4Q4IFApI6gY5+vMy
 1aT57lnUQRP+khR4v42I8AIkU068Cq2I=
X-Gm-Gg: AZFdTZeU2pp01InawCydgm6QQuUjXTpjORHJSdKL/SRdQr3eU445rCjfZuOEiEII47o
 qjhJX9ACnEtkpydF7FOdcVtRntc/ZqQvYGoFU2JRO2LqcNJOMYFAVGvd1B7IazHz5JD2IiD0Ox4
 g6VsSXVjtuhTSfJsdc+446QpjV0FepqPPau+6aKw9ji0OShBOn1nD65AfBNY7EFRIuGL8q+7x2b
 peLRLNrMGqGkNHPBBgk40gAd9+blBgfrkPITZkK8wDgJ6k1iO5Qx+/pW6aG4I5ZG7gjocub2jIE
 rQowthDZI17fBnkPpZ9bfe7EWHkjJM5v5ohvyv7U4gmISJH/VJBBeHxntV5Dg59xfIJr/7buixB
 wIkvpCnPhxEkE4oubQFMuvIXI4QgkKJuEdGFSnmSd90O/mTJx0C+PH1cNZcu0ayIOXrKAmuiQKX
 xwWc2dVP05Sg/Qk9EaRXl/kdYjbtUrnMnOTqb6K+kr27ywwqQYWHU=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-38b180cdf07mr2003139eec.3.1797928156813; Tue, 22 Dec 2026
 00:29:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:29:04 +0200
X-Gm-Features: Aa3M54pPA7b-kP_av5gsT_WkkQeHHUESKTbJUd1MF4ZuERwa5biNs4cHlPAPxZM
Message-ID: <CAPVz0n0PNq6jQHxR0YtrpspwRAw610m__GkrTF0N7-225o07GQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power
 supplies
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
> the PH3 reset line from the NVIDIA downstream board file, hook up both
> vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
> vdd-2v8-display so it powers down with the panel.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..dcae5bc66911 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -43,8 +43,11 @@ panel@0 {
>                                 compatible =3D "lg,lh500wx1-sd03";
>                                 reg =3D <0>;
>
> -                               power-supply =3D <&vdd_lcd>;
> +                               vcc-supply =3D <&vdd_lcd>;
> +                               vdd-supply =3D <&vdd_2v8_display>;
> +
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
> @@ -876,12 +879,10 @@ smps10_out2 {
>                                                 regulator-boot-on;
>                                         };
>
> -                                       ldo2 {
> +                                       vdd_2v8_display: ldo2 {
>                                                 regulator-name =3D "vdd-2=
v8-display";
>                                                 regulator-min-microvolt =
=3D <2800000>;
>                                                 regulator-max-microvolt =
=3D <2800000>;
> -                                               regulator-always-on;
> -                                               regulator-boot-on;
>                                         };
>
>                                         vdd_1v2_ap: ldo3 {
>
> --
> 2.56.1
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
