Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2506606A33B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=cPLKGz/u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2A16112052;
	Wed,  9 Dec 2026 08:31:04 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9838E11204F;
 Wed,  9 Dec 2026 08:30:54 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B98AXu81067998; Wed, 9 Dec 2026 08:30:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=P
 E4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=; b=cPLKGz/us7U7ReOy8
 6hhI2UXxvGzM0Hy7n9g6m5j0WlqnxGTE06TQzFwZ6/yQpiQTMKM1AKsj8+42O70r
 8v4doVg+MO/B95OCom67dh4anF3qi6hXa7y5764VcGylhNBiFWtcEHUpU9p2utpr
 MwgwGy7WNZ0uyNl85s8MFlDzJR+3G23qvI9Ejrfmho3Gmx9+YSQKleOPEcnNVg3j
 IRcNq3bgvvh8AXm8vhY3JLA7GpLxKRqQGMhq6rO3lJc9dl6R8B/XFLAs/2ix2HSk
 7CjWkVYSdohq05Hy+pIsmSrs+3qNmCr+mgqWJJ1kiluuJfeQJsZzZaIwVhFr193o
 cv26Q==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff188m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 09 Dec 2026 08:30:47 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:30:46 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 10:30:26 +0200
Subject: [PATCH 2/5] drm/imagination: Make common firmware interface header
 arch-independent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-2-29dcdbe2042b@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796805043; l=2514;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=rHl3ltm3EhF4Nj5cv0aFDhx8psWw3qMGrFoEECp7JQk=;
 b=9MmnqtX74Gn0Pw+RO734T0V+KlFonYfmbZIWncoXmK8hBSzhqnw9Xb+Cgls+HjA6p4t9OxfCq
 v4ZAQrBetdEDXqIvz7u89FRaTJ4CppW3x1y4tsNnwxTWc3Z6eXNsE7e
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1911b7 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=dqRXL2eRIRetNl9ipnQA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXyJ7zaymECy+j
 3rA1r8bTLP5NDrgv6yPJRNRGdHtl/OWKloYuGXdQwwm8Vb8L7wc/BTz1A1PDf0NU9uwVP6oD+us
 GpvVz+N0KKJ+P7ZqUGqqmpLEfBiVRvOVd1oDg+jqGLUDKnqE1F4cE6E36SBhXwT6PjTcla6zRDX
 DCaV9O9ByW8gPDUv/Pcq+Z/bQTCylgvNNo2aTUFoAuSwVbkpdNiKBlQgVI33wNCaBkJn1Di5Rfy
 B08n7iZoAfuWURaUb98LKbRv3Tfguk/PybxqcWOLWLNuzMntR6249B6sxCO/uQTys20+EBTDgZg
 EVxcKj0nAn7wxzhYJcG0W5+Eacl/jRR7olhco59rNqfB3rFNp/+/gto794Zw+yP7oSyCA2IXmso
 F1O7JV5xyPbdCvtJad6bld2WnYlNjjNpZVIMIFGAp/BQzbyv2JkzeEfPlXRskzTmDNKbG8fqk+s
 VwjSi93GaVdarW4c4/w==
X-Proofpoint-GUID: UcL3mV5ZGCqKPe9YTouyEG7WCjMeS6LC
X-Proofpoint-ORIG-GUID: UcL3mV5ZGCqKPe9YTouyEG7WCjMeS6LC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX8YSebNeQonVU
 +76ghhynG2HyJpJd3Wsw88l0WQABpbl0aSFRM2cwAQZwZHTLXGkIPCqgN9VtusPWiyESgzBozuX
 fMfZ4gQ5cuRYiOjz59yoloXRaORQpao=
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

