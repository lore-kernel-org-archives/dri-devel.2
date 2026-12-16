Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E23606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11189112D60;
	Thu, 17 Dec 2026 08:04:29 +0000 (UTC)
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com
 [74.125.224.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E00621127BF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:40:23 +0000 (UTC)
Received: by mail-yx1-f50.google.com with SMTP id
 956f58d0204a3-680b0717952so124653d50.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:40:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421223; x=1798026023;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cPS/EGQ5zX3vKEIu2o7lYFxR7q7zgfxetd1EJu1w6rs=;
 b=Tx00Hnc1LStPRq9PHt0oTbytSd73EZkhFKnbSYraADmbt2UOHtoBxx46e3MXlGbkEj
 F/sGrdJ9g0L1TRBDyJf5SPm30H1Wlc527lpS+YG4oqzkCAmkJL7h1I/MecKjrqg99+mp
 q7JqwW8XqWvzYRbOmCS0RTxl5qUF2gqOYN4pMSkUpXsU4CEgENDAQCRbkpI92N6Bc/cF
 Zf9P2P3/qMt1Nb4EwNipswoje5xTeU3i1lmot3IBuLH8idq4t1j9yxqQsw0OzmBrVysp
 k8F0XTDoTdUXIxCSnvkOyaSltaUAhwjI3HX1IEFNHhaIGP7iC9DJ7het5rCz0kJWuTCK
 KZ1w==
X-Forwarded-Encrypted: i=1;
 AL+hErH/0LetKIjnRtsJhA+pvFZoSWeDRy46kllfLv1ZFgyaSDOtUSkPvLPN5vD1oGcNBovvo7EivnXOdB8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXIDzOkJYKb+ioO39Ck4eTp6Def62kkLq4OVc9SGWDEvPoMCAD
 9SoZQJe3SpT3s5UT04kc+RmWCI/im2CVKUZlHzp3KQfc27MsowgtPpTwaS+tFxgJ2lw=
X-Gm-Gg: AZFdTZcmhoedNiVRHjynh2MqXCcciHXCqP9zaLlKJbG6ydmcvWDdGntnb/nHmeEd5jT
 m7YuAWwE3OxmjhI0Ozo42foMZgqsipNcF2K98h60RUdgO8/qUIm2vg9/Hvn9PHerM+buL1/HMcd
 AtMitAe07QjilFIasT4OdFkiISXR9raU6TVv98RPUvf7gd7s8WmeVxXX1lVCpQTNbNfJxihPh/l
 m8TElRcAIukldQeu5419SOM8NKJ6bl5Op6lvTaKGCZK9tw8rr/WjdqLmJajgA3AFxrC98C7iqzT
 A7AdJouN0+03rqh/hI+tJkDp9y1kpd+m+W07natiei3po61e2vwZ2WIPMd/fXadujjiYyCmt9el
 IMa9kI9ZtI6N5rFkyWyTMj+C+enfA0wIjuKrupkRz4t2ND5Eg7k5oH8PvN190MhJ4RsBbuWNrI0
 FKsg+yVrkHbR/TYs7UHlBM24YIVtEfb6gfM0v8rgEfB/cgIWhdHeVZDcTFZoz8Boy7QFjh4PZFN
 G+swrZsCU6jtpS+lYD/gLNpcyLe127/dChhetSdXL7HTHlSWpv+uYaDoqtpX1Piqg9liKqOKlVU
 VcRD+C58VdsXl89CNyW6TWL+6iQJWQQPSHm3mgdozblEe52YNKmTvJge//jPVY0PgCNT+awDy6v
 Twsgr+HRCI9XzIUZshR9DMRFyoCCCGzbQqvc2hQ3C58/DXMQ2eJaG2zdqensUv+eIAjT3R0CkFN
 6fGyI=
X-Received: by 2002:a05:690e:1341:b0:680:a815:708b with SMTP id
 956f58d0204a3-680a8157214mr456305d50.135.1797421222459; 
 Wed, 16 Dec 2026 03:40:22 -0800 (PST)
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com.
 [209.85.128.169]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482551sm22728937b3.38.2026.12.16.03.40.20
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:40:21 -0800 (PST)
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b7c5cd6c67so3289797b3.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:40:20 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGONP0B/HYlfapd1Og1MqIYzhPlbnH41an/HPohUdDxd1leAcdoShTskKzE/IxAoYt/PERwCy4sVfQ=@lists.freedesktop.org
X-Received: by 2002:a05:690c:e1da:20b0:8b5:9aba:d381 with SMTP id
 00721157ae682-8b7bafe448amr5680817b3.2.1797421220672; Wed, 16 Dec 2026
 03:40:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215103611.49320-1-tanure@linux.com>
 <20261215103611.49320-3-tanure@linux.com>
 <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
In-Reply-To: <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
From: Lucas Tanure <tanure@linux.com>
Date: Wed, 16 Dec 2026 11:40:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4J5OH_cMmHpPJVpcV1Obbdq7hAticDTfi0YTfOZvGSIkes9wFpCZTCB4
Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, 
 =?UTF-8?Q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
Reply-To: tanure@linux.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:02=E2=80=AFPM Chuan Liu <chuan.liu@amlogic.com> =
wrote:
>
> Hi Lucas,
>
> On 12/15/2026 6:36 PM, Lucas Tanure wrote:
> > [ EXTERNAL EMAIL ]
> >
> > Add the Mali-G52 GPU, its OPP table and a GPU cooling map.
> >
> > The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
> > coherency. Without dma-coherent, it reads stale data and its jobs
> > fault.
> >
> > All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
> > never changes this supply. 285 MHz is left out, because switching to
> > its fclk_div7 parent caused an SError.
> >
> > Signed-off-by: Lucas Tanure <tanure@linux.com>
> > ---
> >   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 ++++++++++++++++++++=
+
> >   1 file changed, 64 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/b=
oot/dts/amlogic/amlogic-t7.dtsi
> > index aacdd0db1ca2..c44828d76ab6 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > @@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
> >                  };
> >          };
> >
> > +       gpu_opp_table: opp-table-gpu {
> > +               compatible =3D "operating-points-v2";
> > +
> > +               opp-249999996 {
>
> Nit-pick: Could this be defined as 250000000 instead (similar to the
> opp-table defined by cpufreq)?
>
> The unusual frequencies are mainly due to some SoCs having a
> fractional-based fix_pll, which cannot generate an exact 2 GHz output.
> For example T7 here, the fixed PLL output is calculated as:
>
>    24 MHz * (166 + 87381 / 2^17) / 2 =3D 1999999969 Hz
>
> Therefore, the actual frequency corresponding to the expected 250 MHz is:
>
>    1999999969 / 8 =3D 249999996 Hz
>
> Some SoCs, such as C3 and A4, etc, have an integer-based fix_pll that
> can generate an exact 2 GHz output, and thus provide an exact 250 MHz rat=
e.
>
> Perhaps using rounded frequencies of 250, 400, 500, 666 and 800 MHz
> would be more appropriate and provide better compatibility between SoCs:
>    - For SoCs with a fractional-based fix_pll, requesting 250 MHz can be
> mapped to 249999996 Hz by CCF.
>    - For SoCs with an integer-based fix_pll, using 249999996 Hz in the
> OPP table could result in selecting a lower frequency instead.
>    - Using nominal frequencies also allows SoCs with the same GPU core
> and process technology to share the same OPP table, regardless of the
> fix_pll implementation.

Thanks for the explanation. I copied the exact rates from the G12 GPU
OPP table in meson-g12-common.dtsi. I will use 250000000, 400000000,
500000000, 666666666 and 800000000 in v2.

I checked it on the VIM4: each nominal OPP selects the same parent and
divider as before, and devfreq moves between all five.

Thanks,
Lucas

>
> > +                       opp-hz =3D /bits/ 64 <249999996>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-399999994 {
>
> Similarly, 400000000
>
> > +                       opp-hz =3D /bits/ 64 <399999994>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-499999992 {
>
> 500000000
>
> > +                       opp-hz =3D /bits/ 64 <499999992>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-666666656 {
>
> 666666666
>
> > +                       opp-hz =3D /bits/ 64 <666666656>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-799999987 {
>
> 800000000
>
> > +                       opp-hz =3D /bits/ 64 <799999987>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +       };
> > +
> >          soc {
> >                  compatible =3D "simple-bus";
> >                  #address-cells =3D <2>;
> > @@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
> >                                  #thermal-sensor-cells =3D <0>;
> >                                  amlogic,secure-monitor =3D <&sm 5>;
> >                          };
> > +
> > +                       mali: gpu@400000 {
> > +                               compatible =3D "amlogic,t7-mali",
> > +                                            "amlogic,meson-g12a-mali",
> > +                                            "arm,mali-bifrost";
> > +                               reg =3D <0x0 0x400000 0x0 0x40000>;
> > +                               interrupts =3D <GIC_SPI 146 IRQ_TYPE_LE=
VEL_HIGH>,
> > +                                            <GIC_SPI 145 IRQ_TYPE_LEVE=
L_HIGH>,
> > +                                            <GIC_SPI 144 IRQ_TYPE_LEVE=
L_HIGH>;
> > +                               interrupt-names =3D "job", "mmu", "gpu"=
;
> > +                               clocks =3D <&clkc_periphs CLKID_MALI>,
> > +                                        <&clkc_periphs CLKID_SYS_MALI>=
;
> > +                               clock-names =3D "gpu", "bus";
> > +                               assigned-clocks =3D <&clkc_periphs CLKI=
D_MALI_0_SEL>,
> > +                                                 <&clkc_periphs CLKID_=
MALI_0>,
> > +                                                 <&clkc_periphs CLKID_=
MALI>;
> > +                               assigned-clock-parents =3D <&scmi_clk C=
LKID_FCLK_DIV2P5>,
> > +                                                        <0>,
> > +                                                        <&clkc_periphs=
 CLKID_MALI_0>;
> > +                               assigned-clock-rates =3D <0>, <80000000=
0>, <0>;
> > +                               resets =3D <&reset RESET_MALI_CAPB3>, <=
&reset RESET_MALI>;
> > +                               power-domains =3D <&pwrc PWRC_T7_MALI_T=
OP_ID>;
> > +                               operating-points-v2 =3D <&gpu_opp_table=
>;
> > +                               #cooling-cells =3D <2>;
> > +                               dma-coherent;
> > +                               status =3D "disabled";
> > +                       };
> >                  };
> >          };
> >
> > @@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
> >                                          type =3D "critical";
> >                                  };
> >                          };
> > +
> > +                       cooling-maps {
> > +                               map-gpu {
> > +                                       trip =3D <&gpu_passive>;
> > +                                       cooling-device =3D
> > +                                               <&mali THERMAL_NO_LIMIT=
 THERMAL_NO_LIMIT>;
> > +                               };
> > +                       };
> >                  };
> >
> >                  hevc_thermal: hevc-thermal {
> > --
> > 2.56.1
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Best regards,
> Chuan
>
