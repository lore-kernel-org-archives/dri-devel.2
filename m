Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBCA606A329
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h1+2S5DA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9C1D10F9CC;
	Tue,  1 Dec 2026 15:08:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6E2510F9CD
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796137715; x=1827673715;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ISdY2nXuauxZDivJOEheYup0HW8YAxIV8kQN+Iv6GXw=;
 b=h1+2S5DAxrhkmS12N8ZSHhpQWcxSgYUX5U2TglRvEWHDUXUBWf17gVuQ
 Rc6/eqDxlXw+7q3ZKXk6DIZxOOVo6bGsXVhEm/rtglNxnGWeocux0Bs03
 uxeJQlybTHJ1JBCvpNEXdtlMco4MVZ08J16XOsfCnhZXNLiVkkaGqSPeh
 ERLavRdgVYoTqgd1T9fq0sFNonhNgY1WIiXcnGvZwiJHC4Km9kFFjoweJ
 YUu0cYpKvZ/xkSxeXbpvTbg7289T0NQpVa8h3EyvGBM9XgnM0dYpZN46C
 SmEH6+UAckWAMqOBTVREl2pZf0vCSt7Hhsjcj5YbOZ7j3UHpbM/mgIIk0 g==;
X-CSE-ConnectionGUID: RDMFg9jDR/ikniCDiTTmrw==
X-CSE-MsgGUID: it93iBWwSdaryu/PQrf6lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4928217"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4928217"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:34 -0800
X-CSE-ConnectionGUID: lJd4+V+uS3+JAo5x+53NGw==
X-CSE-MsgGUID: smH3cmCuT76G/sWrCxOSBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13078213"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:33 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 0/3] accel/ivpu: Remove ctx->lock on MMU context unmap
Date: Tue,  1 Dec 2026 16:01:47 +0100
Message-ID: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-31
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series reduces lock contention during IVPU BO teardown and avoids a
direct-reclaim deadlock by separating VA-node locking from page-table
operations. In BO free, bo_list_lock is held only for the final list removal.

Jozef Wludzik (3):
  accel/ivpu: Avoid taking the context lock when unmapping pages
  accel/ivpu: Separate VA allocator locking from page-table locking
  accel/ivpu: Shorten bo_list_lock hold time in BO free

 drivers/accel/ivpu/ivpu_gem.c         |  5 ++---
 drivers/accel/ivpu/ivpu_mmu_context.c | 22 ++++++++--------------
 drivers/accel/ivpu/ivpu_mmu_context.h |  5 ++++-
 3 files changed, 14 insertions(+), 18 deletions(-)

-- 
2.43.0

