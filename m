Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECBD606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=XqnRwbE+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BF9410F0EC;
	Mon,  7 Dec 2026 09:09:50 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 881A910F0BF;
 Mon,  7 Dec 2026 09:09:39 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B76nCxu4107841; Mon, 7 Dec 2026 09:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=O
 I0h/+gYMKM6RjeLwuT08IVLPbQwYj0mzf3b1QPY+aM=; b=XqnRwbE+plKQG28Sf
 ugbPQnVrRDnHQM2rFCRh3Iv6v8mkgwRlUrNZix7ApEQ6F903PaDnMTg2jrYGcsiC
 oKnH7+AN08dt3bYOAZsj14M2LUPb4Xm6pD1FryAaGTYIAPCArUa54uwSup2Qqm2W
 85/xIAiViUL37vd9ETj1Wkr9LrQNfyR1qfwQnzUZ4QWymUkl/C3SuYKqf0I7lvRi
 gv9AatyXi5Ew7CIAt7mNeZFkyg3KCFpd5N7b9oA8KZ0PK6SngY5fnLHLqnMKhg7d
 ZTe9G2xztkUh0WzaikEhl2AT9pShJe9IlpG2gizS5rWbav4rf9luKgcQ4BKcX3F7
 y/EGg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jcbjy1c1w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Mon, 07 Dec 2026 09:09:24 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:09:21 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 7 Dec 2026 11:09:02 +0200
Subject: [PATCH v4 2/6] drm/imagination: Fix size of FW header members
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-b4-commonize-fw-segment-loading-v4-2-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <linux-hardening@vger.kernel.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796634557; l=1603;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=McPhJYMWaHSNYBY30ESGT/FXzprTV34a550dgvqJYr8=;
 b=SiTzP4+Y+zV5fM5JlUq0yJE9+CPbQH7nfmOwmhUNzybIyIolx3qlTzhm7k686Pm59LJkha94m
 zBQYlDiwxNTBia0smta6YQRC5rG602kkwDebztR3XwlL/DDUzPnWaLu
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: Gr8cw8Swfbs43R7KMtw4V-qjhA9T_P9r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6hkTBWd9vVpH
 gVZbcIvyczUan2K+EFV1HTghjbnrk9+aQlUGMcPA2kNg6c+yVTXWs9X/SvGLtbr5LPY5dOmbPsJ
 OIVNzsKrKCavWJA2x0xCoC+WHk9wmhWUHtdv+hVuxSA/VBdlnutsOpUI9YmSkuwv0jRQN+5anSv
 JuNMAo8KCkGVYr3NxZ55c5qmfSppRU1XWzw6MgoALBF+HggRZYg29yA9o6mW7ubt2Vi59ANWn17
 OJbLQb0gkeA+BOuXlRZ9D+v6uchmbbzcgdjdWhd7QBVztSoRA80J0NRnsah9rLCP7CNHFy0FNfC
 yPr1XN2oFm0tRBW73NBAfhto9CpFr+EtDFl0EjRkCaANIEFueELYw73gc+ZabYIUaBJV/zgbPYB
 3ZOoNMryp4l9yQiS5G8MI8cfwln2maZwEB89xV7JFTE0yo4/tTh/vjINrzsnYDYndeliWF3FteE
 PTUD9/1ely6OkR1gSJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX71be52mZZIKd
 yMV0r+epqcBO/OhxM4VOawrqL43D+Vr6YUNmoHx897X26WEOuyxXMuxpUZ2P9bAeow+R5wAEZKJ
 fTbfwZgKAshEiXzoLCdsqmqcHULyP88=
X-Proofpoint-ORIG-GUID: Gr8cw8Swfbs43R7KMtw4V-qjhA9T_P9r
X-Authority-Analysis: v=2.4 cv=GpfXaU1C c=1 sm=1 tr=0 ts=6b1677c4 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=HpawAPe0L0PUYI7duUAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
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

Don't use enum types directly in the FW header structures, since these are
not guaranteed to be the required 32-bits.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_info.h | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.h b/drivers/gpu/drm/imagination/pvr_fw_info.h
index c3639440610e..10c5abc840f8 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.h
@@ -17,6 +17,12 @@
 /* Maximum number of entries in firmware layout table. */
 #define PVR_FW_INFO_MAX_NUM_ENTRIES 8
 
+#define PVR_GPU_ID_FORMAT "%u.%u.%u.%u"
+#define PVR_GPU_ID_ARG_B 48
+#define PVR_GPU_ID_ARG_V 32
+#define PVR_GPU_ID_ARG_N 16
+#define PVR_GPU_ID_ARG_C 0
+
 enum pvr_fw_section_id {
 	META_CODE = 0,
 	META_PRIVATE_DATA,
@@ -104,10 +110,18 @@ struct pvr_fw_info_header {
  *                              section of the firmware image
  */
 struct pvr_fw_layout_entry {
-	/** @id: Section ID. */
-	enum pvr_fw_section_id id;
-	/** @type: Section type. */
-	enum pvr_fw_section_type type;
+	/**
+	 * @id: Section ID.
+	 *
+	 * Values are given by enum pvr_fw_section_id.
+	 */
+	u32 id;
+	/**
+	 * @type: Section type.
+	 *
+	 * Values are given by enum pvr_fw_section_type.
+	 */
+	u32 type;
 	/** @base_addr: Base address of section in FW address space. */
 	u32 base_addr;
 	/** @max_size: Maximum size of section, in bytes. */

-- 
2.43.0

