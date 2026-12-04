Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B4A606A33A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cxfuBkqx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 985FC112E0E;
	Fri,  4 Dec 2026 09:20:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E3C1112DFA;
 Fri,  4 Dec 2026 09:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376041; x=1827912041;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IX4RtkewZ5SmvXh/Yua18hiwpQACphbtAkYM3Mh6eC4=;
 b=cxfuBkqxKSH7SrXlVx52VnGKkuraLQulULbCdqZqVy+JczSfgHSsD3iX
 Ax5h/nfHGP6bF+tFATwbtNeJnLwKLran9ceW0G5SjuF8t1MP36orHIZ8u
 RIXcQ+CHrKWuDCjRITq5AInqFVYY4u2Wfq7QTSQaqQEEfRot4tUK5mgzX
 B4P9UNagc1evC9eSbZM7xCafh5V3z4Ky5fCi3vcoiFZ6KG3lx7fquCgzw
 FbA4EhZXFs7SkPJN1XyI6j79/3/c+LdmnXGU1BGQn3WueIiTBls7o5Pn8
 P2KbF7APebgO1HR0b+dmWeZKHrJ3QszLdswH1rfsZL3dpJVpE1bffeWVe A==;
X-CSE-ConnectionGUID: AXt7ShD6THCapmrBxu9wmg==
X-CSE-MsgGUID: vnMPujztT4aVycdx2ks3Lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="109046"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="109046"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:34 -0800
X-CSE-ConnectionGUID: VpyHhWhzR7uyGwZGAjvbOg==
X-CSE-MsgGUID: gCLuhhvXRfK+/G4R/iiysQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864165"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:32 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 10/15] drm/i915/dp: Compute the PCON DSC encoder parameters
Date: Fri,  4 Dec 2026 14:27:41 +0530
Message-ID: <20261204085746.391918-11-ankit.k.nautiyal@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
References: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the HDMI link needs DSC, the PCON can only get it from a
compressed DP stream. It decodes that stream and encodes a DSC 1.2
stream for the HDMI sink, which also converts a DSC 1.1 stream, as
HDMI 2.1 supports DSC 1.2 and beyond only.

The encoder parameters are the slice height and width, and the
compressed bpp. Since they describe the stream the HDMI sink receives,
so compute them for the sink format, within the bandwidth of the FRL link.

Currently these are derived at enable time from the stream going out of
the pipe. Instead, derive these during compute config phase and store the
result in the crtc state.

The enable path now only programs the stored values.

Modes that need DSC on the HDMI link are not selectable yet, so there is
no change in behavior.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 196 +++++++++++++-----------
 1 file changed, 107 insertions(+), 89 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index ca218481182f..272837cc6efa 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1232,6 +1232,69 @@ intel_dp_pcon_sink_support_frl(struct intel_dp *intel_dp)
 		intel_dp_hdmi_sink_max_frl(intel_dp);
 }
 
+static bool intel_dp_pcon_can_encode_dsc(struct intel_dp *intel_dp)
+{
+	struct intel_connector *connector = intel_dp->attached_connector;
+
+	return intel_dp_is_hdmi_2_1_sink(intel_dp) &&
+		connector->base.display_info.hdmi.dsc_cap.v_1p2 &&
+		drm_dp_pcon_enc_is_dsc_1_2(intel_dp->pcon_dsc_dpcd);
+}
+
+/*
+ * Compute the PCON DSC encoder parameters for the stream sent to the HDMI
+ * sink, which is in @sink_format. @enc can be NULL to only check feasibility.
+ */
+static bool
+intel_dp_pcon_dsc_enc_compute(struct intel_dp *intel_dp,
+			      const struct drm_display_mode *mode, int pixel_clock,
+			      int bpc, enum intel_output_format sink_format,
+			      struct intel_pcon_dsc_enc_config *enc)
+{
+	struct intel_connector *connector = intel_dp->attached_connector;
+	const struct drm_display_info *info = &connector->base.display_info;
+	int pcon_max_slices = drm_dp_pcon_dsc_max_slices(intel_dp->pcon_dsc_dpcd);
+	int pcon_max_slice_width = drm_dp_pcon_dsc_max_slice_width(intel_dp->pcon_dsc_dpcd);
+	int slice_height, num_slices, slice_width, max_link_dsc_bpp, bpp_x16;
+
+	if (!intel_dp_pcon_can_encode_dsc(intel_dp))
+		return false;
+
+	slice_height = intel_hdmi_dsc_get_slice_height(mode->vdisplay);
+	if (!slice_height)
+		return false;
+
+	num_slices = intel_hdmi_dsc_get_num_slices(mode, pixel_clock, sink_format,
+						   pcon_max_slices, pcon_max_slice_width,
+						   info->hdmi.dsc_cap.max_slices,
+						   info->hdmi.dsc_cap.clk_per_slice);
+	if (!num_slices)
+		return false;
+
+	slice_width = DIV_ROUND_UP(mode->hdisplay, num_slices);
+
+	/* The compressed stream has to fit the FRL link */
+	max_link_dsc_bpp = intel_dp_hdmi_frl_payload_bw(intel_dp) / pixel_clock;
+	if (!max_link_dsc_bpp)
+		return false;
+
+	bpp_x16 = intel_hdmi_dsc_get_bpp(drm_dp_pcon_dsc_bpp_incr(intel_dp->pcon_dsc_dpcd),
+					 slice_width, num_slices, sink_format, bpc,
+					 info->hdmi.dsc_cap.all_bpp,
+					 info->hdmi.dsc_cap.total_chunk_kbytes * 1024,
+					 max_link_dsc_bpp);
+	if (!bpp_x16)
+		return false;
+
+	if (enc) {
+		enc->slice_height = slice_height;
+		enc->slice_width = slice_width;
+		enc->bpp_x16 = bpp_x16;
+	}
+
+	return true;
+}
+
 static enum drm_mode_status
 intel_dp_hdmi_bw_valid(struct intel_dp *intel_dp,
 		       int target_clock, int bpc,
@@ -3021,14 +3084,47 @@ bool intel_dp_joiner_needs_dsc(struct intel_display *display,
 
 static int
 intel_dp_pcon_compute_config(struct intel_dp *intel_dp,
-			     struct intel_crtc_state *crtc_state)
+			     struct intel_crtc_state *crtc_state,
+			     bool respect_downstream_limits)
 {
+	struct intel_display *display = to_intel_display(intel_dp);
+	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	int bpc = crtc_state->pipe_bpp / 3;
+
 	if (!intel_dp_is_hdmi_2_1_sink(intel_dp))
 		return 0;
 
 	if (crtc_state->dsc.compression_enable)
 		crtc_state->pcon_config.dsc_op = INTEL_PCON_DSC_DECODE;
 
+	if (!respect_downstream_limits || !intel_dp_pcon_sink_support_frl(intel_dp))
+		return 0;
+
+	if (intel_dp_frl_bw_valid(intel_dp, adjusted_mode->crtc_clock, bpc,
+				  crtc_state->sink_format, true) == MODE_OK)
+		return 0;
+
+	/*
+	 * The HDMI link needs DSC. The PCON can only get it from a compressed DP
+	 * stream.
+	 *
+	 * A DSC 1.1 stream has to be converted to DSC 1.2, as HDMI 2.1
+	 * supports DSC 1.2 and beyond only. The spec has the pass-through for
+	 * a DSC 1.2a stream, which is not handled yet, so the PCON DSC encoder
+	 * is used for it as well.
+	 */
+	if (!crtc_state->dsc.compression_enable ||
+	    !intel_dp_pcon_dsc_enc_compute(intel_dp, adjusted_mode,
+					   adjusted_mode->crtc_clock, bpc,
+					   crtc_state->sink_format,
+					   &crtc_state->pcon_config.dsc_enc)) {
+		drm_dbg_kms(display->drm,
+			    "HDMI link needs DSC, but the PCON can't provide it\n");
+		return -EINVAL;
+	}
+
+	crtc_state->pcon_config.dsc_op = INTEL_PCON_DSC_DECODE_ENCODE;
+
 	return 0;
 }
 
@@ -3117,7 +3213,8 @@ intel_dp_compute_link_for_joined_pipes(struct intel_encoder *encoder,
 			return -EINVAL;
 	}
 
-	ret = intel_dp_pcon_compute_config(intel_dp, pipe_config);
+	ret = intel_dp_pcon_compute_config(intel_dp, pipe_config,
+					   respect_downstream_limits);
 	if (ret)
 		return ret;
 
@@ -4540,79 +4637,16 @@ void intel_dp_check_frl_training(struct intel_dp *intel_dp)
 	}
 }
 
-static int
-intel_dp_pcon_dsc_enc_slice_height(const struct intel_crtc_state *crtc_state)
-{
-	int vactive = crtc_state->hw.adjusted_mode.vdisplay;
-
-	return intel_hdmi_dsc_get_slice_height(vactive);
-}
-
-static int
-intel_dp_pcon_dsc_enc_slices(struct intel_dp *intel_dp,
-			     const struct intel_crtc_state *crtc_state)
-{
-	struct intel_connector *connector = intel_dp->attached_connector;
-	const struct drm_display_info *info = &connector->base.display_info;
-	int hdmi_throughput = info->hdmi.dsc_cap.clk_per_slice;
-	int hdmi_max_slices = info->hdmi.dsc_cap.max_slices;
-	int pcon_max_slices = drm_dp_pcon_dsc_max_slices(intel_dp->pcon_dsc_dpcd);
-	int pcon_max_slice_width = drm_dp_pcon_dsc_max_slice_width(intel_dp->pcon_dsc_dpcd);
-
-	return intel_hdmi_dsc_get_num_slices(&crtc_state->hw.adjusted_mode,
-					     crtc_state->hw.adjusted_mode.crtc_clock,
-					     crtc_state->output_format,
-					     pcon_max_slices,
-					     pcon_max_slice_width,
-					     hdmi_max_slices, hdmi_throughput);
-}
-
-static int
-intel_dp_pcon_dsc_enc_bpp(struct intel_dp *intel_dp,
-			  const struct intel_crtc_state *crtc_state,
-			  int num_slices, int slice_width)
-{
-	struct intel_connector *connector = intel_dp->attached_connector;
-	const struct drm_display_info *info = &connector->base.display_info;
-	int output_format = crtc_state->output_format;
-	bool hdmi_all_bpp = info->hdmi.dsc_cap.all_bpp;
-	int pcon_fractional_bpp = drm_dp_pcon_dsc_bpp_incr(intel_dp->pcon_dsc_dpcd);
-	int hdmi_max_chunk_bytes =
-		info->hdmi.dsc_cap.total_chunk_kbytes * 1024;
-	int bpc = crtc_state->pipe_bpp / 3;
-
-	return intel_hdmi_dsc_get_bpp(pcon_fractional_bpp, slice_width,
-				      num_slices, output_format, bpc, hdmi_all_bpp,
-				      hdmi_max_chunk_bytes, 0);
-}
-
 void
 intel_dp_pcon_dsc_configure(struct intel_dp *intel_dp,
 			    const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	struct intel_connector *connector = intel_dp->attached_connector;
-	const struct drm_display_info *info;
+	const struct intel_pcon_dsc_enc_config *enc = &crtc_state->pcon_config.dsc_enc;
 	u8 pps_param[6];
-	int slice_height;
-	int slice_width;
-	int num_slices;
-	int bits_per_pixel;
 	int ret;
-	bool hdmi_is_dsc_1_2;
-
-	if (!intel_dp_is_hdmi_2_1_sink(intel_dp))
-		return;
-
-	if (!connector)
-		return;
 
-	info = &connector->base.display_info;
-
-	hdmi_is_dsc_1_2 = info->hdmi.dsc_cap.v_1p2;
-
-	if (!drm_dp_pcon_enc_is_dsc_1_2(intel_dp->pcon_dsc_dpcd) ||
-	    !hdmi_is_dsc_1_2)
+	if (!intel_dp_pcon_can_encode_dsc(intel_dp))
 		return;
 
 	if (crtc_state->pcon_config.dsc_op != INTEL_PCON_DSC_DECODE_ENCODE) {
@@ -4622,28 +4656,12 @@ intel_dp_pcon_dsc_configure(struct intel_dp *intel_dp,
 		return;
 	}
 
-	slice_height = intel_dp_pcon_dsc_enc_slice_height(crtc_state);
-	if (!slice_height)
-		return;
-
-	num_slices = intel_dp_pcon_dsc_enc_slices(intel_dp, crtc_state);
-	if (!num_slices)
-		return;
-
-	slice_width = DIV_ROUND_UP(crtc_state->hw.adjusted_mode.hdisplay,
-				   num_slices);
-
-	bits_per_pixel = intel_dp_pcon_dsc_enc_bpp(intel_dp, crtc_state,
-						   num_slices, slice_width);
-	if (!bits_per_pixel)
-		return;
-
-	pps_param[0] = slice_height & 0xFF;
-	pps_param[1] = slice_height >> 8;
-	pps_param[2] = slice_width & 0xFF;
-	pps_param[3] = slice_width >> 8;
-	pps_param[4] = bits_per_pixel & 0xFF;
-	pps_param[5] = (bits_per_pixel >> 8) & 0x3;
+	pps_param[0] = enc->slice_height & 0xFF;
+	pps_param[1] = enc->slice_height >> 8;
+	pps_param[2] = enc->slice_width & 0xFF;
+	pps_param[3] = enc->slice_width >> 8;
+	pps_param[4] = enc->bpp_x16 & 0xFF;
+	pps_param[5] = (enc->bpp_x16 >> 8) & 0x3;
 
 	ret = drm_dp_pcon_pps_override_param(&intel_dp->aux, pps_param);
 	if (ret < 0)
-- 
2.50.1

