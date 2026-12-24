Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A15606A33F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuAp5Lo6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B86210FDC9;
	Thu, 24 Dec 2026 09:02:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A3C810EBC2;
 Thu, 24 Dec 2026 09:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102933; x=1829638933;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=j6QpV8sK7JWcjRVacbRFhWv22o+p08pVMaCcvfJhaS4=;
 b=cuAp5Lo6YspUgqHKZRrHWE8CJRb/8hXs0wl33X1ghTqN5VQedVQ+KIa1
 sPT+beNPF6bVG6S9x0f/CLPdiOuZcv24fdGZLIGejThw3UUCPrbA4tki6
 bGcu+hpeEcrYsuW36I2Q739ugunNysv1mRd2JjXypVL7uzroZ5bGa8fl8
 GMLaYZ1/7Mo6Mx0AHrVDSMwPXXbSbY0Rbk4RuRWSgZbMKWSg8e6GOMeKS
 H0yXq842D5ELJMZyC/84XknlenoLbV99UxYY2HIQc0RWaU/t4PxDfcYhS
 6uyK+I2VFAfUYJSrHA66K52opxGY0KqE93LKN4lCg56x4BpByc/gxaXzW A==;
X-CSE-ConnectionGUID: oTGO+7i/Sa2+RA8ANvWhFg==
X-CSE-MsgGUID: 4nh1SudMTJ2SNKECjDG9DA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354279"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354279"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:12 -0800
X-CSE-ConnectionGUID: PziA+rOOSqWR4ecZv8dKbw==
X-CSE-MsgGUID: 36UMzYgNTxCTYbPASzychQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274749"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:11 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:51 +0530
Subject: [PATCH v8 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-6-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

No functional change, the new function still returns the same BW as
intel_dp_link_required(), taking into account the symbol based timing
generator is added by the following patches.

v8: Split from the symbol TG BW calculation patch (Chaitanya)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c            | 76 ++++++++++++++++------
 drivers/gpu/drm/i915/display/intel_dp.h            | 13 +++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  9 ++-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        | 25 +++++--
 drivers/gpu/drm/i915/display/intel_dp_tunnel.c     |  7 +-
 drivers/gpu/drm/i915/display/intel_dp_tunnel.h     |  4 +-
 6 files changed, 97 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 385732653ae03de94211cc123edc0aeb774b94a1..6ea45f3aabdbb615f9cd11b3873c7721691265e5 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1486,9 +1486,11 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 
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
@@ -1534,9 +1536,10 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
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
@@ -1882,10 +1885,14 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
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
@@ -2078,19 +2085,26 @@ static bool intel_dp_dsc_supports_format(const struct intel_connector *connector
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
+	struct intel_dp *intel_dp = is_mst ? connector->mst.dp :
+					     intel_attached_dp(connector);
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
@@ -2142,12 +2156,14 @@ static int dsc_compute_link_config(struct intel_atomic_state *state,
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
@@ -2674,14 +2690,13 @@ static int compute_max_compressed_bpp_x16(struct intel_connector *connector,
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
@@ -2700,10 +2715,11 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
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
 
@@ -2992,7 +3008,8 @@ intel_dp_compute_config_limits(struct intel_atomic_state *state,
 						       limits);
 }
 
-int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state)
+int intel_dp_config_required_rate(struct intel_connector *connector,
+				  const struct intel_crtc_state *crtc_state)
 {
 	const struct drm_display_mode *adjusted_mode =
 		&crtc_state->hw.adjusted_mode;
@@ -3110,7 +3127,7 @@ intel_dp_compute_link_for_joined_pipes(struct intel_atomic_state *state,
 		    pipe_config->pipe_bpp,
 		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
 		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
-		    intel_dp_config_required_rate(pipe_config),
+		    intel_dp_config_required_rate(connector, pipe_config),
 		    intel_dp_max_link_data_rate(intel_dp,
 						pipe_config->port_clock,
 						pipe_config->lane_count));
@@ -3769,6 +3786,23 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	return 0;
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
index 92794612c0bcecffc133d2649ce412ecbbbb4f8c..c0e5310a991606dcbee57df71295002bfc40aae0 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -107,7 +107,8 @@ void intel_dp_mst_suspend(struct intel_display *display);
 void intel_dp_mst_resume(struct intel_display *display);
 int intel_dp_rate_limit_len(const int *rates, int len, int max_rate);
 int intel_dp_max_source_lane_count(struct intel_digital_port *dig_port);
-int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state);
+int intel_dp_config_required_rate(struct intel_connector *connector,
+				  const struct intel_crtc_state *crtc_state);
 int intel_dp_rate_select(struct intel_dp *intel_dp, int rate);
 int intel_dp_rate_index(const int *rates, int len, int rate);
 void intel_dp_update_sink_caps(struct intel_dp *intel_dp);
@@ -149,9 +150,9 @@ int intel_dp_compute_min_compressed_bpp_x16(struct intel_connector *connector,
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
@@ -217,6 +218,12 @@ int intel_dp_dsc_min_src_input_bpc(void);
 int intel_dp_dsc_min_src_compressed_bpp(void);
 int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 				const struct drm_connector_state *conn_state);
+int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
+				  int link_clock, int lane_count,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
+				  int dsc_slice_count,
+				  enum intel_output_format output_format,
+				  int link_bpp_x16, unsigned long bw_overhead_flags);
 
 int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
 void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a69ab5cc464bd841f94c9f5b01fb88..8bef697f92b1af33196f8273acce49e7faf748cb 100644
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
index 0d9f0b653fba792d7e03009fa8abc402315abf6a..c85b060a1dad767320974161c08a5f80737b4447 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -1528,6 +1528,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	struct drm_dp_mst_topology_mgr *mgr = &intel_dp->mst.mgr;
 	struct drm_dp_mst_port *port = connector->mst.port;
 	int max_rate, mode_rate, max_lanes, max_link_clock;
+	int est_slice_count = 0;
 	unsigned long bw_overhead_flags =
 		DRM_DP_BW_OVERHEAD_MST | DRM_DP_BW_OVERHEAD_SSC_REF_CLK;
 	int min_link_bpp_x16 = fxp_q4_from_int(18);
@@ -1570,10 +1571,23 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 
 	max_rate = intel_dp_max_link_data_rate(intel_dp,
 					       max_link_clock, max_lanes);
-	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
-					   mode->clock, mode->hdisplay,
-					   min_link_bpp_x16,
-					   bw_overhead_flags);
+	/*
+	 * The compressed stream's slice count depends on the joiner candidate,
+	 * use the one for a single pipe as an estimate in the compressed case.
+	 */
+	if (supports_dsc && connector->mst.port->passthrough_aux)
+		est_slice_count = intel_dp_dsc_get_slice_count(connector,
+							       mode->clock,
+							       mode->hdisplay, 1);
+
+	mode_rate = intel_dp_stream_link_required(connector, true,
+						  max_link_clock, max_lanes,
+						  mode->clock, mode->hdisplay,
+						  mode->htotal,
+						  est_slice_count,
+						  INTEL_OUTPUT_FORMAT_RGB,
+						  min_link_bpp_x16,
+						  bw_overhead_flags);
 
 	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
 		*status = MODE_CLOCK_HIGH;
@@ -1628,9 +1642,10 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 			if (!drm_dp_is_uhbr_rate(max_link_clock))
 				bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
 
-			dsc = intel_dp_mode_valid_with_dsc(connector,
+			dsc = intel_dp_mode_valid_with_dsc(connector, true,
 							   max_link_clock, max_lanes,
 							   target_clock, mode->hdisplay,
+							   mode->htotal,
 							   num_joined_pipes,
 							   INTEL_OUTPUT_FORMAT_RGB, pipe_bpp,
 							   bw_overhead_flags);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
index 2199396345646a0c2cd7c8ec7ed07a38688ec94e..1924cc3f150cbe7d318e39632a375b6fc7ae3ce4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
@@ -153,7 +153,8 @@ static int allocate_initial_tunnel_bw_for_pipes(struct intel_dp *intel_dp, u8 pi
 	for_each_intel_crtc_in_pipe_mask(display, crtc, pipe_mask) {
 		const struct intel_crtc_state *crtc_state =
 			to_intel_crtc_state(crtc->base.state);
-		int stream_bw = intel_dp_config_required_rate(crtc_state);
+		int stream_bw = intel_dp_config_required_rate(intel_dp->attached_connector,
+							      crtc_state);
 
 		tunnel_bw += stream_bw;
 
@@ -642,13 +643,13 @@ int intel_dp_tunnel_atomic_check_state(struct intel_atomic_state *state,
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

