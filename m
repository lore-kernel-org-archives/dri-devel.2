Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCB5606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoXDoIGI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40D0C10F879;
	Tue,  1 Dec 2026 12:26:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABE3510E99F;
 Tue,  1 Dec 2026 12:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796127960; x=1827663960;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=jrLBx4DpMx4OCB/c62Td3LnmL7wZWDKpIJ7nyCwJOnI=;
 b=EoXDoIGIhmb2KMib/RN4z3RNq9O+yi+fA866rTFB4RNXKv9UsbkVUb8y
 dtcYmT/QJ2xUUXR8tj3rBB83GmtKE+WY/g0YpxfVaPP4TmLHHaRnPSchH
 VriH3AdxIuq2L3OXJRJu5PcO7pdllWwvceFQif5ZccEWkc+F0PKoWlT52
 7EvvkrUFvVaGeABruFn8+EEX78p1zmPEBnCfA64FVS+blaWe1J7OZj1CN
 7U5720EAGSaTATlSPkBYzEhL/f0Nu4ES2qz8qmXJJAryZ4MqVR2XwmmgX
 VrD5T+/ABzkP8bKrXqjtHL8gg8KvztYDYV1XbGqJSXGjv1fOQ0HvIRMbP Q==;
X-CSE-ConnectionGUID: uHmhLjy1SLaXhDHPT0Rbzg==
X-CSE-MsgGUID: 3/IBBuxEQ1usBBGfDrW13w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4911208"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4911208"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 04:26:00 -0800
X-CSE-ConnectionGUID: dDLkGrmRRVGDUBHH9ksmuQ==
X-CSE-MsgGUID: /j9Q4t9CRZKRedhsD87adg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="14856213"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
 by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 04:25:57 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: skinsburskii@gmail.com,
	intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellstrom <thomas.hellstrom@linux.intel.com>, linux-mm@kvack.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Date: Tue,  1 Dec 2026 18:36:28 +0530
Message-ID: <20261201130627.3544416-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hmm_range_fault_unlocked_timeout() starts its retry deadline before
mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
before calling hmm_range_fault_locked(). Both calls can sleep for a
long time if another thread is invalidating or holds mmap_lock for
write. Today, if that sleep is longer than the timeout, we return
-EBUSY without even trying the fault, although nothing invalidated
our range.

This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
notifier waits for a hung job to time out. Another thread repinning
its own userptr waits behind it for more than
HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:

  xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
  xe/xe_ioctl-CRITICAL: error: -16 != 0

Time spent waiting in mmu_interval_read_begin() and
mmap_read_lock_killable() still counts toward the deadline, but only
check for expiry after hmm_range_fault_locked() returns -EBUSY with
mmap_lock still held, i.e. after an actual invalidation collision.
A long wait therefore no longer fails on its own; the fault is always
attempted at least once. The deadline is still reset when a fault
drops mmap_lock.

For drm_gpusvm_get_pages() this restores the behaviour of the
open-coded loop the helper replaced, which only checked the deadline
after hmm_range_fault() returned -EBUSY.

v2: (Stanislav)
- Clarify that notifier/mmap_lock wait time still counts toward the
  deadline and that expiry is only checked after an invalidation
  collision
- Scope the "restores previous behaviour" statement to
  drm_gpusvm_get_pages(); the old drm_gpusvm_range_evict() loop could
  time out before faulting (Stanislav)

Assisted-by: LLM
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
Cc: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 mm/hmm.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 9871d3c3cd07..dbaedd5e4c1b 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -815,15 +815,15 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 			return -EFAULT;
 		}
 
-		if (timeout && time_after(jiffies, deadline)) {
-			mmap_read_unlock(mm);
-			return -EBUSY;
-		}
-
 		locked = true;
 		ret = hmm_range_fault_locked(range, &locked);
-		if (locked)
+		if (locked) {
 			mmap_read_unlock(mm);
+			/* Only act on an expired deadline after an invalidation collision */
+			if (ret == -EBUSY && timeout &&
+			    time_after(jiffies, deadline))
+				return -EBUSY;
+		}
 	} while (ret == -EBUSY);
 
 	return ret;
-- 
2.50.1

