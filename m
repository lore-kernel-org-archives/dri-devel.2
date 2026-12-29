Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D9D606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gm3xq7/N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA1E510F725;
	Tue, 29 Dec 2026 15:43:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D70E510F6AF;
 Tue, 29 Dec 2026 15:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559033; x=1830095033;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=ST+vEGUSAy8Ho2bivXCK/Mv32y2d5Uz6MlFwFWLNLUE=;
 b=gm3xq7/NgORzQXTHrFpIokkRLjboXRjj0T4k4o1sD44xAwhyZDl6PAlu
 BjvN2rwvzULr9fhi/sTaXfCE/OVN5CV+oRCFpVm7Ol2BOOP2ybUi4DGf8
 JXnniadApy5WfTtjf6Byv8xtOsLhPlMm0yVRxbEtLbBNe9+XgXmkMjnbW
 sYSXineywBvGnSFIKVf2pJtltxDfobS8c1pX/mtotHGRMAouihDROKMjP
 Wqc/mQyuw7wlCQ1vEuhRIX4JANm+c9PqvHuaZcHCsgP7Dc4BYmy8kDxHZ
 xXChZvzPTLVroaj+pisIOMyKZ1ydleczhDhinpNTRM9D2JEUJVuI1D1kJ w==;
X-CSE-ConnectionGUID: V/BjjZJuSKeqnBzHYINSng==
X-CSE-MsgGUID: 8+ax92MBTZ+fLoEVYf+5HA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429185"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429185"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:43:52 -0800
X-CSE-ConnectionGUID: VkWBQPTSSCmtKFsglaN7JQ==
X-CSE-MsgGUID: SjyHIKIWRDWPVv0AC2X3Kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249470"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:43:50 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:40 +0530
Subject: [PATCH v11 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-6-e306d093b529@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 chaitanya.kumar.borah@intel.com, uma.shankar@intel.com, 
 suraj.kandpal@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BW required by a stream can depend on more than the pixel clock and
the bpp: with the DP symbol based timing generator it depends also on
the Htotal, the output format, the DSC slice count and on whether the
stream is MST.

Add intel_dp_stream_link_required() taking these along with the
connector, and use it instead of intel_dp_link_required() in the mode
validation, the link config search, the DSC BW check, the eDP link
training fallback check and the DP tunnel BW computation. Pass the
Htotal and is_mst also to intel_dp_mode_valid_with_dsc().

The new function still returns the same BW as intel_dp_link_required(),
taking into account the symbol based timing generator is added by the
following patches. The only functional change is in the MST mode
validation, which now calculates the BW of the stream as it will be
computed: compressed only if the DSC check passed, uncompressed (18 bpp)
otherwise, instead of the compressed BW for any sink with passthrough.

v8: Split from the symbol TG BW calculation patch (Chaitanya)
v9: Calculate the MST mode validation BW for each joiner candidate with
    its own DSC slice count instead of a single pipe estimate (Sashiko)
    Use the connector driving the stream, not the root one, for the
    initial DP tunnel BW of active MST streams, and get the intel_dp via
    intel_attached_dp() (Sashiko)
v10: Use the compressed BW in the MST mode validation only if the DSC check
     passed, and keep the FEC overhead out of the uncompressed BW (Sashiko)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c            | 75 ++++++++++++++++------
 drivers/gpu/drm/i915/display/intel_dp.h            | 13 +++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  9 ++-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        | 46 +++++++++----
 drivers/gpu/drm/i915/display/intel_dp_tunnel.c     | 39 ++++++++++-
 drivers/gpu/drm/i915/display/intel_dp_tunnel.h     |  4 +-
 6 files changed, 143 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 92e3c3c12b91b9bbd2d6f58b4f72296ea9761828..9b3e35777f9b93a8759deaa5ef018c7d26da509b 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1482,9 +1482,11 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 
 	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
 						      output_format);
-	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
-					   target_clock, mode->hdisplay,
-					   link_bpp_x16, 0);
+	mode_rate = intel_dp_stream_link_required(connector, false,
+						  max_link_clock, max_lanes,
+						  target_clock, mode->hdisplay,
+						  mode->htotal, 0, output_format,
+						  link_bpp_x16, 0);
 
 	/*
 	 * We cannot determine the required pipe‑join count before knowing whether
@@ -1530,9 +1532,10 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 				if (!drm_dp_is_uhbr_rate(max_link_clock))
 					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
 
-				dsc = intel_dp_mode_valid_with_dsc(connector,
+				dsc = intel_dp_mode_valid_with_dsc(connector, false,
 								   max_link_clock, max_lanes,
 								   target_clock, mode->hdisplay,
+								   mode->htotal,
 								   num_joined_pipes,
 								   output_format, pipe_bpp,
 								   bw_overhead_flags);
@@ -1878,10 +1881,14 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
 					&pipe_config->hw.adjusted_mode;
 			int mode_rate;
 
-			mode_rate = intel_dp_link_required(link_config.rate,
-							   link_config.lane_count,
-							   clock, adjusted_mode->hdisplay,
-							   link_bpp_x16, 0);
+			mode_rate = intel_dp_stream_link_required(connector, false,
+								  link_config.rate,
+								  link_config.lane_count,
+								  clock,
+								  adjusted_mode->hdisplay,
+								  adjusted_mode->htotal, 0,
+								  pipe_config->output_format,
+								  link_bpp_x16, 0);
 
 			link_avail = intel_dp_max_link_data_rate(intel_dp,
 								 link_config.rate,
@@ -2074,19 +2081,25 @@ static bool intel_dp_dsc_supports_format(const struct intel_connector *connector
 	return drm_dp_dsc_sink_supports_format(connector->dp.dsc_dpcd, sink_dsc_format);
 }
 
-static bool is_bw_sufficient_for_dsc_config(struct intel_dp *intel_dp,
+static bool is_bw_sufficient_for_dsc_config(struct intel_connector *connector, bool is_mst,
 					    int link_clock, int lane_count,
 					    int mode_clock, int mode_hdisplay,
-					    int dsc_slice_count, int link_bpp_x16,
+					    int mode_htotal, int dsc_slice_count,
+					    enum intel_output_format output_format,
+					    int link_bpp_x16,
 					    unsigned long bw_overhead_flags)
 {
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
 	int available_bw;
 	int required_bw;
 
 	available_bw = intel_dp_max_link_data_rate(intel_dp, link_clock, lane_count);
-	required_bw = intel_dp_link_required(link_clock, lane_count,
-					     mode_clock, mode_hdisplay,
-					     link_bpp_x16, bw_overhead_flags);
+	required_bw = intel_dp_stream_link_required(connector, is_mst,
+						    link_clock, lane_count,
+						    mode_clock, mode_hdisplay,
+						    mode_htotal, dsc_slice_count,
+						    output_format, link_bpp_x16,
+						    bw_overhead_flags);
 
 	return available_bw >= required_bw;
 }
@@ -2138,12 +2151,14 @@ static int dsc_compute_link_config(struct intel_atomic_state *state,
 			int line_slice_count =
 				intel_dsc_line_slice_count(&pipe_config->dsc.slice_config);
 
-			if (!is_bw_sufficient_for_dsc_config(intel_dp,
+			if (!is_bw_sufficient_for_dsc_config(connector, false,
 							     link_config.rate,
 							     link_config.lane_count,
 							     adjusted_mode->crtc_clock,
 							     adjusted_mode->hdisplay,
+							     adjusted_mode->htotal,
 							     line_slice_count,
+							     pipe_config->output_format,
 							     dsc_bpp_x16,
 							     bw_overhead_flags))
 				continue;
@@ -2670,14 +2685,13 @@ static int compute_max_compressed_bpp_x16(struct intel_connector *connector,
 	return max_link_bpp_x16;
 }
 
-bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
+bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector, bool is_mst,
 				  int link_clock, int lane_count,
-				  int mode_clock, int mode_hdisplay,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
 				  int num_joined_pipes,
 				  enum intel_output_format output_format,
 				  int pipe_bpp, unsigned long bw_overhead_flags)
 {
-	struct intel_dp *intel_dp = intel_attached_dp(connector);
 	int min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
 								  output_format);
 	int max_bpp_x16 = compute_max_compressed_bpp_x16(connector,
@@ -2696,10 +2710,11 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
 	if (dsc_slice_count == 0)
 		return false;
 
-	return is_bw_sufficient_for_dsc_config(intel_dp,
+	return is_bw_sufficient_for_dsc_config(connector, is_mst,
 					       link_clock, lane_count,
 					       mode_clock, mode_hdisplay,
-					       dsc_slice_count, min_bpp_x16,
+					       mode_htotal, dsc_slice_count,
+					       output_format, min_bpp_x16,
 					       bw_overhead_flags);
 }
 
@@ -2988,7 +3003,8 @@ intel_dp_compute_config_limits(struct intel_atomic_state *state,
 						       limits);
 }
 
-int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state)
+int intel_dp_config_required_rate(struct intel_connector *connector,
+				  const struct intel_crtc_state *crtc_state)
 {
 	const struct drm_display_mode *adjusted_mode =
 		&crtc_state->hw.adjusted_mode;
@@ -3106,7 +3122,7 @@ intel_dp_compute_link_for_joined_pipes(struct intel_atomic_state *state,
 		    pipe_config->pipe_bpp,
 		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
 		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
-		    intel_dp_config_required_rate(pipe_config),
+		    intel_dp_config_required_rate(connector, pipe_config),
 		    intel_dp_max_link_data_rate(intel_dp,
 						pipe_config->port_clock,
 						pipe_config->lane_count));
@@ -3770,6 +3786,23 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
 	crtc_state->min_hblank = min_hblank;
 }
 
+/*
+ * The required data bandwidth of a stream. The timings, the output format and
+ * the DSC slice count are needed for taking the symbol based timing generator
+ * into account.
+ */
+int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
+				  int link_clock, int lane_count,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
+				  int dsc_slice_count,
+				  enum intel_output_format output_format,
+				  int link_bpp_x16, unsigned long bw_overhead_flags)
+{
+	return intel_dp_link_required(link_clock, lane_count,
+				      mode_clock, mode_hdisplay,
+				      link_bpp_x16, bw_overhead_flags);
+}
+
 int
 intel_dp_compute_config(struct intel_atomic_state *state,
 			struct intel_encoder *encoder,
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 20b4217460a18cc42894aba580154643cc3f7f3b..b244134ec4e401faf533ee3b07fafff495a44ed5 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -108,7 +108,8 @@ void intel_dp_mst_suspend(struct intel_display *display);
 void intel_dp_mst_resume(struct intel_display *display);
 int intel_dp_rate_limit_len(const int *rates, int len, int max_rate);
 int intel_dp_max_source_lane_count(struct intel_digital_port *dig_port);
-int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state);
+int intel_dp_config_required_rate(struct intel_connector *connector,
+				  const struct intel_crtc_state *crtc_state);
 int intel_dp_rate_select(struct intel_dp *intel_dp, int rate);
 int intel_dp_rate_index(const int *rates, int len, int rate);
 void intel_dp_update_sink_caps(struct intel_dp *intel_dp);
@@ -150,9 +151,9 @@ int intel_dp_compute_min_compressed_bpp_x16(struct intel_connector *connector,
 bool intel_dp_get_connector_max_link_config(struct intel_connector *connector,
 					    const struct link_config_limits *limits,
 					    struct intel_dp_link_config *max_link_config);
-bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
+bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector, bool is_mst,
 				  int link_clock, int lane_count,
-				  int mode_clock, int mode_hdisplay,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
 				  int num_joined_pipes,
 				  enum intel_output_format output_format,
 				  int pipe_bpp, unsigned long bw_overhead_flags);
@@ -217,6 +218,12 @@ int intel_dp_dsc_max_src_input_bpc(struct intel_display *display);
 int intel_dp_dsc_min_src_input_bpc(void);
 int intel_dp_dsc_min_src_compressed_bpp(void);
 void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state);
+int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
+				  int link_clock, int lane_count,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
+				  int dsc_slice_count,
+				  enum intel_output_format output_format,
+				  int link_bpp_x16, unsigned long bw_overhead_flags);
 
 int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
 void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 094aeec4328f0eb118793935b598cda7df18840c..e4a4a9d4b958bacd3fbc6003c72b4460ae555ca4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -1849,9 +1849,12 @@ static bool intel_dp_can_link_train_fallback_for_edp(struct intel_dp *intel_dp,
 		intel_panel_preferred_fixed_mode(intel_dp->attached_connector);
 	int mode_rate, max_rate;
 
-	mode_rate = intel_dp_link_required(link_rate, lane_count,
-					   fixed_mode->clock, fixed_mode->hdisplay,
-					   fxp_q4_from_int(18), 0);
+	mode_rate = intel_dp_stream_link_required(intel_dp->attached_connector, false,
+						  link_rate, lane_count,
+						  fixed_mode->clock, fixed_mode->hdisplay,
+						  fixed_mode->htotal, 0,
+						  INTEL_OUTPUT_FORMAT_RGB,
+						  fxp_q4_from_int(18), 0);
 	max_rate = intel_dp_max_link_data_rate(intel_dp, link_rate, lane_count);
 	if (mode_rate > max_rate)
 		return false;
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index d9e2de24907e3f5aa208716466f90139f075a315..3ad105799684a9a6bd647bf305c9839c5d034933 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -1531,6 +1531,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	int min_link_bpp_x16 = fxp_q4_from_int(18);
 	struct intel_dp_link_config max_bw_config;
 	static bool supports_dsc;
+	bool min_link_bpp_is_compressed;
 	int ret;
 	bool dsc = false;
 	int target_clock = mode->clock;
@@ -1558,7 +1559,8 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	supports_dsc = intel_dp_has_dsc(connector) &&
 		       drm_dp_sink_supports_fec(connector->dp.fec_capability);
 
-	if (supports_dsc && connector->mst.port->passthrough_aux)
+	min_link_bpp_is_compressed = supports_dsc && connector->mst.port->passthrough_aux;
+	if (min_link_bpp_is_compressed)
 		min_link_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
 									   INTEL_OUTPUT_FORMAT_RGB);
 
@@ -1568,10 +1570,6 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 
 	max_rate = intel_dp_max_link_data_rate(intel_dp,
 					       max_link_clock, max_lanes);
-	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
-					   mode->clock, mode->hdisplay,
-					   min_link_bpp_x16,
-					   bw_overhead_flags);
 
 	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
 		*status = MODE_CLOCK_HIGH;
@@ -1601,8 +1599,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	if (ret)
 		return ret;
 
-	if (mode_rate > max_rate ||
-	    drm_dp_calc_pbn_mode(mode->clock, min_link_bpp_x16) > port->full_pbn) {
+	if (drm_dp_calc_pbn_mode(mode->clock, min_link_bpp_x16) > port->full_pbn) {
 		*status = MODE_CLOCK_HIGH;
 		return 0;
 	}
@@ -1610,6 +1607,8 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	*status = MODE_CLOCK_HIGH;
 	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
 		int dsc_slice_count = 0;
+		int rate_slice_count, rate_bpp_x16;
+		unsigned long dsc_bw_overhead_flags;
 
 		if (supports_dsc) {
 			/*
@@ -1623,15 +1622,18 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 								       mode->hdisplay,
 								       num_joined_pipes);
 
+			/* FEC is used only for the compressed streams */
+			dsc_bw_overhead_flags = bw_overhead_flags;
 			if (!drm_dp_is_uhbr_rate(max_link_clock))
-				bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
+				dsc_bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
 
-			dsc = intel_dp_mode_valid_with_dsc(connector,
+			dsc = intel_dp_mode_valid_with_dsc(connector, true,
 							   max_link_clock, max_lanes,
 							   target_clock, mode->hdisplay,
+							   mode->htotal,
 							   num_joined_pipes,
 							   INTEL_OUTPUT_FORMAT_RGB, pipe_bpp,
-							   bw_overhead_flags);
+							   dsc_bw_overhead_flags);
 		}
 
 		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
@@ -1639,7 +1641,29 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 			continue;
 		}
 
-		if (mode_rate > max_rate && !dsc) {
+		/*
+		 * The compressed stream's slice count depends on the joiner
+		 * candidate, so calculate the required BW for each of them.
+		 * If the stream can't be compressed (no usable slice count or
+		 * it doesn't fit with DSC) it is uncompressed, check that then.
+		 */
+		if (min_link_bpp_is_compressed && dsc) {
+			rate_slice_count = dsc_slice_count;
+			rate_bpp_x16 = min_link_bpp_x16;
+		} else {
+			rate_slice_count = 0;
+			rate_bpp_x16 = fxp_q4_from_int(18);
+		}
+
+		mode_rate = intel_dp_stream_link_required(connector, true,
+							  max_link_clock, max_lanes,
+							  mode->clock, mode->hdisplay,
+							  mode->htotal,
+							  rate_slice_count,
+							  INTEL_OUTPUT_FORMAT_RGB,
+							  rate_bpp_x16,
+							  bw_overhead_flags);
+		if (mode_rate < 0 || mode_rate > max_rate) {
 			*status = MODE_CLOCK_HIGH;
 			continue;
 		}
diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
index 2199396345646a0c2cd7c8ec7ed07a38688ec94e..48a79766580d4200fc07e6a47831b319d80560ad 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
@@ -135,6 +135,39 @@ static int update_tunnel_state(struct intel_dp *intel_dp)
 	return has_tunnel_bw_changed(intel_dp, old_bw) ? 1 : 0;
 }
 
+/*
+ * Get the BW required by an already active stream. The stream may be an MST
+ * one, in which case the BW depends on the MST connector driving the stream,
+ * not the root connector of @intel_dp.
+ */
+static int get_initial_stream_bw(struct intel_dp *intel_dp,
+				 const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct drm_connector_list_iter connector_list_iter;
+	struct intel_connector *connector;
+	int stream_bw = -ENOENT;
+
+	drm_connector_list_iter_begin(display->drm, &connector_list_iter);
+	for_each_intel_connector_iter(connector, &connector_list_iter) {
+		if (!(crtc_state->uapi.connector_mask & drm_connector_mask(&connector->base)))
+			continue;
+
+		if (intel_attached_dp(connector) != intel_dp)
+			continue;
+
+		stream_bw = intel_dp_config_required_rate(connector, crtc_state);
+		break;
+	}
+	drm_connector_list_iter_end(&connector_list_iter);
+
+	if (stream_bw < 0)
+		stream_bw = intel_dp_config_required_rate(intel_dp->attached_connector,
+							  crtc_state);
+
+	return stream_bw;
+}
+
 /*
  * Allocate the BW for a tunnel on a DP connector/port if the connector/port
  * was already active when detecting the tunnel. The allocated BW must be
@@ -153,7 +186,7 @@ static int allocate_initial_tunnel_bw_for_pipes(struct intel_dp *intel_dp, u8 pi
 	for_each_intel_crtc_in_pipe_mask(display, crtc, pipe_mask) {
 		const struct intel_crtc_state *crtc_state =
 			to_intel_crtc_state(crtc->base.state);
-		int stream_bw = intel_dp_config_required_rate(crtc_state);
+		int stream_bw = get_initial_stream_bw(intel_dp, crtc_state);
 
 		tunnel_bw += stream_bw;
 
@@ -642,13 +675,13 @@ int intel_dp_tunnel_atomic_check_state(struct intel_atomic_state *state,
  */
 int intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
 					     struct intel_dp *intel_dp,
-					     const struct intel_connector *connector,
+					     struct intel_connector *connector,
 					     struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(state);
 	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
 	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
-	int required_rate = intel_dp_config_required_rate(crtc_state);
+	int required_rate = intel_dp_config_required_rate(connector, crtc_state);
 	int ret;
 
 	if (!intel_dp_tunnel_bw_alloc_is_enabled(intel_dp))
diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.h b/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
index 13fc8fbb6e30646c6fdc54c5a714a4799ac2683b..f687457e17e68d52518820b726bb2842da54a162 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
@@ -39,7 +39,7 @@ intel_dp_tunnel_atomic_cleanup_inherited_state(struct intel_atomic_state *state)
 
 int intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
 					     struct intel_dp *intel_dp,
-					     const struct intel_connector *connector,
+					     struct intel_connector *connector,
 					     struct intel_crtc_state *crtc_state);
 int intel_dp_tunnel_atomic_clear_stream_bw(struct intel_atomic_state *state,
 					   struct intel_crtc_state *crtc_state);
@@ -92,7 +92,7 @@ intel_dp_tunnel_atomic_cleanup_inherited_state(struct intel_atomic_state *state)
 static inline int
 intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
 					 struct intel_dp *intel_dp,
-					 const struct intel_connector *connector,
+					 struct intel_connector *connector,
 					 struct intel_crtc_state *crtc_state)
 {
 	return 0;

-- 
2.25.1

