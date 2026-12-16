Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E870606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PxNtj0jm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A975710EEAD;
	Wed, 16 Dec 2026 19:55:23 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011034.outbound.protection.outlook.com [40.107.208.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFFBE10E699;
 Wed, 16 Dec 2026 19:55:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F5PvdiH3L6ufLOCx1/KWKqS0g2MJCifaIL9LWJelX5zEzBpBlgNGAwSz+PDr61ohwBtfOW9FG47BYpjPhxpaHHNHsrhUkEjE0sBKw2TJpNBxpRxCElP9M4A2kg7w9AjiC/1VS7nJ1f9Eo/qIdCwevO0T0hJjJ3xMIZCm4bvnsEeev0rhPzYeZD2R7wnGOve/pOx+JgJ2EipsB+LxzX58qC3dIfUS/zAcns06ELrmzf6njfPqYzuL3RVYQStiRR3WnfXyIMT+uPpt+31vbiuVoz/Q3nHx10m5s81pth2Z5zMcmQTnkph9ryZz1MN6ozf64KAuBmsnd8IsnmnAKviuvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l4GJRaTCscrvGgOavFsbx1OuQDNX2opyQLckeZqdIa4=;
 b=IiyTLe+KCMutp4J+eCbSXLr9akEwona8o2txdq+FTdn/OPdmtrUYIvapKuUIVz8jocMDZGFnSw8KMPVbBXei6LR+y0JpzHcflEa8gMn01Xnp3z8zfRxRY4Vu6LDaTsLCpurqr+7sm0hcHPNkEKuPNhPX9MA63EJa/8dF/S3+WO2lxOaTS0D7CYcsCAEXJ5wyfL3ipU2RP2uquRiGEAknpMeiudkh2Yf4IpeKMxZTYFvlH33/xfghobuaLcmytkUvZ3Qq8NTSGn1XKf0uaHFm7jWvWh4weTW1IQf7pnMGVw6INeAxRKr4YPloAeX7IzK+018k5WMezaoTKofCx84FAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l4GJRaTCscrvGgOavFsbx1OuQDNX2opyQLckeZqdIa4=;
 b=PxNtj0jm2rKucFWbSat3ZGEKYibB4ewvh+wBsiB7KOTLTsUfHFZlUBiTC+0a5UNse9pUF/EOYDOwtkit5/wnWAQjVw1QN2vV34+G9GycMR0xGjuLVWhDxZjIB2MHmgeSbdEJhae2m5o7x10WFt1ngHgIsJmiPx5O7qUXB4Kb+W8=
Received: from DS7PR05CA0001.namprd05.prod.outlook.com (2603:10b6:5:3b9::6) by
 DS6PR12MB738673.namprd12.prod.outlook.com (2603:10b6:8:417::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 19:55:10 +0000
Received: from CY8PEPF00000051.namprd05.prod.outlook.com
 (2603:10b6:5:3b9:cafe::5b) by DS7PR05CA0001.outlook.office365.com
 (2603:10b6:5:3b9::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:55:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY8PEPF00000051.mail.protection.outlook.com (10.167.247.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:55:09 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:55:07 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v7 1/2] gpu/buddy: find range-biased blocks in the free trees
Date: Wed, 16 Dec 2026 14:54:57 -0500
Message-ID: <e9ce65ed1dd3b367419d7bd62d57d3b6c3fbda74.1797446027.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797446027.git.William.Palacek@amd.com>
References: <cover.1797446027.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000051:EE_|DS6PR12MB738673:EE_
X-MS-Office365-Filtering-Correlation-Id: c9cc5a3a-e55e-4a1e-30a0-08df5bae7d93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|261102130727099003|261028144727099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: v8LLiLY1k0KOocKS0EZ2sXKf6JwGGC4VMRr3/vCVfx6yUdLPLJJmHJRovJ/voSQV2FwMduK/qNQ8eIPqRh131AkPSBqU4/XEz1AeRLCqvTf+KuUX+b2vYTbe5GKJRn6ezLDoZCeYWc34cZiTOs+wbFLMJqs9SUXTF474pezshzTWLPdh0e91zoGHxbYf/MB19iu74tlJAePaqZWderKHYn9YEYB1dHi3vu65Y8KgUmHBcNa6lCAkaMv3jFDIqcwvXZCi8j3s9wZF5hOsSx+KMF/HHVuGYY88V6zyVMado8AledlN7/XlQnZVIv5CStgM0YapHPzDrDRy7JWvRM8GJoCuhVXGqCdt5f6Y6ODeOyTZvSfWoG1wJrN8FLWHTMtZBYMgcKQSykrJfCwy4WHU88BvDMRwiB0udPhmUpeWgIWUaMeX1A7ot9rZ/MmA82iAq9QbpSxO4Y4EAgYsssj87RkbYIjcwzr/u2twu8uX4dk6E+p8HvW+LLKn1ORHD5b290kZVpNUTQxUxTSb/3+4Lgz1WBeeFg94hkvVMANh+NQJXgMTtkPx0187xqRDoQC4ps/FqAqPZ0V1l6te9OrX275fmiH63tTbvAg9eDvFAwoydkgeK5RufzhYLETOmmx7IcZ8deAOV/nxnjjrUFIoap76LEROlf9g2EJbxR8W09CAQto1/+nidXjOPy+z/RO/LXAlhVxEm1KhfGZlKG/OBA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102130727099003)(261028144727099003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LIHHS/eqe+rmbTHIQkLCFuj7NbwzYoNhLFb2f45mQU4kQbfoNrb+qbswx5Jk3HC4RP5VSX/nAQXRobm7jDT25Fp97PsI8ut8u3s4VRbwd4nZbPyAs5OKvsltrfj35tIOiCy/pYOUESp2r7uqzftnFWEQ7rzxmrEW3AI7O9bF8OVxvXJvY6IgyFUEUi6CX4uauS7CRNyvuGgUAqD0XvAdg0mhQnZyCqLUuVFSt0LY3oytOjPnaoGtWuNDqCwBBMG9pLvDxA0d3WF/pK+Mh9EW0CDLHA9fNUYVzN40ip5vBzIKHWx/NHegsPRWNJejgHuFghiPgfwMPiDIh7wQ7H+A58cXLP9yhFzMPAy4MNC8QhoxRTgxr3G0C0rDJL28rTYsXiFIqTJM1YNTmnJ73vLLcIdgltw+wnkiokPMXCEb6U+W+TrYqNqYqfWeiuCuUbP4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:55:09.8229 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9cc5a3a-e55e-4a1e-30a0-08df5bae7d93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000051.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB738673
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

The clear/dirty guard changes as follows:

- A request that is not top-down first takes only blocks wholly inside
  the range whose class suits it, then any block that fits, which may
  straddle the range edge. subtree_block_state becomes a bitmask of the
  states in each subtree, so the first pass skips subtrees holding no
  block of the requested class or mixed.

- A top-down request, or any request while only one class is free, takes
  either class at once. A top-down clear request can therefore get dirty
  memory while cleared memory is free; amdgpu allocates VRAM top-down
  unless the CPU needs access, and clears such memory for a cleared
  buffer.

- Before splitting a free block of mixed class, the first pass takes
  its highest slot of the request size holding any byte of the
  requested class, found with a single dirty tracker lookup.

- While cleared memory is free, a clear request that is not top-down
  first takes the highest clear block in the lowest order that has one
  (at the requested order a mixed one also counts), using
  subtree_block_state to skip subtrees without one.

- When the first pass finds nothing, the block now comes from the lowest
  order with a fit, not the highest free slot in the range. Neither
  version checks class there; in a random allocation test this gave a
  block wholly of the other class in about 0.8% more of those
  allocations (two runs of about 170,000).

Nothing reads subtree_max_free_order afterwards, so stop maintaining it,
and restore the original order in gpu_buddy_block_trim(), where the
block was detached early only to keep that field consistent.

Performance, KUnit on UML, mean of three runs: 4096 range allocations of
64 KiB in a 1 GiB range of a 4 GiB manager holding 8192 free 64 KiB
blocks interleaved with allocated ones. The free blocks are cleared
except in the "no clear memory" lines; "top-down" sets
GPU_BUDDY_TOPDOWN_ALLOCATION and "normal" does not.

Time for the 4096 allocations, drm-misc-next -> v7:

  dirty, normal: 405,121 us -> 219 us (-100%)

  dirty, top-down: 406,113 us -> 152 us (-100%)

  clear request, normal: 504 us -> 118 us (-77%)

  clear request, top-down: 502 us -> 154 us (-69%)

  no clear memory, dirty request: 597 us -> 178 us (-70%)

  no clear memory, dirty request, top-down: 602 us -> 235 us (-61%)

  no clear memory, clear request: 597 us -> 182 us (-70%)

  no clear memory, clear request, top-down: 605 us -> 234 us (-61%)

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Co-developed-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Signed-off-by: William Palacek <William.Palacek@amd.com>
---

Notes:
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

 drivers/gpu/buddy.c       | 429 ++++++++++++++++++++++++++------------
 include/linux/gpu_buddy.h |  29 +--
 2 files changed, 308 insertions(+), 150 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05a..d3f67f180a04 100644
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
+ *   - subtree_block_state: bitwise OR of each block's state (DIRTY, MIXED,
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
+		block_state |= left->subtree_block_state;
 	}
 
 	right = rb_entry_safe(block->rb.rb_right, struct gpu_buddy_block, rb);
@@ -527,7 +526,7 @@ static inline void gpu_buddy_augment_compute(struct gpu_buddy_block *block)
 		if (right->subtree_max_alignment > max_align)
 			max_align = right->subtree_max_alignment;
 
-		block_state = max(block_state, right->subtree_block_state);
+		block_state |= right->subtree_block_state;
 	}
 
 	block->subtree_max_alignment = max_align;
@@ -538,8 +537,8 @@ static void gpu_buddy_augment_propagate(struct rb_node *rb, struct rb_node *stop
 {
 	while (rb != stop) {
 		struct gpu_buddy_block *block;
+		unsigned int old_block_state;
 		unsigned int old_align;
-		enum gpu_block_state old_block_state;
 
 		block = rb_entry(rb, struct gpu_buddy_block, rb);
 		old_align = block->subtree_max_alignment;
@@ -602,7 +601,6 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 	block->header = offset;
 	block->header |= order;
 	block->parent = parent;
-	block->subtree_max_free_order = GPU_BUDDY_NO_FREE_ORDER;
 
 	RB_CLEAR_NODE(&block->rb);
 
@@ -628,20 +626,47 @@ rbtree_last_free_block(struct rb_root *root)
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
+	unsigned int avail;
 
 	root_block = rbtree_get_free_block(node);
-	if (!root_block || root_block->subtree_block_state < min_block_state)
+	if (!root_block)
+		return NULL;
+
+	avail = root_block->subtree_block_state & state_mask;
+	if (!avail)
 		return NULL;
 
-	target_state = root_block->subtree_block_state;
+	target_state = (avail & GPU_BLOCK_CLEAR) ? GPU_BLOCK_CLEAR :
+		       (avail & GPU_BLOCK_MIXED) ? GPU_BLOCK_MIXED :
+						   GPU_BLOCK_DIRTY;
 
 	while (node) {
 		struct gpu_buddy_block *right_block;
@@ -650,7 +675,7 @@ rbtree_last_clear_free_block(struct rb_root *root,
 		node_block = rbtree_get_free_block(node);
 		right_block = rbtree_get_free_block(node->rb_right);
 
-		if (right_block && right_block->subtree_block_state >= target_state) {
+		if (right_block && (right_block->subtree_block_state & target_state)) {
 			node = node->rb_right;
 			continue;
 		}
@@ -666,6 +691,56 @@ rbtree_last_clear_free_block(struct rb_root *root,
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
+		struct gpu_buddy_block *block;
+		bool desc_right, desc_left;
+		struct rb_node *next;
+		bool pruned;
+		u64 offset;
+
+		block = rbtree_get_free_block(node);
+		pruned = !(block->subtree_block_state & state_mask);
+		offset = gpu_buddy_block_offset(block);
+		desc_right = !pruned && offset <= high;
+		desc_left = !pruned && offset >= low;
+
+		if (prev == rb_parent(node) && desc_right && node->rb_right) {
+			/* Visit higher offsets first. */
+			next = node->rb_right;
+		} else if (prev && prev == node->rb_left) {
+			next = rb_parent(node);
+		} else {
+			if (!pruned && offset >= low && offset <= high &&
+			    (gpu_block_cached_state(block) & state_mask)) {
+				if (gpu_block_cached_state(block) & preferred)
+					return block;
+				/* Use fallback only if no preferred block is found. */
+				fallback = block;
+				state_mask = preferred;
+			}
+
+			if (desc_left && node->rb_left)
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
@@ -694,8 +769,7 @@ static void rbtree_insert(struct gpu_buddy *mm,
 		 */
 		if (node->subtree_max_alignment < block_alignment)
 			node->subtree_max_alignment = block_alignment;
-		if (node->subtree_block_state < block_state)
-			node->subtree_block_state = block_state;
+		node->subtree_block_state |= block_state;
 
 		if (gpu_buddy_block_offset(block) < gpu_buddy_block_offset(node))
 			link = &parent->rb_left;
@@ -718,27 +792,6 @@ static void rbtree_remove(struct gpu_buddy *mm,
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
@@ -751,7 +804,6 @@ static void mark_allocated(struct gpu_buddy *mm,
 	mm->used_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_remove(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void __mark_free(struct gpu_buddy *mm,
@@ -773,7 +825,6 @@ static void __mark_free(struct gpu_buddy *mm,
 	mm->free_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_insert(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void mark_free(struct gpu_buddy *mm,
@@ -893,8 +944,6 @@ int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size)
 
 	size = round_down(size, chunk_size);
 
-	BUILD_BUG_ON(GPU_BUDDY_MAX_ORDER > S8_MAX);
-
 	mm->size = size;
 	mm->avail = size;
 	mm->chunk_size = chunk_size;
@@ -1262,106 +1311,237 @@ static void __gpu_buddy_undo_splits(struct gpu_buddy *mm,
 	}
 }
 
-static bool block_incompatible(struct gpu_buddy_block *block, unsigned int flags)
+static struct gpu_buddy_block *
+__alloc_range_clear_block(struct gpu_buddy *mm,
+			  u64 start, u64 end,
+			  unsigned int order,
+			  unsigned long flags)
+{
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
+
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
+ * Find the highest req_size slot in @block that holds at least one byte of
+ * the requested state (clear or dirty). Dirty extents are maximal (adjacent
+ * ones are merged), so the byte just below a dirty extent is clear, and one
+ * tracker lookup is enough.
+ */
+static bool
+block_last_state_offset(struct gpu_buddy *mm, struct gpu_buddy_block *block,
+			u64 req_size, unsigned long flags, u64 *out_offset)
 {
-	bool needs_clear = flags & GPU_BUDDY_CLEAR_ALLOCATION;
+	struct gpu_dirty_extent *dirty_extent;
+	u64 start, end, high;
+
+	start = gpu_buddy_block_offset(block);
+	end = start + gpu_buddy_block_size(mm, block);
 
-	if (!gpu_buddy_block_is_free(block))
+	/* Last dirty extent starting below the end of the block. */
+	dirty_extent = prev_extent(&mm->dirty, end);
+
+	if (flags & GPU_BUDDY_CLEAR_ALLOCATION)
+		high = (!dirty_extent || dirty_extent->end < end) ?
+		       end : dirty_extent->start;
+	else
+		high = dirty_extent ? min(dirty_extent->end, end) : 0;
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
+
+		return NULL;
+	}
+
+	last = rbtree_last_free_block_in(root, 0, end - 1);
+	if (!last)
+		return NULL;
+
+	for (node = &last->rb; node; node = rb_prev(node)) {
+		u64 block_offset, block_size, block_end, low, high, offset;
+		struct gpu_buddy_block *block;
+
+		block = rbtree_get_free_block(node);
+		block_offset = gpu_buddy_block_offset(block);
+		block_size = gpu_buddy_block_size(mm, block);
+		block_end = block_offset + block_size;
+
+		if (block_end <= start)
 			break;
 
-		list_del(&block->tmp_link);
+		/* Fallback: ignore class, take the highest aligned slot in the range. */
+		low = max(block_offset, start);
+		high = min(block_end, end);
+		if (high < req_size)
+			continue;
 
-		if (block->subtree_max_free_order < (int)order)
+		offset = round_down(high - req_size, req_size);
+		if (offset < low)
 			continue;
 
-		block_start = gpu_buddy_block_offset(block);
-		block_end = block_start + gpu_buddy_block_size(mm, block) - 1;
+		*out_offset = offset;
+		return block;
+	}
 
-		if (!overlaps(start, end, block_start, block_end))
-			continue;
+	return NULL;
+}
 
-		if (block_start < start || block_end > end) {
-			u64 adjusted_start = max(block_start, start);
-			u64 adjusted_end = min(block_end, end);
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
 
-			if (round_down(adjusted_end + 1, req_size) <=
-			    round_up(adjusted_start, req_size))
-				continue;
+	if (start >= end)
+		return ERR_PTR(-ENOSPC);
 
-			/*
-			 * Strict pass: don't split a partially-overlapping free
-			 * block; rejecting its child would strand the split. Let
-			 * the fallback pass consume it (either class accepted).
-			 */
-			if (!fallback && gpu_buddy_block_is_free(block))
-				continue;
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
+	for (;;) {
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
 
-		if (!fallback && block_incompatible(block, flags))
-			continue;
+		if (preferred_block || fallback)
+			break;
 
-		/* Not pruned at @order, so this block itself is FREE */
-		if (contains(start, end, block_start, block_end) &&
-		    order == gpu_buddy_block_order(block))
-			return block;
+		fallback = true;
+	}
 
-		if (!gpu_buddy_block_is_split(block)) {
-			err = split_block(mm, block);
-			if (unlikely(err))
-				goto err_undo;
-		}
+	if (!preferred_block)
+		return ERR_PTR(-ENOSPC);
 
-		list_add(&block->left->tmp_link, &dfs);
-		list_add(&block->right->tmp_link, &dfs);
-	} while (1);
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
 
-	return ERR_PTR(-ENOSPC);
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
 
@@ -1371,18 +1551,7 @@ __gpu_buddy_alloc_range_bias(struct gpu_buddy *mm,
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
@@ -1433,6 +1602,7 @@ alloc_from_freetree(struct gpu_buddy *mm,
 		if (flags & GPU_BUDDY_CLEAR_ALLOCATION) {
 			for (tmp = order; tmp <= mm->max_order; ++tmp) {
 				block = rbtree_last_clear_free_block(&mm->free_tree[tmp],
+								     GPU_BLOCK_CLEAR |
 								     GPU_BLOCK_MIXED);
 				if (block)
 					break;
@@ -1880,17 +2050,13 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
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
@@ -1909,7 +2075,6 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	}
 
 	block->parent = parent;
-	update_subtree_max_free_order(parent);
 	return err;
 }
 EXPORT_SYMBOL(gpu_buddy_block_trim);
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb1..0b9f2ecf2d14 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -68,14 +68,14 @@
 #define GPU_BUDDY_TRIM_DISABLE			BIT(5)
 
 /*
- * Clear/dirty state of a free block. Ordered so a numerically larger value
- * is "more clear" (DIRTY < MIXED < CLEAR) which lets subtree_block_state be
- * maintained as a simple max-augment over the per-order free tree.
+ * Clear/dirty state of a free block. Encoded as bit flags so
+ * subtree_block_state can be maintained as a bitwise-OR mask over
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
+	unsigned int subtree_block_state;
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
+	 * dirty alike).  The augment field subtree_block_state (a bitwise OR
+	 * of each block's state over the subtree) lets clear and dirty
+	 * allocations prune unsuitable subtrees in O(log N).
+	 * Dirty free blocks coexist here and are also indexed by the
 	 * @dirty tracker for fast dirty allocation lookups.
 	 */
 	struct rb_root *free_tree;
-- 
2.43.0

