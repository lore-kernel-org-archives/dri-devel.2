Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6B0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l3wtOgiG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC6810FFD8;
	Tue, 15 Dec 2026 14:59:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2B3410FFCD;
 Tue, 15 Dec 2026 14:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346740; x=1828882740;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UHAkJXb6EaatfuvxDwoC6iJQX6luNSngleVWFZwIpeQ=;
 b=l3wtOgiGeecmpsXl/UtISz/rB4RbzKPTyoRjhUwi6Wq5CvSFHcLnM1zl
 RN699SCm8a9Kx6pPCQ2dAU/DpoXF5DEV+Dj2QQBoiiKvyNzRuurQ3dZfQ
 p8cvQkPOc4UUktHDq7KjuDbnJp2jc+AN2LnXGi6JqryQ8k9AbXesEz3ZK
 n2MwX01vmrvmNKLKlPxRzNdvLTT7iCeAvt8MVZCb/7xA7qNRZiRPv7Wz8
 3uVF+uDWx6E68JQ0N6IKnvdsuXG4GRwsVimhJShv0OyZw6uZIUzAPnVhD
 UWVnutRjr+9NoUNQDIa5wk3HjNfoPV0bF1KtA+En2xwF9a7cXuxMTRkNH g==;
X-CSE-ConnectionGUID: F6km1H9ASoWwyAT+5OacAw==
X-CSE-MsgGUID: klrzjLXEQOab7yXb16x/RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283175"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283175"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:58:59 -0800
X-CSE-ConnectionGUID: 2Xky1sIOR4KRFWTKigM3wg==
X-CSE-MsgGUID: RP6W2H/RQguvT/jVVKb28Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282109"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:58 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 05/11] drm/i915/color: Factor out the plane CSC coefficient
 conversion
Date: Tue, 15 Dec 2026 20:05:52 +0530
Message-ID: <20261215143558.3437547-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the conversion of a single S31.32 CTM coefficient to the hardware
sign-exponent-mantissa format out of xelpd_load_plane_csc_matrix() so
that it can be shared with other users of the same coefficient format.

No functional change.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c | 66 ++++++++++++----------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index cd611593277d..e4e0d550495d 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -3867,6 +3867,42 @@ static void icl_read_luts(struct intel_crtc_state *crtc_state)
 	}
 }
 
+static u16 ctm_to_csc_coeff(u64 input)
+{
+	u64 abs_coeff = ((1ULL << 63) - 1) & input;
+	u16 coeff = 0;
+
+	/*
+	 * Clamp input value to min/max supported by
+	 * hardware.
+	 */
+	abs_coeff = clamp_val(abs_coeff, 0, CTM_COEFF_4_0 - 1);
+
+	/* sign bit */
+	if (CTM_COEFF_NEGATIVE(input))
+		coeff |= 1 << 15;
+
+	if (abs_coeff < CTM_COEFF_0_125)
+		coeff |= (3 << 12) |
+			  ILK_CSC_COEFF_FP(abs_coeff, 12);
+	else if (abs_coeff < CTM_COEFF_0_25)
+		coeff |= (2 << 12) |
+			  ILK_CSC_COEFF_FP(abs_coeff, 11);
+	else if (abs_coeff < CTM_COEFF_0_5)
+		coeff |= (1 << 12) |
+			  ILK_CSC_COEFF_FP(abs_coeff, 10);
+	else if (abs_coeff < CTM_COEFF_1_0)
+		coeff |= ILK_CSC_COEFF_FP(abs_coeff, 9);
+	else if (abs_coeff < CTM_COEFF_2_0)
+		coeff |= (7 << 12) |
+			  ILK_CSC_COEFF_FP(abs_coeff, 8);
+	else
+		coeff |= (6 << 12) |
+			  ILK_CSC_COEFF_FP(abs_coeff, 7);
+
+	return coeff;
+}
+
 static void
 xelpd_load_plane_csc_matrix(struct intel_dsb *dsb,
 			    const struct intel_plane_state *plane_state)
@@ -3892,35 +3928,7 @@ xelpd_load_plane_csc_matrix(struct intel_dsb *dsb,
 	 * hardware.
 	 */
 	for (i = 0, j = 0; i < ARRAY_SIZE(coeffs); i++) {
-		u64 abs_coeff = ((1ULL << 63) - 1) & input[j];
-
-		/*
-		 * Clamp input value to min/max supported by
-		 * hardware.
-		 */
-		abs_coeff = clamp_val(abs_coeff, 0, CTM_COEFF_4_0 - 1);
-
-		/* sign bit */
-		if (CTM_COEFF_NEGATIVE(input[j]))
-			coeffs[i] |= 1 << 15;
-
-		if (abs_coeff < CTM_COEFF_0_125)
-			coeffs[i] |= (3 << 12) |
-				      ILK_CSC_COEFF_FP(abs_coeff, 12);
-		else if (abs_coeff < CTM_COEFF_0_25)
-			coeffs[i] |= (2 << 12) |
-				      ILK_CSC_COEFF_FP(abs_coeff, 11);
-		else if (abs_coeff < CTM_COEFF_0_5)
-			coeffs[i] |= (1 << 12) |
-				      ILK_CSC_COEFF_FP(abs_coeff, 10);
-		else if (abs_coeff < CTM_COEFF_1_0)
-			coeffs[i] |= ILK_CSC_COEFF_FP(abs_coeff, 9);
-		else if (abs_coeff < CTM_COEFF_2_0)
-			coeffs[i] |= (7 << 12) |
-				      ILK_CSC_COEFF_FP(abs_coeff, 8);
-		else
-			coeffs[i] |= (6 << 12) |
-				      ILK_CSC_COEFF_FP(abs_coeff, 7);
+		coeffs[i] = ctm_to_csc_coeff(input[j]);
 
 		/* Skip postoffs */
 		if (!((j + 2) % 4))
-- 
2.50.1

