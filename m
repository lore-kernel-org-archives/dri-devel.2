Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C34606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VffkmUgy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E35E10EA7F;
	Wed, 16 Dec 2026 21:48:30 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010006.outbound.protection.outlook.com [52.101.85.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A67D10E9DE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:48:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D67Bmadmk+Axz+2TZ/KBhwClH5ecjuUsNQDipxqBZ2vG4bMsOGM6xjOt7FEQac/Zi2WZohhvRca3NZvctUN6CBkM2R+olEU+H6GYa6OJmycCRBfKICW83DtZ4M5GoV/yuik2iR1A1Z+GPZmJWFa9j8ueERSJ65NfvNY81qOftqxq7Mve5NjmxlQFd/I0BKYMruLT8VEmHVOMZnr/M7cgybZH1UuLyadlPJ1i03KgzRNuBxa9FAKwfiUjyxs+SPfDaSwGpDnE7s8GD8Q4pcSNgmBbNJJnc4cK7FoGgyAyUCEStUeIVEJ4Pjf9eOnCfjEmKx3Ii+Babpn3XKEFa+/pOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gH1FObxscK65Skbym60DG1tuoxdc/47QmOfAgtAqUqU=;
 b=Zk/A2cU2ypdbiSNpMBMImCa0tQlbWcdIZ/qdLo+Mfk4tTUkGHX1WD76zyUGSVlhQexr4M7onOnW+BvdVtAlsUtsJvrqoBixDkKoa4wtfjQ65tLuIs1EHjzSElZenWcYNYX/+OTKLY1CilTDejCNh+rKFRJQ2mpb+mD8RXR61R0FXdyjdo65cggXx/k2roZ7indGJymiy1BC6Vxt/d8A55lsQ5UXrBW4CG2a8/LzM0eFwMp7/lmndby0PfMNO17FJl1KA3UN9kj/+wAM08uiyduhTJ5r/fZVaNgOrtSC9GiTKsyycCsT3/62zkeHMZNNHRKkcS7pR6hGuIAGd6FTbVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gH1FObxscK65Skbym60DG1tuoxdc/47QmOfAgtAqUqU=;
 b=VffkmUgyD/sj8Bgwipis06lkUS0DI9fEjIKhiX5h4DdVqEOn6gLai5mmKeiAWFQw2P5LEGnficA0rS5NFAy9UnXi49s1u/vyqGSOYE/5+7Npm/5pDZaE0cqhP+W/N/RuZqwHBDegoiO7fgTAvM8PB0gd1xqu1mMiHQ51F64/O00=
Received: from CH0PR04CA0008.namprd04.prod.outlook.com (2603:10b6:610:76::13)
 by BN7PPF48E601ED5.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6ce) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 21:48:17 +0000
Received: from BL2PEPF000352D2.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::6c) by CH0PR04CA0008.outlook.office365.com
 (2603:10b6:610:76::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 21:48:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352D2.mail.protection.outlook.com (10.167.254.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 21:48:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 15:48:12 -0600
Received: from xsjlizhih51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 15:48:12 -0600
From: Lizhi Hou <lizhi.hou@amd.com>
To: <ogabbay@kernel.org>, <quic_jhugo@quicinc.com>,
 <dri-devel@lists.freedesktop.org>, <mario.limonciello@amd.com>,
 <karol.wachowski@linux.intel.com>, <max.zhen@amd.com>
CC: Lizhi Hou <lizhi.hou@amd.com>, <linux-kernel@vger.kernel.org>,
 <sonal.santan@amd.com>, <stable+noautosel@kernel.org>
Subject: [PATCH V1] accel/amdxdna: Flush buffer caches after faulting user
 mappings for a job
Date: Wed, 16 Dec 2026 13:48:07 -0800
Message-ID: <20261216214807.1622207-1-lizhi.hou@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D2:EE_|BN7PPF48E601ED5:EE_
X-MS-Office365-Filtering-Correlation-Id: 5351e1f5-ba65-48bb-5e46-08df5bbe4b09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|5023799004|6133799003|18002099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dcfA4WsO7o61vbAe+eSfvHfOUtb9+VKYmEp44Bp74DsH1V4G4JJhi9sv7xS7peo65Or/gBxnBCuDJ5fNe5ZY2hRCOmOq4udVOxabyD7TFTjzOt+JO2/Eg9eTOG7DaRnM9ZWRQk9PBAX8BRD4mkovKC/lxtO7txnpCNaZS92DAn6DtuBeAohUCp4RKRw0rZGLJ4diam76yA3Umi5cujiBnO5D/HbvOyllE4QU2/7I+Y573+vjqTpbuTmvpNolqrZlL51JQqHep0dmuZOu/ldoKMKJdRzqN0aTICtwpviWYoDEdfhi1J/Q24dXpLDvU8+2EjAPOf+oc390Hoas07rxMGWQRVxX8qqewNZbnaIhJmcpx1klQFrjDgnXfTXzBcYnWAi94cuYYlzMBF8q/PBP3OCLXTRczO97rS5v8wFzUoiPbRq1WdWtwoG+rvKziYUfvZQyXgDjlQj1SbXQDG8qSlB9CQbJwXMAiwa9yYMj6hXLOdsEdrq8aFi48hHgiR7c+xFTQzBVwcH0Boa2BbS/yV5UH9oTtYgy/8moLLLsbpJyD70sPW3RC/c+6CSiud+UbD7eYhfkEajHYtEQTTsT/lHWOsUGN6ujjypySTpZq9Rq+QMb5eN3uc7uNioZcr9gXJZ/hQPcDt4FRs06wNSdtgRPKP4T9sP3qbKs0YbgKnhhG9wyv+aUQyKPuOTxAaoMhMx7uO7utb2qdawuTxtgvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3JGKlLkPsnjH7mF9B8S5/sHOLUv7ut7HzcaYUK++W9GAMHWylydV66OhbqKlRYmEAbNBE80uWu9uYhbg45mH2/Gt9PQKBBFCmm4ucv0RFQqvpqWzBnmZ/kFKOL05pwHr26iMVSUTKy6UN5rBzVfPRAgujTyl+FSqBw2q3TQY1D50turOasu5uZH1M8zYHw1xoT7m9LDeyTznnOLvKiDuIwUZm2sJqVBW4dmMtM3Yj4hvYF6xV0LcdLJ+wn+ilMkdinVLzbjVx4a+eZ2jEuzYgIduIWARNqWCWrwwlW045tlgjN36NhuiMgWMmLx5RgBbe8WyRU8uJKyL0gyAvdKXpnhEF9HEZx+5dT1IW9uQhDSfoCbujWgrqkwiigIlBChFZDGSe/D9JQfGd8bB2wap2rVJP38KUWEgMoIyoy5rXgaPcJVB6xsO4sQQrhWYe1oA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:48:17.0276 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5351e1f5-ba65-48bb-5e46-08df5bbe4b09
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF48E601ED5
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AIE2 device requires the driver to flush buffer caches before
accessing buffers.

Flush the pages of a user mapping after faulting them in.

Fixes: ac49797c1815 ("accel/amdxdna: Add GEM buffer object management")
Cc: <stable+noautosel@kernel.org> # requires 41b5458595c6, unlikely to happen in most cases
Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
---
 drivers/accel/amdxdna/amdxdna_gem.c     | 174 ++++++++++++++++++++----
 drivers/accel/amdxdna/amdxdna_gem.h     |  18 ++-
 drivers/accel/amdxdna/amdxdna_pci_drv.h |   5 +
 drivers/accel/amdxdna/npu1_regs.c       |   1 +
 drivers/accel/amdxdna/npu4_regs.c       |   1 +
 drivers/accel/amdxdna/npu5_regs.c       |   1 +
 drivers/accel/amdxdna/npu6_regs.c       |   1 +
 7 files changed, 170 insertions(+), 31 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55aea..ebabbccd6ef2 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -14,7 +14,10 @@
 #include <linux/dma-direct.h>
 #include <linux/dma-resv.h>
 #include <linux/iosys-map.h>
+#include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/swap.h>
 #include <linux/vmalloc.h>
 
@@ -165,9 +168,19 @@ void amdxdna_gem_heap_free(struct amdxdna_client *client, struct amdxdna_gem_obj
 	mutex_unlock(&client->mm_lock);
 }
 
-void amdxdna_gem_destroy_obj(struct amdxdna_gem_obj *abo)
+/*
+ * Undo amdxdna_gem_create_obj(), for the callers which do not own the memory
+ * of the BO and cannot call amdxdna_gem_destroy_obj().
+ */
+static void amdxdna_gem_fini_obj(struct amdxdna_gem_obj *abo)
 {
+	mutex_destroy(&abo->fault_lock);
 	mutex_destroy(&abo->lock);
+}
+
+void amdxdna_gem_destroy_obj(struct amdxdna_gem_obj *abo)
+{
+	amdxdna_gem_fini_obj(abo);
 	kfree(abo);
 }
 
@@ -244,6 +257,8 @@ static bool amdxdna_hmm_invalidate(struct mmu_interval_notifier *mni,
 
 	down_write(&xdna->gpusvm.notifier_lock);
 	mmu_interval_set_seq(mni, cur_seq);
+	if (abo->mem.faultable)
+		WRITE_ONCE(abo->mem.map_invalid, true);
 	/*
 	 * Flag the mapping as gone before the wait below, so that a submission
 	 * racing with the unmap does not try to fault it in again.
@@ -293,15 +308,74 @@ static bool amdxdna_umap_stale(struct drm_gpusvm *gpusvm,
 			       struct amdxdna_umap *mapp)
 {
 	/*
-	 * The pages of a BO whose mappings mmap() populated upfront are never
-	 * faulted in. Neither are the ones of a mapping which is gone: device
+	 * The pages of a mapping which is gone are never faulted in: device
 	 * accesses through it are rejected by the IOMMU, so there is nothing
 	 * to fault in for it.
 	 */
-	return mapp->abo->mem.map_invalid && !mapp->pages.flags.unmapped &&
+	return !mapp->pages.flags.unmapped &&
 		drm_gpusvm_pages_read_retry(gpusvm, &mapp->pages, &mapp->notifier);
 }
 
+#define AMDXDNA_FLUSH_NPAGES	512
+
+/*
+ * amdxdna_umap_flush() - Flush the CPU caches over the pages of a mapping
+ *
+ * What this covers is the content the fault itself produced, which the kernel
+ * wrote on behalf of the application: a zero page, the copy of a COW break, a
+ * page read back from the page cache. The application cannot flush those, they
+ * do not exist until the fault. What it writes into the buffer afterwards is
+ * its own to flush, and it needs nothing from the driver to do so: the memory
+ * is its own and CLFLUSH is available to it. A BO is therefore not flushed
+ * again on every submission, only when a fault made new pages present.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int amdxdna_umap_flush(struct amdxdna_umap *mapp)
+{
+	struct mm_struct *mm = mapp->notifier.mm;
+	unsigned long addr = mapp->start;
+	struct page **pages;
+	int ret = 0;
+
+	pages = kvmalloc_objs(*pages, AMDXDNA_FLUSH_NPAGES);
+	if (!pages)
+		return -ENOMEM;
+
+	/*
+	 * Nothing can reach the mapping once the address space is gone, the
+	 * notifier has either run or is about to.
+	 */
+	if (!mmget_not_zero(mm))
+		goto free_pages;
+
+	while (addr < mapp->end) {
+		unsigned long npages = min((mapp->end - addr) >> PAGE_SHIFT,
+					   (unsigned long)AMDXDNA_FLUSH_NPAGES);
+		long got;
+
+		mmap_read_lock(mm);
+		got = get_user_pages_remote(mm, addr, npages, 0, pages, NULL);
+		mmap_read_unlock(mm);
+		if (got <= 0) {
+			ret = got ? got : -EFAULT;
+			break;
+		}
+
+		drm_clflush_pages(pages, got);
+		release_pages(pages, got);
+
+		addr += (unsigned long)got << PAGE_SHIFT;
+		cond_resched();
+	}
+
+	mmput(mm);
+free_pages:
+	kvfree(pages);
+
+	return ret;
+}
+
 static void amdxdna_hmm_unregister(struct amdxdna_gem_obj *abo,
 				   struct vm_area_struct *vma)
 {
@@ -362,8 +436,8 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
 	amdxdna_hmm_unreg_umaps(abo, false);
 }
 
-/**
- * amdxdna_gem_umap_populate() - Fault in the invalidated user mappings of a BO
+/*
+ * amdxdna_umap_fault_locked() - Fault in the invalidated user mappings of a BO
  * @abo: The BO.
  * @deadline: Jiffies after which to give up.
  *
@@ -373,17 +447,19 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
  * must check amdxdna_gem_umap_stale() under the notifier lock before using
  * the mappings and retry if it fails.
  *
- * Two hardware contexts may fault the same mapping at the same time. That is
- * left unserialized: with &drm_gpusvm_ctx.no_dma_map the only state recorded
- * for a mapping is its notifier sequence, and the loser of such a race can
- * only store an older sequence, which makes amdxdna_gem_umap_stale() report
- * stale and the caller fault again.
+ * Two hardware contexts may fault the same mapping at the same time, so this
+ * runs with &amdxdna_gem_obj.fault_lock held, taken across both the fault and
+ * the flush of a mapping. The fault publishes the notifier sequence of a
+ * mapping before its pages are flushed, so a second context would otherwise
+ * find the mapping no longer stale and submit against pages which have not
+ * reached memory yet. The lock also keeps it from repeating work the first
+ * context is already doing.
  *
  * Return: 0 on success, -ETIME if @deadline passed, negative error code on
  * other failures.
  */
-int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
-			      unsigned long deadline)
+static int amdxdna_umap_fault_locked(struct amdxdna_gem_obj *abo,
+				     unsigned long deadline)
 {
 	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
 	struct drm_gpusvm *gpusvm = &xdna->gpusvm;
@@ -396,12 +472,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
 
 		found = false;
 		drm_gpusvm_notifier_lock(gpusvm);
-		list_for_each_entry(mapp, &abo->mem.umap_list, node) {
-			if (amdxdna_umap_stale(gpusvm, mapp) &&
-			    kref_get_unless_zero(&mapp->refcnt)) {
-				found = true;
-				break;
+		if (READ_ONCE(abo->mem.map_invalid)) {
+			list_for_each_entry(mapp, &abo->mem.umap_list, node) {
+				if (amdxdna_umap_stale(gpusvm, mapp) &&
+				    kref_get_unless_zero(&mapp->refcnt)) {
+					found = true;
+					break;
+				}
 			}
+			if (!found)
+				WRITE_ONCE(abo->mem.map_invalid, false);
 		}
 		drm_gpusvm_notifier_unlock(gpusvm);
 		if (!found)
@@ -422,6 +502,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
 			drm_gpusvm_notifier_unlock(gpusvm);
 			if (unmapped)
 				ret = 0;
+		} else if (!ret && xdna->dev_info->need_flush) {
+			ret = amdxdna_umap_flush(mapp);
+			if (ret) {
+				drm_gpusvm_notifier_lock(gpusvm);
+				mapp->pages.notifier_seq = LONG_MAX;
+				drm_gpusvm_notifier_unlock(gpusvm);
+
+				if (!fatal_signal_pending(current))
+					ret = 0;
+			}
 		}
 		amdxdna_umap_put(mapp);
 		if (ret)
@@ -429,6 +519,24 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
 	}
 }
 
+int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
+			      unsigned long deadline)
+{
+	int ret;
+
+	if (!READ_ONCE(abo->mem.map_invalid))
+		return 0;
+
+	ret = mutex_lock_interruptible(&abo->fault_lock);
+	if (ret)
+		return ret;
+
+	ret = amdxdna_umap_fault_locked(abo, deadline);
+	mutex_unlock(&abo->fault_lock);
+
+	return ret;
+}
+
 /**
  * amdxdna_gem_umap_stale() - Check whether a BO needs its user mappings faulted
  * @abo: The BO.
@@ -436,21 +544,28 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
  * Must be called with the notifier lock held, which must be kept held until
  * the fences of the jobs using @abo are published in its reservation object.
  *
+ * What is reported is &amdxdna_mem.map_invalid, not the notifier sequences of
+ * the individual mappings. A fault publishes the sequence of a mapping before
+ * the flush of its pages runs, so a submission which found @abo valid before
+ * an invalidation, and therefore never entered amdxdna_gem_umap_populate() for
+ * the fault another context is running, would find the mapping no longer stale
+ * and arm its job against pages which have not reached memory yet. map_invalid
+ * covers the fault and the flush both, see amdxdna_gem_umap_populate().
+ *
  * Return: True if amdxdna_gem_umap_populate() must be called for @abo.
  */
 bool amdxdna_gem_umap_stale(struct amdxdna_gem_obj *abo)
 {
 	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
-	struct amdxdna_umap *mapp;
 
 	lockdep_assert_held(&xdna->gpusvm.notifier_lock);
 
-	list_for_each_entry(mapp, &abo->mem.umap_list, node) {
-		if (amdxdna_umap_stale(&xdna->gpusvm, mapp))
-			return true;
-	}
-
-	return false;
+	/*
+	 * Everything which makes a mapping stale sets map_invalid under the
+	 * notifier lock: the notifier bumping the sequence of a mapping, and
+	 * amdxdna_hmm_register() adding one which was never faulted.
+	 */
+	return READ_ONCE(abo->mem.map_invalid);
 }
 
 int amdxdna_hmm_register(struct amdxdna_gem_obj *abo, struct vm_area_struct *vma,
@@ -519,6 +634,9 @@ int amdxdna_hmm_register(struct amdxdna_gem_obj *abo, struct vm_area_struct *vma
 	if (list_empty(&abo->mem.umap_list))
 		abo->mem.uva = addr;
 	list_add_tail(&mapp->node, &abo->mem.umap_list);
+
+	if (abo->mem.faultable)
+		WRITE_ONCE(abo->mem.map_invalid, true);
 	up_write(&xdna->gpusvm.notifier_lock);
 
 	return 0;
@@ -536,6 +654,7 @@ amdxdna_gem_create_obj(struct drm_device *dev, size_t size)
 	abo->pinned = false;
 	abo->assigned_hwctx = AMDXDNA_INVALID_CTX_HANDLE;
 	mutex_init(&abo->lock);
+	mutex_init(&abo->fault_lock);
 
 	abo->mem.dma_addr = AMDXDNA_INVALID_ADDR;
 	abo->mem.uva = AMDXDNA_INVALID_ADDR;
@@ -574,7 +693,8 @@ void amdxdna_mark_map_invalid(struct amdxdna_gem_obj *abo)
 	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
 
 	down_write(&xdna->gpusvm.notifier_lock);
-	abo->mem.map_invalid = true;
+	abo->mem.faultable = true;
+	WRITE_ONCE(abo->mem.map_invalid, true);
 	up_write(&xdna->gpusvm.notifier_lock);
 }
 
@@ -824,7 +944,7 @@ static void amdxdna_gem_obj_free(struct drm_gem_object *gobj)
 
 	amdxdna_dma_unmap_bo(xdna, abo);
 	amdxdna_gem_vunmap(abo);
-	mutex_destroy(&abo->lock);
+	amdxdna_gem_fini_obj(abo);
 
 	if (is_import_bo(abo))
 		amdxdna_imported_obj_free(abo);
diff --git a/drivers/accel/amdxdna/amdxdna_gem.h b/drivers/accel/amdxdna/amdxdna_gem.h
index b55c5f11cbb1..2272aa4d19aa 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.h
+++ b/drivers/accel/amdxdna/amdxdna_gem.h
@@ -27,11 +27,15 @@ struct amdxdna_mem {
 	u64				dma_addr;
 	size_t				size;
 	struct list_head		umap_list;
+	bool				faultable;
 	/*
-	 * True, if the pages of the user mappings have to be faulted in before
-	 * the device accesses them. A mapping which mmap() populated upfront,
-	 * which is a VM_PFNMAP one, must not be faulted in: hmm_range_fault()
-	 * rejects such a VMA.
+	 * True, if a user mapping of the BO may have to be faulted in: it has
+	 * never been faulted, or an MMU notifier invalidated it since it was,
+	 * or a fault of it is still in progress. Only ever set for a faultable
+	 * BO. This is what gates a submission, see amdxdna_gem_umap_stale().
+	 * Protected by the gpusvm notifier lock, see
+	 * amdxdna_gem_umap_populate() for the clearing side. Marked on both
+	 * sides, as amdxdna_gem_umap_populate() also reads it locklessly.
 	 */
 	bool				map_invalid;
 	/*
@@ -47,6 +51,12 @@ struct amdxdna_gem_obj {
 	u8				type;
 	bool				pinned;
 	struct mutex			lock; /* Protects: pinned, mem.kva, open_ref */
+	/*
+	 * Serializes amdxdna_gem_umap_populate(), so that the pages of a
+	 * mapping are flushed before anything can observe the fault which
+	 * made them present.
+	 */
+	struct mutex			fault_lock;
 	struct amdxdna_mem		mem;
 	int				open_ref;
 	struct work_struct		hmm_unreg_work;
diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.h b/drivers/accel/amdxdna/amdxdna_pci_drv.h
index 8a19ac7812fa..5a7d03c5114f 100644
--- a/drivers/accel/amdxdna/amdxdna_pci_drv.h
+++ b/drivers/accel/amdxdna/amdxdna_pci_drv.h
@@ -95,6 +95,11 @@ struct amdxdna_dev_info {
 	int				doorbell_bar;
 	int				device_type;
 	int				first_col;
+	/*
+	 * True, if the device requires the driver to flush the CPU caches of
+	 * a buffer before the device accesses it.
+	 */
+	bool				need_flush;
 	u32				dev_mem_buf_shift;
 	u64				dev_mem_base;
 	size_t				dev_mem_size;
diff --git a/drivers/accel/amdxdna/npu1_regs.c b/drivers/accel/amdxdna/npu1_regs.c
index 0b45375ea110..ba1f9e808492 100644
--- a/drivers/accel/amdxdna/npu1_regs.c
+++ b/drivers/accel/amdxdna/npu1_regs.c
@@ -143,6 +143,7 @@ const struct amdxdna_dev_info dev_npu1_info = {
 	.default_vbnv      = "RyzenAI-npu1",
 	.dev_heap_max_size = AIE2_DEVM_SIZE,
 	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
+	.need_flush        = true,
 	.dev_priv          = &npu1_dev_priv,
 	.fw_feature_tbl    = npu1_fw_feature_table,
 	.ops               = &aie2_ops,
diff --git a/drivers/accel/amdxdna/npu4_regs.c b/drivers/accel/amdxdna/npu4_regs.c
index 624c1babdff8..39f048b9d7e3 100644
--- a/drivers/accel/amdxdna/npu4_regs.c
+++ b/drivers/accel/amdxdna/npu4_regs.c
@@ -206,6 +206,7 @@ const struct amdxdna_dev_info dev_npu4_info = {
 	.default_vbnv      = "RyzenAI-npu4",
 	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
 	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
+	.need_flush        = true,
 	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
 	.dev_priv          = &npu4_dev_priv,
 	.fw_feature_tbl    = npu4_fw_feature_table,
diff --git a/drivers/accel/amdxdna/npu5_regs.c b/drivers/accel/amdxdna/npu5_regs.c
index 306b359d0cd3..67ab2b0a2087 100644
--- a/drivers/accel/amdxdna/npu5_regs.c
+++ b/drivers/accel/amdxdna/npu5_regs.c
@@ -109,6 +109,7 @@ const struct amdxdna_dev_info dev_npu5_info = {
 	.default_vbnv      = "RyzenAI-npu5",
 	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
 	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
+	.need_flush        = true,
 	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
 	.dev_priv          = &npu5_dev_priv,
 	.fw_feature_tbl    = npu4_fw_feature_table,
diff --git a/drivers/accel/amdxdna/npu6_regs.c b/drivers/accel/amdxdna/npu6_regs.c
index e68637d2a228..54458767bdb6 100644
--- a/drivers/accel/amdxdna/npu6_regs.c
+++ b/drivers/accel/amdxdna/npu6_regs.c
@@ -110,6 +110,7 @@ const struct amdxdna_dev_info dev_npu6_info = {
 	.default_vbnv      = "RyzenAI-npu6",
 	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
 	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
+	.need_flush        = true,
 	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
 	.dev_priv          = &npu6_dev_priv,
 	.fw_feature_tbl    = npu4_fw_feature_table,
-- 
2.34.1

