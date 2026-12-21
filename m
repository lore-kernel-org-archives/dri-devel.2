Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86666606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3KM6D+96
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E30A210E2A4;
	Mon, 21 Dec 2026 12:32:24 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2C0310E2A4
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so4550375a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=lists.freedesktop.org;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
 b=3KM6D+96eLY/zgagJ4RkSFi0ERBXzYOQScGwF3xU9FZIvvHSygxQtJpVysgPxiStxf
 RERUeDrno6DakL/aUwnP4e0UbWPyZfj1Qc8D/CzMdTpLZBbxX1bVLf/JD4ds9iCI0WUj
 6IhG7Rwh2Npmw3iHfdJdZk/lcsHF9nL84AD/+2k/9GpKqE2gb46Ml7ddD7GQiBBT9RPT
 IWxjNlmSmxIbAo6MMVsZORfYGy+rCsJVLBokl2I9hLyPbGNT8/GcEWBPC39Jvs2ZI+7j
 +iKkLmbhlM12qTJ13IUiKkCo17IoUuD5VKuwvZLIOIlMJl5fpEvNOW2R5UayJRESgJZY
 uGWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856337; x=1798461137;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
 b=nieVG+RwQ8MrtVtVt1w/HuJVKXQrawloFuzkUjX99goUIouuWYIXyYadAKzo+sqDub
 G/Xd3C2yVXzTafEKASoC8x3vxWKh8Xif6QmOVw82BoaXn5fEkiqR5aMUcFjK6f1QxHKy
 dJoK9uuQPecuSGF1MGX827kmf7Jyf8+CFvFai1fljF9IRMJPummfarYknVBKhTH8Q/8C
 KGZva1V3ObxohqRw8TiIziYCuRuPVnuCV2qkLoil73cYsYOl8PGzLm4kIIgPgmi61SlF
 trFt21ooPEmZNFlSu6JI4AeJZuIjYiQRnVniVF0e2MP2+FmR7vhL+JA1o6Vh2dXQ0+H2
 9ynQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcmIgWgHwwFjse/npQRKTZTReWFEMkv4lKkhJFsP6CubH//hBYftnigm2+g/2ff9B4yPXd7Qi3Zd8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHeHV8a6z891rBdMPpnfRu24SQ9QSCmmH62ca636UQnbrn2BoWb
 sIpfea/zWbl7vupsu3YfmMXVytfESy2nrU7p3tkDaSupX1R9CPrU0uV8Y/yWRdFOmZM=
X-Gm-Gg: AZFdTZfuXfnVh8e21oNILH6caCWNKr+VTsM5iVYWnyO3T3+uzpWDE/J5f6tpSdDkPuc
 YYwYi2sUAVybTMjoyVmip7pYO6jmWVtQcC8eYL6ijjq5HYtyaoEC0NehpFucVVuizc9NDzC7If+
 1uz5fqWzpnlD/PrVXm5CoTx7x/CQ9WJfOXW7sKwQLwhxAvoY36W/i1WrXV1AhAnAF0kk+JUsZRD
 hz9OkOliDIOgi3wcx2BhRLo05Ptr/0ZakfQhSqB4UZqXK1IsjevXc4fy68xaDsMYC+zl6ARqtZf
 uycV7Pxv+2Gr8i1ib4+pzyjaaQO7mi8afr87mlSDRdN9T2QzO8Sq92xUc4q8NoZ8JBA46sqeLlR
 B+w9b4JrXrcvLkSqPApEioZmQ6mvr5FkhMdXMpGLAIyEd2VaGoOYHiAo7CtjfHDeEMG4EmBlnnp
 /UoARRdvoUtrhXiYYFlwvCWLO1/D55B0/cU9/W8Zxej7tVUmSG6lIdJTHoz5k4oqnFbq1lMy99D
 3ALgrZYIW/RuHvUBpF2K5WgQWIn/Poz4t4aI7CuvlLgVm6VeCguks/9VgtyGEiEr/ZJCCkwclRO
 acltaLcO+HoIm2Tcgnuu8AKZQchNudz9ygWdO9gtLTge2uOBLITzyYDUudeAauJ3pE86WAWLS5S
 W1+0JcXpIYMy/LC77Uvk=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id
 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215; 
 Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 04:32:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


