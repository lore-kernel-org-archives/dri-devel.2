Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42597606A693
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=T1wajy6V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2451112F68;
	Thu, 17 Dec 2026 11:48:26 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C399D10E4CA;
 Thu, 17 Dec 2026 11:48:15 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BH8FKDr1437108; Thu, 17 Dec 2026 11:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=2
 L+O1L3C6lC5tHzSkVdUe2kFWIzqBK/cnCif7D+Gdx4=; b=T1wajy6V99CavbKs6
 I0rlCq5y+oJZjesKlrbI0i5sC1uJft8+kAtSwJOlKhpU+aFnf5S5kliuWdnAQS3s
 2Kc+YeZRktFIj3N5A9chGp9DoMP60LehOcJ5YvRCet6NjxO3yFDziw42ofyAzgAW
 D32grC7xK+/bXGNrjd5V5OSTZ3OpIRUF++Rx0iNm2VeUoxNXvTQERDEUijiRD6D/
 3nNI4gC3sa4LWOd7BJBGgvn7mU+NHeiptXB4BDNdilFmSFWITBzXEmuUeHx/WizO
 Ug3JwLRTyMysQ+DMioiP4vw65YDZwthdQQUNLBsnQI2i8eG77sSoV1Xu0RF8vg0u
 og3Tw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ckpu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 17 Dec 2026 11:48:07 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 11:48:06 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 13:47:50 +0200
Subject: [PATCH v2 1/7] drm/imagination: pvr_rogue_fwif_dev_info.h rename
 to be more generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-1-41c2905cd75c@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508085; l=2236;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=wcv0h0DQu4nr90tBHM3SIxnQEW/vmtvYy9H1/XvV1UY=;
 b=tDuVVfRFiAEk4F/zA7ZQikWqpm14R0dbDNLdW8qhOEyWmZALkHL+5pw2FB89pYzle1cuBmO9T
 X3Gcf8ewE2ZA2+xb3y5WT8Z1rcnLoWoxk3wxMweWpH3nQHC772elSbG
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b23cbf7 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=n8fi8-xExHIqNjMGY7wA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: vMzO9ZkbyF5hKNJVQpg5niijjG9cFM6I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX2nWqe3UAmjty
 lpJ8d3T7hFofSHJMhomBKidT67iOGtLJ6/ZeLZLhrasLQgcU1AO/x1weDsCBZQawfpa0iqVhihr
 VgkQcF3ibZ590XZbRLIrIHL+P7onoE+MwpRjAfL5fKaY+F2DeE7LX3MamaQ6SL6gxGrd1OdnyVx
 c8Poe/PAAQmEfnQcDjs7xKNRx0VNpHCe41K3lVtzqMZGi4BQJVZ0kKkecZ+HtosZEemRydbUXYZ
 KSTLM9vl/TD7bn/djZRZ8ckO4iPMjoETvkrmqOOnsV+GOS78YyZkpUEMuSabYnFvJGOHvnUy7hG
 M2xFvs7a6kYEOcaDTpfiBvSZ/DnZhxoQBGV1qk1XiF9wCaCjzdtZzJpk4cziuxhu5Bn6+h23ahh
 2Tua0km8tVaA5JaruE2C+Atq+o8ftR38i+CAbFknSsbhjUAj/l8B/588JoWbkC3BdVMThS56Bp4
 zdo3e4g9nSBVSzD4fHg==
X-Proofpoint-ORIG-GUID: vMzO9ZkbyF5hKNJVQpg5niijjG9cFM6I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX+GXDl2iI2PdT
 MCIqP4pIVp4J9Olz8x3oP92TKT+J+A5B1r0U18+7QjBNCriWAHXzbRzMgFxs50CVeWdhfa36y4i
 ZObUzL8DWDbt0sjg/pUq1J2AHPoZQpM=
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

Renaming pvr_rogue_fwif_dev_info.h to pvr_fwif_dev_info.h to prepare
it for multiple GPU architectures.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_device_info.c                       | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c                                | 1 +
 .../imagination/{pvr_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h}  | 6 +++---
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device_info.c b/drivers/gpu/drm/imagination/pvr_device_info.c
index d3301cde7d11..caac937d0e1a 100644
--- a/drivers/gpu/drm/imagination/pvr_device_info.c
+++ b/drivers/gpu/drm/imagination/pvr_device_info.c
@@ -3,7 +3,7 @@
 
 #include "pvr_device.h"
 #include "pvr_device_info.h"
-#include "pvr_rogue_fwif_dev_info.h"
+#include "pvr_fwif_dev_info.h"
 
 #include <drm/drm_print.h>
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index d620141b5df0..c70dd5087e59 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -9,6 +9,7 @@
 #include "pvr_fw_info.h"
 #include "pvr_fw_startstop.h"
 #include "pvr_fw_trace.h"
+#include "pvr_fwif_dev_info.h"
 #include "pvr_gem.h"
 #include "pvr_heap_config.h"
 #include "pvr_power.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h b/drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
similarity index 96%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h
rename to drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
index 168277bce948..9349eb9c390a 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef __PVR_ROGUE_FWIF_DEV_INFO_H__
-#define __PVR_ROGUE_FWIF_DEV_INFO_H__
+#ifndef __PVR_FWIF_DEV_INFO_H__
+#define __PVR_FWIF_DEV_INFO_H__
 
 enum {
 	PVR_FW_HAS_BRN_44079 = 0,
@@ -110,4 +110,4 @@ enum {
 	PVR_FW_HAS_FEATURE_MAX
 };
 
-#endif /* __PVR_ROGUE_FWIF_DEV_INFO_H__ */
+#endif /* __PVR_FWIF_DEV_INFO_H__ */

-- 
2.43.0

