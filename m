Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D667B606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nhkvN6ek
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1757B10E748;
	Wed, 23 Dec 2026 04:17:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B8F610E03F;
 Wed, 23 Dec 2026 04:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797999443; x=1829535443;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=lLxZUiNvrQbaHBDomfCAauXCrsQGK3qy1zC6V9ntJ/s=;
 b=nhkvN6ekGorD6u0kCqXnkIGfSAV8BmK1rDdmfu85oOD1xFbwO0gTGOcY
 zrTSmY0Zvud+/zvHFQrjgxKykMan3nHVVpBJVUm3cW8O3OHNKnJ4I2D11
 +JZHPlBg3Qs+7XdkJcarxwDQgRrQ5Jl9vxLqHuQKpIQXRaiNqdKptuzj4
 OyvhvkxVenezR+3IzQi7f9OH02rbALNCpiKF4/Zy6MUJxppRpqIAL1WVU
 1BzqlmFKQ5Ac4drz5Nn3iDwYJnn6EpmtAxPln2Mkp6LhPvJOk2EEyzjWB
 STLDpoGzU0rZeMrEEYHYFConAYYn/1xHvfka3SphY8OEGXgp0ySYmbJZI A==;
X-CSE-ConnectionGUID: uPH8oLReRLq/0wKPRDT4xg==
X-CSE-MsgGUID: 2yOCpZ69Q7yKbyCbuUbr5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7039263"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7039263"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:17:22 -0800
X-CSE-ConnectionGUID: AmXXqcPoS4+eb8/IWCM1Gg==
X-CSE-MsgGUID: P8pzal3iR3CBwo7+MVQEhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19448789"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 20:17:20 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Wed, 23 Dec 2026 09:41:52 +0530
Subject: [PATCH v2 3/3] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 35+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-uhbr13-v2-3-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
In-Reply-To: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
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

UHBR13.5 is a Xe3p (display version 35, NVL and later) feature, it is
not supported on PTL/WCL (display version 30), so add a source rate
array including UHBR13.5 for display version 35+. The existing per PHY
and VBT max rate limits still apply.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index e144b567e6af0648f3c7ae2528fa7a44d34655ed..5ba582b28638f0ed05313c9d50d7547f22007d9d 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -578,6 +578,10 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
 		162000, 216000, 243000, 270000, 324000, 432000, 540000, 675000,
 		810000,	1000000, 2000000,
 	};
+	static const int xe3p_rates[] = {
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
+	if (DISPLAY_VER(display) >= 35) {
+		source_rates = xe3p_rates;
+		size = ARRAY_SIZE(xe3p_rates);
+		max_rate = mtl_max_source_rate(intel_dp);
+	} else if (DISPLAY_VER(display) >= 14) {
 		if (display->platform.battlemage) {
 			source_rates = bmg_rates;
 			size = ARRAY_SIZE(bmg_rates);

-- 
2.25.1

