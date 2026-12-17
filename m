Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DB3606A32A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J8KWVeiy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3860910FA0A;
	Thu, 17 Dec 2026 04:43:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EFB210F8E2;
 Thu, 17 Dec 2026 04:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797482589; x=1829018589;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=DIjISaBgV6dMTP783+Mzjwfz0B2M/QY698/0TBtry9c=;
 b=J8KWVeiyu0wnBV0QTf17uxRrhf7VwgcaHj64S8ugTueiA4/eYIOO+ES6
 g2WZDJ9epf+9Aec9Be+4LxPXsXYZ1Zqk1fhxlyuJzHsn3IBHFP6sXw/qU
 I9UxCZ4F+92iBSJ8fq3Fb1wXbkV1Qm9NXlmBbesfgozUxkxrY7SIkKvYH
 DFWXr2gP5GGHpGuYUvkyIsrdBgyQFWIKqct51AI8TCsCA8A5yGK6Kv6s+
 ZyxDDSOi3/kAlSzZ6bJsXaSQuuqxjqf20mwLb/dtR1bxH/mbWtOOsV5U0
 C6L7cTOHnCcBMMFRFKLoQYW7FrNyTWx7ApXn8ZmEsM672hRW81zfGUNdD g==;
X-CSE-ConnectionGUID: uXiHiCEzSpqRBXXpG52aKg==
X-CSE-MsgGUID: iw2uVQLeSS6EVf6BU52mSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6595696"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6595696"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:43:09 -0800
X-CSE-ConnectionGUID: r3IrEn7+Snuz6u4fCe41+A==
X-CSE-MsgGUID: fGz8hfTWRS2fRYRbR0e0eQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17803488"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 20:43:07 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH 0/2] drm/i915/dp: Add UHBR13.5 link rate for PTL+ platforms
Date: Thu, 17 Dec 2026 10:07:52 +0530
Message-Id: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACBnI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dKMpCJDY10zE3ODZCNTCzNzyyQloOKCotS0zAqwQdGxtbUATf3
 ieVgAAAA=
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PTL+ platforms UHBR13.5 is supported and this series adds the support
back. Also adds an option to override the support of the link rate for
eDP and DP from the VBT. VBT 263+ has bits to disable the link rate on
per port basis, i915 overrides the supported link rates with the VBT
mentioned rates.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Arun R Murthy (2):
      drm/i915/dp: Apply the VBT data rate override to all DP ports
      drm/i915/dp: Add UHBR13.5 to the source rates on display version 30+

 drivers/gpu/drm/i915/display/intel_bios.c |  4 +--
 drivers/gpu/drm/i915/display/intel_bios.h |  4 +--
 drivers/gpu/drm/i915/display/intel_dp.c   | 47 ++++++++++++++++++-------------
 3 files changed, 32 insertions(+), 23 deletions(-)
---
base-commit: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e
change-id: 20261217-uhbr13-6470c258679b

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

