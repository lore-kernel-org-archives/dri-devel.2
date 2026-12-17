Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7431606A32A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jY8jAuBX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43A0C10FE03;
	Thu, 17 Dec 2026 04:43:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3522610F9B8;
 Thu, 17 Dec 2026 04:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797482593; x=1829018593;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=sPCsqHoxSoXkorH1rzuMcbVBs5uLHt1JsHaWFZ3UIm0=;
 b=jY8jAuBXKnmy05URuIYtw1a88dJmzI92bnH835QWzitQtU3J3gOzb3Kn
 pIBe+u4Mh2wRnd7ViSwhDZ2aqOtBYv9xvfGjzo70out2n0mv5NyNXLEO4
 jHArWFPHIWYRiko3RWCTCdz3Nq+WuzLclQiYBFDSKpMWnqqp5rmTYrU1C
 upwXKjib35cdjm0GE3MxYBm4pPkP6xZxpKoJjBMKCh5mdtzNy3MQnkXU/
 y3Qvm1Fq552neDLgG1WLy99ZevROjw4B0Q1lBZjm68WbfIB0Cfg7xG6oJ
 3OYnZmCaK3zWimwTV2rbJmNW9DYTI7YQ0Z4iq6sEwOjqutsr3wtvnds5K g==;
X-CSE-ConnectionGUID: evPiRRLcSmGw2iivu8Ev9Q==
X-CSE-MsgGUID: e0eCK7qoSvWmFML4IZ9Siw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6595707"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6595707"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:43:13 -0800
X-CSE-ConnectionGUID: qSc7MgcSSueMhb5K7fd4/g==
X-CSE-MsgGUID: rjoEzyuvQiyZVABDR4x1IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17803508"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 20:43:11 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 17 Dec 2026 10:07:54 +0530
Subject: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
In-Reply-To: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The C20 PLL tables used from display version 30 onwards, and the LT PHY
tables on top of them, already have UHBR13.5 entries, but the source rate
array shared with MTL never lists 1350000, so the rate can't be used.

Add a source rate array including UHBR13.5 for display version 30+. The
existing per PHY and VBT max rate limits still apply.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index d7a7435866a82bfb6c655907c523acaff3bf8bc3..60784ae5b8468e676f2a811ff659e69da2e69bec 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -578,6 +578,10 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
 		162000, 216000, 243000, 270000, 324000, 432000, 540000, 675000,
 		810000,	1000000, 2000000,
 	};
+	static const int ptl_rates[] = {
+		162000, 216000, 243000, 270000, 324000, 432000, 540000, 675000,
+		810000,	1000000, 1350000, 2000000,
+	};
 	static const int icl_rates[] = {
 		162000, 216000, 270000, 324000, 432000, 540000, 648000, 810000,
 		1000000, 1350000,
@@ -602,7 +606,11 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
 	drm_WARN_ON(display->drm,
 		    intel_dp->source_rates || intel_dp->num_source_rates);
 
-	if (DISPLAY_VER(display) >= 14) {
+	if (DISPLAY_VER(display) >= 30) {
+		source_rates = ptl_rates;
+		size = ARRAY_SIZE(ptl_rates);
+		max_rate = mtl_max_source_rate(intel_dp);
+	} else if (DISPLAY_VER(display) >= 14) {
 		if (display->platform.battlemage) {
 			source_rates = bmg_rates;
 			size = ARRAY_SIZE(bmg_rates);

-- 
2.25.1

