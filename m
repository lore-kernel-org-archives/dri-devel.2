Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297E8606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iQJeCoFx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8792310E789;
	Thu, 17 Dec 2026 04:42:33 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012004.outbound.protection.outlook.com
 [40.93.195.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 025BD10E789
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMrr6mL0KQMKGUNeaSxf8XkibF3kjFLSs3uHLmLoRv9LAQbdfGsWChN5f8dgf8JoILWoZetQIW7KEOfQeo5gyYhs0FAH9I0Gnl1R+K6zCLcQ7F3iU3MUnPeQwwzXC6rUmDc69T+2ybgDfH34zbgdNiyFeGJoTtz+Vc/xxntPbyXMYOUmIIxsdswDyuQ6f0ckiJppUW7rYU6a/OcQxbV35YuGrC5UpTm8sR8vPpd60GQrOk9xp68F3YGHIkcs52gBTJJhqu2J8mtiofJ6qqYns5ISY02/AceZAjXz4S4a0wnWzWOfM7upWa044Hakwx7md+9WmPLsQUSqsroDuccncA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0oR1o5pG7GDiy0Exf513qs1F7Hy0xQh2sWwICoFS1ns=;
 b=SKOSzUzk/bJYYYVst3CCLUaKgVVe9Fu6/Hretukjkps2rFz9EBZOvg5qrVMofIWxH6LMX4ZS2brR/nqkARNKbXXIWevOgHr3elWg0eJDFk2nCgyJm3xZFeAeoxnDCTc6UPMJhJ7Tyuq4tLjtMPtBfmP3zQRbIvXqFXQsPaY8/yCGP53o8xZSBof9oEDcUMu78TslDNmDBxnK9QVmUGdp9zL7QrR8KDa07IDkd4wF7JK3+3BHucQR6MJJbtlxkpETwg1JjbQ3hMutKvClTP2W54Z2aKRqSbxXFXjEdFli3Q62lghD45e6FgGapcKVW+WktuHIPjQF8mFSYKGzZ+6iHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0oR1o5pG7GDiy0Exf513qs1F7Hy0xQh2sWwICoFS1ns=;
 b=iQJeCoFxXGxHI9UguAPgXpGgdJbn45386TjqninE9IbpqW4Gsrfe1P9CN0T+uSIu6yKHkBWic+jX+o/gmoHkN7dPJveTZnW6n1M7Ni7xrb5RvHXHHy6zULU6ZSmU3q/dvvYYy214AhmpggNIacLw00mV5HZTM5Fzc3DU/a4YGzk=
Received: from BLAPR03CA0097.namprd03.prod.outlook.com (2603:10b6:208:32a::12)
 by DM4PR12MB8475.namprd12.prod.outlook.com (2603:10b6:8:190::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 04:42:22 +0000
Received: from IA0PEPF0000003A.namprd03.prod.outlook.com
 (2603:10b6:208:32a:cafe::52) by BLAPR03CA0097.outlook.office365.com
 (2603:10b6:208:32a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.5 via Frontend Transport; Thu, 17
 Dec 2026 04:42:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF0000003A.mail.protection.outlook.com (10.167.249.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 04:42:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 22:42:21 -0600
Received: from xsjlizhih51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 22:42:20 -0600
From: Lizhi Hou <lizhi.hou@amd.com>
To: <ogabbay@kernel.org>, <quic_jhugo@quicinc.com>,
 <dri-devel@lists.freedesktop.org>, <mario.limonciello@amd.com>,
 <karol.wachowski@linux.intel.com>, <max.zhen@amd.com>
CC: Lizhi Hou <lizhi.hou@amd.com>, <linux-kernel@vger.kernel.org>,
 <sonal.santan@amd.com>, <stable+noautosel@kernel.org>
Subject: [PATCH V2] accel/amdxdna: Flush buffer caches after faulting user
 mappings for a job
Date: Wed, 16 Dec 2026 20:42:20 -0800
Message-ID: <20261217044220.1666721-1-lizhi.hou@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003A:EE_|DM4PR12MB8475:EE_
X-MS-Office365-Filtering-Correlation-Id: 81cfa413-dd46-4de8-4b78-08df5bf823b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Dqp/MxX2DPLk+80ADsOKxiSJ1Vod761DrI7R2bNApIrIzxHPRrkihs52Ic4QRrDrG9RWrFOWvk/RwkY9y8qRiDn8Yy1IgO3i/rpNrR5QJ6VoztdU60f2d5EMQutj2Gu5zWHltCrhPSb69XM/DJ6Jr6qc76hBMw34r6HwTAGId0MXw1xZqogtJdc2/OrbmiOKfiBd3RHuL6LA/VoPf0ETnpRVBfyAXoe0LEgmpBz4qDcTSNPzxbqypYiUHhSTF1zPiVn6ITFN41A709A6y4RPKf0zPwl3afIjc4WXLJP/vl9YfE1gfQGFd20dgd4toeFeoCF57iM05FEvTLFlXKo/nssXs+lsh6AnDYo8WTwGlN8WhKDlAkfugt5WYB5zDhA7ui8BYtH7E5w1VguF8829Rd2pj53x57HBZm4uOLLoogO64mcYQUGQOvn0aT8OpbBTGEfpMZ9I6xKX88xaT/BfjHlz4yXGy7oycR0RJEY+yA9k/3szJQ8CEVCIAEnL/AJnE+M6nMdhD5kfwM+OJoOAs8RCt+0VPRbEOQ9jtPxiPYH9720CNcoRswTneTYGauePwtP/od3NWnyfd7EGEWT730hV9sw7vYXAYHl6pPCN4HmFCVOUgaSms3gzn94EWVbLhy83Wdhau6FyeqkgV0cv/j4M6pqlA5SPoE1jAYmGW4A+RCCz6t/Xxq3/V4QEOqDfubgSN3AnLXrGIipAMKhXXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0+/L4pCLixdwrnoposPeq2fqhaNUn1HbcgBDgQykeYdvj3VumWjeU3IcftjJg4cvURLQ0S4lvVgjBTpDbO6eiZZNizFASt1AYeTKD2UlAXTGHBaaf9lwDU19yqcBIgInbhGa6tAOH2awQGBsuoXJRnWQB3pW9WVJt3lf4UaQ8RctPgeREFMgZk0n4/u4CzXfTYWPOPkmdgAnqk9m+HNfzQDPOZkGhG0BO1vlZFXMLfVmS4y9aM284sJDi+ZIqA1Ce9YROHzcP/0v3k+cSKmaO8432HcJcatH1WosQYawb4p+U8Rl1410r7Ct05sCvQbmkYo3OS7aHa6s7DI8nYuRKae7vQtNQEji0qKOszgCgFatO5ee+BvLDX9Y8NhGS57RKfcap4Xs+6YOqHqTMJNVu9oxH5tPtH3FNzJ9FdFs/eHGGiCwTlTnWBIoRpWLllaR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:42:21.8689 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81cfa413-dd46-4de8-4b78-08df5bf823b7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8475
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Cc: <stable+noautosel@kernel.org> # unlikely to happen in most cases
Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
---
V2
  Fixed sashiko comments
  Removed faultable flag

 drivers/accel/amdxdna/amdxdna_gem.c     | 184 ++++++++++++++++++++----
 drivers/accel/amdxdna/amdxdna_gem.h     |  12 +-
 drivers/accel/amdxdna/amdxdna_pci_drv.h |   5 +
 drivers/accel/amdxdna/npu1_regs.c       |   1 +
 drivers/accel/amdxdna/npu4_regs.c       |   1 +
 drivers/accel/amdxdna/npu5_regs.c       |   1 +
 drivers/accel/amdxdna/npu6_regs.c       |   1 +
 7 files changed, 172 insertions(+), 33 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55aea4..80f8a179b4a49 100644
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
 
@@ -244,6 +257,22 @@ static bool amdxdna_hmm_invalidate(struct mmu_interval_notifier *mni,
 
 	down_write(&xdna->gpusvm.notifier_lock);
 	mmu_interval_set_seq(mni, cur_seq);
+	/*
+	 * Every invalidation marks the BO, including one which only changed the
+	 * permissions of a mapping. A mapping which mmap() populated upfront is
+	 * a VM_PFNMAP one, which hmm_range_fault() rejects, so
+	 * amdxdna_gem_umap_populate() never clears the mark again and every
+	 * later submission against the BO fails. That is intended: the PTEs the
+	 * device reaches through the PASID changed under it, so the mapping can
+	 * no longer be trusted, and failing the submission beats letting the
+	 * device run into an IOMMU fault.
+	 *
+	 * MMU_NOTIFY_SOFT_DIRTY is the one event which leaves such a mapping
+	 * alone: clear_refs_test_walk() skips a VM_PFNMAP VMA, while the
+	 * notifier range it runs under spans the whole address space. A BO
+	 * marked by it is failed for no gain.
+	 */
+	WRITE_ONCE(abo->mem.map_invalid, true);
 	/*
 	 * Flag the mapping as gone before the wait below, so that a submission
 	 * racing with the unmap does not try to fault it in again.
@@ -293,15 +322,74 @@ static bool amdxdna_umap_stale(struct drm_gpusvm *gpusvm,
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
+	if (!mmget_not_zero(mm)) {
+		ret = -EFAULT;
+		goto free_pages;
+	}
+
+	while (addr < mapp->end) {
+		unsigned long npages = min((mapp->end - addr) >> PAGE_SHIFT,
+					   (unsigned long)AMDXDNA_FLUSH_NPAGES);
+		int locked = 1;
+		long got;
+
+		mmap_read_lock(mm);
+		got = get_user_pages_remote(mm, addr, npages, 0, pages, &locked);
+		if (locked)
+			mmap_read_unlock(mm);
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
@@ -362,8 +450,8 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
 	amdxdna_hmm_unreg_umaps(abo, false);
 }
 
-/**
- * amdxdna_gem_umap_populate() - Fault in the invalidated user mappings of a BO
+/*
+ * amdxdna_umap_fault_locked() - Fault in the invalidated user mappings of a BO
  * @abo: The BO.
  * @deadline: Jiffies after which to give up.
  *
@@ -373,17 +461,19 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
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
@@ -396,12 +486,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
 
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
@@ -422,6 +516,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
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
@@ -429,6 +533,24 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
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
@@ -436,21 +558,28 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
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
+	 * amdxdna_mark_map_invalid() for a mapping which was never faulted.
+	 */
+	return READ_ONCE(abo->mem.map_invalid);
 }
 
 int amdxdna_hmm_register(struct amdxdna_gem_obj *abo, struct vm_area_struct *vma,
@@ -536,6 +665,7 @@ amdxdna_gem_create_obj(struct drm_device *dev, size_t size)
 	abo->pinned = false;
 	abo->assigned_hwctx = AMDXDNA_INVALID_CTX_HANDLE;
 	mutex_init(&abo->lock);
+	mutex_init(&abo->fault_lock);
 
 	abo->mem.dma_addr = AMDXDNA_INVALID_ADDR;
 	abo->mem.uva = AMDXDNA_INVALID_ADDR;
@@ -574,7 +704,7 @@ void amdxdna_mark_map_invalid(struct amdxdna_gem_obj *abo)
 	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
 
 	down_write(&xdna->gpusvm.notifier_lock);
-	abo->mem.map_invalid = true;
+	WRITE_ONCE(abo->mem.map_invalid, true);
 	up_write(&xdna->gpusvm.notifier_lock);
 }
 
@@ -824,7 +954,7 @@ static void amdxdna_gem_obj_free(struct drm_gem_object *gobj)
 
 	amdxdna_dma_unmap_bo(xdna, abo);
 	amdxdna_gem_vunmap(abo);
-	mutex_destroy(&abo->lock);
+	amdxdna_gem_fini_obj(abo);
 
 	if (is_import_bo(abo))
 		amdxdna_imported_obj_free(abo);
diff --git a/drivers/accel/amdxdna/amdxdna_gem.h b/drivers/accel/amdxdna/amdxdna_gem.h
index b55c5f11cbb18..3e8364bf08101 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.h
+++ b/drivers/accel/amdxdna/amdxdna_gem.h
@@ -27,12 +27,6 @@ struct amdxdna_mem {
 	u64				dma_addr;
 	size_t				size;
 	struct list_head		umap_list;
-	/*
-	 * True, if the pages of the user mappings have to be faulted in before
-	 * the device accesses them. A mapping which mmap() populated upfront,
-	 * which is a VM_PFNMAP one, must not be faulted in: hmm_range_fault()
-	 * rejects such a VMA.
-	 */
 	bool				map_invalid;
 	/*
 	 * Cache the first mmap uva as PASID addr, which can be accessed by driver
@@ -47,6 +41,12 @@ struct amdxdna_gem_obj {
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
index 8a19ac7812fa9..5a7d03c5114f3 100644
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
index 0b45375ea1108..ba1f9e808492a 100644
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
index 624c1babdff86..39f048b9d7e37 100644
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
index 306b359d0cd39..67ab2b0a20872 100644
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
index e68637d2a228e..54458767bdb6f 100644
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

