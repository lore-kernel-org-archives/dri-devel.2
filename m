Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CCB606A33E
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=hLO0oPF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F0F411205E;
	Wed,  9 Dec 2026 08:31:08 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9B95112050;
 Wed,  9 Dec 2026 08:30:55 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B95Om8k763027; Wed, 9 Dec 2026 08:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=f
 Ezyui1QgG3kHH8RD/Uh1PJUiSu9jwti4G91anRFq5c=; b=hLO0oPF6Pz5gR8P9K
 sIiz22XUhAbzgyCZp6li+y2rYx1W85F1SL7YozVDEW0wb4aDyOYNK64Noohv2JiO
 inGDZzp+p/Ssxo+wi5tVgNMYU10kfyvyYpcaZttSaVhrAUtGwz+/LcjgKJFdmOrp
 S2o12yE1S0z8YFci1u3sxxTDvvO7twO7ODguo/mf/qL0C3dNRJRSZZgZMQHZhsO/
 uQLRT90dHxMJ7c1JzLO+t6huZBwKaShBnSVnCdg41zPRChvEsRyzoRd+V0kiMZ2K
 6qZ3VY6GDdGvfplEC9S9odB3/Gqztz/q9cjPa5Wj/dtlGwq4SM88KhIT7fROGcwt
 52W6Q==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff188n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 09 Dec 2026 08:30:49 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:30:47 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 10:30:27 +0200
Subject: [PATCH 3/5] drm/imagination: Make reset framework header
 arch-independent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-3-29dcdbe2042b@imgtec.com>
References: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
In-Reply-To: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796805043; l=2641;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=ED0FaOq1eayfJg/CFhd8imNyS0njrln984jqJUgxtY4=;
 b=Lvsgs6wWG7rRLbKlHmqa8SL6LYqDeCv+7csFMuOtO8nWDZpMQYyLomrRwLIa6FMpCSZ+RcFWe
 BB8SMJdvOMJAo+W1bHEKle3DSfCVQILtsd3hUqsy2vnqfwLpqTB98rG
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1911b9 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=TZheWmTMPUmU5gFYX_UA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX768wfNJw1lzC
 6WSaqD/SMamTye+NGuRFLDu+pxhTMfOHAAYKimoYgQtI2jiWcfqCpFPEg8Uit6o74rNeFTGLWg+
 CNjviZChSbgz8tPOSV6X4JPtoBpu28tFrB6Wms7Tq+siRCZyY9ab6avrCK93cGcZZGOzfh1Je5z
 dBoZq6d0KbF27S3k5S1ZyRiAYqfh6X0duDTrbjUpkzyohEx10IdOVdMdf9GX2KqKxmwovoqvEf/
 D3ieIBtYPjgfuDEHMScsyRdB44DgehhsrS2ZJ78XUby5yn21QZvD90/7pcIhgcaik4ieBpa9D76
 t1Z1/PFd7JQZPAQn8EXIr+Vkw/EN1FhoZe7FrT0VxFEIi+x2bD74Z5on/2Z7Jk9AVp8BLrZe2lg
 7tCVVultleXsAnfPEJjbLaNxHCvz3/uqxtDcw0ufvrBlnAJ2aDlAh5Ufie0RT0MeMVdvoiUiqv0
 kaGnyYcpf6HmOmy3kfw==
X-Proofpoint-GUID: WJ1-rMOdLpCeqagD0-_UX74gJ_UOqyg0
X-Proofpoint-ORIG-GUID: WJ1-rMOdLpCeqagD0-_UX74gJ_UOqyg0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX7ZpXoxQfdh/y
 noaw5Dt0BMiPV+0uMmblvcvSHeQ2KrEBGSxWGmh4XCLdOaD/ZSiXAY7mLDS/WV/LXB7T+N/TqAL
 rIGMcxqghKid7tDxQ0rOXFnmvqridog=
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
 drivers/gpu/drm/imagination/pvr_context.c                |  2 +-
 ...e_fwif_resetframework.h => pvr_fwif_resetframework.h} | 16 +++++++---------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 4ef1ef4744dd..db3fb0015f91 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -6,11 +6,11 @@
 #include "pvr_device.h"
 #include "pvr_drv.h"
 #include "pvr_fwif_common.h"
+#include "pvr_fwif_resetframework.h"
 #include "pvr_gem.h"
 #include "pvr_job.h"
 #include "pvr_power.h"
 #include "pvr_rogue_fwif.h"
-#include "pvr_rogue_fwif_resetframework.h"
 #include "pvr_stream.h"
 #include "pvr_stream_defs.h"
 #include "pvr_vm.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h b/drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
similarity index 50%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h
rename to drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
index 1db1f4c532bc..f39a0632f2a6 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
@@ -1,15 +1,13 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_FWIF_RESETFRAMEWORK_H
-#define PVR_ROGUE_FWIF_RESETFRAMEWORK_H
+#ifndef PVR_FWIF_RESETFRAMEWORK_H
+#define PVR_FWIF_RESETFRAMEWORK_H
 
 #include <linux/bits.h>
 #include <linux/types.h>
 
-#include "pvr_rogue_fwif_shared.h"
-
-struct rogue_fwif_rf_registers {
+struct pvr_fwif_rf_registers {
 	union {
 		u64 cdmreg_cdm_cb_base;
 		u64 cdmreg_cdm_ctrl_stream_base;
@@ -18,11 +16,11 @@ struct rogue_fwif_rf_registers {
 	u64 cdmreg_cdm_cb;
 };
 
-struct rogue_fwif_rf_cmd {
+struct pvr_fwif_rf_cmd {
 	/* THIS MUST BE THE LAST MEMBER OF THE CONTAINING STRUCTURE */
-	struct rogue_fwif_rf_registers fw_registers __aligned(8);
+	struct pvr_fwif_rf_registers fw_registers __aligned(8);
 };
 
-#define ROGUE_FWIF_RF_CMD_SIZE sizeof(struct rogue_fwif_rf_cmd)
+#define PVR_FWIF_RF_CMD_SIZE sizeof(struct pvr_fwif_rf_cmd)
 
-#endif /* PVR_ROGUE_FWIF_RESETFRAMEWORK_H */
+#endif /* PVR_FWIF_RESETFRAMEWORK_H */

-- 
2.43.0

