Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3760606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UXzafNfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D532B10E5C6;
	Thu, 24 Dec 2026 03:26:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8683010E449;
 Thu, 24 Dec 2026 03:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082769; x=1829618769;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=V8QEHoInl8EauAV1LpOvMZ5KToN/IjPTudTp+5yf0t0=;
 b=UXzafNfYYcB9U7FhKR/SbGoo/PxH5kPwdu2cZGZEgyon12yRLm0zFYOX
 4d4+VdlD9XriUNcL+qogiA2Wpxi4OaO3G1hfHvbWDudNJkFLmbflTrGp9
 hLEyq5Wo+tNpAjkuxz5IkDLZFSfdtUFgSMxrbaEIr+z+moA0/s7+gX2mE
 9S7gjLIQoYyQbQ4WJL6Vf3IgunB2zrYQSOoyHNrNy3Zrp1ZCX2mCyKstM
 e8wjHstsLg/hwOodZKBsRTg5/QGTjbpGWN7PAuE/dvwTUTWue3cy5YqzR
 lSYvOBakb8yLikGgJ/+T3qTm+yMyZ+zz8rPyBqA78Xh2HHUI6z5uicq8Y A==;
X-CSE-ConnectionGUID: zomKsDxDTo2ViVGSsYdiLg==
X-CSE-MsgGUID: SwPK+JznR72nWvh8rkw/sg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238586"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238586"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:09 -0800
X-CSE-ConnectionGUID: RaUzfM7sSmqSJ5bDn+aeTA==
X-CSE-MsgGUID: avrAbrNtQpeIo/lUQ1Pj4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719065"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:06 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH v3 0/5] drm/i915/dp: Add UHBR13.5 link rate for NVL+ platforms
Date: Thu, 24 Dec 2026 08:50:56 +0530
Message-Id: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJiPLGsC/2WMQQ6CMBBFr0JmbU07SAuuvIdxYcsgkyg1LTYaw
 t0tLAyJy/fz35sgUmCKcCwmCJQ4sh8ylLsCXH8dbiS4zQwoUStURrx6G1Qp9MFIh1WtTWMhn5+
 BOn6vofMlc89x9OGzdpNa1r9EUkKKtm6aunPaKNOeeBjpvnf+AUsi4UbD8qdh1qypbOUkkrTdV
 pvn+Qt4CgHF0wAAAA==
X-Change-ID: 20261217-uhbr13-6470c258679b
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, suraj.kandpal@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On NVL+ platforms (display version 35 and later) UHBR13.5 is supported and
this series adds the support. Also adds an option to override the support
of the link rate for eDP and DP from the VBT. VBT 263+ has bits to disable
the link rate on per port basis, i915 overrides the supported link rates
with the VBT mentioned rates.

On Type-C ports in DP-alt mode UHBR13.5 additionally depends on the cable,
which reports its support in TCSS_DDI_STATUS bit 29 (Bspec: 69594), so the
rate is filtered out when the cable doesn't support it.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Changes in v3:
- Patch "Apply the VBT data rate override to all DP ports": mask the
  source rates with the override instead of filtering the sink rates, as
  the eDP rate select method indexes into the sink rate table. Also
  honour it for the inherited link rate and the force link rate debugfs,
  and ignore it if it would mask all the common rates.
- Patch "Filter UHBR13.5 on Type-C ports": check the TypeC mode and the
  cable together under the TypeC port lock, fail closed when the port
  isn't connected, and read the cable capability on demand instead of
  caching it, as it isn't refreshed on a cable swap.
- Add a patch to limit eDP to HBR3 on the LT PHY, as its eDP PLL tables
  have no UHBR entries.
- Add a patch to not use UHBR13.5 across a Type-C link reset to TBT-alt,
  where the port is still in DP-alt mode during the atomic check.
- Link to v2: https://lore.kernel.org/r/20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com

Changes in v2:
- Add a new patch to filter UHBR13.5 on Type-C ports based on the cable
  capability (TCSS_DDI_STATUS).
- Limit the UHBR13.5 source rates to display version 35+ (Xe3p, NVL and
  later) instead of 30+, as it isn't supported on PTL/WCL; rename the rate
  array to xe3p_rates.
- Patch "Apply the VBT data rate override to all DP ports" is unchanged.
- Link to v1: https://lore.kernel.org/r/20261217-uhbr13-v1-0-d8998fc6717d@intel.com

---
Arun R Murthy (5):
      drm/i915/dp: Apply the VBT data rate override to all DP ports
      drm/i915/dp: Filter UHBR13.5 on Type-C ports
      drm/i915/dp: Limit eDP to HBR3 on the LT PHY
      drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+
      drm/i915/dp: Don't use UHBR13.5 across a Type-C link reset to TBT-alt

 drivers/gpu/drm/i915/display/intel_bios.c         |  4 +-
 drivers/gpu/drm/i915/display/intel_bios.h         |  4 +-
 drivers/gpu/drm/i915/display/intel_display_regs.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c           | 98 ++++++++++++++++-------
 drivers/gpu/drm/i915/display/intel_dp.h           |  2 +
 drivers/gpu/drm/i915/display/intel_dp_link_caps.c |  9 ++-
 drivers/gpu/drm/i915/display/intel_tc.c           | 55 +++++++++++++
 drivers/gpu/drm/i915/display/intel_tc.h           |  1 +
 8 files changed, 139 insertions(+), 35 deletions(-)
---
base-commit: e01fa3523da0eecd03ae028b0ad9f5114de8580a
change-id: 20261217-uhbr13-6470c258679b

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

