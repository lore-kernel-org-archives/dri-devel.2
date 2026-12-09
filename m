Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E588606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=izTkaafA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B8BB10FFE2;
	Wed,  9 Dec 2026 08:27:05 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068FA10FFE2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c5588e01920so192823066b.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 00:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1796804817; x=1797409617; darn=lists.freedesktop.org;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
 b=izTkaafA75mDyst+ve512MwYcfZ3hJofqEN3Dy0cfAUcg5nRBkB4YIQz+Dl5WqsKzk
 GJim9aPdgRdlop+4zNGFkdHenbaCRb0cv25jhtpmi/UVaGyDgrcQnaZPNDtUgBIaOowS
 JNcNUgHFNCez6Va45thiQh974SNNip6puSe8aXuK+J7AQlJRMMhvyLcJ1ySY6XoYyvna
 e1lVAi07b/xx9oy5xNvkxg9bMhOiLT6I5KZxfIE+gzqzDwuBFpfHQwbJLqMkgXXBB3NK
 Bj6zEHYBjeTgS8WbmtNLW+1OaDtPsqAObq3OO1S+ErmAUNBOCEtnGrLY48kaGln3Y7e1
 eXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804817; x=1797409617;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7x0l2YudK5pRyKvXHLX/IZs2O55ff/PcWaDt+d/z8Dc=;
 b=yC3T52Px+9WuootvUOsuOyYJ5BM3pGO8TtyT5tnokoMuTilbWMI5dBrSuLHFCa1QXf
 jBo7JWq6lGDco6XxdWWPmJmfXdwT4k/Hh0IIgAwK+JodoSq0OCCv2Mp351WBgFBSP/2Q
 P5GQ1f7u/qZNYFguo3sykj6WhMWNa679GFtozvJMStxG9RpetnrjoSdLz0pVg384fgr/
 TRkGJjHCE74crmYv38uarhagFVNSi/jsmKtbORksv1S9ScbcnPZKlji7VKUnAiz4p2lQ
 gaOXu01VM9Rje0HM0jjSRfdughCTCyLpNmhhZH91qPWaLsFZ45PAU7dRL21RB4Ljrfhr
 pCzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSSY7ddSQry60dr1IL5J6Thd1M3crir0TE/zXqrWLcYRFC2WyBhRdRR2EyZ0Gj0bkUkBg2i51uuh8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYhso0dAHdM5w8kHyzQDTs3Rfc2xjVaCK1j+vGvir0f6rZZ1RT
 Cvotvjl8qxpCH5OctBpacjbnu6f4GSZabeCkpbd4V48nRFxbXgFoUTb8Dh43u0diePA=
X-Gm-Gg: AZFdTZfH8ojl9uJ01NSOt4qJLRs4+8CXFmK/zKkxcLZhdUPm3hKk8vN9Xvl+2Suvrnw
 mV8ru3pIm3M1fwhCUFoFF1WUQc4URUxr9oGAHKYl+pBQfsvA5Uf0Oqmt/yl5for8MBSjKaY7tSK
 S+k3tvq4tdANXalIhioOYSUsddlwbQCrOG3uCMKVGT8/vR8wHkQzYDk+LSuFT4DAA0DW5eKqGyO
 F1hzpxF6nMFKdSz2Gg6sPyfLdEGdKKI8E0dTTLrk31MsFFAvRo+uvMt2y/nkFH3KE1QGqlRkFrP
 VrvXHedG+OSmrTUdtvLT14sjFGJ3P5HrY0TaXoiRLMYPwh33fzmNn3AhwQjwVKW2BStgN7zgeI7
 6fnVXgt/YwTtiwmIV2G4HvCueAvnt2bbVFe4BxhcHfsdtHYlVyUkdU/fBS4nmVhh1C56iN7ijG1
 ylitgJiDSbXXFx3/wErIcRCWFbzJU5WU64x7Mv9gL0CiTRkyjMnRzGC8P7Eyynx6TH7cikLB3ZQ
 C01c8d4USlBN1l25i6lAekGir8zAd/dLSIJRmvc98oHDKpMAKvqQQhiuN25k8MVosd18gOD+yu3
 GWKpkjNwHoAolsPZrz91QpH3ZM+auX7yogstQMFhd+t4umt6pF2SrCiflDhaNzZxLqg/BqBAMw=
 =
X-Received: by 2002:a17:906:d54f:b0:c55:88ad:b4 with SMTP id
 a640c23a62f3a-c5595995b34mr163739866b.1.1796804817422; 
 Wed, 09 Dec 2026 00:26:57 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf7c19sm59087566b.34.2026.12.09.00.26.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 00:26:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 09:26:56 +0100
Message-Id: <DNG25D9Z31SU.NWOOC9E85025@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bjorn Andersson" <andersson@kernel.org>, "erebion" <erebion@erebion.eu>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <phone-devel@vger.kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>
Subject: Re: [PATCH v5 01/12] arm64: dts: qcom: sm6350-lena: Add flash LED
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261116-pdx213-upstream-3-v5-0-7318a19806eb@erebion.eu>
 <20261116-pdx213-upstream-3-v5-1-7318a19806eb@erebion.eu>
 <axM0l9pKpBmsjAGD@zenbook>
In-Reply-To: <axM0l9pKpBmsjAGD@zenbook>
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

Hi Bjorn,

On Fri Dec 4, 2026 at 10:46 PM CET, Bjorn Andersson wrote:
> On Mon, Nov 16, 2026 at 11:50:31PM +0100, erebion wrote:
>> Add a node for the camera flash LED found on the Xperia 10 III
>>=20
>> Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
>> Signed-off-by: erebion <erebion@erebion.eu>
>
> Please use your real/full name.


As per latest versions of the docs
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#sign=
-your-work-the-developer-s-certificate-of-origin
it says "using a known identity".

I have met erebion multiple times at different events, so I can vouch
for them, in case that's what's needed here. And they have their website
and everything under this identity.

Regards
Luca

>
> Regards,
> Bjorn
>
>> ---
>>  .../boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts      | 15 ++++++++=
+++++++
>>  1 file changed, 15 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts=
 b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> index 6e2bbf4f060ac..4d78c500d00d3 100644
>> --- a/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm6350-sony-xperia-lena-pdx213.dts
>> @@ -4,9 +4,11 @@
>>   */
>>  /dts-v1/;
>> =20
>> +#include <dt-bindings/leds/common.h>
>>  #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "sm6350.dtsi"
>> +#include "pm6150l.dtsi"
>>  #include "pm6350.dtsi"
>> =20
>>  / {
>> @@ -302,6 +304,19 @@ touchscreen@48 {
>>  	};
>>  };
>> =20
>> +&pm6150l_flash {
>> +	status =3D "okay";
>> +
>> +	led-0 {
>> +		function =3D LED_FUNCTION_FLASH;
>> +		color =3D <LED_COLOR_ID_WHITE>;
>> +		led-sources =3D <1>;
>> +		led-max-microamp =3D <150000>;
>> +		flash-max-microamp =3D <1000000>;
>> +		flash-max-timeout-us =3D <1280000>;
>> +	};
>> +};
>> +
>>  &pm6350_gpios {
>>  	vol_down_n: vol-down-n-state {
>>  		pins =3D "gpio2";
>>=20
>> --=20
>> 2.53.0
>>=20


