Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E00606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6ZPbBVL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F8D710E353;
	Mon,  7 Dec 2026 07:29:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 335A910EFFB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:29:38 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jwu31026193; Mon, 7 Dec 2026 07:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=qsaKt2ov6bGN1XMEUCPQG9
 M7xs7tney7pwcjBzej6HI=; b=J6ZPbBVLNKsTJHkuMJAFTvmIxfp53p8SFjO7nx
 kmvhCOZ7aGUbvxT9EWUmmH+vYfdG1TX2krd+9DS2/yjAy90BvMMF8Q9gqrk0REYA
 TT0EIqDwze88Nz0AtbOYRDqhl46CgTYMbqbGvxIoALRU8sDvZSDPpNuedMfZY2Q8
 whS1lFh9UxP1Iwknz3X/Fnm0hS+gmMOrC1mp1yC3fjf/vWHxFX0K3Ptl+top05Ve
 BvtpOAJnkwudJXfVpUXMvpEVhKN3HY4P4EVLNjzwQDBNg3ob8rto0ZnPsqBBdO83
 0T/77M6y1GSQcSvmdhKigmlh0z8bHDZfkbNK11E8wHPdAiHA==
Received: from apblrppmta01.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshp6gc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:33 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
 by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B77TUjJ3120242; Mon, 7 Dec 2026 07:29:30 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B77TUne3120230
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 07:29:30 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 63850607;
 Mon,  7 Dec 2026 12:59:30 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Subject: [PATCH v2 0/2] drm/panel: add WLED supply support
Date: Mon, 07 Dec 2026 12:59:28 +0530
Message-Id: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFhgFmsC/32NwQ6CMBBEf4Xs2SXbIiqe/A/DgdJVmgDFrqCE8
 O9WvHuZ5E3yZhYQDo4FzskCgScnzvcR9C6Buqn6O6OzkUGTPlChC3y1bFHGYWhn/LnIioyuc5s
 ryiCKQ+Cbe2+j1zJy4+Tpw7x9TOrb/p2bFBIec0vVKTN7Q3TxIuljrNrad10aA8p1XT9l4o/+u
 wAAAA==
X-Change-ID: 20260929-wled-supply-series-e10b2c5d5103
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796628570; l=2372;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=rZOwXuyElVVXaJD9WsdTI5zxDRQmpHjvNY/KxXGFThg=;
 b=PFP7lBR5zmggePC8eIOkULIMWbh913KEErtekU0wTgdXMt8l4VA8NZ2l100t8mi1Gn8WWHIuK
 mR1eTp8o5ryDX6iN/gZCBsGPMpQkEJ0D+BsHbD2GHCE0MfQF8H8eQ1h
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX86u6N4pdsqIW
 fdUCIqkEP8LRPnpPudo2Bi2n3gjmZc2KDqxhnFmKmSwwmf/veNZmEkuGvd7lVunbpCZG+/fK6Gn
 f4Zjmx691uAFbr6jyo18BX1nJ0tAOFA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX975nEmWb9ZiB
 bHTW0LUNVBZYydpPl4Vk6gJk5epV6WK3Uz6w8VhbMlv0DRNy3BZPAzY3Jng87Z+KjRKnMpeV8Be
 KpsiYrSzjcSUUFcmgTlRbTDXkpcR3dAhYTMt9kS0HTVPfpgH/Bq7O6F7XIEIQRLF/5CsyrxAeng
 NAK0nYwByX3xnWWtzN/E2SflXaxtTp8ccNRRoUwpc9++b9wf//ufpq+ZjgQ2h7mVi824hrKTJhn
 e/85V2tgQThfdu2WJKU8h8O8zOCRk8lrn6Z9wWA+0wgzn+y/UI1Qxatf6HCkyliUo+77IjcffSW
 KrkKSbrJ60I/POhhiy+TM6ssa7wgR+Q5jh2JodgZN2PG9k4nEP/yYuW8pMAueHW6bH6qcfb0F10
 /zOlEXUgHBv+nEQjB5wztQ/AF6JMaS51GfKImJAfUPUv5yIcmNZaZyNsjtBOTUwR0gKGfuH4A1R
 aDc1TAlQyg0Q3wO3BXQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b16605d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=DecLFa7hBcRR9sBIFXUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: EKczlnv0hF7OnDu6dz333C2ig88FutAr
X-Proofpoint-GUID: EKczlnv0hF7OnDu6dz333C2ig88FutAr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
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

This is a follow-up to the applied ILI7807S panel support series.

Link: https://lore.kernel.org/all/20260701-ili7807s-v4-0-c7d76d4780a5@oss.qualcomm.com/

On some boards, such as the Qualcomm Shikra CQS EVK and Shikra CQM EVK, the
panel's backlight LEDs are not driven by the panel controller itself but by a
separate WLED driver IC. Its enable input (LCD_BKLT_EN) has to be asserted
before the backlight turns on, while brightness stays under MIPI DCS control.

Boards without such an external driver can omit wled-supply and keep using
the existing DCS or external backlight handling.

The modeling question raised on v1 is still open. Krzysztof and Dmitry
suggested a gpio-backlight instead, which as I noticed would expose a second
backlight device to userspace; Neil confirmed that this is not wanted and
would need additional work. I asked how this case differs from
panel-himax-hx83121a.c, which already uses an optional bl-supply for exactly
this split (the supply gates the external driver, DCS sets the brightness),
and clarified the hardware details there, but have not had a reply:

Link: https://lore.kernel.org/all/1cd249d8-0a26-45e4-8263-dd4a120fc89e@oss.qualcomm.com/

This revision therefore addresses the concrete review comments received on
v1 and keeps the supply approach. Guidance on the preferred modeling is
very welcome, and I am happy to rework the series accordingly.

Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
Changes in v2:
- Dropped the Fixes: tags; this is new hardware support, not a fix.
- Reworded the commit messages and the wled-supply description to describe
  the hardware rather than the devicetree modelling.
- Dropped the regulator-fixed node from the binding example.
- Link to v1: https://lore.kernel.org/r/20260929-wled-supply-series-v1-0-75d0a83b4b00@oss.qualcomm.com

---
Arpit Saini (2):
      dt-bindings: display: panel: add optional wled-supply
      drm/panel: ili7807s: Add WLED supply

 Documentation/devicetree/bindings/display/panel/ilitek,ili7807s.yaml | 5 +++++
 drivers/gpu/drm/panel/panel-ilitek-ili7807s.c                        | 1 +
 2 files changed, 6 insertions(+)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20260929-wled-supply-series-e10b2c5d5103

Best regards,
-- 
Arpit Saini <arpit.saini@oss.qualcomm.com>

