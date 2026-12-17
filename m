Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAD4606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+uxi5AT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 026E31132CF;
	Thu, 17 Dec 2026 17:54:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BFD21132C7;
 Thu, 17 Dec 2026 17:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529841; x=1829065841;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=GJ7lQ56syRrIvHhx5AmCwQ5Br8pQrQIDLaHwWZ9JNbA=;
 b=J+uxi5ATqLn2eSRjcENlHnqDuMdncBtRjqD1TKHZTwiRxScmlTgpqnta
 ts6TTMuz4J+v8jgw4QwvWZsGUZDdbqSNDSDZ1cCUjWQgRF/qNbkrjcTXD
 cA8bYLCuUoOjJvneeFKt+WwZ34fJF/+F0WLDGVs7NqrHTaG9fdHqgWKsU
 AI0bVxm5eFQIZoqkhUeBuaCY1qc6vwfomvUJ4tg4JN6A0WFFP3A8rgAWs
 6ygMoZ4SQen8D9WU/CltSY2EpVcYtdlIRP6w7BsUfblBVjycTXnothea+
 hM5sYP3XPkLxOzVgFa35TnamuVAtCHrM0WMQayRbJ04RNMvpxHf5RSW9x w==;
X-CSE-ConnectionGUID: 9gmBK0ufTMiZZd2DG+nN/Q==
X-CSE-MsgGUID: u/5g4dtBSsOe41xkGLFepA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6604352"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6604352"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:50:40 -0800
X-CSE-ConnectionGUID: 7EGF5MaoQ9SjBoI+SVsRNA==
X-CSE-MsgGUID: NAc4Ln7hRsKglwDyRaH3xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18275169"
Received: from slindbla-desk.ger.corp.intel.com (HELO fedora)
 ([10.245.245.162])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:50:36 -0800
Date: Thu, 17 Dec 2026 18:50:22 +0100
From: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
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
Subject: [PULL] drm-xe-next-fixes
Message-ID: <ayQg3kFKFrJXaDeY@fedora>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona

This week's drm-xe-next-fixes PR towards 7.5

Only three fixes, nothing that stands out.

Thanks,
Thomas

drm-xe-next-fixes-2026-12-17:
Driver Changes:
drm/xe/hwmon: Remove registration lock (Rodrigo Vivi)
drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon (Rodrigo Vivi)
drm/xe/ras: Skip page offline processing if page offline policy is disabled (Soham Purkait)
The following changes since commit 0305271b007d331df4ca0a60ce864aa31bee472f:

  drm/xe/cri: Drop force_probe requirement (2026-12-10 18:29:10 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-next-fixes-2026-12-17

for you to fetch changes up to 364c28ac3339f03c87cea4f22a672d9f45cb8a4e:

  drm/xe/ras: Skip page offline processing if page offline policy is disabled (2026-12-17 16:14:41 +0100)

----------------------------------------------------------------
Driver Changes:
drm/xe/hwmon: Remove registration lock (Rodrigo Vivi)
drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon (Rodrigo Vivi)
drm/xe/ras: Skip page offline processing if page offline policy is disabled (Soham Purkait)

----------------------------------------------------------------
Rodrigo Vivi (2):
      drm/xe/hwmon: Remove registration_lock
      drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon

Soham Purkait (1):
      drm/xe/ras: Skip page offline processing if page offline policy is disabled

 drivers/gpu/drm/xe/xe_device_sysfs.c |  5 ++--
 drivers/gpu/drm/xe/xe_hwmon.c        | 57 +++++++++---------------------------
 drivers/gpu/drm/xe/xe_ras.c          |  3 ++
 3 files changed, 19 insertions(+), 46 deletions(-)
