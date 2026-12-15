Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238F6606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5Iio0lP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 739FD10FFC4;
	Tue, 15 Dec 2026 14:58:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E37AD10EBAE;
 Tue, 15 Dec 2026 14:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346731; x=1828882731;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=8NCZ40jj85nCVCyppkFBgjJ733PBHPltZs2ASCIyeq4=;
 b=P5Iio0lP7oUIn05YWPpkAuw04xKSghVhvSagohedLDB6/8nXLxqDIcbK
 W1DBKo7ASF04i50UVMcD5IVVBqlmsNpgtSDU4RB7+apAb6JsWXpuDzlab
 e7OQoRFwdLigxpa7ENO5rLu/WJxM9RfN19n4fQ/af7+JEqjCdKoNMzmzn
 oAeU1LAQgux4k5By8jPN5Hb/byW8A2aD19RBKo/QSGpyDYUGyMPVA4Xqd
 R6ePHaPMo9nnBalUdYcdGX8bazCqI9nJ9R/odH/O70ExvvnW4/qxm2Gbi
 bSgt9AaspgscyFOKEEGon2Asd8YUUJmZj2ZAQdM7AD6CLyyWHfCcUULc+ Q==;
X-CSE-ConnectionGUID: BL5lkxyASZe8lidnPvA6NQ==
X-CSE-MsgGUID: QBd2QThzRvu0+6MIb+BMNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283160"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283160"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:58:51 -0800
X-CSE-ConnectionGUID: RiiOEDUaSUWhkvZNdAyyhw==
X-CSE-MsgGUID: 3UR1sw94Tfy4lJMvySi7/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282015"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:47 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Simon Ser <contact@emersion.fr>, Alex Hung <alex.hung@amd.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Swati Sharma <swati2.sharma@intel.com>,
 Naveen Kumar <naveen1.kumar@intel.com>,
 =?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?=
 <nfraprado@collabora.com>, Gil Dekel <gildekel@google.com>,
 Vidya Srinivas <vidya.srinivas@intel.com>
Subject: [PATCH v1 00/11] drm/i915: Add a cursor color pipeline
Date: Tue, 15 Dec 2026 20:05:47 +0530
Message-ID: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose a color pipeline on the cursor plane, on display version 12 and
newer, with two colorops: a 3x3 matrix and a multiplier. Only atomic
commits can set it. Legacy cursor ioctls keep working as before, and
with a pipeline set they take the slow path so the colors are applied.

The series also needs the plane color changes[1][2], in review separately.

The DRM_COLOROP_CTM_3X3 colorop comes from Nicolas's series[3]. The patch
is adapted to this tree (enum placement, and a doc fix: the blob is a
struct drm_color_ctm, not float[9]). The Acked-by predates that change.

Another thing to note: the value of DRM_COLOROP_MULTIPLIER is S31.32,
stored as a two's complement u64, so a negative value has its top bit
set: -1.0 is 0xFFFFFFFF00000000. The MULTIPLIER property compares raw
u64 values, which span 0 to 0xFFFFFFFFFFFFFFFF. An interval that crosses
zero, such as [-1.0, 1.0], is not contiguous in that range: [0, 1.0] is
0 to 0x100000000 at the bottom, and [-1.0, 0) is 0xFFFFFFFF00000000 to
0xFFFFFFFFFFFFFFFF at the top, with every other value in between. A
single min/max pair can't describe that. In this case it works because
the cursor tone mapper only accepts values in the range of [0, 1.0). But
a driver that wants to accept a negative to positive interval probably
needs a different colorop.

TODO: split the cursor register programming into noarm and arm.

IGT (to be floated): https://github.com/ckborah/igt-sandbox/commits/wip/cursor-multiplier-tests

[1] https://patchwork.freedesktop.org/series/181103/
[2] https://patchwork.freedesktop.org/series/179091/
[3] https://lore.kernel.org/dri-devel/20251223-mtk-ovl-pre-blend-colorops-v1-9-0cb99bd0ab33@collabora.com/

Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Melissa Wen <mwen@igalia.com>
Cc: Simon Ser <contact@emersion.fr>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Uma Shankar <uma.shankar@intel.com>
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Naveen Kumar <naveen1.kumar@intel.com>
Cc: Nícolas F. R. A. Prado <nfraprado@collabora.com>
Cc: Gil Dekel <gildekel@google.com>
Cc: Vidya Srinivas <vidya.srinivas@intel.com>

Chaitanya Kumar Borah (10):
  [DO-NOT-REVIEW] drm/i915/color: Plane color pre-work
  drm/i915/color: Add the cursor 3x3 CSC colorop block
  drm/i915/cursor: Add cursor colour register definitions
  drm/i915/color: Factor out the plane CSC coefficient conversion
  drm/i915/cursor: Program the cursor 3x3 CSC
  drm/colorop: Add a ranged MULTIPLIER init
  drm/i915/color: Add the cursor multiplier colorop block
  drm/i915/cursor: Program the cursor tone mapping
  drm/i915/cursor: Use the slow path for legacy updates with a color
    pipeline
  drm/i915/cursor: Expose the color pipeline

Nícolas F. R. A. Prado (1):
  drm/colorop: Introduce 3x3 Matrix

 drivers/gpu/drm/drm_atomic.c                  |   1 +
 drivers/gpu/drm/drm_atomic_uapi.c             |   3 +
 drivers/gpu/drm/drm_colorop.c                 |  66 ++++++-
 drivers/gpu/drm/i915/display/intel_atomic.c   |   1 +
 drivers/gpu/drm/i915/display/intel_color.c    | 183 +++++++++++++-----
 drivers/gpu/drm/i915/display/intel_color.h    |  11 ++
 .../drm/i915/display/intel_color_pipeline.c   |  33 +++-
 drivers/gpu/drm/i915/display/intel_cursor.c   |  21 ++
 .../gpu/drm/i915/display/intel_cursor_regs.h  |  10 +
 drivers/gpu/drm/i915/display/intel_display.c  |   9 +-
 .../drm/i915/display/intel_display_limits.h   |   2 +
 .../drm/i915/display/intel_display_types.h    |   9 +-
 drivers/gpu/drm/i915/display/intel_plane.c    | 104 ++++++----
 .../drm/i915/display/skl_universal_plane.c    |  12 +-
 include/drm/drm_colorop.h                     |   7 +
 include/uapi/drm/drm_mode.h                   |  13 +-
 16 files changed, 377 insertions(+), 108 deletions(-)


base-commit: 2adb902e67553993bad547b974bdb8c868554055
-- 
2.50.1

