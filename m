Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC27606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Pm14SfdM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B01A410FACA;
	Tue, 22 Dec 2026 13:05:29 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC93210FAC9;
 Tue, 22 Dec 2026 13:04:59 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCXicZ2371617; Tue, 22 Dec 2026 13:04:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=8
 nGpWjEcGgE9YNkqOvamvbY+4PDs9yHuxm5tElPMtS4=; b=Pm14SfdM6/anMq2rm
 nRKdYKSiZW9dQdfKkfylqgjH3lDC4ITnwmeOFTjcDyC0bt+ELtpWAMnj9E3fcUWK
 MGNESwDeLLeE0aVj72iOKMFh/Aa7FHfWwtmqI8WMiATpVUD8wAY3KwGXMcgIB53A
 COkph9Jn7S8tySFjmcx161KLTYbOoAD8uD8lh7dRheuVSC76EtPbBFT9n34JfXd0
 QvjLpGhSOPiUkNaPAdxId6EdUvpfQXwJHxdksrfySEbpKpOPRrCUNXURV06m3k8p
 Z9pZ6LmK6alnC4idg2Z6hdCHQnw7PmpM9+lMwNNzMpUlmWkEar9tCwX63Eo9SuRM
 ah2JQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj1q8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 13:04:51 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:49 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:36 +0200
Subject: [PATCH v4 1/7] drm/imagination: pvr_rogue_fwif_dev_info.h rename
 to be more generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-1-cc32bb84806d@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=1725;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=CFrhb+cJRi00IP6PGxgYoIeAZQ0Mz0inxD847IQ8Kf4=;
 b=UXVK6teuo8Cy7Q8J12cns4QflLPoBFxkZ5K+36V3sFV+HeYX7tpQjL7m+7Gg1gLNp8RN+2WYM
 NwiAIs6MXpGCXsFalMRUTISNox87gmogoYm9Gh5CI8S5hQa9L47Hd01
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: EoPWh7Aqw86DLf_sDgj5ueeDV8_XhSAj
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a7573 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=E2cv1gq3OviZEqndG_UA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXyrjcCIxh7qdh
 LLLBp4HWTLUaHfj/gaZ3vaiX1EIEGYtflNoCV5/3Pw3PqfqjfWol4QATdm2wcJFlv59frQ6qXgn
 rp6K7Yh5XLfPMrCOFfWozJdPrHKzkXxF5G7VyGZSqFnnucOJe/QUKHfFkMXtAGjGA8jBVefVkjN
 gN31SAoWrWByEk67M1NRsdLUddmgwadNAcTKZXnE/rrF0TUHiNZxPIdei5R9P06tr5CoVeez1RN
 BR7ayex3OcV6D2HdqpS+goSietA00iMWuCiDxojYIu4EePrsabi1u8UavGh6/hEa6Goh/S0nHVb
 ZAAQUD6LT6y6cFqBOgFls4V+TjgGt9Q7/i0Wvdvh3LLJ+LQ8E2GesL2omt3lID1IczD+j/rrYIH
 rO2TPYNLCMhm0bbMOKy5VTFMlNBv9ksljD7pElVjDiHpXYS4+nQnmnKoW+Wvo5IroXoXBAZy5tX
 yl08McMGE5c6HPFQWMg==
X-Proofpoint-GUID: EoPWh7Aqw86DLf_sDgj5ueeDV8_XhSAj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX7peXq+gKAy6N
 zDV22CHY7uj5I1W2Zv4LzjHPI0H8wzIkLkinW2JhMjHPei7K2Jb02VDSKBksLRoP8cgmJlQjbu/
 uIjzhFTCMfoncgbN2oQHC9HlVKXHnb8=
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
 .../imagination/{pvr_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h}  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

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

