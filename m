Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FB2606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4egBJGm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B181112055;
	Wed,  9 Dec 2026 08:38:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D349B11204A;
 Wed,  9 Dec 2026 08:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796805501; x=1828341501;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=y5kMaF7X/vRP35OMJF5nADdhcGuPTbHViGSuDl4d7lo=;
 b=b4egBJGmpbhIypZI98WhkPtRdhOPoPa8AKB9g7geswMmL9TSaHVD5lnx
 +LSa3rNnd7ZBJ84lGa3PPKDNtyh2HnCcTlKMUu2EN52qCvIGGGY8c0Cux
 LrlmQD7Bh7CDkBEtTf6JbKrq2iW+dqdFRFrmQmRHJU/xPo0eck3IkxjIh
 7yaBoNxZS4DplVdEhSBX265snDip8EUlu8sG+vYTyCOLjh9v1WYQavlb8
 MjOgmKv59bojqZowywrDCuqoc2AIzjqrzA4lFlw/etSMlNX9nZL3paPEj
 s7isXgOqFtL3U37nNm1z7kVGqxx9v+irByAAxR7Ld7FGjwBgNscJ/zb05 Q==;
X-CSE-ConnectionGUID: Bef6QHo1S5qf8EAs4yKASA==
X-CSE-MsgGUID: g4d+pBL7S9+d83hLOiG31A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5786154"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5786154"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:21 -0800
X-CSE-ConnectionGUID: 3pEkja/eSfuhRHPnRi819A==
X-CSE-MsgGUID: rcdJ3Qs4TxeNF9Hvqj79cQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15311173"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:20 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: matthew.brost@intel.com, himal.prasad.ghimiray@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v2 3/3] drm/xe/svm: Flush AUTORESET work before querying VMA
 attributes
Date: Wed,  9 Dec 2026 14:07:55 +0530
Message-ID: <20261209083755.3298600-4-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209083755.3298600-1-arvind.yadav@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU unmap queues AUTORESET work for SVM garbage collection. An
attribute query can run before GC finishes and return old attributes
even after the CPU unmap has completed.

Call xe_svm_flush() before taking vm->lock in
xe_vm_query_vmas_attrs_ioctl(). The flush must run outside vm->lock
because the GC worker also takes that lock.

Fixes: 418807860e94 ("drm/xe/uapi: Add UAPI for querying VMA count and memory attributes")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 9b4f05e4f162..e8859508841f 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -2381,6 +2381,9 @@ int xe_vm_query_vmas_attrs_ioctl(struct drm_device *dev, void *data, struct drm_
 	if (XE_IOCTL_DBG(xe, !vm))
 		return -EINVAL;
 
+	/* Make AUTORESET updates from completed CPU unmaps visible. */
+	xe_svm_flush(vm);
+
 	err = down_write_killable(&vm->lock);
 	if (err)
 		goto put_vm;
-- 
2.43.0

