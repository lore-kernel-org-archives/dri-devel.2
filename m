Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458EE606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ql6lumHf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B97F10F6F4;
	Tue, 29 Dec 2026 15:44:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B46D10F720;
 Tue, 29 Dec 2026 15:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559037; x=1830095037;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=IJYmqTLyJLW72auvxxMdnKOBfNRVipKFGCxVGi+Azsw=;
 b=Ql6lumHfI3olh9I0bWi9L23SVK0dS0MCFFPE999Lwukm4sJ2HJriQyzX
 AXv0GLe312djvr6406umPn2I/ruqJ42DDQvJYhqmsBWc6XEUz7rIwGAv7
 qt3hHJI4bEqo8P+9BuB6XWnic5FWFR7zFqLfpZt/+aP2vZMrMJkDVtgEY
 36AzUYA78cFywnXLQEOzZZkOaPRslMCupjVsHoAlxka2+mtbHhOKotami
 qBZhOn4Nv+bC+ymbWrNfnH3Wjs+jjEl7UcmAP5iHFFSvq66QK3i56cGEf
 CPIQFvxXKcxTpY2f3AcK6COh4GLkYXoK/VUZC2NePMph1sEocCYXi2JeJ g==;
X-CSE-ConnectionGUID: xzOo2RNsSDWsK3rTd5mkoA==
X-CSE-MsgGUID: A8sn7g/7SaizxYoB0gviCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429188"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429188"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:43:57 -0800
X-CSE-ConnectionGUID: OtGhIrrgRNGUDWl6d6UwZw==
X-CSE-MsgGUID: Qv8u/2qwTEWhvwq8Q3Lp3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249485"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:43:55 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:42 +0530
Subject: [PATCH v11 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-8-e306d093b529@intel.com>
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

Some SST paths don't go through the mode validation and the link config
search which take the symbol based timing generator into account, so a
stream that doesn't fit the timing generator could get past them:

- The eDP DSC shortcut picks the max link config without the link config
  search, so check there that the stream fits if it uses the symbol TG.
- The eDP link training fallback check uses the symbol TG aware BW of the
  fixed mode, and doesn't fall back to a link config the stream doesn't
  fit.
- The initial DP tunnel BW is computed from the read out crtc state, with
  the DSC slice count taken from the read out PPS if the slice config
  isn't fully read out.

v8: Get the DSC slice count from the read out PPS when the slice config
    isn't fully read out, for the initial tunnel BW (Sashiko)
    Use the symbol TG aware BW calculation also for the eDP link training
    fallback check (Sashiko)
    Check the symbol TG fit also for UHBR eDP with DSC, where the link
    config search is bypassed (Sashiko)
    Split from the SST BW model patch (Chaitanya)
v9: Check the symbol TG fit also in the eDP DSC mode validation shortcut
    Use the output format link bpp for an uncompressed stream in
    intel_dp_config_required_rate(), as the symbol TG cycle calculation
    expects the YCbCr 4:2:0 bpp to be halved (Sashiko)
    Step down the eDP DSC bpp until the stream fits the symbol TG, in the
    compute config and in the mode validation (Sashiko)
v10: Skip the DSC bpp candidates not valid for the fractional bpp setting when
    stepping down the eDP DSC bpp (Sashiko)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c            | 108 ++++++++++++++++++++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |   2 +-
 2 files changed, 108 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index e58763224d08248acb9fe965c05a6d208b8d176b..0a01dc693a4ae66be80843ce0d4e3bcb3e2ed7e5 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1462,6 +1462,34 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
 	return found;
 }
 
+/* Check if an eDP DSC stream fits the symbol TG, if that is used, with the max link config */
+static bool edp_dsc_fits_symbol_tg(struct intel_connector *connector,
+				   const struct drm_display_mode *mode, int target_clock,
+				   enum intel_output_format output_format, int dsc_slice_count)
+{
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
+	struct intel_dp_link_config max_bw_config;
+	int max_rate, min_bpp_x16, mode_rate;
+
+	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
+
+	if (!intel_dp_use_symbol_tg(connector, false, drm_dp_is_uhbr_rate(max_bw_config.rate)))
+		return true;
+
+	max_rate = intel_dp_max_link_data_rate(intel_dp, max_bw_config.rate,
+					       max_bw_config.lane_count);
+
+	/* The compute config steps down the bpp to fit */
+	min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector, output_format);
+	mode_rate = intel_dp_stream_link_required(connector, false, max_bw_config.rate,
+						  max_bw_config.lane_count, target_clock,
+						  mode->hdisplay, mode->htotal,
+						  dsc_slice_count, output_format,
+						  min_bpp_x16, 0);
+
+	return mode_rate >= 0 && mode_rate <= max_rate;
+}
+
 static enum drm_mode_status
 intel_dp_mode_valid_format(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -1537,6 +1565,16 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
 
 				dsc = dsc_max_compressed_bpp && dsc_slice_count;
+
+				/*
+				 * The eDP DSC compute config bypasses the link
+				 * config search, so check here that the stream
+				 * fits the symbol TG with the max link config.
+				 */
+				if (dsc)
+					dsc = edp_dsc_fits_symbol_tg(connector, mode,
+								     target_clock, output_format,
+								     dsc_slice_count);
 			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
 				unsigned long bw_overhead_flags = 0;
 
@@ -2413,6 +2451,45 @@ static int dsc_compute_compressed_bpp(struct intel_atomic_state *state,
 		if (!intel_dp_get_connector_max_link_config(connector, limits, &max_link_config))
 			return -EINVAL;
 
+		/*
+		 * The link config search is bypassed, so check here that the
+		 * stream fits the symbol TG, if it is used with the max link
+		 * config, stepping down the bpp until it does.
+		 */
+		if (intel_dp_use_symbol_tg(connector, false,
+					   drm_dp_is_uhbr_rate(max_link_config.rate))) {
+			const struct drm_display_mode *adjusted_mode =
+				&pipe_config->hw.adjusted_mode;
+			int num_joined_pipes = intel_crtc_num_joined_pipes(pipe_config);
+			int dsc_slice_count =
+				intel_dp_dsc_get_slice_count(connector,
+							     adjusted_mode->crtc_clock,
+							     adjusted_mode->crtc_hdisplay,
+							     num_joined_pipes);
+
+			if (!dsc_slice_count)
+				return -EINVAL;
+
+			for (; max_bpp_x16 >= min_bpp_x16; max_bpp_x16 -= bpp_step_x16) {
+				if (!intel_dp_dsc_valid_compressed_bpp(intel_dp, max_bpp_x16))
+					continue;
+
+				if (is_bw_sufficient_for_dsc_config(connector, false,
+								    max_link_config.rate,
+								    max_link_config.lane_count,
+								    adjusted_mode->crtc_clock,
+								    adjusted_mode->hdisplay,
+								    adjusted_mode->htotal,
+								    dsc_slice_count,
+								    pipe_config->output_format,
+								    max_bpp_x16, 0))
+					break;
+			}
+
+			if (max_bpp_x16 < min_bpp_x16)
+				return -EINVAL;
+		}
+
 		pipe_config->port_clock = max_link_config.rate;
 		pipe_config->lane_count = max_link_config.lane_count;
 
@@ -3021,7 +3098,36 @@ int intel_dp_config_required_rate(struct intel_connector *connector,
 		&crtc_state->hw.adjusted_mode;
 	int link_bpp_x16 = crtc_state->dsc.compression_enable ?
 		crtc_state->dsc.compressed_bpp_x16 :
-		fxp_q4_from_int(crtc_state->pipe_bpp);
+		intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
+						    crtc_state->pipe_bpp);
+	int dsc_slice_count = 0;
+	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
+	int required_rate;
+
+	if (crtc_state->dsc.compression_enable) {
+		const struct drm_dsc_config *vdsc_cfg = &crtc_state->dsc.config;
+
+		dsc_slice_count = intel_dsc_line_slice_count(&crtc_state->dsc.slice_config);
+		/*
+		 * The slice config isn't fully read out from the HW, in that
+		 * case get the slice count from the read out PPS.
+		 */
+		if (!dsc_slice_count && vdsc_cfg->slice_width)
+			dsc_slice_count = DIV_ROUND_UP(vdsc_cfg->pic_width,
+						       vdsc_cfg->slice_width);
+	}
+
+	required_rate = intel_dp_stream_link_required(connector, is_mst,
+						      crtc_state->port_clock,
+						      crtc_state->lane_count,
+						      adjusted_mode->crtc_clock,
+						      adjusted_mode->hdisplay,
+						      adjusted_mode->htotal,
+						      dsc_slice_count,
+						      crtc_state->output_format,
+						      link_bpp_x16, 0);
+	if (required_rate >= 0)
+		return required_rate;
 
 	return intel_dp_link_required(crtc_state->port_clock, crtc_state->lane_count,
 				      adjusted_mode->crtc_clock, adjusted_mode->hdisplay,
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index e4a4a9d4b958bacd3fbc6003c72b4460ae555ca4..75a9afea4a63f50b04b8499f6270f762217ebe13 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -1856,7 +1856,7 @@ static bool intel_dp_can_link_train_fallback_for_edp(struct intel_dp *intel_dp,
 						  INTEL_OUTPUT_FORMAT_RGB,
 						  fxp_q4_from_int(18), 0);
 	max_rate = intel_dp_max_link_data_rate(intel_dp, link_rate, lane_count);
-	if (mode_rate > max_rate)
+	if (mode_rate < 0 || mode_rate > max_rate)
 		return false;
 
 	return true;

-- 
2.25.1

