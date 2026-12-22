Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5CE606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=012oVXJ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D205010E350;
	Tue, 22 Dec 2026 14:59:50 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4033E10E350
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:59:44 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so975183a12.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797951582; x=1798556382; darn=lists.freedesktop.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
 b=012oVXJ3F6CenItzQDOP9gOCZM/J/nQo0LnQvg+0w5TdV5+4JAw6Bt2AOoEfMU6yy/
 Jn5ZN8pEa8vmXwR/Bv/3MlfrMb4GtPs0plpOyG2dWNdwwjIISS/OKyFp84+1GJP8Bc/X
 C6xs/GvDhmrs6L+xEj9U3TQghzTj+WiJAljiK97modRchyU2MLSNDBMGR/i9szHOqR0K
 u3nIIS3tEwqPNWc8/Hc8vD2CLiTA9szKxUQQ7BCz6km7FkMRquQJ/CGVt5GO5xEd58Wx
 OupG/1bCaw8ZGwGLH6cZKkslnWezPQ7h/vLB0lm/q8H/MzEJivHu4y4E0CRUSFET3Iyv
 uiXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951582; x=1798556382;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
 b=kgthuCqRINPNAeqvCB3jK7iNc4IiDDqGOF/X/RKTzu+uVGglostbm89P//izguSJ7N
 er/9Ar4BviveYnjvZ8McnnAmhi4rq+lZ3/3MDdycj8a0svj/0WGlyzR0PncSO4ikQhYi
 EusHR5aCgwHm8GJNsjNwV9JJboXA89ijppSHWR8vX61BATwFgseGBRCv7TEbpvESYcJ0
 UILzfo+O/bfGYXe2RFy5F1pHdkTwjrW2mPbxDbHzfTHP9QPqfDDRHY6H9yrPFsiAFqlC
 D0f5Hh+fhzoRm0JHugcBz7n9UqNKNO+sOm+/ykMbTmc53PhhGARfRfQipiCMiRVM+sih
 /hsw==
X-Forwarded-Encrypted: i=1;
 AL+hErGE/fa70aaWUHIhMrsVPe3W5KRNv2x17rIZ50Xqw01NvR0M65gTgRLvKjlIGIvSsUna6N3VUo2fCSQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGtsKpvMTCNjAZDgmNpa8lWPbtwpLOmLFVIPLr+G2G47yvZXcH
 r6GVgQAeSHxvAw6KoSD5txao2uD92hiTU570H2Kl8s+6uULShAIaoI96V9MybT0EDUU=
X-Gm-Gg: AZFdTZdFD8Ldk0ELsMWuqrqquTGNLJi/bBOIr6yZ26E/EBvLM7XMy5WJverE169pIAk
 zi54wrPoN4s/l3EHE8egfs6KHwvcSyefKRurOdkmEiQbQZ0oJ0IweSixnrdKXREXwOEiJsoC8Qw
 p+J+U3CubTeDR+dQyzMWHBip57MsG42ERADEdlBhrNcRBZW44ReTuDxCzHn+PTbVHvAb0oP06me
 OOoMVCJwNrpu1jvfOta0ZkgG2d0u147ubdQzDrRjEulcWgLu38HH9niCbLVEmenvIVvnCmwTMm1
 VHTooKeQW7+8LeRGTOhUsxPRxdj6761oK2BNLvYFmfK2TEKWuuBMOp3/U8wEGM+PoFhDX7rJdE1
 3vDPH0it5Arm2NW/k/l7CB2k/skgV31GA2USYfvd7Vqg6ehq6satxIixXYIt/SfO+nO35y6On+O
 7Y6UxFi+pgoz5hTjcLjRXuJ1KpzVX2Zwh33lIdk+rTZOuBZrTCLT0Br8B7r2KAb5NcnzEI3JN9Y
 GoiO+t5pC0pWcfruZ+RuIE4qM26i53ttBKPaSphlX85z6LNf/T9ErkGrZ6Ys8LfV9tk2qzaDVEM
 ZoQ+bYEtwi1vqI2k54GpJY8fnrCCkcMjmvnjm9jzQwr5pdVQw+fqVIbwN4ls1UFS2nMSlaqG/nw
 ZaYu6NXLzimxsREafWAk=
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id
 a640c23a62f3a-c59ea82c1dcmr160789166b.33.1797951582441; 
 Tue, 22 Dec 2026 06:59:42 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3168sm254688566b.35.2026.12.22.06.59.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:59:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:59:41 +0100
Message-Id: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Krzysztof Kozlowski"
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document
 Pixelworks PX8618
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
In-Reply-To: <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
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

Hi Dmitry,

On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
>> The PX8618 is an IC that sits between the SoC and the panel to provide
>> adaptive tone and brightness, color accuracy and HDR upscaling.
>>=20
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 ++++++++++++++=
+++++++
>>  1 file changed, 118 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks=
,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,=
px8618.yaml
>> new file mode 100644
>> index 000000000000..34334fcb9896
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618=
.yaml
>> @@ -0,0 +1,118 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yam=
l#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Pixelworks PX8618 DSI bridge
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +
>> +description:
>> +  The PX8618 is an IC that sits between the SoC and the panel to provid=
e
>> +  adaptive tone and brightness, color accuracy and HDR upscaling.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - pixelworks,px8618
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +    description: Clock connected to XIN pin.
>> +
>> +  reset-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active low RESET pin.
>> +
>> +  wakeup-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high WAKEUP pin.
>
> You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> how to plumb those together?

From what I understand, if you pulse this gpio N times, you send a
specific command to it.

These are the commands from downstream:

IRIS_POWER_UP_SYS, (1 pulse)
IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
IRIS_POWER_DOWN_SYS, (you get it...)
IRIS_RESET_SYS,
IRIS_FORCE_ENTER_ANALOG_BYPASS,
IRIS_FORCE_EXIT_ANALOG_BYPASS,
IRIS_POWER_UP_MIPI,
IRIS_POWER_DOWN_MIPI,

I haven't quite wrapped my mind around when I2C control is used, and
when this GPIO pulsing is used, but I'm honestly not too interested in
this, since probably all of the fancy things this chip can do, can
anyways not be mapped to upstream DRM interfaces, I assume. Downstream
is using custom ioctls with custom user space hacked into the Android
HALs.

My motivation for this driver (& series) is purely that this chip
consumes quite some power when it's left on, so we need to power it down
to conserve power when the screen is off.

>
>> +
>> +  ready-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high READY pin.
>> +
>> +  vdd-supply:
>> +    description: Regulator for 1.8V power.
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI input port
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI output port
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - reset-gpios
>> +  - wakeup-gpios
>> +  - ready-gpios
>> +  - vdd-supply
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +
>> +    i2c {
>> +        #address-cells =3D <1>;
>> +        #size-cells =3D <0>;
>> +
>> +        bridge@26 {
>> +            compatible =3D "pixelworks,px8618";
>> +            reg =3D <0x26>;
>> +
>> +            clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clock-rates =3D <19200000>;
>> +
>> +            reset-gpios =3D <&tlmm 40 GPIO_ACTIVE_LOW>;
>> +            wakeup-gpios =3D <&tlmm 43 GPIO_ACTIVE_HIGH>;
>> +            ready-gpios =3D <&tlmm 47 GPIO_ACTIVE_HIGH>;
>> +
>> +            vdd-supply =3D <&vreg_px8618_1p8>;
>> +
>> +            ports {
>> +                #address-cells =3D <1>;
>> +                #size-cells =3D <0>;
>> +
>> +                port@0 {
>> +                    reg =3D <0>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&dsi0_out>;
>> +                    };
>> +                };
>> +
>> +                port@1 {
>> +                    reg =3D <1>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&panel_in>;
>> +                    };
>> +                };
>> +            };
>> +        };
>> +    };
>> +
>> +...
>>=20
>> --=20
>> 2.56.1
>>=20


