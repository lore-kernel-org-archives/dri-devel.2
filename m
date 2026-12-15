Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B22606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWR/O6js
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6783510FFE5;
	Tue, 15 Dec 2026 14:59:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D947710FFDA;
 Tue, 15 Dec 2026 14:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346745; x=1828882745;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=eYd8HNMf6ZFzvTeP2BcoaKDnK51De4WyM3TfYvdyKoo=;
 b=UWR/O6jsori6wqFVE1NDSdnmDE/Z8oCj3yD/MQa2RBOP3au73f/lr3aV
 dJPQgKsyqb+CEKF3/7/fvxwWsxB6KuUt0lNBS50oQcpdmuj0t6R61uqZk
 yZTOnmI0Eohg2P3YgNvwkphqDgZoTMOWlChLMQj2kFfscqfhgQNlBxID0
 8PKUX1CQoZRGg1zvpgn+XOsuAiuVQQlXLJEnQXhg0HWJBgaraWQvq66QI
 1h2SKVHbkuBxVHRiXFyjjtBkCkWS4pS3eXb2BR6k2SBaR7pUzi3Am6CwD
 Op/5gbazXmB4uQkZd7QIc+Qd28VKN0ZTn3dzJNOc4hsI3IkNeNPr4U/k3 w==;
X-CSE-ConnectionGUID: 3T8M6ywxTlaUCVlF1nVQTw==
X-CSE-MsgGUID: WZoBbkLzSOCssUYpTrGtHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283182"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283182"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:03 -0800
X-CSE-ConnectionGUID: hAAYgbYiRki12eA/Bzudog==
X-CSE-MsgGUID: Lk68x0bBShehh/rqvDP6tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282145"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:59:02 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 08/11] drm/i915/color: Add the cursor multiplier colorop
 block
Date: Tue, 15 Dec 2026 20:05:55 +0530
Message-ID: <20261215143558.3437547-9-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cursor tone mapper scales the pixel colors by a 10 bit fraction, so
it can only attenuate. Add a block id for a DRM_COLOROP_MULTIPLIER
colorop with the range limited to [0, 1.0), and keep the value together
with its enable state in the plane hw state.

Bspec: 50369
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color_pipeline.c | 8 ++++++++
 drivers/gpu/drm/i915/display/intel_display_limits.h | 1 +
 drivers/gpu/drm/i915/display/intel_display_types.h  | 2 ++
 drivers/gpu/drm/i915/display/intel_plane.c          | 5 +++++
 4 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
index a705cd8f57c1..adfe8536ab18 100644
--- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
+++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
@@ -15,6 +15,8 @@
 #define MAX_COLOROP 5
 #define PLANE_DEGAMMA_SIZE 128
 #define PLANE_GAMMA_SIZE 32
+/* The cursor multiplier is a fraction in [0, 1.0), U0.32 in S31.32 */
+#define CURSOR_TM_MULTIPLIER_MAX U32_MAX
 
 static const struct drm_colorop_funcs intel_colorop_funcs = {
 	.destroy = intel_colorop_destroy,
@@ -91,6 +93,12 @@ struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *p
 						     &intel_colorop_funcs,
 						     DRM_COLOROP_FLAG_ALLOW_BYPASS);
 		break;
+	case INTEL_PLANE_CB_TM_MULTIPLIER:
+		ret = drm_plane_colorop_mult_range_init(dev, &colorop->base, plane,
+							&intel_colorop_funcs,
+							0, CURSOR_TM_MULTIPLIER_MAX,
+							DRM_COLOROP_FLAG_ALLOW_BYPASS);
+		break;
 	case INTEL_PLANE_CB_3DLUT:
 		ret = drm_plane_colorop_3dlut_init(dev, &colorop->base, plane,
 						   &intel_colorop_funcs, LUT_3D_SIZE,
diff --git a/drivers/gpu/drm/i915/display/intel_display_limits.h b/drivers/gpu/drm/i915/display/intel_display_limits.h
index 914ffd4fb846..75ffa5da895e 100644
--- a/drivers/gpu/drm/i915/display/intel_display_limits.h
+++ b/drivers/gpu/drm/i915/display/intel_display_limits.h
@@ -170,6 +170,7 @@ enum intel_color_block {
 	INTEL_PLANE_CB_PRE_CSC_LUT,
 	INTEL_PLANE_CB_CSC,
 	INTEL_PLANE_CB_CSC_3X3,
+	INTEL_PLANE_CB_TM_MULTIPLIER,
 	INTEL_PLANE_CB_CSC_FF,
 	INTEL_PLANE_CB_POST_CSC_LUT,
 	INTEL_PLANE_CB_3DLUT,
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index debda32cb156..77af5be31111 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -677,6 +677,8 @@ struct intel_plane_state {
 		enum drm_scaling_filter scaling_filter;
 		struct drm_property_blob *ctm, *degamma_lut, *gamma_lut, *lut_3d;
 		bool csc_ff_enable;
+		bool tm_enable;
+		u64 tm_multiplier;
 	} hw;
 
 	struct i915_vma *ggtt_vma;
diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index e260404b01a5..62c96daac094 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -542,6 +542,11 @@ intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 				fixedmatrix_colorop_to_encoding(fm_type);
 			plane_state->hw.color_range =
 				fixedmatrix_colorop_to_range(fm_type);
+		} else if (intel_colorop->id == INTEL_PLANE_CB_TM_MULTIPLIER) {
+			plane_state->hw.tm_enable =
+				!new_colorop_state->bypass;
+			plane_state->hw.tm_multiplier =
+				new_colorop_state->multiplier;
 		} else {
 			blob = new_colorop_state->bypass ?
 				NULL : new_colorop_state->data;
-- 
2.50.1

