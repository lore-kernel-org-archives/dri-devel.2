Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914AD606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fj9AEqcg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAB6910E21B;
	Mon, 28 Dec 2026 02:20:37 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012066.outbound.protection.outlook.com
 [40.93.195.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8196310E21B;
 Mon, 28 Dec 2026 02:20:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JRAGOeXF8nZpuXSNuskKkqUv9SyzTA0I/9gEx0BVjYRC6ozPdzr0lD3SZfs4PfK2lgKKzp8XWA5vDCoOdm+MTYExJuSHwA0vG5GijVZXLgd4+Fd0oMsbJrT1xzIOnZ5YLOUWZdST2vIoG7ExyJrqD715HXC+D4klQvMIOteZmFDDuFxi1qjh24TyOtFFGwnE+n9Wk8XHzI1phTDbeKqgXAIrCtbg+CBU8ESMrtpxKCXe8tJLWH30qTbqmrheoE4YzaViUAJsheG3OS6/0neXh3KSj1LeeCmXy0B2pDx+cfk7w6+6jkk9D5IfdI4oWYfY2xRFyIZRAMw4imdqBEIxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UOoyr+fXzwvWloFV34Yku/3GPfqWOX2JwQmWo5+Nn/k=;
 b=xlQyLgqIQ9o2KZdAuyDUeSmsENSjdpILlD60w49yYkFAr6UTP1qhXixkq3I0/nhMsAYxGvPQFou1lEAbFvCoAhw78HOboVktnf0e2cTGoBf/m6KBQyS8VXjhAKCNgxbL/As3tSkG69FreY1G6x2ffPhjgDqtQI9cm9RZgus64+QyxVLAAZWGLWA92NysbkaMPqyPm/TD85XXmreyXOFPFcibOEHwSi+VykBohroX1O2IeKJnvSm7ok0HL9zma4L7fdFfeviJNavSSFTqP5uHCPIvv5LeiA+vz8xl+cclslea4v0r7BKjKCKL6DeI0S6VnoCW7uvmFk9Rq5m1CmG4lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UOoyr+fXzwvWloFV34Yku/3GPfqWOX2JwQmWo5+Nn/k=;
 b=Fj9AEqcgz8JrMTsFUH7oq0WY/B3aMSXspElHs95ZwjqCJVXB7dMZdKBaYFZxzrE6Eq35knJhIhLZmVa41gTlKUGcW8aieLmDq//pkQTIeoDmphKRe0+nsW1oVzK9L2FwcHtdEJuzn+AARN4L7pDNUu17ZdnyY1jYIxc/vZJQ5vQ=
Received: from DS1PR02CA0011.namprd02.prod.outlook.com (2603:10b6:8:452::19)
 by DS6PR12MB381293.namprd12.prod.outlook.com (2603:10b6:8:414::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:20:28 +0000
Received: from DS1PEPF00053451.namprd04.prod.outlook.com
 (2603:10b6:8:452:cafe::2d) by DS1PR02CA0011.outlook.office365.com
 (2603:10b6:8:452::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 02:20:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053451.mail.protection.outlook.com (10.167.23.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 02:20:28 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:20:26 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v8 1/2] gpu/buddy: find range-biased blocks in the free trees
Date: Sun, 27 Dec 2026 21:20:13 -0500
Message-ID: <8691153f996c5b7acab35f807e6c0b33271e751e.1798424024.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798424024.git.William.Palacek@amd.com>
References: <cover.1798424024.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053451:EE_|DS6PR12MB381293:EE_
X-MS-Office365-Filtering-Correlation-Id: dd200ba8-17fe-4fb0-ff86-08df648923b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|5023799004|11063799006|56012099006|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: +XKXCCfArCA/FpEaMzS33mKoykZjSjD/5giUfwMPNdQRQhe2Sn7TU2/1FPgcKLsW+ALN6dRzIt7BeVLMarOwzmOl+cK/tkyAZk+zBSxSC4sKJDwP3nXtKLfoV+m7VgFvdh9T7tkl1mDEIOzGNMkn4899a+88z+pyRXjcPxYS+0bnLAM5FmQ2fYNz08ungah82ifdcJRk1ikGe/3rolIdQHHn+BpWuSwgyeW42hFohDVuRPI8ehd1REVWrnVRIvZQ0cMEW7YQHE6DwSFiRO/RrLCuWG3kjMSlFpFAG8KEU4xvxfYTsyz9vo6tbR2soDYS2LqykKziozG4LnP4OoJ0E+w5NTWFXAHrnWleDh7k0/MFouRWYHsuXnQuy3QMpC1bAhgl5tNTrx2bdiEgxLQeIUpJsSOlCGgT0ybf9W/53gflggQ9xe108sFYvfRvHulxjE+zB7TxGZjam1cZiDF2+3CROxMUpzJ8hS+nFxcC7LsoxGUMvt9kO3y4IG6bL63SrhzFe7Tyrffr5cc8s1vBY6Wx1Bo+tzubeO/3ehp++qfc+DgtXLM3OhG/JF2XzQ7vR9vOMoXa/VuHfw7qSe+IKE57ajNS99WnVndD1PmuqjALhQnJZJfs89GWa/ytzjZqhyM91Uw+RPbflSQFU5cIkAcCk+VGfU+s8vm129xHIuzFuHovtkvplJ0y65vz5elc9Zm2pMa3Co3x7lqzn3aJ5g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d0viwAYvEu3c8My27u+lWrIOksibqXwCKi2j7PQBc/O1Z9nI+vCz+McXNWeJ1o++PK0blV471zFI0bNPtoEEmI8MQp55+NokSqtRg7/XyTtFYan7nyypiXwzTK7LWthoAApRLLVtpA5C0d6k2pMujlZN2L70KetG8mxPLxk9U55d99XhTTHrCJ7dg2GVtOCNpt9i0RfbQlnLfJcVaEYqxoJgHT7M/MbD4H9HPk2uTOi2Xzg5JzcPAos91x0V/fq7vxMMt+u2K29Qkrw/RYPkxKKKGOVcRAuuZMv9OQoNy6PufwATsSJI5qvEyToxkUQv4ucisrPXRjndiBX6fOHiECz763JKv7K8b3sSmGgk6IOt73jeRa+N0TnQD9sKi6HWFbfzQt4Tf0nd+T3fDYX1Wp6TmcTVxIDKaTs287+wdTaFPMoi9mzTv91F3myleuK5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:20:28.1491 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd200ba8-17fe-4fb0-ff86-08df648923b6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053451.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB381293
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is partitioned (NPS2/NPS4), amdgpu restricts every KFD VRAM
buffer, and every buffer allocated through a partition's render node, to
its partition's range. These allocations slow down as more of the
partition is freed as cleared memory.

The strict pass of __alloc_range_bias() walks the block tree and visits
every free block of the other class in the range, and their split
ancestors, before it finds space of the requested class.

Look the block up in the offset-sorted free trees instead. For each
order from the requested one up, find the highest free block below the
range end that can hold the request. As in alloc_from_freetree(), a
top-down request takes the highest such slot across all orders and any
other request the lowest order with a fit.

The clear/dirty guard now uses these rules.

- A request that is not top-down first takes only blocks wholly inside
  the range whose class suits it, then any block that fits, which may
  straddle the range edge. subtree_block_states becomes a bitmask of the
  states in each subtree, so the first pass skips subtrees holding no
  block of the requested class or mixed.

- A top-down request, or any request while only one class is free, takes
  either class at once. A top-down clear request can therefore get dirty
  memory while cleared memory is free. amdgpu allocates VRAM top-down
  unless the CPU needs access, and clears such memory for a cleared
  buffer.

- Before splitting a free block of mixed class, the first pass takes
  the highest slot containing a chunk of the requested class. This
  needs one dirty tracker lookup. Uniform blocks and exact-size
  blocks need no lookup.

- While cleared memory is free, a clear request that is not top-down
  first takes the highest clear block in the lowest order that has one
  (at the requested order a mixed one also counts), using
  subtree_block_states to skip subtrees without one.

- When the first pass finds nothing, the block now comes from the lowest
  order with a fit, not the highest free slot in the range. Neither
  version checks class there. In a random allocation test this gave a
  block wholly of the other class in about 0.8% more of those
  allocations (two runs of about 170,000).

Nothing reads subtree_max_free_order afterwards, so stop maintaining it,
and restore the original order in gpu_buddy_block_trim(), where the
block was detached early only to keep that field consistent.

Time for 4096 range allocations of 64 KiB, averaged over three KUnit
runs on UML. The 1 GiB range in a 4 GiB manager holds 8192 free 64 KiB
blocks interleaved with allocated ones. The free pool column describes
those blocks. Top-down sets GPU_BUDDY_TOPDOWN_ALLOCATION. Before is
drm-misc-next and after includes this change.

  Free pool  Request  Placement  Before (us)  After (us)    Delta
  ---------  -------  ---------  -----------  ----------  -------
  clear      dirty    normal         415,680         237  -99.94%
  clear      dirty    top-down       418,039         162  -99.96%
  clear      clear    normal             533         122  -77.10%
  clear      clear    top-down           513         164  -67.99%
  dirty      dirty    normal             618         183  -70.32%
  dirty      dirty    top-down           609         250  -58.98%
  dirty      clear    normal             614         191  -68.86%
  dirty      clear    top-down           654         250  -61.77%

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Co-developed-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: William Palacek <William.Palacek@amd.com>
---

Notes:
    v8:
    - skip subtrees that cannot match and avoid descending past the
      range boundaries (Matthew)
    - skip the dirty tracker lookup for uniform blocks and for mixed
      blocks that already match the request size (Matthew)
    - simplify state selection and rename subtree_block_state to
      subtree_block_states (Matthew)
    - update the performance table with measurements from v8 (Matthew)
    
    v7:
    - make subtree_block_state a bitmask, so dirty range searches skip
      subtrees without dirty or mixed blocks; fixes the case v6 made slower
      (Arun)
    - find the slot in a mixed block with one dirty tracker lookup (Arun)
    - performance numbers in the commit message measured on v7
    
    v6:
    - before splitting a free block of mixed class in the first pass, halve
      it down to the request size with the dirty tracker, keeping the upper
      half whenever it is of the requested class or mixed; v5 split toward
      the highest offset and could hand a dirty request cleared memory and a
      clear request dirty memory (Arun)
    - top-down requests, and any request while only one class is free, go
      straight to the second pass; the clear-first search runs only while
      cleared memory is free (Arun)
    - choose between orders as alloc_from_freetree() does: the highest slot
      across all orders only for top-down requests, otherwise the lowest
      order with a fit (Arun)
    - rename rbtree_range_best_block() to rbtree_last_clear_free_block_in()
      and lo/hi to low/high (Arun)
    - before/after performance table in the commit message (Arun)
    
    v5:
    - squash the subtree_max_free_order removal (v4 patch 2) into this
      patch, so the lookup replaces the walk in one step (Arun)
    
    v4:
    - rebased onto Sanjay's "gpu/buddy: Prune exhausted subtrees in
      range-biased allocation" (5880b69a0b76); patch 2 drops
      subtree_max_free_order, which nothing reads after this patch
    - based on Arun's range guard code: a clear request without
      GPU_BUDDY_TOPDOWN_ALLOCATION first takes the highest clear block in
      the range (Arun)
    - that search stops at the first match instead of scoring every clear
      block, so rbtree_pick_best_class() goes away (Arun)
    - drop the subtree_has_dirty augment; dirty requests step down past
      free clear blocks instead (Arun)
    - return -ENOSPC for start >= end instead of looking up outside the
      range (sashiko)
    - the strict pass always runs, as in Arun's guard code; the one-class
      shortcut from cb0a63f0c96e is dropped (Arun)
    
    v3:
    - rebased onto the merged clear/dirty guard (cb0a63f0c96e) (Arun)
    - take Arun's free-tree lookup and drop the walk instead of narrowing it
      (Arun)
    - strict pass O(log n) for both classes: subtree_block_state for clear
      requests, new subtree_has_dirty augment for dirty ones
    - placement now matches the walk exactly, including the guard
    
    v2:
    - rebased onto drm-misc-next (single free tree) (Arun)
    - take the highest contained block, keeping top-down placement (Arun)

 drivers/gpu/buddy.c       | 455 ++++++++++++++++++++++++++------------
 include/linux/gpu_buddy.h |  29 +--
 2 files changed, 327 insertions(+), 157 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05a..77d1ec3a3f1a 100644
--- a/drivers/gpu/buddy.c
+++ b/drivers/gpu/buddy.c
@@ -58,10 +58,9 @@ static struct kmem_cache *slab_extents;
  *   - subtree_max_alignment: largest natural alignment in the subtree,
  *     used by aligned/range allocations to skip unsuitable subtrees in
  *     O(log N).
- *   - subtree_block_state: the highest clear class (DIRTY < MIXED < CLEAR)
- *     of any block in the subtree, maintained as a max augment. A value of
- *     >= MIXED means a clear-or-mixed block exists; == CLEAR means a
- *     fully-clear block exists.
+ *   - subtree_block_states: bitwise OR of each block's state (DIRTY, MIXED,
+ *     CLEAR) across the subtree, allowing both clear and dirty searches to
+ *     prune subtrees with no matching blocks in O(log N).
  *
  * Block classes
  * -------------
@@ -506,9 +505,9 @@ gpu_block_cached_state(struct gpu_buddy_block *block)
 
 static inline void gpu_buddy_augment_compute(struct gpu_buddy_block *block)
 {
-	enum gpu_block_state block_state;
 	struct gpu_buddy_block *right;
 	struct gpu_buddy_block *left;
+	unsigned int block_state;
 	unsigned int max_align;
 
 	max_align = gpu_buddy_block_offset_alignment(block);
@@ -519,7 +518,7 @@ static inline void gpu_buddy_augment_compute(struct gpu_buddy_block *block)
 		if (left->subtree_max_alignment > max_align)
 			max_align = left->subtree_max_alignment;
 
-		block_state = max(block_state, left->subtree_block_state);
+		block_state |= left->subtree_block_states;
 	}
 
 	right = rb_entry_safe(block->rb.rb_right, struct gpu_buddy_block, rb);
@@ -527,27 +526,27 @@ static inline void gpu_buddy_augment_compute(struct gpu_buddy_block *block)
 		if (right->subtree_max_alignment > max_align)
 			max_align = right->subtree_max_alignment;
 
-		block_state = max(block_state, right->subtree_block_state);
+		block_state |= right->subtree_block_states;
 	}
 
 	block->subtree_max_alignment = max_align;
-	block->subtree_block_state = block_state;
+	block->subtree_block_states = block_state;
 }
 
 static void gpu_buddy_augment_propagate(struct rb_node *rb, struct rb_node *stop)
 {
 	while (rb != stop) {
 		struct gpu_buddy_block *block;
+		unsigned int old_block_state;
 		unsigned int old_align;
-		enum gpu_block_state old_block_state;
 
 		block = rb_entry(rb, struct gpu_buddy_block, rb);
 		old_align = block->subtree_max_alignment;
-		old_block_state = block->subtree_block_state;
+		old_block_state = block->subtree_block_states;
 
 		gpu_buddy_augment_compute(block);
 		if (block->subtree_max_alignment == old_align &&
-		    block->subtree_block_state == old_block_state)
+		    block->subtree_block_states == old_block_state)
 			break;
 
 		rb = rb_parent(&block->rb);
@@ -563,7 +562,7 @@ static void gpu_buddy_augment_copy(struct rb_node *rb_old, struct rb_node *rb_ne
 	new = rb_entry(rb_new, struct gpu_buddy_block, rb);
 
 	new->subtree_max_alignment = old->subtree_max_alignment;
-	new->subtree_block_state = old->subtree_block_state;
+	new->subtree_block_states = old->subtree_block_states;
 }
 
 static void gpu_buddy_augment_rotate(struct rb_node *rb_old, struct rb_node *rb_new)
@@ -575,7 +574,7 @@ static void gpu_buddy_augment_rotate(struct rb_node *rb_old, struct rb_node *rb_
 	new = rb_entry(rb_new, struct gpu_buddy_block, rb);
 
 	new->subtree_max_alignment = old->subtree_max_alignment;
-	new->subtree_block_state = old->subtree_block_state;
+	new->subtree_block_states = old->subtree_block_states;
 
 	gpu_buddy_augment_compute(old);
 }
@@ -602,7 +601,6 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 	block->header = offset;
 	block->header |= order;
 	block->parent = parent;
-	block->subtree_max_free_order = GPU_BUDDY_NO_FREE_ORDER;
 
 	RB_CLEAR_NODE(&block->rb);
 
@@ -628,20 +626,50 @@ rbtree_last_free_block(struct rb_root *root)
 	return rbtree_get_free_block(rb_last(root));
 }
 
+/* Return the highest free block with low <= offset <= high. */
+static struct gpu_buddy_block *
+rbtree_last_free_block_in(struct rb_root *root, u64 low, u64 high)
+{
+	struct gpu_buddy_block *block, *last = NULL;
+	struct rb_node *node = root->rb_node;
+
+	while (node) {
+		block = rbtree_get_free_block(node);
+		if (gpu_buddy_block_offset(block) > high) {
+			node = node->rb_left;
+		} else {
+			last = block;
+			node = node->rb_right;
+		}
+	}
+
+	return last && gpu_buddy_block_offset(last) >= low ? last : NULL;
+}
+
 static struct gpu_buddy_block *
 rbtree_last_clear_free_block(struct rb_root *root,
-			     enum gpu_block_state min_block_state)
+			     unsigned int state_mask)
 {
 	struct rb_node *node = root->rb_node;
 	struct gpu_buddy_block *block = NULL;
 	struct gpu_buddy_block *root_block;
 	enum gpu_block_state target_state;
+	unsigned int matched_states;
 
 	root_block = rbtree_get_free_block(node);
-	if (!root_block || root_block->subtree_block_state < min_block_state)
+	if (!root_block)
+		return NULL;
+
+	matched_states = root_block->subtree_block_states & state_mask;
+	if (!matched_states)
 		return NULL;
 
-	target_state = root_block->subtree_block_state;
+	if (matched_states & GPU_BLOCK_CLEAR)
+		target_state = GPU_BLOCK_CLEAR;
+	else if (matched_states & GPU_BLOCK_MIXED)
+		target_state = GPU_BLOCK_MIXED;
+	else
+		target_state = GPU_BLOCK_DIRTY;
 
 	while (node) {
 		struct gpu_buddy_block *right_block;
@@ -650,7 +678,7 @@ rbtree_last_clear_free_block(struct rb_root *root,
 		node_block = rbtree_get_free_block(node);
 		right_block = rbtree_get_free_block(node->rb_right);
 
-		if (right_block && right_block->subtree_block_state >= target_state) {
+		if (right_block && (right_block->subtree_block_states & target_state)) {
 			node = node->rb_right;
 			continue;
 		}
@@ -666,6 +694,56 @@ rbtree_last_clear_free_block(struct rb_root *root,
 	return block;
 }
 
+static struct gpu_buddy_block *
+rbtree_last_state_free_block_in(struct rb_root *root, u64 low, u64 high,
+				unsigned int state_mask,
+				unsigned int preferred)
+{
+	struct gpu_buddy_block *fallback = NULL;
+	struct rb_node *node = root->rb_node;
+	struct rb_node *prev = NULL;
+
+	while (node) {
+		struct gpu_buddy_block *block = rbtree_get_free_block(node);
+		struct rb_node *next;
+		u64 offset;
+
+		if (!(block->subtree_block_states & state_mask)) {
+			prev = node;
+			node = rb_parent(node);
+			continue;
+		}
+
+		offset = gpu_buddy_block_offset(block);
+
+		if (prev == rb_parent(node) && offset < high && node->rb_right) {
+			/* Visit higher offsets first. */
+			next = node->rb_right;
+		} else if (prev && prev == node->rb_left) {
+			next = rb_parent(node);
+		} else {
+			if (offset >= low && offset <= high &&
+			    (gpu_block_cached_state(block) & state_mask)) {
+				if (gpu_block_cached_state(block) & preferred)
+					return block;
+				/* Use fallback only if no preferred block is found. */
+				fallback = block;
+				state_mask = preferred;
+			}
+
+			if (offset > low && node->rb_left)
+				next = node->rb_left;
+			else
+				next = rb_parent(node);
+		}
+
+		prev = node;
+		node = next;
+	}
+
+	return fallback;
+}
+
 static void rbtree_insert(struct gpu_buddy *mm,
 			  struct gpu_buddy_block *block)
 {
@@ -690,12 +768,11 @@ static void rbtree_insert(struct gpu_buddy *mm,
 		 * Manual augmentation update during insertion traversal. Required
 		 * because rb_insert_augmented() only calls rotate callback during
 		 * rotations. This ensures all ancestors on the insertion path have
-		 * correct subtree_max_alignment / subtree_block_state values.
+		 * correct subtree_max_alignment / subtree_block_states values.
 		 */
 		if (node->subtree_max_alignment < block_alignment)
 			node->subtree_max_alignment = block_alignment;
-		if (node->subtree_block_state < block_state)
-			node->subtree_block_state = block_state;
+		node->subtree_block_states |= block_state;
 
 		if (gpu_buddy_block_offset(block) < gpu_buddy_block_offset(node))
 			link = &parent->rb_left;
@@ -704,7 +781,7 @@ static void rbtree_insert(struct gpu_buddy *mm,
 	}
 
 	block->subtree_max_alignment = block_alignment;
-	block->subtree_block_state = block_state;
+	block->subtree_block_states = block_state;
 	rb_link_node(&block->rb, parent, link);
 	rb_insert_augmented(&block->rb, root, &gpu_buddy_augment_cb);
 }
@@ -718,27 +795,6 @@ static void rbtree_remove(struct gpu_buddy *mm,
 	RB_CLEAR_NODE(&block->rb);
 }
 
-static void update_subtree_max_free_order(struct gpu_buddy_block *block)
-{
-	while (block) {
-		s8 max_free;
-
-		if (gpu_buddy_block_is_free(block))
-			max_free = gpu_buddy_block_order(block);
-		else if (gpu_buddy_block_is_split(block))
-			max_free = max(block->left->subtree_max_free_order,
-				       block->right->subtree_max_free_order);
-		else
-			max_free = GPU_BUDDY_NO_FREE_ORDER;
-
-		if (block->subtree_max_free_order == max_free)
-			break;
-
-		block->subtree_max_free_order = max_free;
-		block = block->parent;
-	}
-}
-
 static void mark_allocated(struct gpu_buddy *mm,
 			   struct gpu_buddy_block *block)
 {
@@ -751,7 +807,6 @@ static void mark_allocated(struct gpu_buddy *mm,
 	mm->used_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_remove(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void __mark_free(struct gpu_buddy *mm,
@@ -773,7 +828,6 @@ static void __mark_free(struct gpu_buddy *mm,
 	mm->free_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_insert(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void mark_free(struct gpu_buddy *mm,
@@ -893,8 +947,6 @@ int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size)
 
 	size = round_down(size, chunk_size);
 
-	BUILD_BUG_ON(GPU_BUDDY_MAX_ORDER > S8_MAX);
-
 	mm->size = size;
 	mm->avail = size;
 	mm->chunk_size = chunk_size;
@@ -1262,106 +1314,246 @@ static void __gpu_buddy_undo_splits(struct gpu_buddy *mm,
 	}
 }
 
-static bool block_incompatible(struct gpu_buddy_block *block, unsigned int flags)
+static struct gpu_buddy_block *
+__alloc_range_clear_block(struct gpu_buddy *mm,
+			  u64 start, u64 end,
+			  unsigned int order,
+			  unsigned long flags)
 {
-	bool needs_clear = flags & GPU_BUDDY_CLEAR_ALLOCATION;
+	struct gpu_buddy_block *block;
+	unsigned int tmp;
+	int err;
+
+	/* Only clear, non-top-down requests benefit from class navigation. */
+	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
+	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
+	    !gpu_buddy_clear_avail(mm))
+		return NULL;
+
+	for (tmp = order; tmp <= mm->max_order; ++tmp) {
+		unsigned int state_mask;
+		u64 size;
+
+		size = mm->chunk_size << tmp;
+		if (size > end - start)
+			break;
+
+		state_mask = (tmp == order) ? (GPU_BLOCK_CLEAR | GPU_BLOCK_MIXED) :
+					      GPU_BLOCK_CLEAR;
+		block = rbtree_last_state_free_block_in(&mm->free_tree[tmp],
+							start, end - size,
+							state_mask,
+							GPU_BLOCK_CLEAR);
+		if (block)
+			goto split_down;
+	}
 
-	if (!gpu_buddy_block_is_free(block))
+	return NULL;
+
+split_down:
+	while (gpu_buddy_block_order(block) != order) {
+		err = split_block(mm, block);
+		if (unlikely(err))
+			goto err_undo;
+
+		block = block->right;
+	}
+
+	return block;
+
+err_undo:
+	__gpu_buddy_undo_splits(mm, block);
+	return ERR_PTR(err);
+}
+
+/*
+ * Find the highest req_size slot in @block that holds at least one chunk of
+ * the requested state (clear or dirty). Dirty extents are maximal (adjacent
+ * ones are merged), so the chunk just below a dirty extent is clear, and one
+ * tracker lookup is enough.
+ */
+static bool
+block_last_state_offset(struct gpu_buddy *mm, struct gpu_buddy_block *block,
+			u64 req_size, unsigned long flags, u64 *out_offset)
+{
+	u64 start = gpu_buddy_block_offset(block);
+	u64 size = gpu_buddy_block_size(mm, block);
+	u64 end = start + size;
+	struct gpu_dirty_extent *dirty_extent;
+	u64 high;
+
+	if (gpu_block_cached_state(block) != GPU_BLOCK_MIXED ||
+	    size == req_size) {
+		*out_offset = end - req_size;
+		return true;
+	}
+
+	/* Last dirty extent starting below the end of the block. */
+	dirty_extent = prev_extent(&mm->dirty, end);
+
+	if (flags & GPU_BUDDY_CLEAR_ALLOCATION) {
+		if (dirty_extent && dirty_extent->end >= end)
+			high = dirty_extent->start;
+		else
+			high = end;
+	} else {
+		if (!dirty_extent)
+			return false;
+		high = min(dirty_extent->end, end);
+	}
+
+	if (high <= start)
 		return false;
 
-	return needs_clear ? !block->has_clear :
-			     gpu_buddy_block_is_clear(block);
+	*out_offset = round_down(high - 1, req_size);
+	return true;
 }
 
 static struct gpu_buddy_block *
-__alloc_range_bias(struct gpu_buddy *mm,
-		   u64 start, u64 end,
-		   unsigned int order,
-		   unsigned long flags,
-		   bool fallback)
+__alloc_range_block(struct gpu_buddy *mm, unsigned int order,
+		    u64 start, u64 end, u64 req_size,
+		    bool fallback, unsigned long flags,
+		    u64 *out_offset)
 {
-	u64 req_size = mm->chunk_size << order;
-	struct gpu_buddy_block *block;
-	LIST_HEAD(dfs);
-	int err;
-	int i;
+	struct rb_root *root = &mm->free_tree[order];
+	struct gpu_buddy_block *last;
+	struct rb_node *node;
 
-	end = end - 1;
+	if (!fallback) {
+		unsigned int mask;
+		u64 size;
 
-	/*
-	 * This range-constrained search hands back the highest/right-most
-	 * address that satisfies the request: the roots are seeded high-to-low
-	 * and the right (higher-address) child is descended first, making
-	 * top-down the default placement here.
-	 */
-	for (i = mm->n_roots - 1; i >= 0; --i)
-		list_add_tail(&mm->roots[i]->tmp_link, &dfs);
+		mask = (flags & GPU_BUDDY_CLEAR_ALLOCATION) ?
+		       (GPU_BLOCK_CLEAR | GPU_BLOCK_MIXED) :
+		       (GPU_BLOCK_DIRTY | GPU_BLOCK_MIXED);
+		size = mm->chunk_size << order;
 
-	do {
-		u64 block_start;
-		u64 block_end;
+		while (end - start >= size) {
+			struct gpu_buddy_block *block;
 
-		block = list_first_entry_or_null(&dfs,
-						 struct gpu_buddy_block,
-						 tmp_link);
-		if (!block)
-			break;
+			block = rbtree_last_state_free_block_in(root, start,
+								end - size,
+								mask, mask);
+			if (!block)
+				break;
+			if (block_last_state_offset(mm, block, req_size,
+						    flags, out_offset))
+				return block;
+			end = gpu_buddy_block_offset(block);
+		}
 
-		list_del(&block->tmp_link);
+		return NULL;
+	}
 
-		if (block->subtree_max_free_order < (int)order)
-			continue;
+	last = rbtree_last_free_block_in(root, 0, end - 1);
+	if (!last)
+		return NULL;
 
-		block_start = gpu_buddy_block_offset(block);
-		block_end = block_start + gpu_buddy_block_size(mm, block) - 1;
+	for (node = &last->rb; node; node = rb_prev(node)) {
+		struct gpu_buddy_block *block = rbtree_get_free_block(node);
+		u64 block_offset = gpu_buddy_block_offset(block);
+		u64 block_size = gpu_buddy_block_size(mm, block);
+		u64 block_end = block_offset + block_size;
+		u64 low, high, offset;
 
-		if (!overlaps(start, end, block_start, block_end))
+		if (block_end <= start)
+			break;
+
+		/* Fallback: ignore class, take the highest aligned slot in the range. */
+		low = max(block_offset, start);
+		high = min(block_end, end);
+		if (high < req_size)
 			continue;
 
-		if (block_start < start || block_end > end) {
-			u64 adjusted_start = max(block_start, start);
-			u64 adjusted_end = min(block_end, end);
+		offset = round_down(high - req_size, req_size);
+		if (offset < low)
+			continue;
 
-			if (round_down(adjusted_end + 1, req_size) <=
-			    round_up(adjusted_start, req_size))
-				continue;
+		*out_offset = offset;
+		return block;
+	}
 
-			/*
-			 * Strict pass: don't split a partially-overlapping free
-			 * block; rejecting its child would strand the split. Let
-			 * the fallback pass consume it (either class accepted).
-			 */
-			if (!fallback && gpu_buddy_block_is_free(block))
-				continue;
-		}
+	return NULL;
+}
 
-		if (!fallback && block_incompatible(block, flags))
-			continue;
+static struct gpu_buddy_block *
+__alloc_range_freetree(struct gpu_buddy *mm,
+		       u64 start, u64 end,
+		       unsigned int order,
+		       unsigned long flags)
+{
+	u64 req_size = mm->chunk_size << order;
+	struct gpu_buddy_block *preferred_block;
+	u64 max_offset = 0;
+	bool fallback;
+	int err;
 
-		/* Not pruned at @order, so this block itself is FREE */
-		if (contains(start, end, block_start, block_end) &&
-		    order == gpu_buddy_block_order(block))
-			return block;
+	if (start >= end)
+		return ERR_PTR(-ENOSPC);
 
-		if (!gpu_buddy_block_is_split(block)) {
-			err = split_block(mm, block);
-			if (unlikely(err))
-				goto err_undo;
+	/*
+	 * A clear request avoids splitting if an exact-size block can serve
+	 * it; when it must split, it splits the cleanest block.
+	 */
+	preferred_block = __alloc_range_clear_block(mm, start, end,
+						    order, flags);
+	if (preferred_block)
+		return preferred_block;
+
+	/*
+	 * First take only blocks that fit inside the range and match the
+	 * requested class, then (fallback) any block that fits. Top-down takes
+	 * the highest offset over all orders.
+	 */
+	fallback = (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
+		   !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);
+	do {
+		unsigned int tmp;
+
+		for (tmp = order; tmp <= mm->max_order; ++tmp) {
+			struct gpu_buddy_block *block;
+			u64 offset;
+
+			block = __alloc_range_block(mm, tmp, start, end,
+						    req_size, fallback,
+						    flags, &offset);
+			if (block &&
+			    (!preferred_block || offset > max_offset)) {
+				preferred_block = block;
+				max_offset = offset;
+				if (!(flags & GPU_BUDDY_TOPDOWN_ALLOCATION))
+					break;
+			}
 		}
 
-		list_add(&block->left->tmp_link, &dfs);
-		list_add(&block->right->tmp_link, &dfs);
+		if (preferred_block || fallback)
+			break;
+
+		fallback = true;
 	} while (1);
 
-	return ERR_PTR(-ENOSPC);
+	if (!preferred_block)
+		return ERR_PTR(-ENOSPC);
+
+	while (gpu_buddy_block_order(preferred_block) != order) {
+		u64 mid_offset;
+
+		err = split_block(mm, preferred_block);
+		if (unlikely(err))
+			goto err_undo;
+
+		mid_offset = gpu_buddy_block_offset(preferred_block) +
+			     (gpu_buddy_block_size(mm, preferred_block) >> 1);
+		if (max_offset >= mid_offset)
+			preferred_block = preferred_block->right;
+		else
+			preferred_block = preferred_block->left;
+	}
+
+	return preferred_block;
 
 err_undo:
-	/*
-	 * We really don't want to leave around a bunch of split blocks, since
-	 * bigger is better, so make sure we merge everything back before we
-	 * free the allocated blocks.
-	 */
-	__gpu_buddy_undo_splits(mm, block);
+	__gpu_buddy_undo_splits(mm, preferred_block);
 	return ERR_PTR(err);
 }
 
@@ -1371,18 +1563,7 @@ __gpu_buddy_alloc_range_bias(struct gpu_buddy *mm,
 			     unsigned int order,
 			     unsigned long flags)
 {
-	struct gpu_buddy_block *block;
-	bool fallback;
-
-	fallback = !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);
-
-	block = __alloc_range_bias(mm, start, end, order,
-				   flags, fallback);
-	if (IS_ERR(block) && !fallback)
-		return __alloc_range_bias(mm, start, end, order,
-					  flags, true);
-
-	return block;
+	return __alloc_range_freetree(mm, start, end, order, flags);
 }
 
 /* Return the highest-address free block of at least @order. */
@@ -1433,6 +1614,7 @@ alloc_from_freetree(struct gpu_buddy *mm,
 		if (flags & GPU_BUDDY_CLEAR_ALLOCATION) {
 			for (tmp = order; tmp <= mm->max_order; ++tmp) {
 				block = rbtree_last_clear_free_block(&mm->free_tree[tmp],
+								     GPU_BLOCK_CLEAR |
 								     GPU_BLOCK_MIXED);
 				if (block)
 					break;
@@ -1880,17 +2062,13 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 					     gpu_buddy_block_offset(block),
 					     gpu_buddy_block_size(mm, block));
 
-	/*
-	 * Detach the block to prevent recursively freeing this node, and to
-	 * keep free-order updates from propagating above it until the trim
-	 * is done.
-	 */
-	parent = block->parent;
-	block->parent = NULL;
-
 	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
 	mm->avail += gpu_buddy_block_size(mm, block);
 
+	/* Prevent recursively freeing this node */
+	parent = block->parent;
+	block->parent = NULL;
+
 	list_add(&block->tmp_link, &dfs);
 	err =  __alloc_range(mm, &dfs, new_start, new_size,
 			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
@@ -1909,7 +2087,6 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	}
 
 	block->parent = parent;
-	update_subtree_max_free_order(parent);
 	return err;
 }
 EXPORT_SYMBOL(gpu_buddy_block_trim);
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb1..19353061ed2f 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -68,14 +68,14 @@
 #define GPU_BUDDY_TRIM_DISABLE			BIT(5)
 
 /*
- * Clear/dirty state of a free block. Ordered so a numerically larger value
- * is "more clear" (DIRTY < MIXED < CLEAR) which lets subtree_block_state be
- * maintained as a simple max-augment over the per-order free tree.
+ * Clear/dirty state of a free block. Encoded as bit flags so
+ * subtree_block_states can be maintained as a bitwise-OR mask over
+ * the per-order free tree.
  */
 enum gpu_block_state {
-	GPU_BLOCK_DIRTY = 0,
-	GPU_BLOCK_MIXED = 1,
-	GPU_BLOCK_CLEAR = 2,
+	GPU_BLOCK_DIRTY = BIT(0),
+	GPU_BLOCK_MIXED = BIT(1),
+	GPU_BLOCK_CLEAR = BIT(2),
 };
 
 /**
@@ -137,19 +137,12 @@ struct gpu_buddy_block {
 		struct list_head link;
 	};
 /* private: */
-	enum gpu_block_state subtree_block_state;
+	unsigned int subtree_block_states;
 	unsigned int subtree_max_alignment;
 	struct list_head tmp_link;
 	bool has_clear;
-	/*
-	 * Largest order of any FREE block in this block's buddy subtree, or
-	 * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
-	 */
-	s8 subtree_max_free_order;
 };
 
-#define GPU_BUDDY_NO_FREE_ORDER (-1)
-
 /* Order-zero must be at least SZ_4K */
 #define GPU_BUDDY_MAX_ORDER (63 - 12)
 
@@ -207,10 +200,10 @@ struct gpu_buddy {
 	struct gpu_dirty_tracker dirty;
 	/*
 	 * One RB-tree per order containing all free blocks (clear and
-	 * dirty alike).  The augment field subtree_block_state (a max over
-	 * the subtree of each block's state) lets clear allocations
-	 * find the right-most fully-clear or mixed block in O(log N).
-	 * Dirty free blocks coexist here but are also indexed by the
+	 * dirty alike).  The augment field subtree_block_states (a bitwise OR
+	 * of each block's state over the subtree) lets clear and dirty
+	 * allocations prune unsuitable subtrees in O(log N).
+	 * Dirty free blocks coexist here and are also indexed by the
 	 * @dirty tracker for fast dirty allocation lookups.
 	 */
 	struct rb_root *free_tree;
-- 
2.43.0

