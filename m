Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB76606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTyQ8A87
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3707E10EA3E;
	Thu, 24 Dec 2026 03:26:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 717ED10E682;
 Thu, 24 Dec 2026 03:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082778; x=1829618778;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=d5oMqNa/sGVxhx/Xxp+Ex4vJ1B5fQZGIEz/+Y8LqY40=;
 b=WTyQ8A87/jSJ7ZAU9cZFelki987Pa0EyOGnaR4bRiB46ZsI9a76J5sk4
 NnYte3thjxOEm0iVL+fGRNTUH7YHxz42X95segkWIlR3ObbLDG1hOY84F
 0Mg02+AkGMLLC9Xi5flHTbES9nOBMo9wO5ACL9ugj/hFlLHXMF49KPj9q
 XVAjcVIo7GvkyCK+9nuuLt01dPhaX1bz5C50oQVfQ5e/Hf1Kmz6gNMTHI
 uURUDEcTNFKWxz/s3Ds1r4S7mg+06QVdDdX7saqRmRNG0ykDFl/jATc3D
 wBZwk2y6NKYAycVwmIt5hMpdtr0EOYlowMqcUiBtA/BFDNPhFBWoAOfDo g==;
X-CSE-ConnectionGUID: 442lGs91R/e379wPGDNGfg==
X-CSE-MsgGUID: WuVvxHoBS/2GsDtiYjjtCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238596"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238596"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:17 -0800
X-CSE-ConnectionGUID: j/ryiG6+RM+pQpoFUTHAjg==
X-CSE-MsgGUID: MPCxNI14S5S2E1w1Xkq6cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719084"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:14 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 08:51:00 +0530
Subject: [PATCH v3 4/5] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 35+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-uhbr13-v3-4-8b24f26b0992@intel.com>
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

UHBR13.5 is a Xe3p (display version 35, NVL and later) feature, it is
not supported on PTL/WCL (display version 30), so add a source rate
array including UHBR13.5 for display version 35+. The existing per PHY
and VBT max rate limits still apply.

v2: Add UHBR13.5 for display version 35+ only and rename the rate
    array to xe3p_rates (Suraj)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index c248b61c3d01178e26f73dfc4b2da09311298d37..ffcb265403178ce717bef065ef09dede2a9b69fc 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -565,6 +565,10 @@ void intel_dp_set_source_rates(struct intel_dp *intel_dp)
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
@@ -585,7 +589,11 @@ void intel_dp_set_source_rates(struct intel_dp *intel_dp)
 	const int *source_rates;
 	int size, max_rate = 0, vbt_max_rate;
 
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

