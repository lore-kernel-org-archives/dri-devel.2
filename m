Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC13606A68D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=c+YdunWY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3672112F69;
	Thu, 17 Dec 2026 11:48:26 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C39F310EFD1;
 Thu, 17 Dec 2026 11:48:15 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BH6H24Y1218275; Thu, 17 Dec 2026 11:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=P
 E4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=; b=c+YdunWYHFJVlx7Gl
 RmdW9ytq4Svlv/9htr5ceeR9wgWVLbEJnSOP5qEfOGd0PQ/w/T0kv1q9TelALqTI
 piHbJQskcBdfehtwr7EJ34QZAOvIpoVYnFFnU0eqFi/tdgt/Zl1mSV19uC9LpoV2
 NbkF80DmjuUDSWx/vKeEAKTUbLpVnbqMP3Crwrzi2i+7vuvJkr0vYWCQsVwLWwVI
 DfARv+ie7WqXZlCclxQ9mWYv+mvS4SGbIGh81fGMmkQhSYNzbP+srJSNsLFlD2td
 AICzBrOHe9we8Mzdk3qYTdMgV8C0jYe2Mz0Ulp/5lWbAqup+sZVzYNJompD62xyN
 yUYXQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ckpv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 17 Dec 2026 11:48:08 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 11:48:07 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 13:47:51 +0200
Subject: [PATCH v2 2/7] drm/imagination: Make common firmware interface
 header arch-independent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-2-41c2905cd75c@imgtec.com>
References: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
In-Reply-To: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508085; l=2514;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=rHl3ltm3EhF4Nj5cv0aFDhx8psWw3qMGrFoEECp7JQk=;
 b=z8q4/nXZuvKmuTl2pRNypfjNTDyPjLbjqXZNe+OvGPurDw8wcpFyNb5oyBBEfQHHDj0Y0uaaY
 3sc+xaeHPHbC1OJ/7N2vqhHV76mkzC9h6Ul/xKSu+lhJ5oDr0N0J2ms
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b23cbf8 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=dqRXL2eRIRetNl9ipnQA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: qzum_449oQRq-ZYDwxL2_OuMe7WJvRUi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX72GvRh41MOcM
 kBU2Rb1+wiaUKsqgkUSuDvMWC0ucYGVzTfuUZv7yNgLFKzhM9FbIAvbnGb0bSFgqrtbHFmqsAON
 3fI0W15iICzbHnZ8WxRYnS0jufOgIrPS8oDVfeu3qOeggEPfPCc+s/MrZuW4HkFNZQVc7zT4HFI
 fFjPRsSmzxEdXnmt8FmVvmULwtqh9DBeASuzwCQPeD+D655Yx1Wj2H0JRzwFXOILSXODEbMTRYM
 5/AvHbgULfF8i+AOPX6OiAPzX1LyZN1ggIG4K8XSdiD1vYjL2zjAR2WzMbA4YtHxql9+WV0+WSF
 DRLy6UXKiHRKYexRRk1b/tHejaUfxoaPuPuAQ5TrZbWGQJDb5yAd9jK5UMAxcICbOyLvOpWG0Kb
 3C2MobMGMDDQTap5R1ch3pvKkT3uFo0CfHBgkDS3EGbxFVsSiIi3/iF07vCcSX5zwaD07/gCKw0
 MRFgXme7hPwbeYXh9yQ==
X-Proofpoint-ORIG-GUID: qzum_449oQRq-ZYDwxL2_OuMe7WJvRUi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX0cAbm0bwGcbN
 OH71PcW+w1MQjVDo3dhlfR3ORWUyEHsIpkpUV1vOQJbNzmo3Hk0E30P7VSwrKpyOrfEG5qMIOiR
 TgQnMU+hq7AOvpsLiZIxK+XBrQn7RAA=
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

From: Alessio Belle <alessio.belle@imgtec.com>

This header file contains definitions common to all PowerVR
architectures starting from Rogue, so rename both the file and its
contents to reflect this.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_context.c                           | 2 +-
 .../drm/imagination/{pvr_rogue_fwif_common.h => pvr_fwif_common.h}  | 6 +++---
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h                        | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 406e0758e860..4ef1ef4744dd 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -5,11 +5,11 @@
 #include "pvr_context.h"
 #include "pvr_device.h"
 #include "pvr_drv.h"
+#include "pvr_fwif_common.h"
 #include "pvr_gem.h"
 #include "pvr_job.h"
 #include "pvr_power.h"
 #include "pvr_rogue_fwif.h"
-#include "pvr_rogue_fwif_common.h"
 #include "pvr_rogue_fwif_resetframework.h"
 #include "pvr_stream.h"
 #include "pvr_stream_defs.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h b/drivers/gpu/drm/imagination/pvr_fwif_common.h
similarity index 94%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h
rename to drivers/gpu/drm/imagination/pvr_fwif_common.h
index 6ebb95ba98a6..ef3d60f04b20 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_common.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_FWIF_COMMON_H
-#define PVR_ROGUE_FWIF_COMMON_H
+#ifndef PVR_FWIF_COMMON_H
+#define PVR_FWIF_COMMON_H
 
 #include <linux/build_bug.h>
 
@@ -57,4 +57,4 @@
  */
 #define PVR_MAX_NUM_REGISTER_PROGRAMMER_WRITES 128U
 
-#endif /* PVR_ROGUE_FWIF_COMMON_H */
+#endif /* PVR_FWIF_COMMON_H */
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
index 2f8daa93c9e6..b8cb34403568 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
@@ -10,8 +10,8 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 
+#include "pvr_fwif_common.h"
 #include "pvr_rogue_defs.h"
-#include "pvr_rogue_fwif_common.h"
 #include "pvr_rogue_fwif_shared.h"
 
 /*

-- 
2.43.0

