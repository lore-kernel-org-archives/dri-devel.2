Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFBF606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=jcfSyIkj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88D8C112894;
	Wed, 16 Dec 2026 13:04:31 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29D6D11288D;
 Wed, 16 Dec 2026 13:04:15 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BG6KoGv2765584; Wed, 16 Dec 2026 13:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=b
 dC5luIJ/e/bsjuILXLBPlGZd4Xvt8YXXWTIAbEYjF0=; b=jcfSyIkjCgPdJLAXn
 aBoszugIvES6ZmG0yx/hvB43RWNi9WX8GxIFWocJ2s1yrEgBIbcByhdmK7laPYAb
 S5KzgqKklg5SSmKS4uUDPqGGWYClNblpxp+0z/+R5IOqOPcktnicgx+QzGq6wGPk
 Q5Lr4fyFl92EqOU43NoQreb1G8l6P8rWJF2whQuN5t5IGN8MAla0CaFVNzPrKfw3
 1c2MdANXGl0FeitDEXLwzz7EZjhXKOZIgURDpaPuYzivXbkW+HPbeOoBd4GAbiJJ
 9rVNhRX7R2Xq+8tQ2svM814Mw9GYcp12/wAqEtkH0n26l1eRIgUdEx075pfC4kpV
 a9XgQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80bn7u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 16 Dec 2026 13:04:01 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 13:03:59 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 16 Dec 2026 15:03:24 +0200
Subject: [PATCH v7 3/4] drm/imagination: Improve some logging in error
 paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-b4-simplify-mips-pte-defs-v7-3-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
CC: <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Brajesh Gupta <brajesh.gupta@imgtec.com>,
 "Matt Coster" <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797426233; l=2637;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=LYZ2hT810jhST9kLVWqaVkxP76xM4r9kP+N9OVtcxMs=;
 b=9jnKFprSwwNBJ41z4MZi6wHUZANgw/2lLGxHBubAXFtVHKq2AKlreHkNX9MgVvuv2qV61bFOh
 cu7oRMl2bUJBVNQF0UGAULFmCk1EbThDHLMtfEioNXngQhekfUvPpvv
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b228c41 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=CNbiELROydHnTOGMemMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: yBxJhujqkme2r4wiRZgtJqbDjp-0nwbw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX8NB34HWCv58+
 2dfNZ1sn3cfX4iL7qeiNOpEcFbd2baWqnYFogv8z65vmrjYv+qEK8jdD1N656bxGUqCDdrr1gQm
 /9ShpMsLxR1rKzk2ljTunAk9LMQEHx0ip67XWkeRLalctH4LuEGp7Z9yRBY7zvk7+hjjS6C6goa
 3GGDWJTCBRXrwBj3zwgnLSuzqzdLmacvaN28btq2CzmVIzuMDAiD+H1e/hGxSAFgby8jx06Soo2
 qDzEP9k5WWZJPqMRsUeDaowAyXs6FlngDT1EcfMfKjYu1+j9qFaj9+hEDd5PquOkXVPzb8nLEen
 e1rR4Nbk2PkYBIQBKwyVle4aWjZ5GlPvUvkLHUKgSGzr3Hu5gNNVfwF85EIK+NwJjsOXowmoWi0
 8kOjfdemErlSSUHllyMhEjJRvFJccfdKQBCAUMLCuHsfFk0C95ToGUs96H0ajMtnmbbYTvzi2fQ
 6GW2GWNv0wkgDHyTygw==
X-Proofpoint-ORIG-GUID: yBxJhujqkme2r4wiRZgtJqbDjp-0nwbw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX+9sIK/hNt4v2
 XEP5VBAaZJSG4uug+csqLoJyMCxW5HL9bHO/1aoysckjiR6swvP6/rLXlBLtvZ0704bJlmsAKX8
 MuY6pHxo555BGT5Q9BMyZAgFRdgSKok=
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

From: Matt Coster <matt.coster@imgtec.com>

Add error messages for attempts to map an already mapped firmware
object, unmap an already unmapped firmware object, and provide too few
DMA address slots for the firmware page table.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
Reviewed-by: Alessio Belle <alessio.belle@imgtec.com>
Reviewed-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw.c      | 6 ++++--
 drivers/gpu/drm/imagination/pvr_vm_mips.c | 7 ++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index d620141b5df0..5bed98881713 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -1143,8 +1143,9 @@ pvr_fw_object_fw_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj, u
 	spin_lock(&fw_dev->fw_mm_lock);
 
 	if (drm_mm_node_allocated(&fw_obj->fw_mm_node)) {
-		err = -EINVAL;
-		goto err_unlock;
+		spin_unlock(&fw_dev->fw_mm_lock);
+		drm_err(from_pvr_device(pvr_dev), "FW object is already mapped!\n");
+		return -EINVAL;
 	}
 
 	if (!dev_addr) {
@@ -1210,6 +1211,7 @@ pvr_fw_object_fw_unmap(struct pvr_fw_object *fw_obj)
 
 	if (!drm_mm_node_allocated(&fw_obj->fw_mm_node)) {
 		spin_unlock(&fw_dev->fw_mm_lock);
+		drm_err(from_pvr_device(pvr_dev), "FW object is already unmapped!\n");
 		return -EINVAL;
 	}
 
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/imagination/pvr_vm_mips.c
index a2759c85302d..9bc24693ba18 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -9,6 +9,7 @@
 #include "pvr_vm_mips.h"
 
 #include <drm/drm_managed.h>
+#include <drm/drm_print.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/slab.h>
@@ -279,8 +280,12 @@ pvr_vm_get_pt_phys_addrs(struct pvr_device *pvr_dev, u64 *phys_addrs, u32 max_nu
 	static_assert(PVR_MIPS_PT_PAGE_COUNT * PAGE_SIZE >=
 		      PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES * PVR_MIPSFW_PAGE_SIZE_4K);
 
-	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES)
+	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES) {
+		drm_err(from_pvr_device(pvr_dev),
+			"Minimum %zu pages required for FW PT, but only %d DMA address slots were provided\n",
+			ARRAY_SIZE(vm_data->pt_pages), max_num_addrs);
 		return -EINVAL;
+	}
 
 	for (u32 page_nr = 0; page_nr < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES; page_nr++) {
 		/* Firmware expects 4k pages, but host page size might be different. */

-- 
2.43.0

