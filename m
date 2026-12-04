Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB1A606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsjNUvZk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F38A112B49;
	Fri,  4 Dec 2026 06:53:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC271129CE;
 Fri,  4 Dec 2026 06:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796367210; x=1827903210;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=vkSlctgXOXIsUzmJqJ22DIfeObQ+3yK6RQp4l1aEfhE=;
 b=hsjNUvZkCn/82vKDQrKp/GQkFSOiQXDO5cAbLl50mcybZQsoyUnRE+fL
 844qwD3VPiOm7unex2VR2J5CtGYhCWiPCGD/gXXE4e9a8OGF7NUzNBhet
 LtuMrx6/yXndHHRX2Q7n71dRRx/lexWjBadX6P6A3AwM1k/pqmKB2j2hi
 Ta5g7AIC/ZfXaVJjW/P/fvxdJRWxhV+O5dJVhMJKiglfBGIyxLo4ctdvy
 uTg4mrJLJuwXHWVRPZwg4t8v9GSd0Dc2eI9CVjh2ZTblk2RaJTRuBrEt1
 G0JcHAKsefiFDDCMS7TCkNcBk8PZd1BKo7v6PFs5yTET1eRb8DyC3FOn4 w==;
X-CSE-ConnectionGUID: O5x0hKC6QK2g75uE73J+Qw==
X-CSE-MsgGUID: S2oC9hCfRtexaX2B1mVYkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5341204"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5341204"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:53:29 -0800
X-CSE-ConnectionGUID: eMdcY8HbQoSlj5prx5n59A==
X-CSE-MsgGUID: +uUZ4ABfTA6s27+YuyVdfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13917081"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:53:27 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 0/2] Fix invalidated inline DMA mappings in GPUSVM
Date: Fri,  4 Dec 2026 12:23:16 +0530
Message-ID: <20261204065318.1785149-1-arvind.yadav@intel.com>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes in v2:
- Clear inline DMA state during unmap instead of retrying after HMM
  (Matthew Brost).
- Add the Xe snapshot patch and track cleared PTEs through commit.
- Update the inline DMA helper's lifetime documentation.

Arvind Yadav (2):
  drm/xe: Snapshot inline DMA addresses before staging page tables
  drm/gpusvm: Clear inline DMA mapping state on unmap

 drivers/gpu/drm/drm_gpusvm.c     |  5 ++
 drivers/gpu/drm/xe/xe_pt.c       | 82 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  2 +
 include/drm/drm_gpusvm.h         | 14 +++---
 4 files changed, 89 insertions(+), 14 deletions(-)

-- 
2.43.0

