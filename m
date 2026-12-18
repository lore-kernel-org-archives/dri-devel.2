Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27BC606A6B5
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=yM99YJuy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDA9A10F22D;
	Fri, 18 Dec 2026 15:12:43 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BEC710F055;
 Fri, 18 Dec 2026 15:12:32 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BIEMmJ0439798; Fri, 18 Dec 2026 15:12:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=M
 cx3MWCrCzItBo2ypFVDT37UmR/McWC4GBiSQMEqYcs=; b=yM99YJuyA9IKAMjaW
 FmLOfYnmnnzumk83k1CaIGOyuA2zLTQ36maLRvi2i4SB6XYAN0dMjjjAxRdekfOI
 2o85RHj3VFn/CLKefzlAfZ7RI7IG0R9xhUdlvryFJmI/vsJP1kykaTlDTpLUYVMl
 1oGQE2Xny7mxvQdDpE4x7Z/0VpjtkpTBGj4I4aQRyFsXzssiVXfqgPjuH/AndrMO
 BHCYsVv7WJxHxWQXquacCU5Z4zfpqNMsLlM/w3Jiksw9FyE31XMC+sPK6ultOGj8
 mlKxT+uKAgzSy5Gu5hJBeXFmKaEmpMhmkvqUP2VMPcuujdH1i19t6MtDmmHODDkO
 ZVKJg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwn6gp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Fri, 18 Dec 2026 15:12:17 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 15:12:14 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 18 Dec 2026 17:11:57 +0200
Subject: [PATCH v8 3/4] drm/imagination: Improve some logging in error
 paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-b4-simplify-mips-pte-defs-v8-3-bd5a1860a5f1@imgtec.com>
References: <20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com>
In-Reply-To: <20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606728; l=2641;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2Auesd3vP7DfiluHbKUjiMnx6c4mXTzjicMutDVchtk=;
 b=mzdlXOMhRnGZHYdRmnWFofvWtrP+0bYpgV2JXxk4iM0K1KUVbH0i4X/iRM5TioFcJeI8ygR2Y
 K3k8MNIP4SgBjbl7ocufYDEJgs8IEfhLay0N9+rspcdSf0iMhDOtBtz
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b254d51 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=CNbiELROydHnTOGMemMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: hNm2-x2nM8AAvKGr2P7OjeVVuj5Yjhj3
X-Proofpoint-GUID: hNm2-x2nM8AAvKGr2P7OjeVVuj5Yjhj3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9ALqCGN2oPWp
 Pn676ejfih417PLEa0Ed+tw+dA+kLLnLXvV6Ojplw4di0bY1+s96L0vP1eK3kgT3N+dD2HGfTDL
 xGeHRPl4GbfSZs1LpLL/e3iSdn4Nrsy28PgIkoc+yrN3Vrfz+9olZ55t9Q+gB8i4KG2XPINvCSW
 kUXvyr5CJIhT6Bhz5okj5+tIVCOT5BY2KE676U1ucIxB4m7mLJ2c+9U48K6JQiIPNvkaAKUQn1I
 05coroNBR8IeQIVYQiaqEDJNYKGTJ0E0YNQ8FrTB58Sf3hR23vP6N64YkDEl612sNzCpyoEVEQT
 +G+w6pbJufNZ6C2am6wPqUNgn5T0kPhLWQ631119iWIt3MvZMOkkyzW6o46Cw8tNmat48rFq7qk
 dGBS5dSS5/QAGSfcAzA3flBacHHN7eS4JTXCgV9yMZi5DsSuQMqjITd1K0XqwwROvBVyL7LZ0Hf
 SgMOnJD+YVtoHHRFGBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX8+1tR0RnlLbk
 oNWl3UFS6kdciEKS44DA+8hOu7EK7Czj3SybmyJb37xANg4MSz6HsLmr+WDaTZSoMmxYrbMUvws
 p4eJ08oenB9qWnMZV6XdUq7/slFyuj0=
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 3a8a357b658b..f1d1d01f3ce4 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -9,6 +9,7 @@
 #include "pvr_vm_mips.h"
 
 #include <drm/drm_managed.h>
+#include <drm/drm_print.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/slab.h>
@@ -279,8 +280,12 @@ pvr_vm_mips_get_pt_phys_addrs(struct pvr_device *pvr_dev, u64 *phys_addrs, u32 m
 	static_assert(PVR_MIPS_PT_PAGE_COUNT * PAGE_SIZE >=
 		      PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES * PVR_MIPSFW_PAGE_SIZE_4K);
 
-	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES)
+	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES) {
+		drm_err(from_pvr_device(pvr_dev),
+			"Minimum %d pages required for FW PT, but only %u DMA address slots were provided\n",
+			PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES, max_num_addrs);
 		return -EINVAL;
+	}
 
 	for (u32 page_nr = 0; page_nr < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES; page_nr++) {
 		/* Firmware expects 4k pages, but host page size might be different. */

-- 
2.43.0

