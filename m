Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512C4606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eKlcxv7f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4149310EA5E;
	Tue, 22 Dec 2026 18:31:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AB6410EA90;
 Tue, 22 Dec 2026 18:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964281; x=1829500281;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nJKKGJCHMEtQRZ7BtF1+4CfCu1A/T1CX9SOp9RS0WTk=;
 b=eKlcxv7fhu/UmHw5Pt2+BQ+CN92kDTXxDPX0EdK6ZjhwKvz2ffVisDTI
 cUR0Q/Qj3nHr3P1PCBMFRLXJPE+BN8HIMx34XepXG36rd9oQT8hsewwOq
 Ca5yio0jZj9399pmbrSka5UobJ+znSBc1ZwFEFr1m9owRS5kDwfLMRCUQ
 rEepW5AYFNvz8CsIcN6w3a2GW8G8jNI8dYhn8tMV+MdVJBH+DkcyTE3ml
 ssnvJhkRScKq6KRZZgsbN4f1lDLj1uon3XRmjaswxx3jq5V/xAL+y95uR
 gJMgBZtxuBTTqewxxwpOgII1Wt9GBHCAEUp8EqmV73wnUdzqIFuufSuiD A==;
X-CSE-ConnectionGUID: zNsbI2IlSHKtIC/tzTzSXg==
X-CSE-MsgGUID: Df4L4DTiRvugWGXd5VtFdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041006"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041006"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:21 -0800
X-CSE-ConnectionGUID: n22P9kCHSG+lQLw6+gSYTw==
X-CSE-MsgGUID: l/+ob/dLTuyeOKVBoAOxiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16243948"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:19 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 00/20] Enable DP2.1 alpm
Date: Wed, 23 Dec 2026 00:00:06 +0530
Message-ID: <20261222183110.3466923-1-animesh.manna@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ALPM support added on DP2.1 and xe3p will support DP2.1 alpm.
This patch series extending alpm supoort for DP2.1.

Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>

Animesh Manna (20):
  drm/i915/alpm: Program zero-based LFPS half cycle duration
  drm/i915/alpm: Program zero-based silence period
  drm/dp: Add DPCD definitions for DP2.1 ALPM capability
  drm/dp: Add DPCD definition for USB4 CL1 exit time
  drm/i915/alpm: Move alpm sink capability readout into a separate
    function
  drm/i915/alpm: alpm_init() for DP2.1
  drm/i915/alpm: Enable debugfs for DP2.1
  drm/i915/alpm: Refactor Auxless wake time calculation
  drm/i915/alpm: Auxless wake time calculation for Xe3p
  drm/i915/alpm: Modify AUX_LESS_WAKE_TIME bitfield for Xe3p
  drm/i915/alpm: Account for USB4 CL1 exit time in AUX-less wake time
  drm/i915/alpm: Half LFPS cycle calculation
  drm/i915/alpm: Modify LFPS_CYCLE_COUNT bitfield for Xe3p
  drm/i915/alpm: Program LTTPR count for DP 2.1 ALPM
  drm/i915/alpm: Enable MAC Transmitting LFPS for LT PHY
  drm/i915/alpm: Compute and program switch to active latency
  drm/i915/alpm: Replace is_edp() with alpm_is_possible()
  drm/i915/alpm: Compute ALPM config before PSR config
  drm/i915/alpm: Introduce has_alpm to decouple from pr/psr2/lobf
  drm/i915/dp: Enable AS SDP for DP Panel Replay with AUX-less ALPM

 drivers/gpu/drm/i915/display/intel_alpm.c     | 448 +++++++++++++++---
 drivers/gpu/drm/i915/display/intel_alpm.h     |  17 +-
 drivers/gpu/drm/i915/display/intel_cx0_phy.c  |   2 +-
 drivers/gpu/drm/i915/display/intel_ddi.c      |   5 +-
 .../drm/i915/display/intel_display_types.h    |   7 +
 drivers/gpu/drm/i915/display/intel_dp.c       |  23 +-
 .../drm/i915/display/intel_dp_link_training.c |  22 +-
 drivers/gpu/drm/i915/display/intel_lt_phy.c   |  27 ++
 drivers/gpu/drm/i915/display/intel_lt_phy.h   |   2 +
 .../gpu/drm/i915/display/intel_lt_phy_regs.h  |   3 +
 drivers/gpu/drm/i915/display/intel_psr.c      |  53 ++-
 drivers/gpu/drm/i915/display/intel_psr.h      |   2 -
 drivers/gpu/drm/i915/display/intel_psr_regs.h |  20 +-
 include/drm/display/drm_dp.h                  |   8 +-
 14 files changed, 525 insertions(+), 114 deletions(-)

-- 
2.43.0

