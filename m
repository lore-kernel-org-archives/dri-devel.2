Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0B7606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPQDhrdO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C68A10EAC4;
	Mon,  7 Dec 2026 05:00:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DA5310E607
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:38 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B746Oco2185557
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=; b=mxc7VyFvzWAmnB/t
 NSkE2DbiIWswROSvwHFzAYmNk6Ozr5bFcWAyfK3FluoXLeVzoxu748AKtxGv/81H
 JAz1PUi3B2OBCrHM6ObScDWo5f3/EXzfwy33udHkJZWhhFYkovLFn5pLlqzUzEij
 W/sa3FiUqqvLrthQUIQ2BpXshHuDGoJ1JUJkNNiKcAcPTJuK+Kj7izob5Gi8LOFB
 tkXkvdRj3nRd2Dcro70PqIdq9DMQYnDQVKHI/9GIvr8kOG70xy6j1ZoA3OQkf2Tm
 9pxgteXPrkkK2KM+AF4jxNVhrqdmEOkwv59JBHU1f6CNJ/sj2ganYmLv89BrI5dS
 ZpO8yw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtnmb7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b41f4ca1bfso2824999a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
 b=bPQDhrdOHF9pp26K/wPe9DreHrWGn3reKe8Vd5NExDPpgkYGtXw05lHFnqZ2RIcfTt
 NJFvaMm8G6gx4isUQYihR2LjMczRKcCTmFV5+xiDZYS/n2UQt02RR8uHwCHmNtS6R6Vg
 wTp3F2D0z7ekmj/1eNgl9MAUXLRP86T88wlLOlJlqvfr01gy10f8kwXAHP8OUgDao20S
 ecRqFSzSpONId2JhSb2iA9er1DieXPB6GxXt1wbhm8F9QdUQ34IrL7oMSaQHDbWj5nuA
 lbBv8LSVX85i5tNkIjxeQNx7GnbaYYqL4mFxCLk1aAut0GAxymAMSixgMnvMrDCc45e5
 fBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619636; x=1797224436;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
 b=SUQP51j59834vDiQAo3dAH/f5ef//cgNyGMEXL8h8sJH86L5cHE+l+yRKq7wad+IVz
 t8Qb5hCE30ppQsIeIPYSi757UPJuL8kMiRvOW762cq4EWqPbOWN0zm//HjbVimAzWa86
 2va468KQsjomFeeCJKMSClRaf0tqnCJ3z8bvD0/MLlHJXLST8OureA7vBDUWRqg6IquA
 RoeTvAvY2510Cgj+FhsOr3A3+KhtsDExFj1puI39OyRcvvL4mh1xAHZc251dZerdqF0I
 kLLskTgfp3+SAWAG1ZZoG6u1icWqbXzi+UZefuwSMuaHBN4xR1BnQZWHZHfFzyQU+VK0
 5Wcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGhsQ7Ku5guCPcCs4DEFpZwxO2id/r4I8jb7Hs/7ysgUhf7T0tAIpvXRQUg0rHAhmg8NP9H1T1MLJk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEDKPQ2i2Y9/ZpPKvJ68Y7ZnOGCzN4uu4n7XOMdI3dnZQBiVPD
 HjeSxxQnDbTlnsqsqrEc7wM3RwWULah91bQH6yO37AAtDz75hBhoZk29ER5VrClgP0fMV6nXWYq
 ouYzFu21UCktQKAsarpIbgX4MRK1p799/QRi1RbHlAHDchUh/PufiBhvMYdCOOagPmRR5M3I=
X-Gm-Gg: AZFdTZcmAs8YU6XalZ7JVp1nk6ELQg8IIepqZxFJcnDl2hbbSttQoNq4ipn6T33CcM0
 4fZJ+VmAlN/sNaTO4U0VXT/ydIOA7BQ0KO51UxpyRO8kg3RGnyAE9Mi/PXYJVLeg01wsR9yUcay
 6Bws9AjuHNae0Y5T/77OlqksfCNjRkDPzEvRFXV62YzxSDAEgHRfNhKaQd/2quR2f6aBpW7YG9Q
 gPo++pa6dlGCyXz/NvWuNA3CLIh+VmsQpU8vqc8/ZjjngfkG8AMXNWGp826y+LsHwudNA38ztYi
 8vAo+BssIrMUz1DJaf5DfSHtOKjKMnzzC1xwcs9vU8/xdNfKpUvebkiGeQx9Whm4nxpAodNTSt7
 +Ti/RnrTM7eLGCXCue/h//hplhSFyyL+AOIMycTMa3zaBSodC4YYFsTBARdl52mLaCfxsgVRGBY
 SXaxCRzOojC2JClgCHZqMMdSeU5G2h
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id
 98e67ed59e1d1-3b5e067da2bmr7359184a91.40.1796619635851; 
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id
 98e67ed59e1d1-3b5e067da2bmr7359148a91.40.1796619635357; 
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d9893asm20044025a91.16.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:18 +0100
Subject: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7945;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=v1uIGRZEKL/g1PmSJNurDpT4iOUGETkcKe0Ma9HtahM=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1p2uyWdRJLqjZWiADp1yqoWLr5ujXlzaFQ4
 Ho+aEfxXXCJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aQAKCRDBN2bmhouD
 10ZmD/9DOKSXuIektyMgJ06508smTQlfN2zECoQLMDTiRfLzZW/AdFDbN+tNrLx+C76CYRsCIXI
 dRb+MlNFcafKUnnK9J21BF6tUdYUThnO9giyOcYq2pvmUOK4c1KiGa768O6qGJ/By+vW8eb1ld6
 IlrOAdzR9qdDuG4aWF+e+WO6cGJWCqZ1m+DMNmKIplby+bzshIicZciiKdVM5Z0Ar7QrK6FVKzx
 NkdxKUvkaq/2kEQvWyRMMaTjM/gBDN79vAbRWyAAchK9IgZMm9u5U7skTgNHoDya5F/Bkhu25rs
 48ViznJ0j8jzNTV24SfoBtv7j5A8xLk4WkvR/gT2XtRU6qhqia7vFBSiX0tffwsjXxwvqBTTrnw
 D8tos5FChamrMhlP7kWR+zGWkxf1BFGk86bm+/Ms44/R4MsTHeFcaOyM2mDffcqxWCfZ1h/nWnK
 tzxuxp0D/LcmW7ebbTzdLN8d402x5FtMW/GywuCHFUaw2Bgn5b4pObqOvMjW2yOO0oTagm8DrAA
 ULd8jafFS3YOt87X8Wjg7mLQu5NaJQ5ABnr//eSRF0DXXQ7QK+23Cb84SOB4ZVexDHQhJ8YKciN
 /GSspTLhVYBeUelM5fXZzpBzBzyGMD4zplxsfU1eLVCfYGLt6Hmwfp5FJDqrc723vPjOhSpObgV
 KgEAgoP22guns0w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1lr85yNPX3t1
 jJf9JakB7MQ/bWOTcMpfqTw3sBJGBJ2Eo0GNeJ0301TCy9X3x1t6MoW0uDp8n/UAwTSc7GCV/NW
 LR+X3bx2FkFzQuVvdhJSot5a35TTMt8PAvf1JdD4KSjFdcbvLbq1Fy+izDrOhoCpe0Ns64j8oa8
 fW9sYm5cJ8qYCwx4K9Be4zxuws293pku7NTeV1trOGI+1GFW9FlaLyWBUDwhu++X/Q2gZ4bpqlE
 ZAVOmojjIwKNvrV16uSzIrdpcldr+b1WXbP+wy57EpBnyEMKzXBqFvZfFOC0ychMw38OuQgOhuN
 s1tFYSrjTMu1APgc5Of7I6wZVcgZxDgYNuhF0VX/1CDAoik0y2lEP0wLvonPnUaIWi1LyyjDDLu
 0Ou99bs2DVjNFfxRgWCFdJRwdpfFraIbM8KSPH9yubfPbdDtppzIxe0/nsuDIiYw7Q+z3cmob4R
 SyDGLrog+yV1v3gCtVA==
X-Proofpoint-GUID: ft71b5wHx9cMeYFpyWqMMx2U7VmLPs8H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXyF3HUKy93/OA
 egRPnpL+59i0y993sovQoTe6ewbtf9UmugG11BODa8ZB4mFKyp2tzzbOEHnIwHFN94oSwS5A5fb
 eo/q63iLg4sLJIMhoEODDgYUbJtk0b8=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=U2XnKTW_qBCVAJQLEIUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: ft71b5wHx9cMeYFpyWqMMx2U7VmLPs8H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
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

Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
previously present in MSM8998.  There are just a few differences in
hardware, mostly about handling clock reparenting, but more notable the
old binding looked incomplete, thus devices could not be considered
compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
not include it in the new device support.

Document also VDD IO supply, which is providing power to external 5V
elements, like HPD pull ups.  This is not a suuply for internal HDMI
elements, thus it is valid for older variants as well.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/hdmi.yaml      | 67 ++++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 96 +++++++++++++++++++++-
 2 files changed, 158 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
index 02d27ccad024..9042d093469f 100644
--- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
@@ -20,6 +20,7 @@ properties:
       - qcom,hdmi-tx-8994
       - qcom,hdmi-tx-8996
       - qcom,hdmi-tx-8998
+      - qcom,eliza-hdmi-tx
 
   clocks:
     minItems: 1
@@ -35,10 +36,7 @@ properties:
 
   reg-names:
     minItems: 1
-    items:
-      - const: core_physical
-      - const: qfprom_physical
-      - const: hdcp_physical
+    maxItems: 3
 
   interrupts:
     maxItems: 1
@@ -62,10 +60,21 @@ properties:
   core-vcc-supply:
     description: phandle to VCC supply regulator
 
+  vddio-supply:
+    description: IO (e.g. HPD) supply
+
   hpd-gpios:
     maxItems: 1
     description: hpd pin
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+
   '#sound-dai-cells':
     const: 1
 
@@ -113,6 +122,12 @@ allOf:
             - const: core
             - const: master_iface
             - const: slave_iface
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         core-vcc-supply: false
 
   - if:
@@ -136,6 +151,12 @@ allOf:
             - const: core
             - const: alt_iface
             - const: extp
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         hdmi-mux-supply: false
 
   - if:
@@ -159,6 +180,44 @@ allOf:
             - const: bus
             - const: mnoc
             - const: iface_mmss
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,eliza-hdmi-tx
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: iface
+            - const: core
+            - const: extp
+            - const: phy_iface
+            - const: pll
+            - const: pixel_src
+        reg:
+          minItems: 2
+          maxItems: 2
+        reg-names:
+          items:
+            - const: core_physical
+            - const: hdcp_physical
+        hdmi-mux-supply: false
+
+      required:
+        - core-vcc-supply
+        - core-vdda-supply
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91a171f..089bc139c395 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -63,13 +63,22 @@ patternProperties:
         contains:
           const: qcom,eliza-dsi-ctrl
 
+  "^hdmi@[0-9a-f]+$":
+    type: object
+    additionalProperties: true
+    properties:
+      compatible:
+        const: qcom,eliza-hdmi-tx
+
   "^phy@[0-9a-f]+$":
     type: object
     additionalProperties: true
     properties:
       compatible:
         contains:
-          const: qcom,eliza-dsi-phy-4nm
+          enum:
+            - qcom,eliza-dsi-phy-4nm
+            - qcom,eliza-hdmi-phy
 
 required:
   - compatible
@@ -79,6 +88,7 @@ unevaluatedProperties: false
 examples:
   - |
     #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
     #include <dt-bindings/clock/qcom,rpmh.h>
     #include <dt-bindings/interconnect/qcom,icc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
@@ -405,6 +415,90 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
+
+            interrupts-extended = <&mdss 8>;
+
+            clocks = <&disp_cc_mdss_hdmi_ahbm_clk>,
+                     <&disp_cc_mdss_hdmi_app_clk>,
+                     <&disp_cc_mdss_hdmi_pclk_clk>,
+                     <&disp_cc_mdss_hdmi_intf_clk>,
+                     <&mdss_hdmi_phy>,
+                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
+            clock-names = "iface",
+                          "core",
+                          "extp",
+                          "phy_iface",
+                          "pll",
+                          "pixel_src";
+
+            operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+            phys = <&mdss_hdmi_phy>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+            #sound-dai-cells = <1>;
+
+            core-vcc-supply = <&vreg_l2b>;
+            core-vdda-supply = <&vreg_l4b>;
+            vddio-supply = <&hdmi_5p0_reg>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    mdss_hdmi_in: endpoint {
+                        remote-endpoint = <&dpu_intf4_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    mdss_hdmi_out: endpoint {
+                        remote-endpoint = <&hdmi_0_connector_in>;
+                    };
+                };
+            };
+
+            mdss_hdmi_opp_table: opp-table {
+                compatible = "operating-points-v2";
+
+                opp-150000000 {
+                    opp-hz = /bits/ 64 <150000000>;
+                    required-opps = <&rpmhpd_opp_low_svs_d1>;
+                };
+
+                opp-300000000 {
+                    opp-hz = /bits/ 64 <300000000>;
+                    required-opps = <&rpmhpd_opp_svs>;
+                };
+            };
+        };
+
+        mdss_hdmi_phy: phy@aea1000 {
+            compatible = "qcom,eliza-hdmi-phy";
+            reg = <0x0aea1000 0x1000>;
+
+            #clock-cells = <0>;
+            clocks = <&disp_cc_mdss_ahb_clk>,
+                     <&tcsr TCSR_HDMI_CLKREF_EN>,
+                     <&bi_tcxo_div2>;
+            clock-names = "iface",
+                          "ref",
+                          "xo";
+
+            #phy-cells = <0>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+        };
+
         displayport-controller@af54000 {
             compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
             reg = <0x0af54000 0x200>,

-- 
2.53.0

