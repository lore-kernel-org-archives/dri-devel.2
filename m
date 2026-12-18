Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20673606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+Zbf+vl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73E0E10EB51;
	Fri, 18 Dec 2026 23:06:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0413710EB48
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:51 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJXIph3158647
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=; b=U3YTSeZqODOZgjGe
 FXzkWpeTm8oX0oJb+VEIFW9DbMVon1gF/628dwlHxlypSN6QUY7EUstb7Oc0Gjxe
 Sv4HqTH/dMFx37BnJR7OblLS1dmsJSpZcJb8gxFSrL5GJhrP0hKhns14sXo0LwYl
 7LqIL9wT7NlzAg4/UtJr3yrtEsfp4MbRPnlUbyjB9efMlesrxapVOoAfsP8uo61D
 q9QD7eUCD2pWa/j+E9Is2HbSDgjOMvO2D96H32LcRQH0iHQoLXAavcqeUi4AOQzH
 zGRBGnU2PGEl2KpBXEAMahOO64qOI6vTaff2styBPNxCtbDuOM3MCakixJ0SH7jN
 xd1NBA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8kvc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:51 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd8852f043so473645137.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635150; x=1798239950;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
 b=Z+Zbf+vlAASkvOvTuhKwfowJWJgrd80zZ6Go1jf2u0TPkCX4LhegcvfOEOADc0zbdl
 xEew98A3c/g8RO+2JshO4+iTjBEz29TKpOksKldtQgaOzKnfQ7R6+Wsp0oUZbfrIryrb
 Vmx0GjHY4yBmBDDh/kNvoao4MWd4zxI2WoVqM7NOYiP1qy042m85T5cWQwa2lXZFMhDD
 ywSMH+B53FjsF9ZlmkCjLYzWSTrvilJ1hkPu5EuJAgtSvDlUE5l1KCHS/xhBYxg+i9TN
 oeHl8Tf+qNlvRxqpbZivKHBPDD3g6AEhCSyZzRh9682CXlP9kBS3d+m9WdtheKc/ZVdy
 w7tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635150; x=1798239950;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
 b=pq3ySYOqup3hSHX5yRUyiyKNHK0RwY6HjPAy6qvQZrmMhQmEmCJv03SnaZMwTRs1MP
 yFexK0VYXsiqghhQQa4nO5RM8TJV73G+50gOJKi1GhOKLQ7AwbHaSSVhXVS5Ix/79qEq
 mIQ2zkIuqyyux1b2l2EL9CorlgrzAO+jcPo94V4C+t4FnLgpOd3DCQu6Ssf0ImgWfMSG
 cKMq+z0FRUzBPZJCJOYfYcfX3/Vb7wGJJtszN6Sx6X30OxR+0Tn/3TZ+bhVBeRwzexBH
 lhCOxTMCRsiapcN5+ouH1TNyA0l9e4P91UmsdFIa8+Jyz2yh/ae+qM2i+tdNUQolAR3G
 NPwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEPPfCelL3R9hllhpNz7kW7K+LRxE4JBONLQcZjg+LDUSrEp1PlNMQlJ4fW7WvB4A3t56Di5XWMiEE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7B9fHXiBjvvDl6QuaZbvHbGabB1M1/Ytz283JaUR71xBckLcD
 Yo4ZonnTPTPLnSNttJ+6q2Rz94s0CvyieOZVikWmfy54oyXS5125qR2H2ugJPYiphDDptkVz4KM
 2Yinfq+kexeIFAHDL5DQ74ezvkgyxVUIIJFWaafYIlzSfxSnUPjMsoMNYO6tsUbw41VszLOM=
X-Gm-Gg: AZFdTZd08u2f5CCQ1jn0jwYjb4SPF1lCezB7nHJDXd0K9xQKpNXm0ylA24iMJtcJ6cE
 HC3ctvikQ6sWvwFac7mjHyX8+dmlj3Ucx5YTOM6l1a0dxb3KDjwpRYbO2vqMEqxwaCb5UG4eno/
 k4CYtudg6lRtGn/bFjLrE2d939j8ehcLkdVyo/hqkhnKvi3vh7WotY6bvRbdL4QZfpXZE4Nv7/W
 vsBtBfG5XRytHlJCzVX/FMDavqlfD0z+3boGK15eV5z3ZcEK8RT4db61KWYukjosEifCht/1Saa
 S1NRlM1QsO7+ccbMVk7IAeDNL6c2S0RaLJEaRqj8bhszrUsuyszxfab2W3mx7Sm3/ai9nsqrtyi
 hpCrMpyzmTi94cZCbNZNae3VA47dZecRGxi+ajbtgeBW0R15hTjn5UzJ74GrdM2W6I195yu8HvM
 q2lq/GcABdWqua8DNSB7mz3kXTet4x/kD/vDggU42ZG0I2zTAkFylFpG5I6kYJxrXL6Ba2w1AL
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id
 ada2fe7eead31-7dd908e3e7emr60262137.20.1797635150320; 
 Fri, 18 Dec 2026 15:05:50 -0800 (PST)
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id
 ada2fe7eead31-7dd908e3e7emr60225137.20.1797635149863; 
 Fri, 18 Dec 2026 15:05:49 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:46 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-2-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwe8fYmMfI+ZDtqTOIa8bv4jZTjlDXxOY4z+
 /+aJV8MgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1WVyB/4hzljJBPZRkUJMTwl3Y54H6YMFVpRxmp5VUQGfegsgw6E9Upit0QyBLetS/qeLHo4g0d3
 HEWW8mkH62swUNvgFJJ9tNYGY83KcoV28l0XnoY2C5EjBQALvHuI1Q0an1pGKHanfn8n0M6+JiB
 VLrAPTjfKtHr00KhK4jqOv+irOSqbRpeEY/5M0CYDlB880fqoWQzf/2IS+crw1GXvlnp+i9hY5y
 mYn0OlcDUgnQdU/NLorPChDpeMIjbLGhF08eJqbQajQjgajw5WufivvPVqMiHx0n1fSgcqf3k3M
 uSuPX8spAXeo5Q0VEH3wNX4U/76/D3OKWgb3G1w+uBQYEuoE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: NM84WWOwUFq2tE3f-vVYsdu5aogbvO-6
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bc4f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=PToxhg0myYJN1uefbfEA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: NM84WWOwUFq2tE3f-vVYsdu5aogbvO-6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+kacC/jBhRIm
 nosZw7DgX9uhb2hOwrSoiMAz9FvMDO4XZ5koc7J6+z+cpGv+VNYTHgNOgxfSZKal3DTDdmq1zAB
 mUUssvJR+2Jz62PCs4Fhl203hnVb9+A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4F2QsLD8E6gm
 uoZ9H8UzTMShAUw28cn0n3Lg1MEUx46rUw+KyR8XKbUk+A9UnS2QN33frZI/eYSAsJtCen9FHvB
 LNVCzTodGN9XPlHDgp3aV6j0O6mDtXU5w/AyDZMSk4ibUR6nJUazNmAzeJyEOWnfWMAV10Nr1Og
 ZaXXJ++xM6hF7sEVujIhl1sFAYz0hAD1t2k+9D/pdotKRs0Vli+fyXiYAC3ANPcj/pkYZ/9D/wy
 +5D/T247ZuSRVG/bEx65/bUmnhXiroNq/EYd/2S4dgtZvkXigsolHz6cx8+IH0MeTtcbNjdmWEA
 j+cxpdCvrSYp8ksn08KxMEjzoZN1u90vSR0/OuuJGDiA2VgpgoLKD+YLXGT+XN1wBjAq9TmKzdc
 jAXV8Lg8KPkLK9PDkfldrqtq41QUrCFS7wN4PsCc3fUsOvoBc5zAfM9oggM/x5IlqmBk/sXgXOU
 4ojv00xkHo6i2qRaUxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3

