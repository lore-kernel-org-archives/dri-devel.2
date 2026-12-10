Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i9A6UPVg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16EDC10E6D2;
	Thu, 10 Dec 2026 08:14:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9058610E15B;
 Thu, 10 Dec 2026 08:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796890453; x=1828426453;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=W/8WV3GfRZQwibLiJ+oFprVZtsi2T+hn2LQrhnWamwk=;
 b=i9A6UPVg1RMx82wi7EO/Jp3Pt4acRuooWQE3dZ4wtLOhJZIyf6+Zq2yl
 UDP5YSnZHWHIe2jYYKp1BUJOz+RMY7eyUWV/zoUwO8g9kYcicDverbl1m
 OZ7g58BTm0B2VBK1KVLz6FuaLHRI6hDgB4AZRne05D1aCzuyFeyQh3LPk
 CvR1CeGxMgEVD4Cji7fIRezzQS+9ilNK2YZkluY1PbUrwoAgYSHovaFt4
 QinW/6jJKrL9loni5kp6vnCUJVPIOclX4X5ct7ZMvak7aU+vVyZdcsp2T
 +PwYAIm3q0cvkliCIXDChsOz7LeMkRfEK1S5Zx68ZL7t0P7rfzUhZd2Dw Q==;
X-CSE-ConnectionGUID: hWQY2jiiS5+rM6jBN2BUpA==
X-CSE-MsgGUID: 7PgaQpByRfeig+bYL4I8UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5956538"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5956538"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:14:13 -0800
X-CSE-ConnectionGUID: YZKCY3gnR1O6XJH1GXukSQ==
X-CSE-MsgGUID: BPanZhuWRGiFI0+QEuyQgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15478996"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa006.jf.intel.com with ESMTP; 10 Dec 2026 00:14:10 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH v7 00/13] drm/i915/dp: Add support for the DP symbol based
 timing generator
Date: Thu, 10 Dec 2026 13:38:58 +0530
Message-Id: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABteGmsC/4XQwW6DMAwG4Fepcl6mxHGc0NPeY9oBEqeNRqECh
 FZVvPvSXsaY0I6/JX+/7LsYecg8iuPhLgae85j7rgT3chDhXHcnljmWLEABaQVOzu2nJFSGZLz
 K8XZp+lZOJxkdBAQAb4lFWb4OnPLXE37/KPmcx6kfbs+eWT+m/5KzlkoGpITcJHIc33I3cfsa+
 ot4kDOsGb/LQGHQeKyCARsNbBmzZqpdxhSGKgWAgJy02zL4w2iFuwwWJipKTOU0qqstY1cMqF3
 GFqZJPjnfGHDqD0NrhnYZKow3tsZkg6r1r98sy/INzzPw4x8CAAA=
X-Change-ID: 20261027-vlk-64036-dp-symbol-tg-d72c4222856e
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 chaitanya.kumar.borah@intel.com, uma.shankar@intel.com, 
 suraj.kandpal@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xe3p adds a DP link layer (LL) symbol based timing generator, as an
alternative to the pixel clock based one. It generates the transcoder
timings in LL symbol cycles instead of pixels, which makes the per-line
symbol insertion for 8b/10b MST and 128b/132b SST/MST compliant with
the DP 2.1 hblank symbol cycle count. This reduces the line-to-line
hblank jitter that some sinks can't handle, and the Min Hblank
mechanism can't be used together with it.

This series computes the LL symbol HACT/HTOTAL/CHUNK_SIZE and the 128
bit Data M/N for the symbol based timing generator, programs and enables
it, and drops the Link M/N ratio limit, which only applies to the pixel
based timing generator. If the symbol based timing generator can't be
used (MSO/eDP splitter, timings out of range, Data M/N above 1.0), the
pixel based one is kept.

Patch overview:
 - Patch 1 factors out the DSC slice count and link bpp lookup, to be
   shared with the Min Hblank computation.
 - Patch 2 adds the symbol based timing generator registers.
 - Patch 3 adds the symbol based timing generator state to the crtc
   state, with its state dump and state checker comparison.
 - Patch 4 adds HAS_DP_SYMBOL_TG().
 - Patch 5 computes the timing generator parameters.
 - Patch 6 programs and enables the timing generator, including the
   state readout.
 - Patch 7 lifts the Link M/N ratio limit when the symbol based timing
   generator is used.

Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: chaitanya.kumar.borah@intel.com
Cc: uma.shankar@intel.com
Cc: suraj.kandpal@intel.com
To: intel-gfx@lists.freedesktop.org
To: intel-xe@lists.freedesktop.org
To: dri-devel@lists.freedesktop.org

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Changes in v7:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v6: https://lore.kernel.org/r/20261126-vlk-64036-dp-symbol-tg-v6-0-835a4f5c0a12@intel.com

Changes in v6:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v5: https://lore.kernel.org/r/20261120-vlk-64036-dp-symbol-tg-v5-0-bf8f78b32709@intel.com

Changes in v5:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v4: https://lore.kernel.org/r/20261104-vlk-64036-dp-symbol-tg-v4-0-d06fe6c466a9@intel.com

Changes in v4:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v3: https://lore.kernel.org/r/20261029-vlk-64036-dp-symbol-tg-v3-0-69022424ef17@intel.com

Changes in v3:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v2: https://lore.kernel.org/r/20261028-vlk-64036-dp-symbol-tg-v2-0-43849c325d32@intel.com

Changes in v2:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://lore.kernel.org/r/20261027-vlk-64036-dp-symbol-tg-v1-0-c46f4ebf67ed@intel.com

---
Arun R Murthy (13):
      drm/i915/dp: Factor out the DSC slice count and link bpp lookup
      drm/i915/display: Add the DP link layer symbol timing generator registers
      drm/i915/display: Add the DP symbol timing generator crtc state
      drm/i915/display: Add HAS_DP_SYMBOL_TG()
      drm/dp: Add the DPCD definitions of the Rx minimum Hblank
      drm/i915/dp: Compute the DP symbol based timing generator parameters
      drm/i915/display: Program the DP symbol based timing generator
      drm/i915/dp: Don't limit the Link M/N ratio with the symbol timing generator
      drm/i915/dp: Select the symbol TG Data M/N matching the active PLL
      drm/i915/dp: Prune the modes not fitting the DP symbol timing generator
      drm/dp: Add a helper for the DP BW margin overhead
      drm/i915/dp: Account for the symbol TG in the DP BW calculations
      drm/i915/dp: Enable the DP symbol TG

 drivers/gpu/drm/display/drm_dp_helper.c            |  86 ++--
 drivers/gpu/drm/i915/display/intel_audio.c         |  28 +-
 .../gpu/drm/i915/display/intel_crtc_state_dump.c   |  11 +
 drivers/gpu/drm/i915/display/intel_ddi.c           |   2 +
 drivers/gpu/drm/i915/display/intel_display.c       | 125 +++++-
 drivers/gpu/drm/i915/display/intel_display.h       |   1 +
 drivers/gpu/drm/i915/display/intel_display_core.h  |   5 +
 .../gpu/drm/i915/display/intel_display_debugfs.c   |   3 +
 .../gpu/drm/i915/display/intel_display_device.h    |   1 +
 drivers/gpu/drm/i915/display/intel_display_regs.h  |  38 ++
 drivers/gpu/drm/i915/display/intel_display_types.h |  24 +
 drivers/gpu/drm/i915/display/intel_dp.c            | 493 +++++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_dp.h            |  25 +-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        | 119 ++++-
 drivers/gpu/drm/i915/display/intel_dp_tunnel.c     |   4 +-
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c      |  31 ++
 drivers/gpu/drm/i915/display/intel_dpll_mgr.h      |   2 +
 include/drm/display/drm_dp.h                       |   5 +
 include/drm/display/drm_dp_helper.h                |   1 +
 19 files changed, 894 insertions(+), 110 deletions(-)
---
base-commit: 18466e1bd5d581ae83f365a8fe4b9b3f0b7b4d80
change-id: 20261027-vlk-64036-dp-symbol-tg-d72c4222856e

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

