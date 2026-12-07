Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF60606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfAI0pEK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 907B610F005;
	Mon,  7 Dec 2026 07:29:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE9EF10F000
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:29:40 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76k5Fe3655908; Mon, 7 Dec 2026 07:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lUQAn1F5F4M/D2tHfwIfxKyUwBKy1P4oUIADThnnBCo=; b=RfAI0pEKIJzyANpl
 +cm9SC35j+WKRzpWbup4+JT/uXRazw9jakzES0kGECBFk9yFAQy0pUtY5oIhoEEz
 7aweMDiaF5Ik8ik6+T30eg/wnR8e4SDFcxwpR8aTAZ2gJaF9F66l7nfenc3MYRRp
 pDXBPDgUxadrQikDmUgqwpRf67oY3LLpFZ8ba8uW5X8tBUFyBNZpyjwI+HNeIZtY
 TNodlYRMP+o+VSPuob5JelaAfrATicrALbV32TqKkQH4SZ6VXhu4Z2v8/mWVHJUZ
 AYkrCrB2Uhe483P7pbil5V3Es+3a290aWIU1VgKYGtMDzY/YEgb5H2PRitiBKKTm
 xayj+g==
Received: from apblrppmta02.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxdgr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:34 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
 by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B77TUv5510447; Mon, 7 Dec 2026 07:29:30 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B77TUTh510436
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:30 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 6695E637;
 Mon,  7 Dec 2026 12:59:30 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 12:59:29 +0530
Subject: [PATCH v2 1/2] dt-bindings: display: panel: add optional wled-supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
In-Reply-To: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796628570; l=1601;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=F2QMut2dPas4eW22T2dPeob49LlZZQOFgQd0nXY9xgw=;
 b=8e4vcgss+GfB2kg3XqNKVoTyCCBian2uh8TACrbLIaUQsG7SutyZjUWQ61u3N8MeGuRLTOyKF
 L833XMUHaSeDEZHEii5jOLgCm5tS4xYrcnVebNtDD7rBIdiMAI2p1Mh
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: W1c2e-CIY6eoFrKtq-LjoqQCJ7m7c1Bf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX+5GIAE5Fl/D7
 ZoJLSVHjxMqXnv00AZd9cH5xj+1du7cEq9F39sxHbea1Mo4QxxYuNb6JQWLMMH0PQ1d4oI9GoUd
 IjtBBFmK3sNjhblLUBnXmzS+4nAxg0M=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16605e cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=e8xYmHPWO8_PdAaRaMQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX9RYoPn3vlPr5
 XdSgLKxQ8BhDG7k2vSvr7ezn1fNZkqT+ULEnRH1PP7hl+VgLO1XNmlvCMW9lTYhQ5XbMwET+ooc
 05pK5h+aEbrbwkflNylqRyXvhase8Vaxec4ytpukNLLq2TBQXu2YdJ0G9TTWetn0zjEspgP4OGo
 S0lQWGTd+ljBGRpg0FMsCyt0crOMLrWWswYTsQ5I9LqaJP9z05qCZEnOqiHwmr0Wy8NgpKqZt3W
 5Jrf6eO9mt5gopBbbAvA4QdJev8QVBXwM/O93AUjD7JcP6O6bD6UZ8XRFvuCH6/sOfr2Bexq7J7
 T3qS3KcazFH7UMtThT+wR9nPLIMw4QaQSwucXRwLoldhrQcHhH5ayhtYoyMt1w1FAQgzdCip5sb
 ccV+308kjt8hcbtqw/00PjnsaVWXyAJXIP4D1ioymQqTDdwwWjHtq24n1qt+KpjH8hPqzYjvhvg
 GHDSrlJ+S9Ne5tx+Cbw==
X-Proofpoint-ORIG-GUID: W1c2e-CIY6eoFrKtq-LjoqQCJ7m7c1Bf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019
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

