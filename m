Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0010F606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=igr11kBq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 499A910F753;
	Tue, 29 Dec 2026 15:44:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBB5E10F749;
 Tue, 29 Dec 2026 15:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559061; x=1830095061;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=mhZ+HLO4uT/anh/BSw7+hiIJXtc1qogrfJ3119hriFw=;
 b=igr11kBqp19lUaAfVyNF6M1NpvL7eil1RuQ5NWI9Utqa3VUQU0UQjwNM
 KquTlz3afxabKXoHzEHR2KI4UxiIE+cEaNODOzR/c4Ia7CeOf0+QiPKdc
 lOorPreR2J5P8YZWHic7MSGtROFn+q4MxBqiHNBn1z2tOyFUr8M+Z71Kp
 /kGuHJ7Os4NSVbr1mlZtD5cTV+7eRqrXOqxaPCziij483FvGxUifsiKnj
 4a7bFslckcPaQxJGoB2q0EPYkevrLA7UDbz/zlYy1MoeCn1lffjokEMEZ
 4zKfaDCWULKoGZT42lK/DIu7eKQTjqye31PXNXsdCR4kpgoBb8DEcsoft Q==;
X-CSE-ConnectionGUID: VHbCJwy6SOCqKOfcCTCWCw==
X-CSE-MsgGUID: UNAC1MchQtKVy0rFaN5AjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429217"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429217"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:44:21 -0800
X-CSE-ConnectionGUID: W2hiVUpvR+yAeFMM0fnRQA==
X-CSE-MsgGUID: /SB97MGLTlaoIVGD6RCj3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249549"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:44:19 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:53 +0530
Subject: [PATCH v11 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-19-e306d093b529@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the i915_dp_disable_symbol_tg debugfs file to the DP connectors, to
use the pixel based timing generator instead of the symbol based one for
the stream of that connector. This allows testing and falling back per
connector, for instance for a single MST stream or sink.

v6: The global knob was dropped (Jani N), see the enable patch
v8: Add the knob back as a per connector one, as it allows testing and
    falling back per connector (Chaitanya)
v9: Create the knob only on platforms with the symbol TG
    Write the knob under the connection mutex, to serialize it against
    the atomic checks
    Calculate the initial DP tunnel BW of an active stream with the timing
    generator the stream uses, not with the current knob state (Sashiko)
v10: Log the required link rate after the symbol TG is computed, so that it
    matches the timing generator in use (Sashiko)
    Flush the connector commits and take the connection mutex when reading and
    writing the knob, make intel_dp_symbol_tg_link_required() static and check
    the MSO link count in intel_dp_compute_symbol_tg() (Sashiko)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 .../gpu/drm/i915/display/intel_display_debugfs.c   |  55 ++++++++++
 drivers/gpu/drm/i915/display/intel_display_types.h |   3 +
 drivers/gpu/drm/i915/display/intel_dp.c            | 120 +++++++++++++--------
 3 files changed, 132 insertions(+), 46 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
index de9291a900d02bf0b4e0fb333eada84fdcfa0be2..75db373a5d0467719181cf6cd00c992e71930b39 100644
--- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
+++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
@@ -1329,6 +1329,57 @@ static const struct file_operations i915_joiner_fops = {
 	.write = i915_joiner_write
 };
 
+static int i915_dp_disable_symbol_tg_show(struct seq_file *m, void *data)
+{
+	struct intel_connector *connector = m->private;
+	struct intel_display *display = to_intel_display(connector);
+	int ret;
+
+	ret = drm_modeset_lock_single_interruptible(&display->drm->mode_config.connection_mutex);
+	if (ret)
+		return ret;
+
+	intel_dp_flush_connector_commits(connector);
+
+	seq_printf(m, "%d\n", connector->dp.disable_symbol_tg);
+
+	drm_modeset_unlock(&display->drm->mode_config.connection_mutex);
+
+	return 0;
+}
+
+static ssize_t i915_dp_disable_symbol_tg_write(struct file *file,
+					       const char __user *ubuf,
+					       size_t len, loff_t *offp)
+{
+	struct seq_file *m = file->private_data;
+	struct intel_connector *connector = m->private;
+	struct intel_display *display = to_intel_display(connector);
+	bool disable;
+	int ret;
+
+	ret = kstrtobool_from_user(ubuf, len, &disable);
+	if (ret < 0)
+		return ret;
+
+	/* Serialize against the atomic checks, which read the flag in several steps. */
+	ret = drm_modeset_lock_single_interruptible(&display->drm->mode_config.connection_mutex);
+	if (ret)
+		return ret;
+
+	/* Wait for the in-flight commits, which also read the flag */
+	intel_dp_flush_connector_commits(connector);
+
+	connector->dp.disable_symbol_tg = disable;
+
+	drm_modeset_unlock(&display->drm->mode_config.connection_mutex);
+
+	*offp += len;
+
+	return len;
+}
+DEFINE_SHOW_STORE_ATTRIBUTE(i915_dp_disable_symbol_tg);
+
 /**
  * intel_connector_debugfs_add - add i915 specific connector debugfs files
  * @connector: pointer to a registered intel_connector
@@ -1376,6 +1427,10 @@ void intel_connector_debugfs_add(struct intel_connector *connector)
 	    connector_type == DRM_MODE_CONNECTOR_eDP) {
 		debugfs_create_file("i915_joiner_force_enable", 0644, root,
 				    connector, &i915_joiner_fops);
+
+		if (HAS_DP_SYMBOL_TG(display))
+			debugfs_create_file("i915_dp_disable_symbol_tg", 0644, root,
+					    connector, &i915_dp_disable_symbol_tg_fops);
 	}
 
 	if (connector_type == DRM_MODE_CONNECTOR_DSI ||
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 7dddff9d73837f43681409f3ef8a858e35d12f6a..9e3354bb56cb20744b75abed9babdca322c431e4 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -556,6 +556,9 @@ struct intel_connector {
 		u8 dsc_throughput_quirk:1;
 		u8 dsc_decompression_enabled:1;
 
+		/* Debugfs knob: use the pixel based DP timing generator instead */
+		bool disable_symbol_tg;
+
 		struct {
 			struct {
 				int rgb_yuv444;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index dd3a027bab32c85a01c3d883c8b4e00f34c50ccc..124cc34610f1b74a65f13082c72c67866d3c4926 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1305,14 +1305,15 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 
 /*
  * The symbol based timing generator is used for 8b/10b MST and 128b/132b
- * SST/MST, but not with eDP MSO, which is only supported with 8b/10b SST.
+ * SST/MST, unless disabled by the i915_dp_disable_symbol_tg connector debugfs
+ * knob. It is not used with eDP MSO, which is only supported with 8b/10b SST.
  */
 bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 			    bool is_mst, bool is_uhbr)
 {
 	struct intel_display *display = to_intel_display(connector);
 
-	if (!HAS_DP_SYMBOL_TG(display))
+	if (!HAS_DP_SYMBOL_TG(display) || connector->dp.disable_symbol_tg)
 		return false;
 
 	/*
@@ -3186,6 +3187,12 @@ intel_dp_compute_config_limits(struct intel_atomic_state *state,
 						       limits);
 }
 
+static int intel_dp_symbol_tg_link_required(struct intel_dp *intel_dp, int link_clock,
+					    int mode_clock, int mode_hdisplay, int mode_htotal,
+					    int dsc_slice_count,
+					    enum intel_output_format output_format,
+					    int link_bpp_x16, unsigned long bw_overhead_flags);
+
 int intel_dp_config_required_rate(struct intel_connector *connector,
 				  const struct intel_crtc_state *crtc_state)
 {
@@ -3196,7 +3203,6 @@ int intel_dp_config_required_rate(struct intel_connector *connector,
 		intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
 						    crtc_state->pipe_bpp);
 	int dsc_slice_count = 0;
-	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
 	int required_rate;
 
 	if (crtc_state->dsc.compression_enable) {
@@ -3212,17 +3218,22 @@ int intel_dp_config_required_rate(struct intel_connector *connector,
 						       vdsc_cfg->slice_width);
 	}
 
-	required_rate = intel_dp_stream_link_required(connector, is_mst,
-						      crtc_state->port_clock,
-						      crtc_state->lane_count,
-						      adjusted_mode->crtc_clock,
-						      adjusted_mode->hdisplay,
-						      adjusted_mode->htotal,
-						      dsc_slice_count,
-						      crtc_state->output_format,
-						      link_bpp_x16, 0);
-	if (required_rate >= 0)
-		return required_rate;
+	/*
+	 * Use the timing generator the stream is computed/read out with, not
+	 * the current state of the debugfs knob.
+	 */
+	if (crtc_state->dp_symbol_tg.enable) {
+		required_rate = intel_dp_symbol_tg_link_required(intel_attached_dp(connector),
+								 crtc_state->port_clock,
+								 adjusted_mode->crtc_clock,
+								 adjusted_mode->hdisplay,
+								 adjusted_mode->htotal,
+								 dsc_slice_count,
+								 crtc_state->output_format,
+								 link_bpp_x16, 0);
+		if (required_rate >= 0)
+			return required_rate;
+	}
 
 	return intel_dp_link_required(crtc_state->port_clock, crtc_state->lane_count,
 				      adjusted_mode->crtc_clock, adjusted_mode->hdisplay,
@@ -3328,17 +3339,6 @@ intel_dp_compute_link_for_joined_pipes(struct intel_atomic_state *state,
 			return -EINVAL;
 	}
 
-	drm_dbg_kms(display->drm,
-		    "DP lane count %d clock %d bpp input %d compressed " FXP_Q4_FMT " HDR %s link rate required %d available %d\n",
-		    pipe_config->lane_count, pipe_config->port_clock,
-		    pipe_config->pipe_bpp,
-		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
-		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
-		    intel_dp_config_required_rate(connector, pipe_config),
-		    intel_dp_max_link_data_rate(intel_dp,
-						pipe_config->port_clock,
-						pipe_config->lane_count));
-
 	return 0;
 }
 
@@ -4119,26 +4119,18 @@ int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
 }
 
 /*
- * The required data bandwidth of a stream, taking into account the symbol
- * based timing generator, if that is used. Returns -EINVAL if the stream
- * doesn't fit the symbol based timing generator.
+ * The required data bandwidth of a stream with the symbol based timing
+ * generator. Returns -EINVAL if the stream doesn't fit it.
  */
-int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
-				  int link_clock, int lane_count,
-				  int mode_clock, int mode_hdisplay, int mode_htotal,
-				  int dsc_slice_count,
-				  enum intel_output_format output_format,
-				  int link_bpp_x16, unsigned long bw_overhead_flags)
+static int intel_dp_symbol_tg_link_required(struct intel_dp *intel_dp, int link_clock,
+					    int mode_clock, int mode_hdisplay, int mode_htotal,
+					    int dsc_slice_count,
+					    enum intel_output_format output_format,
+					    int link_bpp_x16, unsigned long bw_overhead_flags)
 {
-	struct intel_dp *intel_dp = intel_attached_dp(connector);
 	bool is_uhbr = drm_dp_is_uhbr_rate(link_clock);
 	int bw_bpp_x16, bw_overhead, ret;
 
-	if (!intel_dp_use_symbol_tg(connector, is_mst, is_uhbr))
-		return intel_dp_link_required(link_clock, lane_count,
-					      mode_clock, mode_hdisplay,
-					      link_bpp_x16, bw_overhead_flags);
-
 	ret = intel_dp_symbol_tg_bw_params(intel_dp, mode_hdisplay, mode_htotal,
 					   link_bpp_x16, dsc_slice_count,
 					   output_format, is_uhbr, bw_overhead_flags,
@@ -4149,6 +4141,24 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
 	return intel_dp_effective_data_rate(mode_clock, bw_bpp_x16, bw_overhead);
 }
 
+int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
+				  int link_clock, int lane_count,
+				  int mode_clock, int mode_hdisplay, int mode_htotal,
+				  int dsc_slice_count,
+				  enum intel_output_format output_format,
+				  int link_bpp_x16, unsigned long bw_overhead_flags)
+{
+	if (!intel_dp_use_symbol_tg(connector, is_mst, drm_dp_is_uhbr_rate(link_clock)))
+		return intel_dp_link_required(link_clock, lane_count,
+					      mode_clock, mode_hdisplay,
+					      link_bpp_x16, bw_overhead_flags);
+
+	return intel_dp_symbol_tg_link_required(intel_attached_dp(connector), link_clock,
+						mode_clock, mode_hdisplay, mode_htotal,
+						dsc_slice_count, output_format,
+						link_bpp_x16, bw_overhead_flags);
+}
+
 /* 64 x 64 -> 128 bit multiplication, result as {lo, hi} */
 static void intel_dp_mul_u64_u64(u64 a, u64 b, u64 res[2])
 {
@@ -4224,8 +4234,11 @@ int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 				    is_uhbr))
 		return 0;
 
-	/* MSO is only used with 8b/10b SST, where the symbol TG isn't used */
-	if (drm_WARN_ON(display->drm, crtc_state->splitter.enable))
+	/*
+	 * MSO is only used with 8b/10b SST, where the symbol TG isn't used. The
+	 * splitter state is computed only after this, so check the MSO link count.
+	 */
+	if (drm_WARN_ON(display->drm, intel_dp->mso_link_count))
 		return -EINVAL;
 
 	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
@@ -4379,6 +4392,25 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 		link_bpp_x16 = intel_dp_output_format_link_bpp_x16(pipe_config->output_format,
 								   pipe_config->pipe_bpp);
 
+	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
+	if (ret)
+		return ret;
+
+	/*
+	 * Log the link rate only after the symbol TG is computed, so that the
+	 * required rate matches the timing generator in use.
+	 */
+	drm_dbg_kms(display->drm,
+		    "DP lane count %d clock %d bpp input %d compressed " FXP_Q4_FMT " HDR %s link rate required %d available %d\n",
+		    pipe_config->lane_count, pipe_config->port_clock,
+		    pipe_config->pipe_bpp,
+		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
+		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
+		    intel_dp_config_required_rate(connector, pipe_config),
+		    intel_dp_max_link_data_rate(intel_dp,
+						pipe_config->port_clock,
+						pipe_config->lane_count));
+
 	if (intel_dp->mso_link_count) {
 		int n = intel_dp->mso_link_count;
 		int overlap = intel_dp->mso_pixel_overlap;
@@ -4413,10 +4445,6 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 		intel_dp_check_m_n_ratio(connector, pipe_config, &pipe_config->dp_m_n);
 	}
 
-	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
-	if (ret)
-		return ret;
-
 	intel_dp_compute_min_hblank(pipe_config);
 
 	/* FIXME: abstract this better */

-- 
2.25.1

