Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F674606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UBJd/jQR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35F5410FFDC;
	Tue, 15 Dec 2026 14:59:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 142B810FFBC;
 Tue, 15 Dec 2026 14:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346736; x=1828882736;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NDAvYS8pnCKtiVbgoHGIvDIsWgYOXiGvbWIXL0JF2xQ=;
 b=UBJd/jQRU/3PBXh0qmKlQ2rPyB3CPqQBXRa2YCqdrRJXJjaC+oe3swel
 aexEhpe4q29kg4pTA4kvxqot42Fae61ggr5ePxVmcQ/6U38UMFXzdqdJa
 1rj07xF/ytENfyXmMnVdvsEueZrwUUT8hK8VtH8Q5gVItj6Y/Yrb9/Orf
 VQabgLjvPBqlofvhUkGR+6XRwnF7H58itPat1jMzMUIGb2ShtO6tCB80S
 8uw6CavlrDCqAYA0Agqmdu43QkDmrzaeksW6IKX2eEil45f4lpjSSisiu
 z3rINYlhcpIZTqXOSLe4uLOdYZtBkc7ei6LSLwcBwp3IFmSKYnbYnMN6h Q==;
X-CSE-ConnectionGUID: liNrXlunRN2/3VXbS/BX2g==
X-CSE-MsgGUID: hFhvFTI1RAiRjy4rk5DiIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283170"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283170"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:58:56 -0800
X-CSE-ConnectionGUID: TnW5AdR3QOOR2vaLGhWp9g==
X-CSE-MsgGUID: 2BH3BIMmRQKz7+QtTh2ZhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282077"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:55 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 03/11] drm/i915/color: Add the cursor 3x3 CSC colorop block
Date: Tue, 15 Dec 2026 20:05:50 +0530
Message-ID: <20261215143558.3437547-4-chaitanya.kumar.borah@intel.com>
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

The cursor CSC has no offset registers, so it cannot be exposed as the
3x4 Matrix colorop used for the other planes. Add a block id for the
3x3 Matrix colorop and create it from the common colorop helper. Its
blob is stored in hw.ctm like the 3x4 one, so only planes that expose
this block may interpret hw.ctm as a drm_color_ctm.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color_pipeline.c | 5 +++++
 drivers/gpu/drm/i915/display/intel_display_limits.h | 1 +
 drivers/gpu/drm/i915/display/intel_plane.c          | 3 ++-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
index 0c73072819fb..a705cd8f57c1 100644
--- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
+++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
@@ -86,6 +86,11 @@ struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *p
 						     &intel_colorop_funcs,
 						     DRM_COLOROP_FLAG_ALLOW_BYPASS);
 		break;
+	case INTEL_PLANE_CB_CSC_3X3:
+		ret = drm_plane_colorop_ctm_3x3_init(dev, &colorop->base, plane,
+						     &intel_colorop_funcs,
+						     DRM_COLOROP_FLAG_ALLOW_BYPASS);
+		break;
 	case INTEL_PLANE_CB_3DLUT:
 		ret = drm_plane_colorop_3dlut_init(dev, &colorop->base, plane,
 						   &intel_colorop_funcs, LUT_3D_SIZE,
diff --git a/drivers/gpu/drm/i915/display/intel_display_limits.h b/drivers/gpu/drm/i915/display/intel_display_limits.h
index 7ba7360c574e..914ffd4fb846 100644
--- a/drivers/gpu/drm/i915/display/intel_display_limits.h
+++ b/drivers/gpu/drm/i915/display/intel_display_limits.h
@@ -169,6 +169,7 @@ enum aux_ch {
 enum intel_color_block {
 	INTEL_PLANE_CB_PRE_CSC_LUT,
 	INTEL_PLANE_CB_CSC,
+	INTEL_PLANE_CB_CSC_3X3,
 	INTEL_PLANE_CB_CSC_FF,
 	INTEL_PLANE_CB_POST_CSC_LUT,
 	INTEL_PLANE_CB_3DLUT,
diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index b4cedd428d74..e260404b01a5 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -464,7 +464,8 @@ intel_plane_colorop_replace_blob(struct intel_plane_state *plane_state,
 				 struct intel_colorop *intel_colorop,
 				 struct drm_property_blob *blob)
 {
-	if (intel_colorop->id == INTEL_PLANE_CB_CSC)
+	if (intel_colorop->id == INTEL_PLANE_CB_CSC ||
+	    intel_colorop->id == INTEL_PLANE_CB_CSC_3X3)
 		drm_property_replace_blob(&plane_state->hw.ctm, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_PRE_CSC_LUT)
 		drm_property_replace_blob(&plane_state->hw.degamma_lut, blob);
-- 
2.50.1

