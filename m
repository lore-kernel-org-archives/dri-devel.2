Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72F1606A680
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EfiQmOgV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED62C10E072;
	Thu, 24 Dec 2026 10:51:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AB5E10EBCA
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:51:44 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO93cV73250560; Thu, 24 Dec 2026 10:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lUQAn1F5F4M/D2tHfwIfxKyUwBKy1P4oUIADThnnBCo=; b=EfiQmOgVFCv0OeVr
 g4hxsSxUvSYVLZEWsjwDFxixCrlAert7/DZX/zvzJDjq8548ZQmYP1GbvUiCGM2t
 yNSdfYhuz5LIma7ZTNEuxnbMvyCg6pogmagp0i8c0AtJTkDW2obrKa1WgRgFZSdy
 Qh8Ua51n0EzQIowXt4cog2FyaOOlTvyAU/sjO6FqHVoEb+Rg9kOoOdZVP/yWIV96
 aV3ejujIZu5XAwHpkJ9dYjuZZGXnCCsxJPKlHjy/0O8N0EwDqhP0DuJNAHXQK9nP
 IIu6KhvEkEGYXidV4EVW65Xkp2ggoWQRbSUkTI1B6nbqYIhC1XY0PBktgp8nidVb
 ZaZLZg==
Received: from apblrppmta02.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bv0rm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 10:51:39 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
 by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOApb5l2352865; Thu, 24 Dec 2026 10:51:37 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BOApaFO2352853
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 10:51:36 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 988EE62E;
 Thu, 24 Dec 2026 16:21:36 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:21:35 +0530
Subject: [PATCH v3 1/2] dt-bindings: display: panel: add optional wled-supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-wled-supply-series-v3-1-4ba7851bb5b0@oss.qualcomm.com>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
In-Reply-To: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Arpit Saini <arpit.saini@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109496; l=1601;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=F2QMut2dPas4eW22T2dPeob49LlZZQOFgQd0nXY9xgw=;
 b=FO9RYL5M5wEgnpfa0nQ3A/6HqY9KSPrMt2ILq8Cf+H9Za9/0l6oNeXy7gORmkBnmXPKv1YM9V
 RMUn38XYNcmC4yxLEmmD+mPV8iIFEq3iknSiG5ou8hOit0i/tw9Opgs
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: 1znTc1J2htCndbQINUOTVOokbd_Ol2bZ
X-Proofpoint-GUID: 1znTc1J2htCndbQINUOTVOokbd_Ol2bZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX4AIj8S3i85Cm
 +u9OujWUgD7Ceya4jKxySWIz3hyoHsR0uSCWrbuT1l4avVIITos5wHJXWDSGOkqyGnGQNp8tG83
 DOKjFR/0P4A80sq16ixsemClD6upmiU=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cf93b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=e8xYmHPWO8_PdAaRaMQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX95kVk+hhyupR
 j8QQj813XWnGtY3wz8zokGkKnYYNJiuYnPudFbyP6eYQh7jtwc5Cex5Cb4BpHcU1S1CLnrIUq+R
 lMJDIx03PhhomlnR1K+IGh1ngF7NcrSfAN9rHe+2eOOp59it+P+5KL5TucUvTT2MaxRezSzQL16
 +K1jkdc8ojBllZps2USo4KYNLroDZ7G2NSfZeS/RyYUvrRXXpQNVo5hcgz2NxemVcIgJuhqVXYq
 HyoqCWqYC439ByAE/FthDp8Oy6/qkd/Xs9OdO05HThkrpIcjL2Ca0h0vcWXOPyeSLbHj52DoLTn
 QTDVfLjWTmepUNhMfEfqszTp0EcAthgHKu2DoewOPGVduZUnTZBv/61tcvUuhC6KeKHckmbUnw/
 /8k51n4XtnhkNK7jvJ690FfOJsJpx5U5Qn3oPwRe/HOX3yvrXzXAI2vUOLuxkI8xFg8rrdxdMB1
 GUT4jpfS92adG52WWzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240043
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some boards the ILI7807S panel's backlight LEDs are not driven by
the panel controller itself, but by a separate WLED driver IC on the
board. That driver's enable input (LCD_BKLT_EN) has to be asserted
before the backlight turns on, while brightness continues to be set
over MIPI DCS.

Document an optional wled-supply property so the panel can gate the
external WLED driver. Boards without one can omit the property and
keep using the existing backlight handling.

Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
index ba8c5bbf8ffc..eeb15da4895d 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml
@@ -34,6 +34,10 @@ properties:
     description: Negative LCD bias supply (AVEE), typically -5.5V
       (range -6.3V to -4.5V)
 
+  wled-supply:
+    description: Supply for the external WLED driver that powers the panel
+      backlight, in case brightness is managed over DCS
+
 required:
   - compatible
   - reg
@@ -61,6 +65,7 @@ examples:
             vddi-supply = <&pm4125_l15>;
             avdd-supply = <&avdd>;
             avee-supply = <&avee>;
+            wled-supply = <&vreg_wled>;
 
             port {
                 panel_in: endpoint {

-- 
2.34.1

