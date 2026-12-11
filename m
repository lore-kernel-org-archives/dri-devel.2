Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4F8606A6A8
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GLf25Dx9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFED9113535;
	Fri, 11 Dec 2026 17:35:40 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 34D0110EE3E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:35:34 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D0EBA15A1;
 Fri, 11 Dec 2026 09:35:30 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BB5573F7B4;
 Fri, 11 Dec 2026 09:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010533; bh=UejVxWR8J+JpdQhurOCBy1MOY34UT8AO5XP9vMCEq5Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=GLf25Dx9UHk09RIK3ksPsUAjnKLKnjHyhgi7HUA2jpsIPjHn46PG+u1zN/G9EgZD8
 Bqur2G+3mzOOiBtrWL3pO+uXmA9x/zpKUi13lHqxz/Kfz4Fs6X+BtxcUnpzZE8/wIJ
 nksJz941p/LPS8uDWWl2ZLK1Pqy9+5QhTNrlQKPo=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Florent Tomasin <florent.tomasin@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] drm/panthor: Move to a dynamic allocation for groups
 and streams
Date: Fri, 11 Dec 2026 17:35:04 +0000
Message-ID: <20261211173508.259296-2-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211173508.259296-1-liviu.dudau@arm.com>
References: <20261211173508.259296-1-liviu.dudau@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The upcoming new firmware interface increases the number of groups
available so we need to switch to a dynamic allocation for the
interface structures.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_fw.c | 66 +++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index b4c234f3d3ea4..e12babaf408f8 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -216,6 +216,9 @@ struct panthor_fw_section {
 #define CSF_STREAM_CONTROL_OFFSET		0x40
 #define CSF_UNPRESERVED_REG_COUNT		4
 
+#define GROUP_REGISTERED			XA_MARK_1
+#define STREAM_REGISTERED			XA_MARK_1
+
 /**
  * struct panthor_fw_iface - FW interfaces
  */
@@ -224,10 +227,10 @@ struct panthor_fw_iface {
 	struct panthor_fw_global_iface global;
 
 	/** @groups: Group slot interfaces. */
-	struct panthor_fw_csg_iface groups[MAX_CSGS];
+	struct xarray groups;
 
 	/** @streams: Command stream slot interfaces. */
-	struct panthor_fw_cs_iface streams[MAX_CSGS][MAX_CS_PER_CSG];
+	struct xarray streams;
 };
 
 /**
@@ -300,10 +303,16 @@ panthor_fw_get_glb_iface(struct panthor_device *ptdev)
 struct panthor_fw_csg_iface *
 panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot)
 {
+	struct panthor_fw_csg_iface *csg_iface;
+	unsigned long csg_handle = csg_slot;
+
 	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS))
 		return NULL;
 
-	return &ptdev->fw->iface.groups[csg_slot];
+	xa_lock(&ptdev->fw->iface.groups);
+	csg_iface = xa_find(&ptdev->fw->iface.groups, &csg_handle, MAX_CSGS, GROUP_REGISTERED);
+	xa_unlock(&ptdev->fw->iface.groups);
+	return csg_iface;
 }
 
 /**
@@ -317,10 +326,19 @@ panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot)
 struct panthor_fw_cs_iface *
 panthor_fw_get_cs_iface(struct panthor_device *ptdev, u32 csg_slot, u32 cs_slot)
 {
+	struct panthor_fw_cs_iface *cs_iface;
+	unsigned long cs_handle, max_ifaces;
+
 	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS || cs_slot >= MAX_CS_PER_CSG))
 		return NULL;
 
-	return &ptdev->fw->iface.streams[csg_slot][cs_slot];
+	cs_handle = csg_slot * MAX_CS_PER_CSG + cs_slot;
+	max_ifaces = (MAX_CSGS + 1) * MAX_CS_PER_CSG;
+
+	xa_lock(&ptdev->fw->iface.streams);
+	cs_iface = xa_find(&ptdev->fw->iface.streams, &cs_handle, max_ifaces, STREAM_REGISTERED);
+	xa_unlock(&ptdev->fw->iface.streams);
+	return cs_iface;
 }
 
 static bool panthor_fw_has_glb_state(struct panthor_device *ptdev)
@@ -893,19 +911,23 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_idx);
-	struct panthor_fw_cs_iface *cs_iface = &ptdev->fw->iface.streams[csg_idx][cs_idx];
+	struct panthor_fw_cs_iface *cs_iface;
 	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride) +
 			   CSF_STREAM_CONTROL_OFFSET +
 			   ((u64)cs_idx * csg_iface->control->stream_stride);
-	struct panthor_fw_cs_iface *first_cs_iface =
-		panthor_fw_get_cs_iface(ptdev, 0, 0);
+	u32 idx;
+	int ret;
 
 	if (iface_offset > shared_section_sz ||
 	    sizeof(*cs_iface->control) > shared_section_sz - iface_offset)
 		return -EINVAL;
 
+	cs_iface = drmm_kzalloc(&ptdev->base, sizeof(*cs_iface), GFP_KERNEL);
+	if (!cs_iface)
+		return -ENOMEM;
+
 	spin_lock_init(&cs_iface->lock);
 	cs_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
 	cs_iface->input = iface_fw_to_cpu_addr(ptdev, cs_iface->control->input_va,
@@ -918,7 +940,10 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 		return -EINVAL;
 	}
 
-	if (cs_iface != first_cs_iface) {
+	if (csg_idx >= 0 && cs_idx > 0) {
+		struct panthor_fw_cs_iface *first_cs_iface =
+			panthor_fw_get_cs_iface(ptdev, 0, 0);
+
 		if (cs_iface->control->features != first_cs_iface->control->features) {
 			drm_err(&ptdev->base, "Expecting identical CS slots");
 			return -EINVAL;
@@ -930,6 +955,12 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 		ptdev->csif_info.unpreserved_cs_reg_count = CSF_UNPRESERVED_REG_COUNT;
 	}
 
+	idx = csg_idx * MAX_CS_PER_CSG + cs_idx;
+	ret = xa_err(xa_store(&ptdev->fw->iface.streams, idx, cs_iface, GFP_KERNEL));
+	if (ret)
+		return ret;
+
+	xa_set_mark(&ptdev->fw->iface.streams, idx, STREAM_REGISTERED);
 	return 0;
 }
 
@@ -951,16 +982,21 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 				  unsigned int csg_idx)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
-	struct panthor_fw_csg_iface *csg_iface = &ptdev->fw->iface.groups[csg_idx];
+	struct panthor_fw_csg_iface *csg_iface;
 	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride);
 	unsigned int i;
+	int ret;
 
 	if (iface_offset > shared_section_sz ||
 	    sizeof(*csg_iface->control) > shared_section_sz - iface_offset)
 		return -EINVAL;
 
+	csg_iface = drmm_kzalloc(&ptdev->base, sizeof(*csg_iface), GFP_KERNEL);
+	if (!csg_iface)
+		return -ENOMEM;
+
 	spin_lock_init(&csg_iface->lock);
 	csg_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
 	csg_iface->input = iface_fw_to_cpu_addr(ptdev, csg_iface->control->input_va,
@@ -987,6 +1023,11 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		}
 	}
 
+	ret = xa_err(xa_store(&ptdev->fw->iface.groups, csg_idx, csg_iface, GFP_KERNEL));
+	if (ret)
+		return ret;
+	xa_set_mark(&ptdev->fw->iface.groups, csg_idx, GROUP_REGISTERED);
+
 	for (i = 0; i < csg_iface->control->stream_num; i++) {
 		int ret = panthor_init_cs_iface(ptdev, csg_idx, i);
 
@@ -1506,6 +1547,8 @@ int panthor_fw_init(struct panthor_device *ptdev)
 	init_waitqueue_head(&fw->req_waitqueue);
 	INIT_LIST_HEAD(&fw->sections);
 	INIT_DELAYED_WORK(&fw->watchdog.ping_work, panthor_fw_ping_work);
+	xa_init_flags(&fw->iface.groups, XA_FLAGS_ALLOC);
+	xa_init_flags(&fw->iface.streams, XA_FLAGS_ALLOC);
 
 	irq = platform_get_irq_byname(to_platform_device(ptdev->base.dev), "job");
 	if (irq <= 0)
@@ -1547,11 +1590,14 @@ int panthor_fw_init(struct panthor_device *ptdev)
 
 	ret = panthor_fw_init_ifaces(ptdev);
 	if (ret)
-		goto err_unplug_fw;
+		goto err_destroy_ifaces;
 
 	panthor_fw_init_global_iface(ptdev);
 	return 0;
 
+err_destroy_ifaces:
+	xa_destroy(&ptdev->fw->iface.streams);
+	xa_destroy(&ptdev->fw->iface.groups);
 err_unplug_fw:
 	panthor_fw_unplug(ptdev);
 	return ret;
-- 
2.56.1

