Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610C6606A684
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7++X46y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBC2A10F291;
	Fri, 18 Dec 2026 23:06:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 518EB10F288
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQXOb331598
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
 PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
 UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
 3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
 WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
 0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
 Pko7AA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrm2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a18605734cso388997241.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
 b=a7++X46yEurBcfnedZZjY/ZeeuH3RTgyTPqCabWMs57Q93nXAMMo0dzt/OsGMkKlXV
 oUHsSyn+aVXVvH4Qsbt4PbOV8io3DqlQ5sbJzb9KTKqj76+LMUVaaSrgl6CRnmALksLq
 vEeAi7VmrbYJ2PbiPsmko0yxHej2u14IGDeqiNTmEbGLeVbzPPlWpqDGQSSPLe9poU6B
 FF3kpXlz9m41+DQPvKZxXasVUJy8G8cqlv84wwsrdx+7oE3m8cGxm/bSO2s5prJNqXxS
 +E4MkhD9xd7LnowO5qkHmG6a1O7FjNsZNQQ7XDOXQWfEZlSIHv9EdIhUzG50ZkbCEOGI
 dTbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635192; x=1798239992;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
 b=WXKh6Mw6deY/Jm3vhrX6azw4GHdGSuE86zmNsarmtn8lQTO2mUmyIoWYZaFs7zjT2A
 1DXHiDDer0zZY3nHLOwRo2mhsX2UP3Amksda/8BKJE/LpmnW4sJq6kfjHx12oWbbSTAh
 gmZC0vthWrsotfkw0t6rM75y1vcWf6xVuPOPYhsRdO1T1yOxpRp0TYqvpPzCmDZr3Dsz
 Deejl/SYjfBeskWT4a7TI7qcAPyORw1ajcT6H8p0Re1AbXWfu3k84g6y0rUgxriROKJT
 WdKv1ajjJA9Kr+TpN2qxOan28HLzvBI79TnECxWm7s5p8wAB2wzmmlckuVARB0Gk8sYn
 Za9g==
X-Forwarded-Encrypted: i=1;
 AL+hErG+S7Zq2wjZyqmkYw+0CgvodPZaPHd2PcCK1uG+TWhsXs7kLMf2gJYsmd1s1s84PoAyjg/4TMaP0+Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlWJ+gTZbA+6bjQm/tcHVc95QUMnyBQXgbuUP/fuFcN6EnnBxn
 nfrKHyu8x3OZjcbKu8yI7DNCkluKQsY8AlRRCjwh7rW1bSIy5bhUmCPjBXQFzu+EiYcuYKVOYtp
 LdUcuvZOZiRTYBOz/oKfhlGLdYGH4dXyMe1NXLTB08kDWPD1qnxFzvR677xE/br30wJ3wJ0A=
X-Gm-Gg: AZFdTZe7bkoSIoaR6AmyijmWL7CM2blgKKo2dytVovpWhFPMd+AcFQNH13VEc+UZjR6
 Dk4nwnU05s3YDgCweNYptSnAvxncS/zUZEupPT8t+CYvjknFH1kJQQpLBzM7p8n0pGIDoY8u3Vf
 fc7Z+FEntGLwkX92C9Rno7bRyye7tPnuFpdc/XpvjgdeTanCFLpv66ORTer0nxpopSzNs0bMOZl
 zBjN7coQqDIPmYRamS5pZOErZZLWHyyxzJ/lf5iSMiZzaKB27MAO5ctI5GLoR43D6mUwcFllAc2
 3hRATxE39W2y0FBd4/jzqcEVGjdb/B4sADa80PlcAvIeHQxgDVAdTqf8id4FvP6vaR4u7ovexEd
 JQVAeDY3j8myssyt7qNycCml141u56mfcSFVAtXA1JMUBhRpb2KIjBZw6U3/kuJnpl+mOyUNJ4K
 aDJ3pNWEvyy2qlpmE6piWBgcn/jS+5UGzo0rmtggGdzd2RJAB8oWVwYdaPT0dCDXu1A5cBWNyn
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id
 ada2fe7eead31-7dd908bd443mr57940137.22.1797635191760; 
 Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id
 ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320; 
 Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 0mMTX7xyT5pMeqmFXiWxtmeDgU5LMhEW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4mCcU6kk0NfM
 o3SiMANkTWOpCOGxX5LkT0+OWThoYnAGl33vM7+Sfl5nuH45LI6m6kzE0glChE/io6q4ahBeOqu
 pJ/cLoE86Rf2isz2DWvnYuImxubmSi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXx6QwySqNgV6u
 xlAqGoIq979tZWVXsxEybSYMA1L4SMfqfAqtq8Yp7+963ELrNAKTZZVk98OcieireBdTmmVaonb
 Ti+FMlXbe8XQX/St6IkYTORDSu02/pyzIukAv0fQIxfzBm5W1U7p+G6iygDTKkqbhUE3/sdWpSv
 J5YuBFWZG4hJBKPqxpJOYKL0fnwqZe5zs6LmQ1mFPKX9VMDMkRo6idR6u+1tk6ea3BOs53eIU6S
 4GqNpxdkSQbyInTrjoECwNujKBHK1T3GIOzi/ZpA7lXYzHMDajQrOlvOBcMshqH0i1ecmKqqk0j
 oF8LocUytJdx1rwRIgwoRVb5V0Wn6yg+2cQoogF5Mhy75qSq0mv7TD5+cDcSlaq3+eho20WjuE3
 rsc4X9NAPNemb6BMr/j0jOLI+k1CzURe8XdE0idzqaZv8ISE9BtAjpTzUvCif+su+z7eukHsw/6
 ABi0TEDtnKaPOw6DstA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 0mMTX7xyT5pMeqmFXiWxtmeDgU5LMhEW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092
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

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

