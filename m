Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0552606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wjxbXoiO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F69F10ECE4;
	Tue, 15 Dec 2026 16:31:15 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8253510ECE4;
 Tue, 15 Dec 2026 16:31:08 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF7j9mF266977; Tue, 15 Dec 2026 16:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=qmeoKyCgAuHZuuREyxaYf/Z
 In7xPJ60SuKhCgmWD6Vo=; b=wjxbXoiOXHm01t2sPmRNXhk1HBE0/JRz3hz5ciy
 3jnFn7Mz65J7Rk23TvTqqpN88gtxwXJF5pBAOWZeHniKYqDRjYpJRhPIgTotU3N6
 iCvUBA+xWL0AJVOqasaxDLOYg8SJgspwwoPlh/opXLUF3CTcET6tvNdGT438Ef+7
 G89+LOYpotOg619gHatv7SlyAQHRCXxXDJd0u3g+h77Y427nAyqkvg4J4m2Mqwii
 FFX5MyjHVFQjxAFnJPeIcSJi09d5EP3k/SkdNkEU8GcVFxB4wrNhsE4g8UeQIydc
 NNCm11ehF0xjSvN0toGUydZlBEP1H1z+F7oWa4t39xfd/Ew==
Received: from hhmail02.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80aueb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 16:30:59 +0000 (GMT)
Received: from NP-A-BELLE.kl.imgtec.org (172.25.5.34) by
 HHMAIL02.hh.imgtec.org (10.100.10.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 16:30:57 +0000
From: Alessio Belle <alessio.belle@imgtec.com>
Date: Tue, 15 Dec 2026 16:30:33 +0000
Subject: [PATCH] drm/imagination: Clarify expectations of experimental support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
X-B4-Tracking: v=1; b=H4sIAChrIWsC/yXMPQ7CMAxA4atUnrFEojb8XAUxhMRQMzRWnEClq
 ndvCuM3vLeAUmZSuHYLZPqwcpoazKGDMPrpRcixGezROmPNgDQLjl/UKpJywZgCVom+EJ6j870
 bwunSW2i9ZHry/Hvf7n9rfbwplH0I67oBByUJCX0AAAA=
X-Change-ID: 20261215-exp-hw-support-doc-update-8d6a465c7942
To: Luigi Santivetti <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alessio Belle <alessio.belle@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1840;
 i=alessio.belle@imgtec.com; s=20260628; h=from:subject:message-id;
 bh=wBv8R1dRtQcSACWnw8+E1HFvOE2L+YePlJvWlqGU7hc=;
 b=owGbwMvMwCUm4nVW5aiD4lnG02pJDNmK2Y7sL57NkZy8N3R2RfHH5fsfv0jMf+4/v+LqucDsl
 RNDfq5Y21HKwiDGxSArpsjyYd/G/7Z6H2qlGLZfhJnDygQyhIGLUwAmIr2U4X+ekwjDfz/2Q25n
 epztmPnYpnpHFN62+yXJNr+gXPUj4zZGhm2e2cwsS37r/DPb7l+y9ze71vKdnVsWLz3OqiS7NOW
 uAAMA
X-Developer-Key: i=alessio.belle@imgtec.com; a=openpgp;
 fpr=F0BEB1FF3D2EF07D1A00B7D1144ACD24C54021CD
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b216b43 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=N6VODb3arUUA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=xt8kF_hdWRnP0w8MlboA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: reGtgG7khpa9Bn2dvGWHFoqQk_IM84uJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX0zT/HowRCrKv
 g+u5yF0tC0GgoOLUvu0cijofiAUNLFQbaZEL/6R+dhJr8e0BL3UOCjHhJgSOEh17rwRaJ0nQu5i
 BQlWaMpqEVAJc10gysbBg/nsJEwnbEXtBrALDf5fINMdlLlp6FN5LMx+2II6Se7Wrjf+sEvVqDO
 kS+hHAism+r7vkcBYdrPm0jXFQnMmGXUlYCvASXpWQR5H+V7BExQtCgHiJlK6L2NvVLmQFxLQ4+
 IGlFtN6xaJ6zBNnJIV95l0A8WBkqACAgEmqG71n0aCLBGtXkIxhIn8XA1VH8Vw3aesT5TNFX635
 Oh4kcxTvkS1HnRWMCjrOL3Zqi+fbhnpafGWHMA3zz1EIqKxRfe+aAOBW7eg9qxnaX6vs2YhC7V+
 pBifqA/Z/u4CxczW1kHopxHRqGYg2reMZeYHFHLcnHj8nXzL9pISfqkBKRXe2hGz9BkmwmFabXm
 r5C2hLomv4V4a3HYwLg==
X-Proofpoint-ORIG-GUID: reGtgG7khpa9Bn2dvGWHFoqQk_IM84uJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXxYtB63AgJNGK
 fAZt1bw1xzSfCwK8KdQ9P9iO3E/H/iDr3K/PczYC3/i3oK1QmtHP+/XVZP7kh+UbDAMI5sQqwd2
 Rt71LkoqYrhozfb2sC9/4a8m+Q8rXJI=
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

Cores marked as experimental are those known to be somewhat working
beyond booting the firmware, but are missing the level of testing
required to confirm that UAPI, driver and firmware won't need any
further updates to fully support them.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_device.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 992509d95d28..7a6cdad4ea6b 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -518,7 +518,9 @@ MODULE_PARM_DESC(exp_hw_support, "Bypass runtime checks for fully supported GPU
  * version of the driver.
  *
  * @PVR_GPU_UNKNOWN: Cores that are unknown to the driver. These may not even exist.
- * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support.
+ * @PVR_GPU_EXPERIMENTAL: Cores that have experimental support. This type of support
+ *                        comes with no guarantees: it may be broken, require UAPI,
+ *                        driver and/or firmware updates, and may be removed.
  * @PVR_GPU_SUPPORTED: Cores that are supported and maintained.
  */
 enum pvr_gpu_support_level {
@@ -560,7 +562,7 @@ pvr_check_gpu_supported(struct pvr_device *pvr_dev,
 			return -ENODEV;
 		}
 
-		drm_warn(drm_dev, "Running on unsupported hardware; you may encounter bugs!");
+		drm_warn(drm_dev, "Running on hardware with experimental support; you may encounter bugs!");
 		break;
 
 	/* NOTE: This code path may indicate misbehaving hardware. */

---
base-commit: a7ab3246e5632c92a100e7582d08b1b86ba4205d
change-id: 20261215-exp-hw-support-doc-update-8d6a465c7942

Best regards,
--  
Alessio Belle <alessio.belle@imgtec.com>

