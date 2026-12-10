Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B078E606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L30QuQdO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B30D112B92;
	Thu, 10 Dec 2026 14:47:58 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013046.outbound.protection.outlook.com
 [40.93.196.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3F3E112B8C;
 Thu, 10 Dec 2026 14:47:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qgToS/hADCtbhk05wP3K+ufO4uDN76loemeMKt/I+Eyp41vIzbU/2q7BFpdH+JBuik8pbo6tWeFYJL3zcaJuYzFn5JOpaeRgIEeIXqop2wtj1p0KDmrie/2tkUArZVqckU3ZpHkG4TGwl0TuacEZUS/F7qWgyuO57Fgu3bUq781yD9nmIlEjqmW3xq3taA71eVS/hvyX+sM97pHKeGp4E5l/WIB2wlrmRH0x6yBpjAdKVv/w1cdcZGIhq8yKI4Urqr0XUacssG2olFn/oKQdhMIM3e+bW1glWhcNKbDSaN+qtymFZv2Q5V0dJwi9zDSiGQOQWFHg42FcEgBY2+29uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ytbXx4k47mjBcAzYZ1kVY18A4Ko7QzkMW6xyQlycbTY=;
 b=FOy2ptxjBtO7B5Y5IdQgM6b97/tVubCHeNTppY59W7cc4UtLH++N57fPnONNozd3j7xOeTEmgZn98A6yC6ozV8S8Q7s0M023bSun1kS4/1yuhDgPCtidnKhnmtZj44aSNZFJBywmAcEc1yOCvFUJRFSDXXEoS6qcUmm/iTk8q5FFzebyH2P0OPl5kfw47My6uUuU14ICvu2V2aM0mR/mth/6zP8KK41Y08HKkx6pwZH0pOMgjsOQ39cslIT2wB9Vuz6OT19NGZIANIAOleo1lgz+oNZ84dHo/FjQUIYIgKd7JFf1+7+YKa0wlSg2J6wYXSlro8ONFW4yEzp+Ng+reg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ytbXx4k47mjBcAzYZ1kVY18A4Ko7QzkMW6xyQlycbTY=;
 b=L30QuQdO4DvosBY084Dk+AQOCjMBmBLsVN/bC7dij3dibWvSZjp1U8LqZ1yQSIycXoFAh6X5kqfGwKaGldp+FbfJrPg367clSHfFAPWSFHKv/0FALDgCWTjWqs96OIWFCRUq8AWdiJ+9bh9sFC3IRyKQKkQMx7jxNRiaEifPC2g=
Received: from CH2PR17CA0013.namprd17.prod.outlook.com (2603:10b6:610:53::23)
 by PH7PR12MB6395.namprd12.prod.outlook.com (2603:10b6:510:1fd::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:47:42 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::9) by CH2PR17CA0013.outlook.office365.com
 (2603:10b6:610:53::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:47:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL6PEPF0006C3DB.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:47:41 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:47:39 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v6 1/2] gpu/buddy: find range-biased blocks in the free trees
Date: Thu, 10 Dec 2026 09:47:31 -0500
Message-ID: <dcf40f7a683026f3be01bf2a207bbafed2fa2de2.1796913888.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796913888.git.William.Palacek@amd.com>
References: <cover.1796913888.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|PH7PR12MB6395:EE_
X-MS-Office365-Filtering-Correlation-Id: dfd501d8-5658-41c2-9d6d-08df56cc8adc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|10067099003|261021121427099003|261026121527099003|261102123227099003|261102130727099003|261026140227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: TGSiEfSPJAuJYZRZQf2h3Yl9Z1CLqathRQRnVmI/3tMF4NRxDQhr16dACIRO/NVn6xzA9X34tEZ3L9uItId37jnrXL0q0vND5GeAU2PA/4bqX87uhQuxZ/bXq2H0MO2eVfZ5qjluogofN9W6al/tcyRu+wx4e4DGOtEComNrvzGALEtLRy9hFOV0NyXNWJz8s15NrjGOK/V7ny3QUVB/9R1ZzxctZ/YxTdBLZHkOfYlSSVcubjsHfcZdtFzTnpAVygKfcqbsBnhLa/lcN+3QoSE9wH8pXSq0ImBxhIYCyO9opFbZVr6T5sWq3AYdSeNS70KXEZQ/ADY9u6ZR2gkY3Qn+qPy0L4FR3H1On+AlZGajkjI5DK/821aWV4BuYA1t/g0Kgir0SJ+ZUlDbsZTy1lviVqAcmaSykqEjxauNbSLiw4UJOPwk3xeecRnGseGQpPRKe9FF+Xu+YcYfwqzacoRtLEUtOwCQuJdX23RE05CyNmLaOR/XN37TFACSHHEhgxDXmeP6GPI4EUJU05PsBWaMtumG7Nweq7ndwh1VJ+mcX1P+1b10ZUEeaQlbme+ufnhFLMJkejbrPItyG/MOdzeL0Xm0nElIf5X8OrEDW75cTjxeOZofT4SYLsXTZIX1V7ikywci7q2pBWyVUumRLX5Yemi2cAGKNWlaqRWlCTurt6dxxqn/qMFiIBdwShwjugnKMo8BOqbhgDGDdhkGwQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261102130727099003)(261026140227099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: m5I0zNhn3FgC0SSCgJh0I6pmLIPA7oQB+y7s6zlpCo5cF8CRegRex5S6E4NA5IPdVxs2iPngRyzP+AexwP9yqCUTsrTOHYdIPR4Sk4WWAYKJYdy7IRKgA996nrtbhywrCvWqmMhpz82BRqa54zk7/eFqQBX/TvnbyjidlwqBa19IMDbhtIrAOn6QUuE0yKQMRGWHpDFbba2V08bQ9mFCB8fYiQGzGB4p03reOayKOQZFboFg1c0Xjp76qM5LrYFMd3aTmTLvabqkXoxK5ks54PSyKWB3Kf4OKx6dkZ7ditliOEk5wwP37SICNOkQD0VCSsTS03oLRwXUUaZGGwnVHeu0lTyKKK8jIAgW2XeW3wRlKJm9E/4V7YKnWmwyGAibVOlOIDCWE4kYfF+DfW22Ugke5Un1RuFuK+RIPWtQC/J1nu0TCY/oxn2CwbrvSa+w
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:47:41.2491 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfd501d8-5658-41c2-9d6d-08df56cc8adc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6395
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
  straddle the range edge.

- A top-down request, or any request while only one class is free, takes
  either class at once. A top-down clear request can therefore get dirty
  memory while cleared memory is free; amdgpu allocates VRAM top-down
  unless the CPU needs access, and clears such memory for a cleared
  buffer.

- Before splitting a free block of mixed class, the first pass halves
  it down to the request size with the dirty tracker, keeping the upper
  half whenever it is of the requested class or mixed.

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

Time for the 4096 allocations, tip -> v6:

  dirty, normal: 406,144 us -> 96,723 us (-76%)

  dirty, top-down: 409,173 us -> 126 us (-100%)

  clear request, normal: 500 us -> 116 us (-77%)

  clear request, top-down: 503 us -> 125 us (-75%)

  no clear memory, dirty request: 593 us -> 176 us (-70%)

  no clear memory, dirty request, top-down: 599 us -> 208 us (-65%)

  no clear memory, clear request: 594 us -> 180 us (-70%)

  no clear memory, clear request, top-down: 603 us -> 205 us (-66%)

One case is slower: a dirty request that is not top-down, with 3840 free
cleared 128 KiB blocks below 64 MiB of free dirty space, takes 68,011 us
instead of 2,316 us, as it still steps past the cleared blocks in each
order below the one that fits.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Cc: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Signed-off-by: William Palacek <William.Palacek@amd.com>
---

Notes:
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

 drivers/gpu/buddy.c       | 364 ++++++++++++++++++++++++++------------
 include/linux/gpu_buddy.h |   7 -
 2 files changed, 255 insertions(+), 116 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05af..9958fe87379f1 100644
--- a/drivers/gpu/buddy.c
+++ b/drivers/gpu/buddy.c
@@ -602,7 +602,6 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 	block->header = offset;
 	block->header |= order;
 	block->parent = parent;
-	block->subtree_max_free_order = GPU_BUDDY_NO_FREE_ORDER;
 
 	RB_CLEAR_NODE(&block->rb);
 
@@ -628,6 +627,26 @@ rbtree_last_free_block(struct rb_root *root)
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
 			     enum gpu_block_state min_block_state)
@@ -666,6 +685,55 @@ rbtree_last_clear_free_block(struct rb_root *root,
 	return block;
 }
 
+static struct gpu_buddy_block *
+rbtree_last_clear_free_block_in(struct rb_root *root, u64 low, u64 high,
+				enum gpu_block_state min_state)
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
+		pruned = block->subtree_block_state < min_state;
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
+			    gpu_block_cached_state(block) >= min_state) {
+				if (gpu_block_cached_state(block) == GPU_BLOCK_CLEAR)
+					return block;
+				/* Mixed: use it only if no clear block is found. */
+				fallback = block;
+				min_state = GPU_BLOCK_CLEAR;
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
@@ -718,27 +786,6 @@ static void rbtree_remove(struct gpu_buddy *mm,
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
@@ -751,7 +798,6 @@ static void mark_allocated(struct gpu_buddy *mm,
 	mm->used_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_remove(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void __mark_free(struct gpu_buddy *mm,
@@ -773,7 +819,6 @@ static void __mark_free(struct gpu_buddy *mm,
 	mm->free_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_insert(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void mark_free(struct gpu_buddy *mm,
@@ -893,8 +938,6 @@ int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size)
 
 	size = round_down(size, chunk_size);
 
-	BUILD_BUG_ON(GPU_BUDDY_MAX_ORDER > S8_MAX);
-
 	mm->size = size;
 	mm->avail = size;
 	mm->chunk_size = chunk_size;
@@ -1274,94 +1317,213 @@ static bool block_incompatible(struct gpu_buddy_block *block, unsigned int flags
 }
 
 static struct gpu_buddy_block *
-__alloc_range_bias(struct gpu_buddy *mm,
-		   u64 start, u64 end,
-		   unsigned int order,
-		   unsigned long flags,
-		   bool fallback)
+__alloc_range_clear_block(struct gpu_buddy *mm,
+			  u64 start, u64 end,
+			  unsigned int order,
+			  unsigned long flags)
 {
-	u64 req_size = mm->chunk_size << order;
 	struct gpu_buddy_block *block;
-	LIST_HEAD(dfs);
+	unsigned int tmp;
 	int err;
-	int i;
-
-	end = end - 1;
 
-	/*
-	 * This range-constrained search hands back the highest/right-most
-	 * address that satisfies the request: the roots are seeded high-to-low
-	 * and the right (higher-address) child is descended first, making
-	 * top-down the default placement here.
-	 */
-	for (i = mm->n_roots - 1; i >= 0; --i)
-		list_add_tail(&mm->roots[i]->tmp_link, &dfs);
+	/* Only clear, non-top-down requests benefit from class navigation. */
+	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
+	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
+	    !gpu_buddy_clear_avail(mm))
+		return NULL;
 
-	do {
-		u64 block_start;
-		u64 block_end;
+	for (tmp = order; tmp <= mm->max_order; ++tmp) {
+		enum gpu_block_state min_state;
+		u64 size;
 
-		block = list_first_entry_or_null(&dfs,
-						 struct gpu_buddy_block,
-						 tmp_link);
-		if (!block)
+		size = mm->chunk_size << tmp;
+		if (size > end - start)
 			break;
 
-		list_del(&block->tmp_link);
+		min_state = (tmp == order) ? GPU_BLOCK_MIXED : GPU_BLOCK_CLEAR;
+		block = rbtree_last_clear_free_block_in(&mm->free_tree[tmp],
+							start, end - size,
+							min_state);
+		if (block)
+			goto split_down;
+	}
 
-		if (block->subtree_max_free_order < (int)order)
-			continue;
+	return NULL;
 
-		block_start = gpu_buddy_block_offset(block);
-		block_end = block_start + gpu_buddy_block_size(mm, block) - 1;
+split_down:
+	while (gpu_buddy_block_order(block) != order) {
+		err = split_block(mm, block);
+		if (unlikely(err))
+			goto err_undo;
 
-		if (!overlaps(start, end, block_start, block_end))
-			continue;
+		block = block->right;
+	}
 
-		if (block_start < start || block_end > end) {
-			u64 adjusted_start = max(block_start, start);
-			u64 adjusted_end = min(block_end, end);
+	return block;
 
-			if (round_down(adjusted_end + 1, req_size) <=
-			    round_up(adjusted_start, req_size))
+err_undo:
+	__gpu_buddy_undo_splits(mm, block);
+	return ERR_PTR(err);
+}
+
+static bool
+find_class_slot(struct gpu_buddy *mm, struct gpu_buddy_block *block,
+		u64 req_size, unsigned long flags, u64 *out_offset)
+{
+	enum gpu_block_state required, state;
+	u64 offset, size;
+
+	offset = gpu_buddy_block_offset(block);
+	size = gpu_buddy_block_size(mm, block);
+	required = (flags & GPU_BUDDY_CLEAR_ALLOCATION) ? GPU_BLOCK_CLEAR :
+							  GPU_BLOCK_DIRTY;
+
+	/* Skip the block if it doesn't match the requested class. */
+	state = gpu_dirty_range_state(&mm->dirty, offset, size);
+	if (state != required && state != GPU_BLOCK_MIXED)
+		return false;
+
+	/* Halve the block and use the upper half if the class matches. */
+	while (size > req_size) {
+		size >>= 1;
+		state = gpu_dirty_range_state(&mm->dirty, offset + size, size);
+		if (state == required || state == GPU_BLOCK_MIXED)
+			offset += size;
+	}
+
+	*out_offset = offset;
+	return true;
+}
+
+static struct gpu_buddy_block *
+__alloc_range_block(struct gpu_buddy *mm, struct rb_root *root,
+		    u64 start, u64 end, u64 req_size,
+		    bool fallback, unsigned long flags,
+		    u64 *out_offset)
+{
+	struct gpu_buddy_block *last;
+	struct rb_node *node;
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
+			break;
+
+		/* Fallback: ignore class, take the highest aligned slot in the range. */
+		if (fallback) {
+			low = max(block_offset, start);
+			high = min(block_end, end);
+			if (high < req_size)
 				continue;
 
-			/*
-			 * Strict pass: don't split a partially-overlapping free
-			 * block; rejecting its child would strand the split. Let
-			 * the fallback pass consume it (either class accepted).
-			 */
-			if (!fallback && gpu_buddy_block_is_free(block))
+			offset = round_down(high - req_size, req_size);
+			if (offset < low)
 				continue;
+
+			*out_offset = offset;
+			return block;
 		}
 
-		if (!fallback && block_incompatible(block, flags))
+		if (block_offset < start || block_end > end)
 			continue;
+		if (block_incompatible(block, flags))
+			continue;
+		/* Find the highest req_size slot of the requested class. */
+		if (!find_class_slot(mm, block, req_size, flags, out_offset))
+			continue;
+		return block;
+	}
 
-		/* Not pruned at @order, so this block itself is FREE */
-		if (contains(start, end, block_start, block_end) &&
-		    order == gpu_buddy_block_order(block))
-			return block;
+	return NULL;
+}
 
-		if (!gpu_buddy_block_is_split(block)) {
-			err = split_block(mm, block);
-			if (unlikely(err))
-				goto err_undo;
-		}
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
 
-		list_add(&block->left->tmp_link, &dfs);
-		list_add(&block->right->tmp_link, &dfs);
-	} while (1);
+	if (start >= end)
+		return ERR_PTR(-ENOSPC);
 
-	return ERR_PTR(-ENOSPC);
+	/* A clear request first looks for clear memory. */
+	preferred_block = __alloc_range_clear_block(mm, start, end,
+						    order, flags);
+	if (preferred_block)
+		return preferred_block;
 
-err_undo:
 	/*
-	 * We really don't want to leave around a bunch of split blocks, since
-	 * bigger is better, so make sure we merge everything back before we
-	 * free the allocated blocks.
+	 * First take only blocks that fit inside the range and match the
+	 * requested class, then (fallback) any block that fits. Top-down takes
+	 * the highest offset over all orders.
 	 */
-	__gpu_buddy_undo_splits(mm, block);
+	fallback = (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
+		   !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);
+	for (;;) {
+		unsigned int tmp;
+
+		for (tmp = order; tmp <= mm->max_order; ++tmp) {
+			struct gpu_buddy_block *block;
+			u64 offset;
+
+			block = __alloc_range_block(mm, &mm->free_tree[tmp],
+						    start, end,
+						    req_size, fallback,
+						    flags, &offset);
+			if (block &&
+			    (!preferred_block || offset > max_offset)) {
+				preferred_block = block;
+				max_offset = offset;
+				if (!(flags & GPU_BUDDY_TOPDOWN_ALLOCATION))
+					break;
+			}
+		}
+
+		if (preferred_block || fallback)
+			break;
+
+		fallback = true;
+	}
+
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
+
+err_undo:
+	__gpu_buddy_undo_splits(mm, preferred_block);
 	return ERR_PTR(err);
 }
 
@@ -1371,18 +1533,7 @@ __gpu_buddy_alloc_range_bias(struct gpu_buddy *mm,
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
@@ -1880,17 +2031,13 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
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
@@ -1909,7 +2056,6 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	}
 
 	block->parent = parent;
-	update_subtree_max_free_order(parent);
 	return err;
 }
 EXPORT_SYMBOL(gpu_buddy_block_trim);
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb13..ddc4eca84175b 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -141,15 +141,8 @@ struct gpu_buddy_block {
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
 
-- 
2.43.0

