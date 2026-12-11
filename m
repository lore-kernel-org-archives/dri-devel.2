Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48D9606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKlxXGDB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ED8E11215C;
	Fri, 11 Dec 2026 03:26:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA9210EE07;
 Fri, 11 Dec 2026 03:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796959556; x=1828495556;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KpAWwFIU3D9t2yNRZZdIgNGV6hyMnXGy2QhuhlkefPk=;
 b=mKlxXGDBaA3a1yLjiHkxlY9HQ0hh2pYQuOY2T6DieOXCjIF8WVR5u/uw
 t3lg3ELapL9DIAkCFCqnOHl6ZmzVIOuJF08LoCqwBIS0NxVfsarp8PyH4
 j65O+fAUQ9zC9EKAhb95LnuYECg/UzRgbo7oM83BSORurT+2In3t1Dq7X
 WgCSYNj0lrrwNp6j2WjklXv8+PxEnJZGuU6BgRF4iG2/Z6X8aH7wK/teU
 G1KihM1lqphms0ZXVssGb6GEH3wCAbfyV+JRq1QVczHbDLdceeVpq/11I
 39BxY255YnKTVWZSFeu6tQ9B8pq04EPkrOkgDKwsU3OcCYtcYJp1VKswI A==;
X-CSE-ConnectionGUID: MLfZ9r8cRoivp4Fw7vn8VQ==
X-CSE-MsgGUID: eN89nqftRue8uqgvOSmItQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415159"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415159"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:25:56 -0800
X-CSE-ConnectionGUID: s0Qdr/r5SrOt9XBSPjQ95Q==
X-CSE-MsgGUID: TwYQjU0BQT+6Ibsw4dnyGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15912983"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:25:52 -0800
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
Subject: [PATCH 2/4] drm/xe/sync: Do not WARN when a user fence address is not
 writable
Date: Fri, 11 Dec 2026 11:25:34 +0800
Message-ID: <20261211032536.115470-3-baoli.zhang@linux.intel.com>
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

Syzkaller hit a warning in user_fence_worker():

  WARNING: drivers/gpu/drm/xe/xe_sync.c:84 at user_fence_worker+0x347/0x3f0 drivers/gpu/drm/xe/xe_sync.c:84 [xe], CPU#7: kworker/u56:1/14
  Workqueue: xe-ordered-wq user_fence_worker [xe]

A user fence carries an address in the memory of the process that
submitted it. When the fence signals, user_fence_worker() writes the
fence value there with copy_to_user(), and warns if that fails. But the
address is only checked with get_user() when the fence is created. It
may not be writable at all, or the process may unmap or write-protect it
before the fence signals. So any process that can open the render node
can trigger the warning, but WARN*() must not be used for conditions
that user space can trigger (see Documentation/process/coding-style.rst).

Fix this by printing a debug message instead, as is already done when
mmget_not_zero() fails.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_sync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_sync.c b/drivers/gpu/drm/xe/xe_sync.c
index 48a38d64a42ac..211539e7cbbe0 100644
--- a/drivers/gpu/drm/xe/xe_sync.c
+++ b/drivers/gpu/drm/xe/xe_sync.c
@@ -83,7 +83,7 @@ static void user_fence_worker(struct work_struct *w)
 	if (mmget_not_zero(ufence->mm)) {
 		kthread_use_mm(ufence->mm);
 		if (copy_to_user(ufence->addr, &ufence->value, sizeof(ufence->value)))
-			XE_WARN_ON("Copy to user failed");
+			drm_dbg(&ufence->xe->drm, "copy_to_user() failed, ufence wasn't signaled\n");
 		kthread_unuse_mm(ufence->mm);
 		mmput(ufence->mm);
 	} else {
-- 
2.43.0

