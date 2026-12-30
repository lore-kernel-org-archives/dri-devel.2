Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8098606A686
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtoRUmUF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IGDuyisS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2611510E75C;
	Wed, 30 Dec 2026 06:45:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A69910E75C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:44 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU6a3vF974940
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=; b=BtoRUmUFlIKQxyUj
 mlIKQy+mIVCMOTZ3QAiIaoUFtuDks1eGLiyEW1exkeEBKksX6pxwmldFy9m6bKUz
 yREmpQUtfEaxCDqx294Araie/BSy31o9MXbODIzkCQ3o7fWw4Zid/OA9u3PzsLns
 DwTEMpIDbUlvQ/q5/pzHeZ2g9GfGrSotsM3rMvkH35+f/Bh+/WiiuX5S9RdZT2a3
 V/UfMUlslDx8e5ZJWDdIQSXWKly7s0+0s/z1bSorwE7fihsuMK7d03JWsC0Wm0ez
 g/K9BFSSREtY5Ti7jhWDReozPWD6M2ZhF+HiHIpaLcD1Td9CI1mLHGTatbrxHry1
 vZ3wgw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrbf6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:43 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f775b08b46so52010665ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798613143; x=1799217943;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
 b=IGDuyisSlWnASzfM2aRX820lHO28widBqrQghRBKRoI/UWU5h5Qqfo4Xp16WZeM5Yl
 PqW2WtPr4sItQxAMNu3GghlTSOywNQeptRSm6dt2cCtX5mUArAX4Z40lBX/Rc/NgLxk6
 61odp5wqoxzs6O80UbtzPz1GhCLFzg5nUHkgfeJlqo0mhlssskqBJaKPOFaTaqXdiuJM
 HRgJCa6yrSFSdukjwzPqQMS2YWm2AGYK9nSdlbESbPJHXQQGvaRiPX2cJoq+/cAISRmm
 SxH0iqIpTrA/hotMft4W1HjuMaweW7xMyqqSXLK5vrC+Ox0LQev1VRIjFnr3MGQMmO/8
 A3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613143; x=1799217943;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
 b=shBDArrh51nhfikx2/3PEs/0HyKQIR5LQ7Ck0fQLv1SObZyVdTzEN8MyKafNE3Gxah
 gW/uFyUAQhtFYyy2XnUX4U1EQFBvU1lQ4/0FXllK/cPOV3uHcSy+qECjGVoOpCnJExBG
 NnGxa2RVgcRhfEJkj3IbaQSvOm/g+nOYD8e0PdRFVT22PWFzvaY8iB1SsJBoD20Td0lE
 YWvcmuxwAtUqv30IQsYLHV82wU93xE5WG08la9rqjtQ/ZF6CklzJM3j7UhxD4frQrUE/
 ORbpKzlKq5Rk+cozbESutgfOCo3Lk/xj7zNTnYLFjTXVedX3ja9fetjSJgBcXQ1LB/0e
 sTnA==
X-Gm-Message-State: AB4q+uGxqaWN2YrAg8UyiZ2xo8br3QHsWWZrNVANTC9Nwd5BI4DPN2jZ
 vH+lEZtRsqgsHROo29YoFE7m1w3k5ivMpCbyoIWvS8+XH0vcBQQ3S0uQcia1qMrXu9gpyqirFVn
 D7vpe45ZBF48keGtuwAMD0OPxRBCL730mRV0msp6L9XNOB7eYnL7s8Bc3LsbZhI9d5udBmDQ=
X-Gm-Gg: AZFdTZd2ySQTDri0N/ql2VlxQ7oUfngNkg9ZiQhPAMDQ0sysDvIzbZ4+TmbyZBEY3r6
 OlxCLbBUn3oiwZcRQg5wOY9CpLNKfFPeZTX1jWtoCiag87UJ40pBZSYg6vW9erk9xDHIZOJ9Ig0
 Jlu2Q137xYVI4qF9bK6AMrGU1tlc40zBdMC4B165RPUS7g0xVAVQGLUHmA+vl3PIQHhykstRedt
 f92Jv+phl90Psf5tw1iXf6VIGd59NOEKI3JAEbvmeRFrel0KR3rwCGy+eV+Gkz4/nERb8fZ9p+p
 DVLupoUeLxQfaUQPi5X8ms3+Cmj3Xma6N5XWZ9UmeQE1wPuhaTIJXZ8pFqI2SNVhwtp+PxUuHEf
 3FMR5Op5TnT8vWN5OWExcDQjHWgbU7ZkdDNj04YwhvjtNIuPcRh+e671u0qTReSQTL56v15rC9t
 d0wTLKXSHHfogC0n24T4Q=
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id
 d9443c01a7336-2f7722cca5bmr219069545ad.32.1798613143137; 
 Tue, 29 Dec 2026 22:45:43 -0800 (PST)
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id
 d9443c01a7336-2f7722cca5bmr219069285ad.32.1798613142630; 
 Tue, 29 Dec 2026 22:45:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:45:42 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:15:30 +0530
Subject: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Jayant Shekhar <jshekhar@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=2780;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=dB9IBb6B35eiudQ1RbNUyGtbIWcN1TpVxFZExaQbgR8=;
 b=N/yh8NyLpNWOfSe3hV+3zfMOvpvvuoYonK8eceKynfn+9IC891tYpULlac1Xo+3qV6wPZYXpg
 SSuWnxDahsAB848fZ4SKlarVZCKe8zAqlOlEosMAyvk4uLy6QW2TBe8
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX6gKCyUt4GQMe
 rwwVNh6/VSHZtcJBYvw9WdFfyNsgWHQbrfsohKgMvaWuE3R+MSnFE97XOr8WHwAzvD1n8DnJCv7
 Z5ALJzHDgQJZfVloT3rGJWjVUB/DwDc=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a897 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=4LWvrIubDFmFlJ2n6vYA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: hqYS3qrjX2yf99cs2RDVbb4xi4JvO3rD
X-Proofpoint-ORIG-GUID: hqYS3qrjX2yf99cs2RDVbb4xi4JvO3rD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfXx+69N5FWAobq
 7QA1Q4m0kuyibjBfIl91LoqrVJikHB2vjyurluBe5LPKuMaqSge4WiIi1qq9q1bbEiGf3Z336op
 l3dF16cajmHexOlSoSeiheb3ptTDlGVEyKAzvWhRayom2cz8ph3YO5DEjK3MyVlrDBJZPknhtAG
 FkT2CfvInA6W5I6GzgX1i1eGqwAwsPg1YdrSKUuTPxw45giC3vOfj05d52FxmYLZWHhtjvqSjY2
 N2WuPiGvWJt5gnad15ifDKPKvvd+upcXKo+vjO+KuL2G7Z174nj+15SwSQwNQWj9JGt8KRcljVx
 e4kw5mAsYLa5bdkTWn4D9uUaWqy+UcnfcWy2RQHlwx3TVc4R9tBF4gbw+PNCbsZDfqW5v7oqFUb
 +nt5bRAotr21X5WakZztU3ycnuFooqQLP9H0vHRxZ78w39T3e6Cwe5fWFvaMlZow23Nj6zzZGkG
 Auc+M7fP7fk82Ei2O4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Novatek NT37802 AMOLED DSI command-mode panel.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
index ff7afe5467b6..571bc5887877 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
@@ -4,26 +4,30 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT37801 AMOLED DSI Panel
+title: Novatek NT37801 and NT37802 AMOLED DSI Panels
 
 maintainers:
   - Krzysztof Kozlowski <krzk@kernel.org>
 
 description:
-  Naming is inconclusive and different sources claim this is either Novatek
-  NT37801 or NT37810 AMOLED DSI Panel.
+  Naming is inconclusive and different sources claim the NT37801 panel is
+  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
+  DSI interface and regulator supplies, and additionally requires EXVDD.
 
 allOf:
   - $ref: panel-common.yaml#
 
 properties:
   compatible:
-    const: novatek,nt37801
+    enum:
+      - novatek,nt37801
+      - novatek,nt37802
 
   reg:
     maxItems: 1
     description: DSI virtual channel
 
+  exvdd-supply: true
   vci-supply: true
   vdd-supply: true
   vddio-supply: true
@@ -40,6 +44,18 @@ required:
 
 additionalProperties: false
 
+if:
+  properties:
+    compatible:
+      contains:
+        const: novatek,nt37802
+then:
+  required:
+    - exvdd-supply
+else:
+  properties:
+    exvdd-supply: false
+
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
@@ -58,6 +74,31 @@ examples:
 
             reset-gpios = <&tlmm 98 GPIO_ACTIVE_LOW>;
 
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi0_out>;
+                };
+            };
+        };
+    };
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "novatek,nt37802";
+            reg = <0>;
+
+            vci-supply = <&vreg_l13b_3p0>;
+            vdd-supply = <&vreg_l11b_1p2>;
+            vddio-supply = <&vreg_l12b_1p8>;
+            exvdd-supply = <&display_panel_vdd>;
+
+            reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
             port {
                 endpoint {
                     remote-endpoint = <&dsi0_out>;

-- 
2.43.0

