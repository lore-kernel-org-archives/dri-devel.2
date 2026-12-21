Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99886606A696
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ZFPoS1YF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E650110F5F5;
	Mon, 21 Dec 2026 13:04:22 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C06EB10F5F5
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:03:55 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c56c646b924so363912766b.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797858234; x=1798463034; darn=lists.freedesktop.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
 b=ZFPoS1YFOZX0df9B1eMXIoS9XPB9wLC/EA4r/9gSmaxVSVTPwgXDW9kDL+dL5TV6MV
 zxeMxcW3LnpBPKeZISVX9Ay1a34T8ABgXKUxNmXFV458TJV7IIS90PWjn9kfVqnoCq1s
 oc5xLS6/kf4dh96l9RlS4Aa9HUw9Hewr9ahbIASSs22tDSabTK9ycQdXhurtQi1NaMbj
 3In5j/WdDad3/hIUOZs741t1F1/7GyOvL9w4ny31aOqsDn9rzuBqyavfn/Yv3ZkVJ7BY
 f4fTcCxdNIVl3bhKGwVJuXl1I3LuR9UXQHkNaeGwy09FisMWyjG0SPg8lwv8Psgz5jRl
 71wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797858234; x=1798463034;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
 b=cuRS7eRTgQ1IBqjUVpj0nj+vC0Trfw1xmAFrm7NrlvNSQHiR3LLzXRRHC1fG94Yck1
 P5wrza+7KOzvpSwe4ld8CslYmMpnJOLrSqK7bSzzfxnIrseJZCcJJLAeZQXeLo2Fj1WB
 bMFR2c1O14QAtEnXP1XgSnICLfKNHlt7aN4ABFlFH/x5wBq61uC1C1cTueEPzInm8OKR
 cLnekVp5UiGojIHFCQPaBNUSgQd1wVOhVMGeqIuQw25w1aCBwWaTQgV5AdpvitHwKXrH
 tbVQXL9uX4/oujepCSkOU0lzm2/GTrgkktpxftN1ObfWYQTXITDfgAAQpQPfAEuI6Pzt
 niwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFGEIFZCTa1dEFx2tU4sCLs0HlP0rcxW7Yz8JuRqrLW8RXxkhW1tZVCkdDcrI1irT+lq5LuIUJ4qfw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHs9xHFFKpiHZYVb8jYc5F9lX41iTJUfwEtcTkRzQ81T1U/n+LZ
 btZjJUfONEe3vcoKiKjJ2gF8diKqe4K4JEUsRyKermw9badZQ5pN2631XECn7Cpj2ZQ=
X-Gm-Gg: AZFdTZefcMaWjAiXpL8ROoNFkmxqRRjE/9DO8lk/51rWKvxPP6LG2OQrown6oOJVP3H
 WmoLmIPUr4QGjuPGBOGVi4553z9QyIXk5OUQ66E+wT6w3fzNwyMiEpY33lj4jZaE4/PRLMuIdjH
 Y3azT9Pj3Zcq4UMTTx0xR+WgFELrunen4D3EmV8UG5Bs12XiQMh8xErHmTNMmjSFW6GWb8nJ93m
 b0lklmGl0cphvtsQa6zlwHFOuAUpuj02MbKXaSYveRwUHow/cmyb43kET2J3RqdKKBURgkvQ/gD
 OoSa6+jT4gYrOrPQ7QbgccVph4YkNXnfGmGERJTbivU8eYKjsXLuE6Wuq4J5T6W9+4alBXHPgTS
 4CTBlO4Sc/Wr4Gu26jlwu5DO/nwxfrtdb9c/WNQD2CD5OVLxpfrAHQzGSvvw0+q5YNix1BZK4IQ
 fhJKiaT5N/2aUaKgsrQS7B6V59xchBAmNll7XaoDeyNSFHioRJ6a8pPSFzC3EYs1ZpBlG8x4sT8
 T/tbelq+ghhNN5dUokFrJJ181/jqbPnrMYV25vjIdU+asXT6rMVIEOP99cZIaXZbX7m32DZ0ssl
 Uhpv2CwMxs24zH0la8Jv5duSWLcD2s72cAcjJZdg8xhWrHVGIJzOIA3hc8uMlls5yV00UPE53jG
 JAzHtVXGz3d1MjEDjZm7f
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032; 
 Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:03:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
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

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


