Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D20606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=GwnjLXLF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8854010FAD7;
	Tue, 22 Dec 2026 13:05:11 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FF8010FACC;
 Tue, 22 Dec 2026 13:05:01 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCXica2371617; Tue, 22 Dec 2026 13:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=f
 Ezyui1QgG3kHH8RD/Uh1PJUiSu9jwti4G91anRFq5c=; b=GwnjLXLFTb7nKHGZi
 QPZm1qGD8z5m17Mg/tIhHF8kQng8+pFn4/qiR++Pt3qu+N+9wyZECuGSLs3ssQVZ
 siQFuggnLaTzIzu3cxU+RJ0dDa630c+0UjT+wcOYk20U17yFbhQ59WIfiVzNiuPd
 UQQVT8GWMKAMhhHhrucRtD/jjmya3BUckKdVVcQ98tnoQjLjwWV6ti+C0ic7KcU7
 F3zh+QCTXqeqjfU+btlYsdE02lxpJYpxwdjfTggJJgkP2djiDQaJlMRsZU2OL9jQ
 MhpZYem6fB6/goYLWJ+0gu/pctt7HefUEL3B8infiHkn53M5cVA34S1aw0bjkXRT
 DOPAg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj1qa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 13:04:54 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:52 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:38 +0200
Subject: [PATCH v4 3/7] drm/imagination: Make reset framework header
 arch-independent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-3-cc32bb84806d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=2641;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=ED0FaOq1eayfJg/CFhd8imNyS0njrln984jqJUgxtY4=;
 b=dPGe96ItKT6idzhmyKcQEjfzx4D8+KR2HtMYIl8fPZyaNw2SNnNYIm66oHFG6du84ZD87NuxP
 79wCopOirQFCZLY3ZE4BC2fsbnXmAaYK1QqSC6VtFYk/HIVIbGUMBzi
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: -v3Ebe1IcTgh8o8z3je_b7qLayEutJSa
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a7576 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=TZheWmTMPUmU5gFYX_UA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXz8soYBe9ktpF
 IBK62vKR3LTG81V9pa0A2Mwit11D5ntjfMO8sD3G37zfmrqU1AsM17IyPBIbaZviH3FMmQZcXoE
 /4uCngkcJvWTr8qNtXbBjmA/WTdrLmevU0ELoCbsj/Pblo6Q/by4BuOy1YUCIICQGg/ik0wL+xN
 aKZdi/dzT+9PFONzCk/mQPflFFJGRdYhc0TwgX1VQoneKbC3z6gnThY1342385eLnddIikjiAqL
 OJOZcg00Ev0EAC9so93Rz5FqrUh6OWT88rccJ4QnnAiu8r7OAbp47U8XNY9tVVhyDq4kFVpMSDS
 uEQVUB6MKDIZxFu2YOH+zN1/ejw4H671P5oWiN2QWiEIvbZQF/KejM3KSQt+TYCIKF0f4ivE9J4
 52H09am/XxRMidS03y8niKbOrlDUkhXyM+yQncwnqvAA5LqDz1zBGKEfP8v+E9caXysRCLXH3xC
 iuUlmaGL6lVnZM/3jhw==
X-Proofpoint-GUID: -v3Ebe1IcTgh8o8z3je_b7qLayEutJSa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX4KFDnsx3E65N
 kSTOXyZeM7HBOMt3r3Pd8fg4B+VP/u6+0eWTyFA7P2VIA76PvcFTmjJMEVvKHJAscG9Bf4hcOX6
 sCFoOtMpv19TPM8GPvEwnlSAiwSzcZI=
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

