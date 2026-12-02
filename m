Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43ACF606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZEwAuLxB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E6C4112661;
	Wed,  2 Dec 2026 23:34:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 993B011264E;
 Wed,  2 Dec 2026 23:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796254446; x=1827790446;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KMaNBltehjci8wGaAQysQA/QxL+ioZJgxbfJ7Cras+8=;
 b=ZEwAuLxBj2WmV5TaiHgIdY6Wp+hMy5xwtYCnMMRnbQVn9TPFHFjBE8xH
 gRCqZitCFlH/InJMiArr7mi1cUY4eW8wqbv3DWNPKfvCW8U/UGE88xmq0
 RgZPkKSak2qPCJwQfkoEEVr1tFYDPyYOs8NAPhEyamMhp7gwAA8IoiB6o
 ih1AD0liACr/21QVIDXg4mT4qvRo03F6MXqRS+ddwfdvAqXOy+Os2RP7w
 HO3AXqfepD9PusXN0H5MKfiqxRBvCrEyx725MIhBMw1N5oPYwmNo3Fcdp
 1NS5aNBggt/ZfjgW7ERZok0hpCxF7MT71RwPS0TxidWqo9Xf+2CZMPaUt w==;
X-CSE-ConnectionGUID: U/4XhBLjQvOnHhcuoC2Y5w==
X-CSE-MsgGUID: 5WqElG6BSCirOmNVP4ZkTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5203325"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5203325"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:33:31 -0800
X-CSE-ConnectionGUID: Q8u2cH9BQrqqsRYWPiA62w==
X-CSE-MsgGUID: 0ngfRGT2Qvq1LKGe1ywixw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13484102"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:33:30 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Auld <matthew.auld@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 stable@vger.kernel.org
Subject: [PATCH v5 27/36] drm/xe/display: Flush cleanup work on unregister
Date: Wed,  2 Dec 2026 15:33:14 -0800
Message-Id: <20261202233323.3743190-28-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202233323.3743190-1-matthew.brost@intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_device_remove() calls xe_display_unregister() and then
xe_bo_pci_dev_remove_all(), which drops all DMA mappings by evicting
every bo. Framebuffers pinned for scanout via ttm_bo_pin() are on the
unevictable list and are not on the xe pinned lists, so they rely on
drm_atomic_helper_shutdown() in intel_display_driver_unregister() to be
unpinned first.

However, the shutdown commit unpins the old plane state from the
asynchronous cleanup work (intel_atomic_cleanup_work()), which is not
flushed until intel_display_driver_remove() runs from a devm action,
after xe_device_remove(). A scanout bo can therefore still be pinned
when xe_bo_pci_dev_remove_all() runs and keep its DMA mapping past
device removal. Unmapping it on final release, after the pci device has
left its IOMMU group, dereferences a NULL iommu group.

Flush the cleanup work in xe_display_unregister() so all framebuffers are
unpinned before the bos are evicted.

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/display/xe_display.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index b1a6008bf15c..68d29d78dc8b 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -155,6 +155,14 @@ void xe_display_unregister(struct xe_device *xe)
 
 	intel_display_driver_runtime_pm_disable(display);
 	intel_display_driver_unregister(display);
+
+	/*
+	 * The shutdown commit unpins the framebuffers from the asynchronous
+	 * cleanup work. Flush it so they are unpinned, and thus visible to
+	 * the eviction in xe_bo_pci_dev_remove_all(), before the device
+	 * is removed.
+	 */
+	intel_display_flush_cleanup_work(display);
 }
 
 void xe_display_shutdown(struct xe_device *xe)
-- 
2.34.1

