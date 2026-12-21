Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D33606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdKwiw6R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5oo6YCM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD07A10F67B;
	Mon, 21 Dec 2026 14:04:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 970E310F680
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:02 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV6r32925644
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=; b=QdKwiw6RXr4A42Js
 xdaFzU94jj7qWzzvv1qr3Qhdmlr8eoJSO0BcDb/oKeSi5XFO4kQSE9IhMlzTttzZ
 vSqJrigiaUeC69s1xPsGbDNLUYQ2Y5Wx3VLPa9vGVq+xLds13Novz53/x2kDcNTm
 PHKYQN/jTpCWjvENNuz0g0l1MstcngTM2Aj9rQnCJu4+ZiqqHw8ZSCB9n4Bkf+KO
 MVamN0TXqYMCRNDA+rDCEpWSTeyZrm3e08oNDE8nphJB8ef7koPkHXTuLSbv2J/T
 37YHsMyNM6LHvabD+YEI0X6xpPTCne/hCV1i9WrHkp7cR7sl16b8x+EIi5beElMl
 d0wQ3Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsegg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:02 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9806e283b0eso2797462241.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861841; x=1798466641;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
 b=B5oo6YCMbQzV83JhNfbOWuRXB+J8ZRFkDlXAvsjtptQU7hXkrvdWY7h80uyqNARoJp
 QyKpeuQ0sPvmRV38Nhte+3dtzyB24SNvAvVc0I2PLqivjpRH04LlMtAn0OEdFK0+FU3f
 zm/NUv/qhtAoWUohhekF+6PexrXUldhmMmPLYX5zLGzuncM/O70eHwN54v6ChYeE5lIg
 iQhN0cIWr0f2QeYWmh4XLcXN7m8tx5OKH3c1bn7QNHft4eXFUrUsdjjJk/QZOtZBmU3p
 TXtnu14/O2ZkUcjwwWHvxW3f5q2aDKkfE3zdma/uyQhvB7fVPq69LBYv1ea+rQKdQY2u
 EaMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861841; x=1798466641;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
 b=qTzLpZ682NYBy2CtJ5SPiWlXuy4I2+obo9mhWz2MpuT+yIayUH5+pSfDw3kOGtg0Ar
 D6DgCmrPhZc+scgohP43as/LskjhkhPXchaR+TC879mA0Y2gEyI9avlWj13e/EJQUELk
 hDftTr0u/SfEjazc6NoOSIdarkHqZleSWGNCJgJRCW+gCoxqdAQ5eQUlnBrH4dJPZYMg
 RgQnoH24p+GXb72nQz3+WfMD0B5sqL/uZ7LD61brRX/7YuImr4pGQYQvMa0GtPCKL++O
 731Xqn+opsx/qg2Z+FlLW9IfhUQYpyNWaE5tAZEwIZqvCTOJZmKQByrwoMwWBm7iwv48
 PMSw==
X-Forwarded-Encrypted: i=1;
 AL+hErEMKE+a89rd/DVz6jnwk4z7LlZBblkmWXIt013/0rj3B7bwjkunll1pMVP735GhPTOVZKOtO9LcYKs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEptd8UVJfkBgcgnnMeAsLFrY7gDUt1HeRzVDQXODrDUr0Ejjq6
 Sf2J9G0GEuQhlDIt8VWZC1sE8WonDRx7HKNgQeDbqNOcpZPEY+DhRvOpIxMLP4QHLAw/rAlFCbo
 78ioWiwFnxLgrurGdyB6rgwYyaQecfUXes4tMD0ZlBYQUS9E7G8qibOsrQA1IbFJZ7NZLZhs=
X-Gm-Gg: AZFdTZfWhdaBcwKhSq070CSq8fJ77F/i2S43TliqgUeZLikC6hIxHPYxFh553m9PZyA
 uAX5VqV5L9qCPqlZd5ndGO2DIxXr6mMzmUXTHb9JRGip+vv6DJMkKAp+zpucd3/gJ+Q6o7I1Zx7
 0O7ekEr7z/SQFl+/6w9HqZyWKzmG3iODmm71tyeAPlqViuGrwS4XE6xUOhKYFGFRzDi9RA1U0kB
 4B4Jyn01kPbfQcLYYoJ022RE9elXpWcEnosioQc7SChbEBPrCd6PZo6Nhptu/Ba4uBji/6QOYiD
 nEulAn/zlmoBgzxqwQD0GrAdGY4Slza6CV536fWE0tPGTtW/EBn6JxC7sMO6OqwbbCXHrt+EjbE
 a5bSRIbxDl4eAfHRBapLMW8afJs9N774qED3e03DWS7TTHMAZeicsX2jdJs8IJE3rHb5mFzKJJG
 j5ljwt/A==
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id
 ada2fe7eead31-7dd9092f463mr2255722137.24.1797861840916; 
 Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id
 ada2fe7eead31-7dd9092f463mr2255671137.24.1797861840411; 
 Mon, 21 Dec 2026 06:04:00 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce43f618c5sm1966413a12.9.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:27 +0100
Subject: [PATCH v3 2/9] dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza
 HDMI PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2261;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHoFLrBPQ9YBrWu7Nl9tKBaI+Y10eohmJmpWhatEKk=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG+Md1BOElxWkJ7pw0Y0PRd5MF1FIoL7lbL3
 pG7FM3rw76JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvgAKCRDBN2bmhouD
 10s9D/0Y/XlH0z9xz+fMFDg6VTeuQ3gSfm7Zel5/WJAqGCZEd6tBBU28EaHbO+NYV8gKsUimbRl
 cCPBY7jgt+mZ9AyrVH21C4PHqIctXNBR+ZFtx5+7Z4Pk3+04/d42XrmOCoK9QYFIwINUJWiddmq
 wydHWun0d/QAGP0cq4LLl44Kv/1/ehCGu//73kn/waa5Oessx+dEsB27BfrBYGWMdoBguGZtfOg
 AZYsUXH+rO3X0p9uSnr9onfprfqIi1wSzyuGi288HrR6rC0Ga6HmrrrPLyti/WaX8uIaokNZlCK
 +7LJ68PBT794jRenVTjgInESBGV/mhZxTV3U9jpOT/1lA5sjnE3vRY2sy3+UyrmCsPehX25kfhp
 IMZUnBi8splRMmMs9zg2H9Xw8LyywNu6zRcdZdG1QYRyJ9WZZ4OA+7lMXICFXykZS3s15WW8x/2
 XrupyNCL2I/nbjs0ON2n5UFT4IYl2BNuE16gdNQf7xSgLMOx3z5FlA6YQwwsmdb2N6ERNx7YyWQ
 JhdhMo2INgcq6Sn6tBxdG8aA992qKqX9rdqzZ2jU+TKzHQSvOtmW+6o/j/kFhHTVLFW4vqcYHPx
 A2xv9CHJW2xmAO4p/NjozplhSzmP3Caztdujjy/feGNYenkkwYflWEG4+7HacwHyuD+9xarEElL
 /HqnvqblB12Yrag==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 5jTx0CwcKK_u_ShSnw4gjV4W09J7El_y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0xK4sLaN3bmA
 uW9/gi5+JJjiUSz8K2jly2mFJN/Pog6LeeFrQj6zyknfKO44eDdOctkA61427Z0W7IfYYKvMqTO
 GNH5dL4h6gSh2FKUZV0fDpsO/HN7PDM=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2931d2 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=m4uPUOG36isBoBWOdqQA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 5jTx0CwcKK_u_ShSnw4gjV4W09J7El_y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxht6XXeo8izf
 26aXu7TCY+N6+Z6vHhZqwNqWOGaPq3Q7TjDq78LmHM2ibehUkVhGygV+IsgkaHwyyoq/JV8A6LL
 4y/bgOqEilLYH80V59F4SpBdXPmfBy2w1Z5lyVrnZBN9GIxzjo8JxcrsiX3PH4NTN9Pn/j3fYH/
 q+nid2ULdgAx1qXfWwlCuJDcge4OzBUL31+kpquYVPrswu5gZRT5Wi0Ek+dUiPYnkvfnviUpxw8
 mqnMl4l9uzlXhhI2zy5EKul1+ggAEnk6yvfJ5XCF/FXblA/YH0nl5H1piHz+4ixuD5fyyqw8OZz
 rfduqKUJbK3KMozdVOXeiQnchvceJXXMZz0qxYSDqwlkLzQB6dGgDqwSMo60L4QS6M64zUlShuk
 /N7ZSx2TGUQhgr+DWc1VeZLQUOyT7wTofbI2jshn3wRMGnsuX0WFMEaZGnjRiqaBzm1OwxKPP1S
 j/dF7AH9VZZWsChMgwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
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

Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
variants with HDMI support, thus no compatibility is expressed.  There
is no documentation, except register list and register programming
sequence, and downstream sources do not point to any supplies.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..4153c5b13092
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+
+$id: http://devicetree.org/schemas/phy/qcom,eliza-hdmi-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza SoC HDMI phy (Synopsys)
+
+maintainers:
+  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
+
+properties:
+  compatible:
+    enum:
+      - qcom,eliza-hdmi-phy
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  '#clock-cells':
+    const: 0
+
+  '#phy-cells':
+    const: 0
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+  - '#phy-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-dispcc.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    phy@aea1000 {
+        compatible = "qcom,eliza-hdmi-phy";
+        reg = <0x0aea1000 0x1000>;
+
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #clock-cells = <0>;
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0

