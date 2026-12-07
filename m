Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658F6606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GPEDTlP5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82ADD10EE6B;
	Mon,  7 Dec 2026 05:01:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 717B310EFCB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:51 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B74730E2481601
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=; b=AF3rC3HkUt5oNnkK
 WsQvOR0nTZKnaAB3ahVey/vnrBdoK1co9IMBD0Hp0k3fbJ0eRKc6fHuvUF9b0Pzx
 0Dh+yTVwCutZGnLotCn0RD5z0d47uvkioMog5e63a6cN7au0bdObwIrB6moyvHEW
 MMPQ6fSKBBlAwrDu0oeMhUIWe71WOp73F/YcTGuqAZrkzKE+VsoGphqGS2viMwVq
 bknpuwyPX/LipSY6tahOoV8zWTdw/r2THUBLnV0TSIz1H9p3RhBwrIJcyjbu9Pw4
 V/DzYZ4i9u2a++XgaairPUVQOBdopuuVE+gQdCFRzvxHccxBepXRGdhUszpqaF2E
 GCI/+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk55jgw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0651873abso27044255ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619650; x=1797224450;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
 b=GPEDTlP5zinojmm77VJzwHtdJIQ55323KGJx1QodK+20/r7d1obv9d1kPeJZ/HhXmI
 B/LyLn9GjlrPZLY9QYcezs767Jl9NO9chSdqxtQ9QVp9Dvps4CqEKdVbOE2FXRctQSkm
 X59xDB2Otupc45RQ/YHvJbR/gX4CBFjUdQHkOnHXV0gxye0L8sBI/YKSM3JORfJmUNOk
 Zzmn0it8lHw0Tv8vawPiyplyNK+U/iwvKTu4VMgvcIixLG6rwoAGMIyYQmXUq9XNiJxw
 d9ASMxqEUhINnI2jXBkJW6cUvPk+5AQu1P4VMnzN56sc5M/krNe8W6PCbTGoSnIKMrdl
 enWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619650; x=1797224450;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
 b=fYwOXMMSrtqnzD+Lg2jpx2zkR9qqCoq7P/nYUjtUjNwW7lCbkizn8l4lpP2w3WIfJ2
 vNfCNioyJSx55fdXOlM//8FKRf3r/VeZsggMj74/5Pt4RxfK/Se0FiVRsUnR1PYXFJZB
 EE7xUU3kockazsk5E/JLMejVyxDUDsBkASFYSgJMizoQWp6ZSUtKvaJvjGCOOiVZV/Pk
 RKxh44yeL7u+lMXGNyzaVzaB8f6YKmIDFzj30MTRrpPcGepTCSXvYbX1VSERM5FqPqiw
 5ZI+p5VPVpSdaw7RPhNg9tiQ1lQl9bwvxVeFqR8ue07jjhZlsezrnd3b8SeoMwLJdzsL
 YW2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGR8P1CLi8BDKa6ZGvDXfe9/othT0suAhla6AGpogHu5xJ9pouf7py0z+6zuZUibDIRdwGfzl0j0FE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFiRdbkjOQYe/XDF6z+VPdN9Xxp5gjaCBRpFIEGY46+M8d7mf7A
 MqPgZq+j4YaOt/ajsyD18VOowj5/1B90I+kpGLm1EaJYI6lslzLlRoh6eZaM2pw6BH17+ZYOTOJ
 pDUtGrEbWxlkFGcldWpWeTbdSemcn8YNrhhUdKKVXpL3qZY1V3VTxL79oHwVvDDQH9frLaWo=
X-Gm-Gg: AZFdTZf8NjYhiFnxh2bJ6fMHBIP1SW5UwSspggdP1SZn2Srl5LDaNplvRknU1StQ2hj
 tjBlsutIX+va73TvakBKj8MrShY3g17Le+gmq8i2pqhj4mgPF0JvpXDI+l3bmGAYn5XNNe/9m8U
 CV2q32xDvXhyRLFNl26teTY/Um18QTqafE/I8qIGYgbS2XZursefEvF4vUvUBY9xMX6yroD/GMc
 EOWPuHS2+hdltqrlNSNonTCQytCGMU9y4FJP2pPT4JXLVbRrD+S/0HmJCNpz4Sn6iCz/T+ryp8o
 GQKLsERv9oRZQoVaLZQEwvMifcBVRpm43z13AXZsAHKEvu76luLRboUZpPn2El/0fNzxNqG+V7o
 /1m1bEPeT1v4JclngI/gTf1lh5IlYNCDKHcCQPjF12a6JNrBYm8KpkOppD2Q5PSjxUMZqx5+dkX
 kwOF0eBD+9LOetJ+52JBVHwnsz0bHo
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id
 d9443c01a7336-2f1ba133c08mr85423795ad.39.1796619650033; 
 Sun, 06 Dec 2026 21:00:50 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id
 d9443c01a7336-2f1ba133c08mr85423505ad.39.1796619649576; 
 Sun, 06 Dec 2026 21:00:49 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7967c6bsm42338595ad.70.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:19 +0100
Subject: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza
 HDMI PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=y79C4ypTBWYTAsotqihzWCPNqp3qFGuIsghQpGzfbiY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1qDXs747TW/OWY99dMQAMuSg9hbYMEa0fIa
 u25PyHjdiSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9agAKCRDBN2bmhouD
 12vMD/9Tbcp5JSGoZlUvyANR8vmjqXVY8T8toob2A/boHL6+GYBj5XCtZ0BX8izNS2CG9QCczBJ
 lfI41trqNo8Yg/RUhBp3UpXAnuo0iDt2CZvg7W26LWWDYEdzuGUqBYmnEcDXYKYjCEnvlrFQnmW
 UK3fZ5eIXXirZcPJeJUmB41EeT2g3VsCgQ6S3h/gPRAAXHhewDJ2BqTbPiGJgSyJ3sWS8PwuhKQ
 1Txx24yRf5dKxjG/wl6mhPzmDJfWVu76Gw/+A5E2/5IY2gdmajsrUWRnTZYcTonrUUzC8MEPH6V
 AWCXfr79mVBCTbs6uKcb4vGJKagYUccZ4GsOO2sDoN+y9lGw0jrpV2hiytmBsNL1SLTY5ZU1BQ9
 PH1ER3QAwfBP8n1qsEaRjVvJG8/DWvxcnb6aW1XN3C5MOeLp+SYy7sntOkp/vfLYi+ytYlOyh4M
 KjzPJwHTWQwgeHNN/iA5iYx6Nl547+WD5sNYztvZmUMEpZVujNE1NyY9CLDN8TQ/a9YHmSHID5D
 Yrhu4i+WYhKUSGvxOcVHvhFerqwnJB2ebSombCQivxjqixtCe+UdETTEnNz0Pm2zZRKT7poHaTG
 F0ZTa8uv8o4rIYTxPd37jieDIwJeHMeFfoY7ZYmxN36JiirAe68A7ybCWESMHJILfIponSwq9iI
 qdie7abQi50Ymmw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXzLgUNMYxPcB9
 VVHtB+2HtY0fPl8lIMO6qgR251fmgANdpBKQ49ac2pFxsjtO4lmXVaNegPoB266lmBCRUn+0wmQ
 B9/X38Qol+kusfGIL5xFcxKLgMM2Gb0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b163d82 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=m4uPUOG36isBoBWOdqQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: aYj4ujH0ofjvQy-QNL0Sugkq5nzk_Ak0
X-Proofpoint-ORIG-GUID: aYj4ujH0ofjvQy-QNL0Sugkq5nzk_Ak0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX8slxRNFWo+yQ
 TQI91pq9HrACVIb1N+5XE7bo/c6JzVgOYNGKPEDkXA5FHAJHhT4vYQzmEwUy/pcSjCTw8b8Pbw/
 cVu3UjG765cq8SxtKCoaGVfJMghoxF6bjc/zG0Wtfrt2VWDaTqEvrA6f7u1QijhWy8piNlmfRKS
 AurcwbZJSYk3Lisjspv4GN6uIFuW8PPA6VZIMDOs19S3/C7P5LgchW9Ls7LdH/A+1b6Imq/Kznc
 8lqnXhiuy+v+RUpfujFPyZFgtegomYBqBgJfB/199+0HjXn9OgO68bq9raSxn3eYdFdz9XTgPlb
 2Emg661n2JMWjSXoYBEP8hEdRg/Ft2j5+AVIy3M/TucrKuKz67zP2QEx3FCZeyzQXLUDyYroUpd
 Fzsh5YgeII0fcR3tbH8wkqinMtGwRlcB0lDaFfwYNYeAKJO/wFh0mp45oEcvpgqo9wwgzrg5c89
 u7QrOHbycBXatX6oyug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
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
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..1d6dc5b2609d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,71 @@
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
+  - Rob Clark <robdclark@gmail.com>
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
+  '#clock-cells':
+    const: 0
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
+  power-domains:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 0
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
+        #clock-cells = <0>;
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0

