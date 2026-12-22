Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCC7606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cuwXexmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OH61ysKT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BB8410EFF2;
	Tue, 22 Dec 2026 14:47:48 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDE3D10EFF2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:47:36 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELS54705423
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:47:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=nzXYzfDt0xPQ3RRjd1L63sDD
 ySmbHwZSeaQSDwxKz+E=; b=cuwXexmW9cne924nkA3F9LuiiEzRgZJTGNQxVpSf
 oGSdH2c/a08qBMs+q/Np0JuAFF9LuNXjDNIdkXPCCa7V9XtVF1pYqtC1XTm05+j4
 huntTjHs+LfkFCDKfIRSbiAedVJAoZ7oeP+UC0zNgmyJD6gk9BFKICzqw1R9UhvL
 WgXFTe5rXwf5Gons4Uabe3KHcK/E6T0Lmb3AY7LSP/l6+hQ4dWPR6gBCaWv5uRel
 a1/NcpjeYs0S7nt+JU6zVtMy+2+qFCNZB17+60tPXaVhZGvH7/nJ5cs4fqoE2R1F
 JqXHjR9MOjuUfVwHTElVaTcRRh2jCdPiT7+4b9DXmlbveQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0drp46-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:47:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531f865af0so162412585a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797950855; x=1798555655;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nzXYzfDt0xPQ3RRjd1L63sDDySmbHwZSeaQSDwxKz+E=;
 b=OH61ysKT7oZ4OiCOKJNNluCEUVRfe8t8sfA/KtyeDphoW0zB+OTzoLmHCgSborJXD7
 yTH4YPWnGoHaDFHq1apud959rbjS7QFKI/IR/XAp1ih5EoLkHa0CzKH0ExPbYIe23ass
 5I3goL7/P5VBrxJTy51Kss+/NbVvEUDw/XfKY2AP909hsWwFJ1k84JGlsrYX22RtJqnv
 qvn1BQCDpaDpajPyrvT0A2x3k5l86fJqF/Z2QfjmRthGDk+RR0T2EeEEpwqbSnA/lWyr
 YcJSRODX5RWoG9RIppQ1PGr3dULOJ7edjPo+fUcfAcirQxQ+1Uf1H0MK4+b98ncCDE9f
 bfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797950855; x=1798555655;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nzXYzfDt0xPQ3RRjd1L63sDDySmbHwZSeaQSDwxKz+E=;
 b=FiUkM+67DnsMUt3PBMx0Q8GMZElwrbGshluUYMO0aMo+qIMETPEdQxfAV99HOqNAeu
 il8LmizIZJp/0j25/JiZaqR2toxklFdJec2N8BRBiI5bLSNnXwUh9UQ0xiDNvgCGfIXo
 Jn7gHmLEjVgvuh8ine4KBxHmlOiS2s3u2HRz9JUlgWOZBtaoNu71vzdl4JjqX+gdu+sz
 KlWEolRbmsMqlYLBXjSunnS4wGnaZR1M6JcwmFRiJ58kqubnJYsmDg4SFqBfXnW+0331
 Fh3Q3dzLg5NERJM1LrvPEP1uGj1babyo24QtoTlE3ZD/t7Tdg2anuaik8LgM4Is7VghI
 237Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG1c+QCaE91pMCW2OuqBjlv8ySXKodAJDI4SvRjDu01UGi4ZUGrtiofkOgULnqOvs7zLEEqUMF1+NI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVlhkIa6QMtC94k4aefWCNpm6SoISfjbRqyRLSOzL5HpHQGuk8
 HXef/KQA2QYVKwFAQpfnBIbUZgAue54DsBrEcTO2VZfNA3uYdK86tu08Bo8fHEqzILdp3Rj80rb
 hmqeYLheEta2JhifpACcoLCgdFmV1aU24Tv6M9psM+SqG8jNN1uq7VYD3wa9A9BNAIRI1728=
X-Gm-Gg: AZFdTZc/AlF2t5sfwedsEiaRkpBtRntLHAHfYUKcX73knG1bSoSk5rz6wvIhT4uoOms
 8DghbJSTU2Pr2w0LBM/GEAXwkLqpe1bsIex4m/xvYAThp1Q21pF0rhyHiVRPLb4oB3bJ7Y+EQ9J
 ssNTmohkO8EDuoEQwTRnqYeqbGCCk8tLgwAHWW7biNeJ/KxSYAINBuodSYAK8GOcc87ISjKEJ03
 i3vDOp1whWu1l4iypLhW0GyaLi+s4KeGPgmIDWndSWrB3HYQ2EpuWj2USxG9vgOzT4gEmFTqBOz
 s0gjnMI/VQk/CXC+gx5od6HLFIuoMBPzc6HBrCVli+5+GaXnzhjFmeOELqFoNp6ZIDUjyThEiK+
 hh4mpvaBxHtYjIyDMn6NhOYvWYHUW++5iulDUb6UCwlYCQbmz5VsqZqepwmZOYqjFBmlhth/VGG
 MITVE7UpPhwPoW/0KxzO3g11WhJ8IHIqoxxtLG2a/Z2LpT/8rUIx2cR+UPxIiSf1C0ryWZe9Qj
X-Received: by 2002:a05:620a:f14:b0:954:a8f0:60b7 with SMTP id
 af79cd13be357-9562b93c2damr381757585a.63.1797950855270; 
 Tue, 22 Dec 2026 06:47:35 -0800 (PST)
X-Received: by 2002:a05:620a:f14:b0:954:a8f0:60b7 with SMTP id
 af79cd13be357-9562b93c2damr381746785a.63.1797950854559; 
 Tue, 22 Dec 2026 06:47:34 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4ada2e80sm26248311fa.13.2026.12.22.06.47.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:47:33 -0800 (PST)
Date: Tue, 22 Dec 2026 16:47:31 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: aoIBiMWUbhMk73KfzxbgnCSKALwnalZ0
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a8d88 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=6H0WHjuAAAAA:8 a=vpHIoSyp-nF_qcTwX9oA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=sptkURWiP4Gy88Gu7hUp:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: aoIBiMWUbhMk73KfzxbgnCSKALwnalZ0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfXxL0UmRNhyuES
 shiVP8lhBQWWkgfAFnQ2xU2VYo1bwFKJqxKnZxE8PsEMoHbPeDgnWPNwBJJwhXoIA/zYnva1tub
 mlW0DCmLN00z1R7o5av8uJNo95SbUtg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX2E2T+BrdKc0D
 m/twiwdBqb2exTitrEs48th/kwZQepgnlrTSZE6vj/8s4UNBXbW/eKyt2/b4CEAmysTlACCdXmv
 SP1PVQ7+JyIs5tLWUKdpUZtw6QxjlnCi57wuQb2d3vLOzop9k5nDArpA2v9HiW/Dm5UM3jnV+Hs
 zQSzN7TbtCr1LpU37eCtqlTWiyrZyjFnBODsL2qq0LZvtkV6dqpk5uEp32tPoSf0cWIIDm85rEj
 /EJ4+n9z+YQECmC83ilBXqIDPSbKyA5R8tZcEE/Q7B4xXJNFu3imjHqQQ4KmsXg7zXo1pYuMCXs
 lcVOfF6WQR7og/xHMXKYUr8HqvDPeGqyuosVWF+cU8Box09nSuSyXBXSY82fxYDnKjl7lFzHO0Y
 xWsmKp5MXwCM2LB8//3KYILDnW5hFbZcnr8WVaSq80I9Jp68OeZ6ckLkvJ7f3tn48PBHmaPTBLp
 knEN88K1HdHPbeSNMsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220042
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

On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
> The PX8618 is an IC that sits between the SoC and the panel to provide
> adaptive tone and brightness, color accuracy and HDR upscaling.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
>  1 file changed, 118 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> new file mode 100644
> index 000000000000..34334fcb9896
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> @@ -0,0 +1,118 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Pixelworks PX8618 DSI bridge
> +
> +maintainers:
> +  - Luca Weiss <luca.weiss@fairphone.com>
> +
> +description:
> +  The PX8618 is an IC that sits between the SoC and the panel to provide
> +  adaptive tone and brightness, color accuracy and HDR upscaling.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - pixelworks,px8618
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: Clock connected to XIN pin.
> +
> +  reset-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active low RESET pin.
> +
> +  wakeup-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active high WAKEUP pin.

You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
how to plumb those together?

> +
> +  ready-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active high READY pin.
> +
> +  vdd-supply:
> +    description: Regulator for 1.8V power.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description:
> +          MIPI DSI input port
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description:
> +          MIPI DSI output port
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - reset-gpios
> +  - wakeup-gpios
> +  - ready-gpios
> +  - vdd-supply
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        bridge@26 {
> +            compatible = "pixelworks,px8618";
> +            reg = <0x26>;
> +
> +            clocks = <&pmk8350_clkdiv1 1>;
> +            assigned-clocks = <&pmk8350_clkdiv1 1>;
> +            assigned-clock-rates = <19200000>;
> +
> +            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
> +            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
> +            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
> +
> +            vdd-supply = <&vreg_px8618_1p8>;
> +
> +            ports {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                port@0 {
> +                    reg = <0>;
> +
> +                    endpoint {
> +                        remote-endpoint = <&dsi0_out>;
> +                    };
> +                };
> +
> +                port@1 {
> +                    reg = <1>;
> +
> +                    endpoint {
> +                        remote-endpoint = <&panel_in>;
> +                    };
> +                };
> +            };
> +        };
> +    };
> +
> +...
> 
> -- 
> 2.56.1
> 

-- 
With best wishes
Dmitry
