Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B124F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+Ap5wCK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CBB210FFBB;
	Tue, 15 Dec 2026 14:58:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8478710FFBB;
 Tue, 15 Dec 2026 14:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346733; x=1828882733;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=t7o3gBJwMGYzIIQLyYMJheYgZgbPv7K15xSrgpHjJCQ=;
 b=D+Ap5wCKBKlZCHViXgJ9p2DPeqZEXJlioRXkd2nvvgfmSgKXHuH7pdRg
 iIG4OP+OgAWzpUUxUwrm+4tK9hODqTfad2QTTtnYOrcgejPZ8R+xLflFS
 Og93G9wfGmY4BhEkZPLBDknuTejPSZFcfqdlGSz2mP9NtSB2+IT2J6yIF
 eVOVGMXlFdqpMlaQk+le/yT4JlvrSeMHgnJKX65aejD8CzaXJWyRYNhj3
 WBdvfVLIhuW1DTJil/sQyVEZQObKKINk4WxSDa/U1Bi9KZSUDpOkPWue9
 Q3ANyN5y6ngnDGYztPf8/2N8Oac7Fin97Uo80QSr/jBW42NjHKUYba+V2 A==;
X-CSE-ConnectionGUID: B2qrw4pkRgaTOgJT6mB16A==
X-CSE-MsgGUID: t+y0/eZEQ/yf6zyF7QBDQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283166"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283166"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:58:52 -0800
X-CSE-ConnectionGUID: 3NIuIWJ0R3m71lHBKzWzaw==
X-CSE-MsgGUID: 8TXkMV/rQbiZstPH1dMZeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282034"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:51 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 01/11] [DO-NOT-REVIEW] drm/i915/color: Plane color pre-work
Date: Tue, 15 Dec 2026 20:05:48 +0530
Message-ID: <20261215143558.3437547-2-chaitanya.kumar.borah@intel.com>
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

This is pre-work for the cursor color pipeline and is being reviewed
separately in:

[1] https://patchwork.freedesktop.org/series/181103/
[2] https://patchwork.freedesktop.org/series/179091/

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c   |  1 +
 drivers/gpu/drm/i915/display/intel_color.c    | 59 +++++++++---
 drivers/gpu/drm/i915/display/intel_color.h    |  9 ++
 .../drm/i915/display/intel_color_pipeline.c   | 12 +--
 drivers/gpu/drm/i915/display/intel_display.c  |  9 +-
 .../drm/i915/display/intel_display_types.h    |  7 +-
 drivers/gpu/drm/i915/display/intel_plane.c    | 96 +++++++++++--------
 .../drm/i915/display/skl_universal_plane.c    | 12 ++-
 8 files changed, 134 insertions(+), 71 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4c04ae..396d8a0c49e8 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
 	crtc_state->update_wm_post = false;
 	crtc_state->fifo_changed = false;
 	crtc_state->preload_luts = false;
+	crtc_state->need_plane_color_dsb_space = false;
 	crtc_state->wm.need_postvbl_update = false;
 	crtc_state->do_async_flip = false;
 	crtc_state->fb_bits = 0;
diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index 4070dc8d97d9..cd611593277d 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -27,6 +27,7 @@
 #include "i9xx_plane_regs.h"
 #include "intel_color.h"
 #include "intel_color_regs.h"
+#include "intel_crtc.h"
 #include "intel_de.h"
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
@@ -4112,18 +4113,28 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
 {
 	struct intel_display *display = to_intel_display(crtc->base.dev);
 	const struct drm_color_lut32 *lut = blob->data;
-	int i, lut_size = drm_color_lut32_size(blob);
 	enum pipe pipe = crtc->pipe;
+	int r, g, b;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, loading LUTs anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
+	/*
+	 * The hardware walks the table with blue as the fastest axis, the
+	 * colorop blob with red.
+	 */
 	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), LUT_3D_AUTO_INCREMENT);
-	for (i = 0; i < lut_size; i++)
-		intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe), glk_3dlut_10(&lut[i]));
+	for (r = 0; r < LUT_3D_SIZE; r++) {
+		for (g = 0; g < LUT_3D_SIZE; g++) {
+			for (b = 0; b < LUT_3D_SIZE; b++) {
+				int i = r + LUT_3D_SIZE * (g + LUT_3D_SIZE * b);
+
+				intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe),
+						   glk_3dlut_10(&lut[i]));
+			}
+		}
+	}
 	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), 0);
 }
 
@@ -4133,11 +4144,9 @@ static void glk_lut_3d_commit(struct intel_dsb *dsb, struct intel_crtc *crtc, bo
 	enum pipe pipe = crtc->pipe;
 	u32 val = 0;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not committing change\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, committing change anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
 	if (enable)
 		val = LUT_3D_ENABLE | LUT_3D_READY | LUT_3D_BIND_PLANE_1;
@@ -4278,12 +4287,24 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state)
 {
 	struct intel_display *display = to_intel_display(plane_state);
-	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
+	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
+	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
 
-	if (crtc && intel_color_crtc_has_3dlut(display, crtc->pipe))
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
 		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
 }
 
+void intel_color_plane_disable_arm(struct intel_dsb *dsb,
+				   struct intel_plane *plane,
+				   const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(plane);
+	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);
+
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
+		glk_lut_3d_commit(dsb, crtc, false);
+}
+
 static void
 intel_color_load_plane_csc_matrix(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state)
@@ -4313,14 +4334,22 @@ intel_color_crtc_has_3dlut(struct intel_display *display, enum pipe pipe)
 		return false;
 }
 
+bool intel_color_plane_has_3dlut(struct intel_display *display,
+				 enum pipe pipe, enum plane_id plane_id)
+{
+	return DISPLAY_VER(display) >= 35 && plane_id == PLANE_PRIMARY &&
+		intel_color_crtc_has_3dlut(display, pipe);
+}
+
 static void
 intel_color_load_3dlut(struct intel_dsb *dsb,
 		       const struct intel_plane_state *plane_state)
 {
 	struct intel_display *display = to_intel_display(plane_state);
-	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
+	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
+	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
 
-	if (crtc && intel_color_crtc_has_3dlut(display, crtc->pipe))
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
 		glk_load_lut_3d(dsb, crtc, plane_state->hw.lut_3d);
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
index f3963a8d1239..9c7da2d2d77b 100644
--- a/drivers/gpu/drm/i915/display/intel_color.h
+++ b/drivers/gpu/drm/i915/display/intel_color.h
@@ -13,9 +13,13 @@ struct intel_crtc_state;
 struct intel_crtc;
 struct intel_display;
 struct intel_dsb;
+struct intel_plane;
 struct intel_plane_state;
 struct drm_property_blob;
 enum pipe;
+enum plane_id;
+
+#define LUT_3D_SIZE 17
 
 void intel_color_init_hooks(struct intel_display *display);
 int intel_color_init(struct intel_display *display);
@@ -46,7 +50,12 @@ void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
 					const struct intel_plane_state *plane_state);
 void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state);
+void intel_color_plane_disable_arm(struct intel_dsb *dsb,
+				   struct intel_plane *plane,
+				   const struct intel_crtc_state *crtc_state);
 bool intel_color_crtc_has_3dlut(struct intel_display *display, enum pipe pipe);
+bool intel_color_plane_has_3dlut(struct intel_display *display,
+				 enum pipe pipe, enum plane_id plane_id);
 u32 intel_color_background_color_drm_to_hw(u64 drm_background_color);
 u64 intel_color_background_color_hw_to_drm(u32 hw_background_color);
 
diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
index 7fc31fe891a8..0c73072819fb 100644
--- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
+++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
@@ -58,14 +58,6 @@ static const u64 intel_plane_supported_csc_ff =
 		BIT(DRM_COLOROP_FM_YCBCR2020_NC_FULL_RGB) |
 		BIT(DRM_COLOROP_FM_YCBCR2020_NC_LIMITED_RGB);
 
-static bool plane_has_3dlut(struct intel_display *display, enum pipe pipe,
-			    struct drm_plane *plane)
-{
-	return (DISPLAY_VER(display) >= 35 &&
-		intel_color_crtc_has_3dlut(display, pipe) &&
-		plane->type == DRM_PLANE_TYPE_PRIMARY);
-}
-
 static
 struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *plane,
 							     struct intel_colorop *prev,
@@ -96,7 +88,7 @@ struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *p
 		break;
 	case INTEL_PLANE_CB_3DLUT:
 		ret = drm_plane_colorop_3dlut_init(dev, &colorop->base, plane,
-						   &intel_colorop_funcs, 17,
+						   &intel_colorop_funcs, LUT_3D_SIZE,
 						   DRM_COLOROP_LUT3D_INTERPOLATION_TETRAHEDRAL,
 						   true);
 		break;
@@ -144,7 +136,7 @@ int _intel_color_pipeline_plane_init(struct drm_plane *plane, struct drm_prop_en
 	int ret = 0;
 	int i;
 
-	if (plane_has_3dlut(display, pipe, plane)) {
+	if (intel_color_plane_has_3dlut(display, pipe, to_intel_plane(plane)->id)) {
 		pipeline = xe3plpd_primary_plane_pipeline;
 		pipeline_len = ARRAY_SIZE(xe3plpd_primary_plane_pipeline);
 	} else if (icl_is_hdr_plane(display, to_intel_plane(plane)->id)) {
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..3380338476d1 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6432,6 +6432,13 @@ static int intel_async_flip_check_hw(struct intel_atomic_state *state, struct in
 				    plane->base.base.id, plane->base.name);
 			return -EINVAL;
 		}
+
+		if (old_plane_state->force_black != new_plane_state->force_black) {
+			drm_dbg_kms(display->drm,
+				    "[PLANE:%d:%s] Force black cannot be changed in async flip\n",
+				    plane->base.base.id, plane->base.name);
+			return -EINVAL;
+		}
 	}
 
 	return 0;
@@ -7559,7 +7566,7 @@ commit_dsb_max_cmds(const struct intel_crtc_state *crtc_state)
 	 * ~4913 registers for 3DLUT
 	 * ~200 color registers * 3 HDR planes
 	 */
-	if (crtc_state->plane_color_changed)
+	if (crtc_state->need_plane_color_dsb_space)
 		return 8192;
 	else
 		return 1024;
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 514ca067e139..debda32cb156 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -696,6 +696,9 @@ struct intel_plane_state {
 	/* Plane state to display black pixels when pxp is borked */
 	bool force_black;
 
+	/* Plane color needs to be programmed in this commit */
+	bool need_color_update;
+
 	/* Acting as Y plane for another UV plane? */
 	bool is_y_plane;
 
@@ -1461,8 +1464,8 @@ struct intel_crtc_state {
 		u8 lfps_half_cycle_num_of_syms;
 	} alpm_state;
 
-	/* to track changes in plane color blocks */
-	bool plane_color_changed;
+	/* commit DSB needs room for plane LUT/CSC writes */
+	bool need_plane_color_dsb_space;
 };
 
 enum intel_pipe_crc_source {
diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 4a430d6a0ba9..b4cedd428d74 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -141,6 +141,7 @@ intel_plane_duplicate_state(struct drm_plane *plane)
 	intel_state->fence_id = -1;
 	intel_state->damage = DRM_RECT_INIT(0, 0, 0, 0);
 	intel_state->psr2_sel_fetch_area = DRM_RECT_INIT(0, 0, 0, 0);
+	intel_state->need_color_update = false;
 
 	/* add reference to fb */
 	if (intel_state->hw.fb)
@@ -458,21 +459,19 @@ intel_plane_copy_uapi_plane_damage(struct intel_plane_state *new_plane_state,
 		*damage = drm_plane_state_src(&new_uapi_plane_state->uapi);
 }
 
-static bool
+static void
 intel_plane_colorop_replace_blob(struct intel_plane_state *plane_state,
 				 struct intel_colorop *intel_colorop,
 				 struct drm_property_blob *blob)
 {
 	if (intel_colorop->id == INTEL_PLANE_CB_CSC)
-		return drm_property_replace_blob(&plane_state->hw.ctm, blob);
+		drm_property_replace_blob(&plane_state->hw.ctm, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_PRE_CSC_LUT)
-		return	drm_property_replace_blob(&plane_state->hw.degamma_lut, blob);
+		drm_property_replace_blob(&plane_state->hw.degamma_lut, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_POST_CSC_LUT)
-		return drm_property_replace_blob(&plane_state->hw.gamma_lut, blob);
+		drm_property_replace_blob(&plane_state->hw.gamma_lut, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_3DLUT)
-		return	drm_property_replace_blob(&plane_state->hw.lut_3d, blob);
-
-	return false;
+		drm_property_replace_blob(&plane_state->hw.lut_3d, blob);
 }
 
 static u32
@@ -514,51 +513,42 @@ fixedmatrix_colorop_to_range(enum drm_colorop_fixed_matrix_type fm_type)
 static void
 intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 					struct intel_plane_state *plane_state,
-					const struct intel_plane_state *from_plane_state,
-					struct intel_crtc *crtc)
+					const struct intel_plane_state *from_plane_state)
 {
-	struct drm_colorop *iter_colorop, *colorop;
+	struct drm_colorop *iter_colorop;
 	struct drm_colorop_state *new_colorop_state;
 	struct intel_colorop *intel_colorop;
 	struct drm_property_blob *blob;
-	struct intel_crtc_state *new_crtc_state = state ?
-		intel_atomic_get_new_crtc_state(state, crtc) : NULL;
 	enum drm_colorop_fixed_matrix_type fm_type;
-	bool changed = false;
-	int i = 0;
 
 	if (!state)
 		return;
 
-	iter_colorop = from_plane_state->uapi.color_pipeline;
-
-	while (iter_colorop) {
-		for_each_new_colorop_in_state(&state->base, colorop, new_colorop_state, i) {
-			if (new_colorop_state->colorop == iter_colorop) {
-				intel_colorop = to_intel_colorop(colorop);
-				if (intel_colorop->id == INTEL_PLANE_CB_CSC_FF) {
-					fm_type = new_colorop_state->fixed_matrix_type;
-
-					plane_state->hw.csc_ff_enable =
-						!new_colorop_state->bypass;
-					plane_state->hw.color_encoding =
-						fixedmatrix_colorop_to_encoding(fm_type);
-					plane_state->hw.color_range =
-						fixedmatrix_colorop_to_range(fm_type);
-				} else {
-					blob = new_colorop_state->bypass ?
-						NULL : new_colorop_state->data;
-					changed |= intel_plane_colorop_replace_blob(plane_state,
-									    intel_colorop,
-									    blob);
-				}
-			}
+	for (iter_colorop = from_plane_state->uapi.color_pipeline; iter_colorop;
+	     iter_colorop = iter_colorop->next) {
+		new_colorop_state = drm_atomic_get_new_colorop_state(&state->base,
+								     iter_colorop);
+		if (drm_WARN_ON(state->base.dev, !new_colorop_state))
+			continue;
+
+		intel_colorop = to_intel_colorop(iter_colorop);
+		if (intel_colorop->id == INTEL_PLANE_CB_CSC_FF) {
+			fm_type = new_colorop_state->fixed_matrix_type;
+
+			plane_state->hw.csc_ff_enable =
+				!new_colorop_state->bypass;
+			plane_state->hw.color_encoding =
+				fixedmatrix_colorop_to_encoding(fm_type);
+			plane_state->hw.color_range =
+				fixedmatrix_colorop_to_range(fm_type);
+		} else {
+			blob = new_colorop_state->bypass ?
+				NULL : new_colorop_state->data;
+			intel_plane_colorop_replace_blob(plane_state,
+							 intel_colorop,
+							 blob);
 		}
-		iter_colorop = iter_colorop->next;
 	}
-
-	if (new_crtc_state && changed)
-		new_crtc_state->plane_color_changed = true;
 }
 
 void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
@@ -591,7 +581,7 @@ void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 	plane_state->uapi.src = drm_plane_state_src(&from_plane_state->uapi);
 	plane_state->uapi.dst = drm_plane_state_dest(&from_plane_state->uapi);
 
-	intel_plane_color_copy_uapi_to_hw_state(state, plane_state, from_plane_state, crtc);
+	intel_plane_color_copy_uapi_to_hw_state(state, plane_state, from_plane_state);
 }
 
 static void intel_plane_y_copy_hw_state(struct intel_plane_state *y_plane_state,
@@ -839,6 +829,17 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
 	turn_off = was_visible && (!visible || mode_changed);
 	turn_on = visible && (!was_visible || mode_changed);
 
+	if (visible && (!was_visible || old_crtc_state->inherited))
+		new_plane_state->need_color_update = true;
+
+	if (old_plane_state->force_black && !new_plane_state->force_black)
+		new_plane_state->need_color_update = true;
+
+	if (new_plane_state->need_color_update &&
+	    (new_plane_state->hw.degamma_lut || new_plane_state->hw.gamma_lut ||
+	     new_plane_state->hw.ctm || new_plane_state->hw.lut_3d))
+		new_crtc_state->need_plane_color_dsb_space = true;
+
 	drm_dbg_atomic(display->drm,
 		       "[CRTC:%d:%s] with [PLANE:%d:%s] visible %i -> %i, off %i, on %i, ms %i\n",
 		       crtc->base.base.id, crtc->base.name,
@@ -974,6 +975,7 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 		intel_atomic_get_old_crtc_state(state, crtc);
 	struct intel_crtc_state *new_crtc_state =
 		intel_atomic_get_new_crtc_state(state, crtc);
+	int ret;
 
 	if (new_crtc_state && intel_crtc_is_joiner_secondary(new_crtc_state)) {
 		struct intel_crtc *primary_crtc =
@@ -994,11 +996,21 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 					   old_primary_crtc_plane_state,
 					   new_primary_crtc_plane_state);
 
+	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
+		ret = drm_atomic_add_affected_colorops(&state->base,
+						       new_primary_crtc_plane_state->uapi.plane);
+		if (ret)
+			return ret;
+	}
+
 	intel_plane_copy_uapi_to_hw_state(state,
 					  new_plane_state,
 					  new_primary_crtc_plane_state,
 					  crtc);
 
+	new_plane_state->need_color_update =
+		new_primary_crtc_plane_state->uapi.color_mgmt_changed;
+
 	new_plane_state->uapi.visible = false;
 	if (!new_crtc_state)
 		return 0;
diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
index def4798f8502..110afc6e4f52 100644
--- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
+++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
@@ -925,6 +925,8 @@ icl_plane_disable_arm(struct intel_dsb *dsb,
 
 	icl_plane_disable_sel_fetch_arm(dsb, plane, crtc_state);
 
+	intel_color_plane_disable_arm(dsb, plane, crtc_state);
+
 	if (plane_has_normalizer(plane))
 		intel_de_write_dsb(display, dsb,
 				   PLANE_PIXEL_NORMALIZE(plane->pipe, plane->id), 0);
@@ -1580,7 +1582,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
 	plane_color_ctl = plane_state->color_ctl |
 		glk_plane_color_ctl_crtc(crtc_state);
 
-	intel_color_plane_program_pipeline(dsb, plane_state);
+	if (plane_state->need_color_update ||
+	    intel_crtc_needs_modeset(crtc_state))
+		intel_color_plane_program_pipeline(dsb, plane_state);
 
 	/* The scaler will handle the output position */
 	if (plane_state->scaler_id >= 0) {
@@ -2459,6 +2463,12 @@ void icl_link_nv12_planes(struct intel_plane_state *uv_plane_state,
 
 	y_plane_state->ctl |= PLANE_CTL_YUV420_Y_PLANE;
 
+	y_plane_state->color_ctl &= ~(PLANE_COLOR_PRE_CSC_GAMMA_ENABLE |
+				      PLANE_COLOR_PLANE_CSC_ENABLE |
+				      PLANE_COLOR_INPUT_CSC_ENABLE |
+				      PLANE_COLOR_POST_CSC_GAMMA_MULTSEG_ENABLE);
+	y_plane_state->color_ctl |= PLANE_COLOR_PLANE_GAMMA_DISABLE;
+
 	if (icl_is_hdr_plane(display, uv_plane->id)) {
 		switch (y_plane->id) {
 		case PLANE_7:
-- 
2.50.1

