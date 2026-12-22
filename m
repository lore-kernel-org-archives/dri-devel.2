Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C44606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skk4lUUw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5765410E952;
	Tue, 22 Dec 2026 08:32:40 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1890110E952
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:32:34 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38acbc73b74so973236eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:32:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928353; cv=none;
 d=google.com; s=arc-20260327;
 b=EBLoSu+IaX8mf6jQ7MjHnYdOeHTdANeKpZKYjvlH6vwxObfFCkW969Gj3USKj8SQfw
 K3AL3up4sNbV5DqayAJdnMV0iFaB8y03119l4jV/NU9TYoV7za7bTllViLKMRwiMlmKP
 U1+3Glnt/ktq0acGwlxybKky0okh1vHFnA1SsOZGn/Al9ixGxnbJw4blWR0usPcB5oaL
 hn9+uTVzRRi0Vy0+zkJRHJmb0f46+rdue2GNus3E/E/YAIdqJ+R7sbV5sPjgREEs2cwr
 mechk1ycsKu712odWl1HVPUC4rMfoBlwpKAgVU+bSeMeQ9u7YTHHmiYYgjEj+UyRqmED
 9JHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
 fh=wXPD/kL1BaQ4qLfnFBYHhvC5hoMIqCxGSstwKG5wOco=;
 b=d2vcQHlx0fe4PaTXq+ltLkYQu2wf5hWXF1XavK1p0NnIYtYgrQX2lQ0GXdFZCWdFfH
 kP6VkpusSdocI5fHs5BT4zsc6l6fYzv9ZOQBaqTjPl+5zAO79T46SGG75gJ8hBF5BBSg
 WVSyC1BnGXuPlIk3XjishyxYfycFwBv3YgF65EWobwgvCsXo72ya4pscmXJDvINpz523
 EJiY/He7MaBBjtp4QmLy4sv1YO0lguCBS/IeNPqoulnA0lo28GajuLeD3OYyJ6PyKD0a
 GMwldXkUmHe4LnxDxf++JGQjVQus23lvM1gMNZ6k9EQ52ZBaetv8agL0HTsUqiY6esfh
 W9vA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797928353; x=1798533153; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
 b=skk4lUUwXQTbINAeYtw6sXBNYP/25yvelzLXFkbQcpcBofw4RfRy7axYoWc5nGx4ye
 Y2105IfGEj+CyPXyIUVI9GjZ32OPbs2+gYuIaRkkQcPzDXoTBxwB8w6G0Dzio1exKT77
 W3kuvITIL+3N3X5ZU9vsiv4th0FgQrLqCgLFqX85/MKg49nzXI43oT93EENEgcVgdzfS
 Gt042Kfrb52qG4rxnhK1IMrtRcBO9yLTb5bnqPxJR24Yqt8LJLrjYHM1kMkQtwQEEXL7
 wZ3/ipOXMou9Nhjtj2V3NB7aeMOoCSX7FMetUdkzAgvDSDYfUeyC7110E1Kx32D0yngH
 dEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928353; x=1798533153;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ty1gd2pGTeh+wwQ7HsBs6Otkkmpj7q4oW8pOvCsfpD4=;
 b=OxxVdJEUbGEbS2nDwA6fVhnrUutX4SUFpTLeB7mYWFZZbuZsLs38ajTZ1Gqjv/BclB
 PBwhU0n5pwkZWD81oooGJeai7xJpWvgqksQFtxTix1UYu02Du4hdI9JLdynuUwISTKex
 dbHbbBmXDF7wO88tEg2g4JPlEY1A26/OLo+661Chg9zrKJtDqFp56aS/lWwUbiiKRH25
 hIY003BRL183ICR6Mn/vLsOLbFUQLGbALlj4+t+rctaTVrSLR62l6T82mXDSdv8xjnRN
 NuT2OIHM4T7T0nuRL/ROcZ9yAakHcNuodlRGb+0RIbjm3weqBpi67ljTkkuHzvUE9CXu
 luzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEv4v5cSAenMfRXs+wShD7EvSCaLXD8llJHrInsq9c36lh7eFggnlXbiB05v9m7euNnMhmZGDUJc80=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZQbaxdPD8WgDGoBW06XObkPJuy9ZzUA88MqmAi51lAUaZVbbA
 5o5xIXizRk/X9vqj75iGrnMGfV2zcF4VA+tO/ey24K9iHsinnxcYoqgcji8dDtMnQLhM0PAuzsa
 xukND2z0+g6ffkMuAg3throoyElE/vig=
X-Gm-Gg: AZFdTZcbK9gxRT11fxBNolJCz+F3HwQ5yX4FvT6jkYRSDtKdK6vkUPKvfwjNIVyonps
 bTyIoL8pEqdfAiacXWMwWob9BOsd2KaHFIon8njrdsVL1dLhhmEN/8gI2h5GXI4XZVNnyEsHMPy
 SRC3pMY+cR5CaEyfEFNFxUcaCk8b62iZZobJNxXzxPfV7dUzT0tvT4vwdjdt+1Eynimc0MD5G+O
 07UTQif78LK+aPByayKTMjHOZZKfWgDNgyVLBRtPAOOrI/Dikk6h8yMVOg/OT/esh7YSV8Q9IVY
 wAF8uLNlkGUFKPWhNbxdJ5/gp60L+bY+rDzDE6j+6tM6F9xEk7Na/iMGkP2YZ8cpwoUFELTh+yj
 0vJnrAS8Ndi+wCcObKGifhBscYqlu0aZmqVqVHeFqQ5gs7HAaEsEPqjwd3YJ+4Vq54HpfJB3V/g
 kykxRxRjoGKCK/3tXYMAOjTwJcX5ySEt8/xtM5gkEmb+/fqTaB/Z33
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr1944488eec.5.1797928353041; Tue, 22 Dec 2026
 00:32:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:32:21 +0200
X-Gm-Features: Aa3M54oSL2UXiH31XpQ4VEPVtikS9tcQBj1IFDtOLcZtDZvUIn3gg95fXNJIO2M
Message-ID: <CAPVz0n1Xw-FKr80W+5HoKrPe0bmwLKX07ZNaAi3-YGUwX1Nx8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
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
> Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
> 0xace23000 with a matching no-map reserved-memory region, along with
> its display clocks, power domain, and panel supplies so simpledrm can
> keep the display active until tegra-drm takes over.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 33 ++++++++++++++++++++++++=
++++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index dcae5bc66911..12ae1a658d42 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -9,11 +9,33 @@ / {
>         compatible =3D "nvidia,roth", "nvidia,tegra114";
>
>         chosen {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
>                 /* SHIELD's bootloader's arguments need to be overridden =
*/
>                 bootargs =3D "console=3DttyS0,115200n8 console=3Dtty1 gpt=
 fbcon=3Drotate:1";
>                 /* SHIELD's bootloader will place initrd at this address =
*/
>                 linux,initrd-start =3D <0x82000000>;
>                 linux,initrd-end =3D <0x82800000>;
> +
> +               framebuffer@ace23000 {
> +                       compatible =3D "simple-framebuffer";
> +                       reg =3D <0xace23000 0x713400>;
> +                       memory-region =3D <&framebuffer_reserved>;

It seems that you have not tested this change, simple framebuffer
needs reg or memory-region, but not both.

If you are aiming for bootloader replacement/chainloading (which I
strongly recommend), u-boot can add this configuration for framebuffer
without need in this change.

> +                       width =3D <720>;
> +                       height =3D <1280>;
> +                       stride =3D <(720 * 4)>;
> +                       format =3D "a8r8g8b8";
> +                       clocks =3D <&tegra_car TEGRA114_CLK_DISP1>,
> +                                <&tegra_car TEGRA114_CLK_DSIA>,
> +                                <&tegra_car TEGRA114_CLK_DSIALP>,
> +                                <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
> +                       power-domains =3D <&pd_core>;
> +                       vcc-supply =3D <&vdd_lcd>;
> +                       vdd-supply =3D <&vdd_2v8_display>;
> +                       display =3D <&dsia>;
> +               };
>         };
>
>         aliases {
> @@ -33,6 +55,17 @@ memory@80000000 {
>                 reg =3D <0x80000000 0x79600000>;
>         };
>
> +       reserved-memory {
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +               ranges;
> +
> +               framebuffer_reserved: framebuffer@ace23000 {
> +                       reg =3D <0xace23000 0x713400>;
> +                       no-map;
> +               };
> +       };
> +
>         host1x@50000000 {
>                 dsi@54300000 {
>                         status =3D "okay";
>
> --
> 2.56.1
>
>
