Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17870606A331
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hEqJRK2X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6959210E49E;
	Tue,  1 Dec 2026 14:42:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92CAC10E332;
 Tue,  1 Dec 2026 14:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796136164; x=1827672164;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=iUiiCYKzyPIGEhVog0oRVNg6aYaEUUUbt5FQQdg4gt0=;
 b=hEqJRK2XjAxG/NcJa9NC6qr3yxfCTwxnAnu5LYkP7NchBdM/TC0ggQce
 auox3QniOv0bL4U8KdOYlNhXASy5M1NZt4W7VLE+NRVA/lM7/j9Xknjbd
 jU4/wqUE6p0XeS4L8eZ3UAiD/VN2JQD8K6qj0HH5BlFb6My00b5gW5jmx
 ootSd7KPWxhyKUJ7nKsui0Qq5dnFBdNgtb3OT4WOVacWUixiDSIvIplgL
 TwOJKTqtIJhj9rLbHzXL/yEFFHSajyKYu5OF/Zf+YIK6gjKHizanHpcku
 3mlTHMG0kyM1L1K1T3ygLztRcsHXUpdmxfMmwW8WAMrSOXZkGvgq1kWyp Q==;
X-CSE-ConnectionGUID: ZjEL7r0uQ8igLANQksfIVA==
X-CSE-MsgGUID: qtuRmJYrQ2eudVDl/T49kA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5015004"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5015004"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:36 -0800
X-CSE-ConnectionGUID: UdjtfNAnQVGFU7GPEQW3NA==
X-CSE-MsgGUID: St+J6IcMTxWdMH24aLsyHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13493996"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:35 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH 0/6] drm/displayid: cleanups and refactors
Date: Tue,  1 Dec 2026 16:42:25 +0200
Message-ID: <cover.1796136101.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add helpers for checking data block ids, and more.

Jani Nikula (6):
  drm/displayid: add displayid_block_rev() helper for block revision
  drm/displayid: convert data block ids to enum displayid_data_block_id
  drm/displayid: add displayid_is_block() for checking data block ids
  drm/displayid: add displayid_is_cta_block()
  drm/edid: use displayid_is_block() and displayid_is_cta_block()
  drm/edid: use container_of_const() to get at the enclosing displayid
    struct

 drivers/gpu/drm/drm_displayid.c          | 50 +++++++++++++
 drivers/gpu/drm/drm_displayid_internal.h | 91 ++++++++++++++----------
 drivers/gpu/drm/drm_edid.c               | 44 +++++-------
 3 files changed, 122 insertions(+), 63 deletions(-)


base-commit: 08e3c365beb03af44f6c85eeaebf5f7274e59fd3
-- 
2.47.3

