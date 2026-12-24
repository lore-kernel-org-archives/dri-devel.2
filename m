Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA41606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WWgu1gNW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1515D10E5D9;
	Thu, 24 Dec 2026 03:26:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3529910E5D9;
 Thu, 24 Dec 2026 03:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082777; x=1829618777;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=hJc5ZpJjDd3LikLpWo1uFzDB3U+t/kyY7hWOuLsW2aE=;
 b=WWgu1gNWW+6id3vo5JCWMxF8wQgV4USLj5rXfnOEjnrW5XSauZUCH/LZ
 wvr3AtAGSqjeJEVsGAAiAnVRgfxeOCVrN3sLtq8qVH8CeeUb9HEkqhKmL
 I13H6S8vkJksuue1OnE71eWoPNF1wq0YMzWj9q9eS3YCPDHvvsRuBiYdo
 SgnYNsUd8J5f+QoS6buG9WiCrocsyQkBGWmSpVjSnugzQwQla/qzkFqxk
 R/MlsVWcGhb2xCf8LIB+kQPax+eWs9cKJ4ERvOY+y2GJ7mtmFeddRdISR
 1dB6Yl59vxgw8IJ5dcapN46TXWSz4inf7/6YfuJe3NAnXDyow+QqRXiM2 Q==;
X-CSE-ConnectionGUID: 3bCvO6J7QB+MK9tB79V3sg==
X-CSE-MsgGUID: QqP7M+MxSYKCMGEm75JDLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238594"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238594"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:15 -0800
X-CSE-ConnectionGUID: vQU/PUnEQEq/2mU3qEHRyw==
X-CSE-MsgGUID: c0426rpwRRKoUkuk4aZjtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719078"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:12 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 08:50:59 +0530
Subject: [PATCH v3 3/5] drm/i915/dp: Limit eDP to HBR3 on the LT PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-uhbr13-v3-3-8b24f26b0992@intel.com>
References: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
In-Reply-To: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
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

The max rate of eDP 1.4 is 8.1 Gbps (HBR3), and the LT PHY PLL tables used
for eDP, xe3plpd_lt_edp_tables[], end there, unlike the ones for DP which
have the UHBR entries. The max source rate though only limits the C10 PHY
and Wildcat Lake, so UHBR rates advertised by an eDP sink via DPCD pass the
source rate checks, and the modeset fails with -EINVAL as no PLL state is
found for the rate.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 58ff43435cf29aade12a41c7dd567cdbf19d8367..c248b61c3d01178e26f73dfc4b2da09311298d37 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -524,6 +524,10 @@ static int mtl_max_source_rate(struct intel_dp *intel_dp)
 	    display->platform.pantherlake_wildcatlake)
 		return 810000;
 
+	/* The max rate of eDP 1.4 is 8.1 Gbps (HBR3) */
+	if (HAS_LT_PHY(display) && intel_dp_is_edp(intel_dp))
+		return 810000;
+
 	if (DISPLAY_VERx100(display) == 1401)
 		return 1350000;
 

-- 
2.25.1

