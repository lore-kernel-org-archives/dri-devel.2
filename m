Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF4D606A337
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmTMUePF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dSGj6AFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A10D610F84A;
	Tue, 15 Dec 2026 07:13:26 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A090410F84A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:14 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GePF726360
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=; b=DmTMUePFDTZMxs94
 +mzEfoc0dA3Je8iBrpeoLfTxKrmUeOPTDjKoN1qDnkt3CNV4heFGAB+APUXn7mrZ
 JCCy85lxGmUrmK0lU+pkFHqLCKxRmbqEiLwZCVfpUSrLKv8YiqBtrQuyLIr9dBsp
 hcLEthO1ZGVYECwwAKzLoIMyxpMV+UwKMh0QFMzaMR2B6oL83DjZACayWKAGqrxZ
 C9VV13jdtinOtJnAZ+BywI3OXfRgWEbJWzXBiziww3V4phlche22RRaeykP+5+MU
 PHmhoBXhyU4xDVoNegDX3dZKQyL/l1Y2nVLXJQjIyKcxHS0JNgOyAJ8RBA2zovhx
 y/jzLw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs90u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b8b92e8480so585574a91.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318792; x=1797923592;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
 b=dSGj6AFPQNB2VJT0IsRH2MoceIkoKokLcBJv4alKjimbNSniR7evreWuNBVOmszX2V
 /S54+OcB8ZdFbMwFflm3BTPesAxub9tpcUS1lsUDzVT+GgMEFW3TPcLkIEKNZGGQY8yJ
 zM2m4lYXEHfNFF3KfeNP+FAGxz1YVBx3pXvgz7GqvGtzEbMXD/8cQHL60gK0xQI1+jKb
 MZPYOKmXrvNin1IHeH3VdZbL3q74cX7GKf9HR6jplfp8FGQi7szdza9nxS26CqPWAPYM
 /yyAuqLYyiYhi4ZyrXsVLrNbDbnVrqaOGgyVqy4B2vD+bOhpkxhcVyOJFDxyU6DWShI0
 B2lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318792; x=1797923592;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
 b=YW3Rm6Yo3Dhz4tUVKDRSMqKz1CrEJ51MS1qR11VNjK+llC9sqhDsklaNaa4H6xlqoG
 BMH3foTqdjP3I/vt0Q0JMPfyOd2xZRpbpseH70PgT/klhFz4Pi9u5qFJ3xOI/mtbir+7
 rqIZnOCAIghYJZJiWUul4H0tf0Rs7EDMWNmgWWhdy6yIzc4VYl0VYaTsVMWwexHdtPbf
 OTkqL5/fwP1ETaEni2Ng+imssDim9z/PvVnBFv79crCE/VV1TABLzDXnMHx/M+NMhHa1
 mg3jWPYNtIHyTzxN6EQTayKSZv+6qEp5E0n5bsa7y5Tr44AR+Hr24kSDPAoWbPo9/cx7
 9BRA==
X-Gm-Message-State: AB4q+uGQ4fjxPbFNTjUeWCF+GlfdfH4l3uS/EnlO+189gmXoBq/Uu1/P
 YHAvq95VrzdZGnEROoiUKYj2012bj5wOPMKnK2VApQPW5CObIiG03jDF86W5uSOhPgIKBmJnVjy
 rkaBZJtEtZhHa2gPFpqXFCe2FKtIeyFgxFVL+O4Jolha92j4EB+ruyJNeHiAFiY5hnRiRx+Q=
X-Gm-Gg: AZFdTZeg+Q2bPAjhNPf/yIkHTgYoO/6wVkVnzOxNpyEu72G2oxxLIKOsXe02Ya9n56D
 mM6uR2llimBE/p5byPJthgBycVnpOKZq/r7f3EwEofj5M4P6NtIzLhVqlSqSWx3rFFT9Kt1EkQy
 Xczoo+GK2fbBo9F+GqjUmR4o7fPnYrH1Vk6konUYWqUTKU4aW3T01G1sy2uNKXybXMFqRUdfGo+
 SzBnWuwp7whEZYs4bpMQ1n93ZhFRWkpl0O33gw2Wy91xo9NlAu0HXcgDyHAfALxpvCPiQSxudmD
 NPa/gabUHJUVOnS2J60HbNIA8dRnVVqlr8IY/CLHesc1sfVaHBV37Awt7r9kRiUWNclrMaHRKzn
 O9g6csLXWCKMVHLA6t7ewxyj29tEDnKV8504JfZie9wQu1bHUHFDnfdbJFKczdypjo1HLRNibT6
 SZ
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id
 98e67ed59e1d1-3b9312e7a60mr1523514a91.10.1797318792393; 
 Mon, 14 Dec 2026 23:13:12 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id
 98e67ed59e1d1-3b9312e7a60mr1523485a91.10.1797318791843; 
 Mon, 14 Dec 2026 23:13:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:13:11 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:43 +0530
Subject: [PATCH v3 1/4] dt-bindings: display: bridge: Add Parade PS195
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mahua-hdmi-v3-1-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=4356;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eI0KnUMrg/Mk9bROtDsdoAxmbOl8ExLlhlZ9sOHMXmM=;
 b=3NdCOvWHj1Vtp6oS/TKTn3/pbw83FXJ77COHgnYfIq9PaN+9i+48SKvcyc6JYGxNjH4v+d+WL
 dO5YfK0z+ExBLizKV9QCU7khlp1OaukKGEXYIvkpAdad/u+oXZb9aFI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX09bHOW9qqR2k
 c2hT/LRoXtxSeQGcIjhLx+x88s0fqhw3QM9BHYJnnwrKBD+a3AknXlOzP4ohYeq0L8XTHvs0aej
 7evLSSIip99UCfD+JwW0ruX1RDH94AW8Mc3DQ9UNPYqpoUctm39zoULBkEDdPEqnUqXOjYW2W2E
 pwyQZa+jkCRgQupk33gJYxV8IHEWb7RCrBDhqCPnmB63l8lC7PY+wD0GaqJWfWWMDrcabIKqP4V
 9zoC+mQfdJsZpERU2BEiO5mGemmoOaS4tjoO5lGiI2hiXrCada5tXXHgEtn7DS3HC9SZlSeOM3x
 WT8hHSaX83OZqshruFEsIgZzRC5vR8SZ/kF56VaXz4OXONbNcPVuJqfo4qNglJltS099Pu8DubB
 pnQ9pQPfaBLcSoKrrzT3xhu1AzKFZQXkIkFDKREN+MtbcNDi6DeZHlFARLW4Onk6CPWf90z7QpI
 WKYd4C3ibzvZcTiKOsg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20e889 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=cm27Pg_UAAAA:8
 a=9e7qC0O8hlTshWeg44oA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: n7-3rwFsvUetFzumr_IvlbAF-F9fJZOD
X-Proofpoint-GUID: n7-3rwFsvUetFzumr_IvlbAF-F9fJZOD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX0+NxiNT8DGCR
 P9Rh9ImRQ5f73KAPwgsSv5k4iVJFfc4wL8/j1r88LUetMjtRYQZBvFlv10MlHjd2IQYiTbR/wtV
 up5OlrNkAuCtx2nmXTIZzBNA+3pMK7s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add bindings for the Parade PS195 DisplayPort to HDMI bridge, describing
its power supplies, optional reset GPIO and display ports.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 .../bindings/display/bridge/parade,ps195.yaml      | 111 +++++++++++++++++++++
 MAINTAINERS                                        |   6 ++
 2 files changed, 117 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
new file mode 100644
index 000000000000..b7484caf93b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/parade,ps195.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Parade PS195 DisplayPort to HDMI protocol converter
+
+maintainers:
+  - Mahadevan P <mahadevan.p@oss.qualcomm.com>
+
+description:
+  The PS195 converts DisplayPort input to HDMI output. Firmware loaded from
+  an external SPI flash handles link training, EDID access and hotplug
+  detection. An I2C control interface provides access to the device registers.
+  Reset may be controlled by a GPIO or released by a board resistor-capacitor
+  network.
+
+properties:
+  compatible:
+    const: parade,ps195
+
+  reg:
+    description:
+      I2C address, selected by GPIO11. The address is 0x08 when GPIO11 is low
+      and 0x48 when it is high.
+    items:
+      - enum: [0x08, 0x48]
+
+  vdd09-supply:
+    description: 0.95 V core and analog supply.
+
+  vdd12-supply:
+    description: 1.2 V I/O supply.
+
+  vdd33-supply:
+    description: 3.3 V supply.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to the active-low RESETB input.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    unevaluatedProperties: false
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: DisplayPort input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: HDMI output.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - vdd09-supply
+  - vdd12-supply
+  - vdd33-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        hdmi-bridge@8 {
+            compatible = "parade,ps195";
+            reg = <0x08>;
+
+            vdd09-supply = <&vreg_hdmi_0p95>;
+            vdd12-supply = <&vreg_hdmi_1p2>;
+            vdd33-supply = <&vreg_hdmi_3p3>;
+
+            reset-gpios = <&gpio 0 GPIO_ACTIVE_LOW>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    bridge_in: endpoint {
+                        remote-endpoint = <&dp_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    bridge_out: endpoint {
+                        remote-endpoint = <&hdmi_connector_in>;
+                    };
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 20f89db25d5d..150ba2a70fe6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8764,6 +8764,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/olimex,lcd-olinuxino.yaml
 F:	drivers/gpu/drm/panel/panel-olimex-lcd-olinuxino.c
 
+DRM DRIVER FOR PARADE PS195 BRIDGE CHIP
+M:	Mahadevan P <mahadevan.p@oss.qualcomm.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
+
 DRM DRIVER FOR PARADE PS8640 BRIDGE CHIP
 R:	Douglas Anderson <dianders@chromium.org>
 F:	Documentation/devicetree/bindings/display/bridge/ps8640.yaml

-- 
2.34.1

