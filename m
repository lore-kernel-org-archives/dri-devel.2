Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B573606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZuLYcmI5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0232B1120DD;
	Fri, 11 Dec 2026 03:26:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B7631120DD;
 Fri, 11 Dec 2026 03:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796959562; x=1828495562;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ScSroNKdY15gFC2XgFKCrW3bM0wNuEA223olk5PR8MU=;
 b=ZuLYcmI5mYXUAB6lMPeyXBgkVUK35NSLgG8AE2Phd/Z7J6lQsahaq2Dx
 Tw5//0R/THZGy3IcrAlz1V8mmc6MFHzoioWqATs08jUKGYPKCSjYqIWAN
 7H8cDGY6Yz9+iHATwPxaDCtwu4G4khXDEVDdyHxGrVlMNcTT0CFVF6JNj
 chpkye1yIqEMAPt8WNZBFPWuudrXC/VtghqO8wTtt6UQwbO92WtU32MR7
 ZQBWA7yI2l73g9rqcn7aaVomILWFB37qsZDzvZ843dDOYfzfMABItQETZ
 1gkgNWabaWjztayeNz02PQuxCIdsT5AuDdwYQ/OS2VG/GkhOkXMMYzVqp w==;
X-CSE-ConnectionGUID: KPDGkHuSQoqx3d3IsjnpOg==
X-CSE-MsgGUID: ZHOr5wn9QZigeeZSFmcG7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415173"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415173"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:26:01 -0800
X-CSE-ConnectionGUID: jwCyswAnSZGbU8h4s4IUkQ==
X-CSE-MsgGUID: jrIuXpWUR1+QeNykkQ8q3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15913024"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:25:57 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 matthew.auld@intel.com, rodrigo.vivi@intel.com,
 himal.prasad.ghimiray@intel.com, honghuan@amd.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch,
 Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH 3/4] drm/gpusvm: Do not WARN when a user-sized pages array
 cannot be allocated
Date: Fri, 11 Dec 2026 11:25:35 +0800
Message-ID: <20261211032536.115470-4-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syzkaller hit a warning in kvmalloc() while binding a userptr in xe:

  WARNING: mm/slub.c:7023 at __kvmalloc_node_noprof+0x743/0xa40 mm/slub.c:7023, CPU#9: syz.3.4/2783
  Call Trace:
   _kvmalloc_array_node_noprof include/linux/slab.h:1374 [inline]
   drm_gpusvm_get_pages+0x55b/0x1df0 drivers/gpu/drm/drm_gpusvm.c:1504
   xe_vma_userptr_pin_pages+0x25e/0x370 drivers/gpu/drm/xe/xe_userptr.c:77 [xe]
   new_vma+0x84f/0xa30 drivers/gpu/drm/xe/xe_vm.c:2662 [xe]
   vm_bind_ioctl_ops_parse+0xe7c/0x24b0 drivers/gpu/drm/xe/xe_vm.c:2840 [xe]
   xe_vm_bind_ioctl+0xd29/0x2440 drivers/gpu/drm/xe/xe_vm.c:4077 [xe]

drm_gpusvm_get_pages() allocates the pfns and dma_addr arrays with one
entry per page of the range. For SVM ranges the size is bounded by the
chunk size, but xe passes the whole userptr VMA, whose size userspace
chooses and which is only checked against the size of the VM. A large
enough userptr makes the allocation exceed INT_MAX, which kvmalloc()
refuses with a warning unless __GFP_NOWARN is given.

Fix this by passing __GFP_NOWARN to both allocations. The bind still
fails with -ENOMEM.

Fixes: 9e9787414882 ("drm/xe/userptr: replace xe_hmm with gpusvm")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e846..461fac8291cd7 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1829,7 +1829,7 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 			goto set_seqno;
 	}
 
-	pfns = kvmalloc_objs(*pfns, npages);
+	pfns = kvmalloc_objs(*pfns, npages, GFP_KERNEL | __GFP_NOWARN);
 	if (!pfns)
 		return -ENOMEM;
 
@@ -1849,7 +1849,8 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 			if (drm_gpusvm_pages_first_dma(&svm_pages[p], NULL))
 				continue;
 			svm_pages[p].dma_addr =
-				kvzalloc_objs(*svm_pages[p].dma_addr, npages);
+				kvzalloc_objs(*svm_pages[p].dma_addr, npages,
+					      GFP_KERNEL | __GFP_NOWARN);
 			if (!svm_pages[p].dma_addr) {
 				err = -ENOMEM;
 				goto err_free;
-- 
2.43.0

