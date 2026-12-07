Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65705606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7U+qtmH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91B4610EFFB;
	Mon,  7 Dec 2026 07:29:44 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C536210E353
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:29:37 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jrYY3274690; Mon, 7 Dec 2026 07:29:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eINYey7qNRGod+bWvpZLcx5WqFydKtlfH06ouNwe7Go=; b=F7U+qtmHG8SqmmUh
 02kogP757F4YHMFa3hCxysSzBHaJ8ar7i4n1WpXLwXleKwq8Aszd1OvCJOqeyPgc
 zzbgalxOmFhPpgiZejp4LqERG9GkRiGD7NcWl8uAVnie2RLLxUn4uDYEA6nP75NG
 SE/fZLyBRFp7K+kG7UCMDtFGddRaHr78JJszi/VBraxw+PwlyYqydOCSfmTz+yXD
 fJwOp36Cx5utEi9BJ04whF+pqNKtRFO6p+SW7qebxgHGV/7gBtsem8hSeUPiIzwQ
 5m9h9td7kFI4xPVbOT/erBlbpnPKHH89Rp6EHHjgXdsMU+D3xayaWHqNWzR+T98P
 d41CCg==
Received: from apblrppmta01.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xdtp-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:33 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
 by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B77TUk93120243; Mon, 7 Dec 2026 07:29:30 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B77TU1d3120231
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:30 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 686CF68F;
 Mon,  7 Dec 2026 12:59:30 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 12:59:30 +0530
Subject: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796628570; l=1008;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=SR3PuuMkJqB38+KFvVQSmVKMw+FSlyINzup20hLmnvs=;
 b=8lQ1b7Hgir/ATx2HxirnUQ/PqtXCbZz0iHawf3GAeK/BGSsAWbMz676jdk22VOZJfMChm3Mie
 TqQYDqdqsdXCHChQ3Y+5WPI0irTdu9OcR149BoR8s0djJI3MhVc2XW0
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: -OnImemmfZCOtqKR7F6Y6ftwHF6cPzAL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX7rGVhT3mFGrC
 syUcmZzehaj7pWChlbjPAfI1jTDo1waH46remLyBcNy9A6am84h/Uy6NirBa2IenufOU/PWsjLP
 CRmwN2HZHvwpBwP9cftzdZ+OM2YHHSI=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b16605d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=pIdT8NOe6lhKH5mTEU4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: -OnImemmfZCOtqKR7F6Y6ftwHF6cPzAL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX5QhlZsDMOwLI
 3yoHwh9fJeh2g0GpV/he3oTkir6qVGyzcvvQ0W5t2Ii7334MHMQhIRSiqyensJM7JugPXzW2VWJ
 DTs5PHoYPJiQt6oTf2eK7t2Fs5VY4SwKQbILEJz2+joojlPhOAJ/1ImOYZ9VT8BGEoS93jCJQAI
 rlUSj5BxKogzsekkcaQY2BoRRN+BooLkgNgbXfgcqdU+e0qOW45ctMWW8Bz70aX3/e5yMeyT1IR
 Q+MfTFU3+R2ra3JBuTVfY7i1YmDkBVxiR3YQmSSTmTAmgkErFPnCGNUk/X8y6jC4BqDVpRubae6
 F2DInH7hsvEKso1AXxcHIcAsI9EfcK3NVZIBy5tC9Rl+jWf/1cMuFTcf+QXrdYv+TVSyMRFoU10
 n98c8pvO2Jgn3klVdiJciXFPjPFg4bsCOWoucZiE/hikt0SweFVakHFcFlSxMqje1SXwbCUQpqg
 YqgKvp5F6Z/44GPKcAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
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

On some boards the panel's backlight LEDs are driven by a separate
WLED driver IC whose enable input has to be asserted before the
backlight turns on.

Add the WLED supply to the panel's bulk regulator list so it is
enabled and disabled along with the other panel supplies. Brightness
stays under MIPI DCS control.

Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili7807s.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
index 12b491b0bca4..eba74f2677ed 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
@@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_supplies[] = {
 	{ .supply = "vddi" },
 	{ .supply = "avdd" },
 	{ .supply = "avee" },
+	{ .supply = "wled" },
 };
 
 static inline struct ili7807s *to_ili7807s(struct drm_panel *panel)

-- 
2.34.1

