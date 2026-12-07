Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E484B606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mm9OCt6S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B61F10F038;
	Mon,  7 Dec 2026 07:51:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED6F610F025;
 Mon,  7 Dec 2026 07:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796629914; x=1828165914;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4j3UBTxNvMaV6RR1Tvf3tCW0oS+fYjw9RhNI7dGCUDM=;
 b=mm9OCt6SxBGBdnE63aMcn98iqNJM67EPB+ljDnUUONltKIis1t6ikeLt
 hSU9Dii4ABbiCglvDbOVcBVwEYaByS3KvbZZCJQZUOJ1W+Np74gygoo/q
 xZ+zj/aLINLnSPFsi8zkIY8SJDfhFob5g/EBowxxnCuNa9EVYSzvVKdis
 TFSxTgzRbFJ7jkhrdOXT1MfublwBtnp0+6MBjR77EvIpMG0uwVvaZFbZl
 0UsCguY4ly3bPJMeoSuB8FHUipHDZRx7EUwG120Bahd0FDzF53GDwubEh
 rc1QxWDYJdjaPLcK/0Bu7Qe0XiHB2QNGoUPGikrZd6OBC61ihKbRkXiJ8 w==;
X-CSE-ConnectionGUID: PuUZ9L3oQG6xkJZmldYw+Q==
X-CSE-MsgGUID: AfENg4C3TMeeW8RCsZTJrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5471312"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5471312"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:51:53 -0800
X-CSE-ConnectionGUID: l3RTwhbmRjyC77FqTSZi1A==
X-CSE-MsgGUID: TeX8UhfCSQe4rrtF4IzsbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14897770"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:51:50 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v3 0/2] Fix invalidated inline DMA mappings in GPUSVM
Date: Mon,  7 Dec 2026 13:21:39 +0530
Message-ID: <20261207075141.2437394-1-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Invalidation during HMM can leave stale inline DMA state. This skips
DMA array allocation and makes the mapper use a DMA address as an
array pointer, causing a KASAN report in the Xe prefetch worker.

  ===================================================================
  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]


Following Matt's suggestion, clear inline DMA state during unmap
instead of adding another retry after HMM.

Prepare Xe first by copying inline entries under notifier_lock for
page-table staging. When an invalidated userptr stages cleared PTEs,
preserve that state in tile_invalidated at commit.

The GPUSVM change depends on the preceding Xe patch to handle inline
storage being cleared during invalidation. Both patches must be
included when backporting this fix.

Changes in v2:
- Clear inline DMA state during unmap instead of retrying after HMM
  (Matthew Brost).
- Add the Xe snapshot patch and track cleared PTEs through commit.
- Update the inline DMA helper's lifetime documentation.

Changes in v3: (Sashiko)
 - Skip the second operation scan unless a userptr bind staged cleared
   PTEs.
 - Keep pt_op->vma clearing in the original commit loop for the common
   case.
 - Reset the per-tile tracking flag on each preparation attempt.
 - Protect DMA storage checks and array installation with notifier_lock
   to avoid racing with inline storage clearing during invalidation.
 - Allocate outside notifier_lock and free unused allocations after
   unlocking.
 - Update the get_pages() comment to remove the stale-inline explanation.

Arvind Yadav (2):
  drm/xe: Handle invalidated DMA storage during page-table staging
  drm/gpusvm: Clear inline DMA mapping state on unmap

 drivers/gpu/drm/drm_gpusvm.c     | 35 +++++++++---
 drivers/gpu/drm/xe/xe_pt.c       | 93 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  4 ++
 include/drm/drm_gpusvm.h         | 14 ++---
 4 files changed, 122 insertions(+), 24 deletions(-)

-- 
2.43.0

