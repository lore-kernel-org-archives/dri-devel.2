Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1B4606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P3mc6DC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1E9E10E5B0;
	Wed, 23 Dec 2026 04:17:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6225B10E05D;
 Wed, 23 Dec 2026 04:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797999438; x=1829535438;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=a45EUBDbBuzdXmcKAGVb28wmSadQ7UtksiPNXojNGTY=;
 b=P3mc6DC9vvLR9DKPnf1JeShCdqcJwZ3cBumsT31oreyd/bKW71XDpXiw
 0oSUvrFNab0/cDezAaiOA3MwCTW3HOa5VY37xtNY2QBNn4mNDXEINi3K1
 sMw4wTqSrGyY4usdI39oXz47PUX6EAyM6Ht1NhRvuMBDNDcvYLtITEgAg
 ZVR56MjFGPnwOK+b4z6U1Y4fgJZ6GEbJg+fsi+baroH1ApWPbWFqKfg3p
 KwkuUv7ADAOctjRzJfDgNAE8afwkrr9VrMh5TL7t80xAV4SBvYKC74xim
 Btp1tdrSCfYbb1DWxf1ShqF6Qwy3p1KBxvwwFPT+UzKo14i4QMFfn+j+w Q==;
X-CSE-ConnectionGUID: i7sXCA7MSn+ueWx5rfNEjQ==
X-CSE-MsgGUID: NzNvtANJSsSZZUg5IEzvIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7039253"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7039253"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:17:16 -0800
X-CSE-ConnectionGUID: zS0JGltOT6O1Ucbpok7zuw==
X-CSE-MsgGUID: 3w+7P5NlR+GMCIUDW8ASjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19448769"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 20:17:14 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH v2 0/3] drm/i915/dp: Add UHBR13.5 link rate for NVL+ platforms
Date: Wed, 23 Dec 2026 09:41:49 +0530
Message-Id: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAVKK2sC/2XMSw7CIBSF4a00dyyGi8rDkfswHVigchMtDVSia
 di72KnD/+TkWyH7RD7DuVsh+UKZ4tRC7Dqw4TbdPSPXGgQXEgUq9gpDwgOTR8WtOGmpzADtPCc
 /0nuDrn3rQHmJ6bO5BX/rH1GQcea0MXq0UqFyF5oW/9jb+IS+1voFYd5EoJwAAAA=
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
Changes in v2:
- Add a new patch to filter UHBR13.5 on Type-C ports based on the cable
  capability (TCSS_DDI_STATUS).
- Limit the UHBR13.5 source rates to display version 35+ (Xe3p, NVL and
  later) instead of 30+, as it isn't supported on PTL/WCL; rename the rate
  array to xe3p_rates.
- Patch "Apply the VBT data rate override to all DP ports" is unchanged.
- Link to v1: https://lore.kernel.org/r/20261217-uhbr13-v1-0-d8998fc6717d@intel.com

---
Arun R Murthy (3):
      drm/i915/dp: Apply the VBT data rate override to all DP ports
      drm/i915/dp: Filter UHBR13.5 on Type-C ports
      drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+

 drivers/gpu/drm/i915/display/intel_bios.c         |  4 +-
 drivers/gpu/drm/i915/display/intel_bios.h         |  4 +-
 drivers/gpu/drm/i915/display/intel_display_regs.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c           | 81 ++++++++++++++++-------
 drivers/gpu/drm/i915/display/intel_tc.c           | 27 ++++++++
 drivers/gpu/drm/i915/display/intel_tc.h           |  1 +
 6 files changed, 89 insertions(+), 29 deletions(-)
---
base-commit: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e
change-id: 20261217-uhbr13-6470c258679b

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

