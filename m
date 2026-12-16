Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD71606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=No4ix4QF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5847A10FDFA;
	Wed, 16 Dec 2026 08:20:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4571111251C;
 Wed, 16 Dec 2026 08:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797409201; x=1828945201;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=93ZWscjys7q4a+fqRvzoBVN+CJws1t9tt2IcU5ykR48=;
 b=No4ix4QFtHJMmRGycwC0jaM0u1N5aGr1wTvBDCn+XiiKfeACHYycWOEv
 mS7Jd9C/5uVT/rBzzXcQkvY86RU6U5PBt4kwf9o3lLvNOtqt8Nj6Ptir/
 S/d8hosB0Twwf07sUS+uJqleUCLFQe8GG9NKe4yt0bQMzCMMUppcxcqOk
 sHMcwbVeUtmKswltmIiGemIk6ynwIgCSt3El94JvgNALcDrHEf3T+ykPF
 R7zWnORnkmut0gw06vAvyw3bwLIRseV+kHd2ez9v4+8c/a+PwZP/+ErpW
 uDnlihrPOnPdE6LRKEUOK061qniI2BPR84pjQyRcboSXTtRELvXfSZxKG w==;
X-CSE-ConnectionGUID: gkSJ6Nb1Q3etdWvYnAsAJA==
X-CSE-MsgGUID: B9AZE6biTiCoIJk1C5JbBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6420070"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6420070"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:20:01 -0800
X-CSE-ConnectionGUID: 9Cq+buAIR6SOn7C97eJ6QQ==
X-CSE-MsgGUID: +SErgM4xRB+x2tGubie+Rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17948292"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.226])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:19:57 -0800
Date: Wed, 16 Dec 2026 10:19:54 +0200
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-intel-fixes
Message-ID: <ayJJquuJk8DC7KoW@jlahtine-mobl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave & Sima,

Here goes the final drm-intel-fixes PR towards v7.4.

Two small fixes for perf corner cases and one for YUV420 mode max limit
checking.

Regards, Joonas

***

drm-intel-fixes-2026-12-16:

- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-fixes-2026-12-16

for you to fetch changes up to cdf370cd9feb6407fd05af9b7161e6c931d3ba8d:

  drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure (2026-12-14 15:07:29 +0200)

----------------------------------------------------------------
- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

----------------------------------------------------------------
Arun R Murthy (1):
      drm/i915/scaler: Prune YUV420 modes against the max source width

Umesh Nerlige Ramappa (2):
      drm/i915/perf: Enable the stream before installing its fd
      drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

 drivers/gpu/drm/i915/display/skl_scaler.c |  2 +-
 drivers/gpu/drm/i915/i915_perf.c          | 24 +++++++++++++++++++-----
 2 files changed, 20 insertions(+), 6 deletions(-)
