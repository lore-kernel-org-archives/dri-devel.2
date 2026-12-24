Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8B8606A321
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DEYfxPga
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0119010FDD1;
	Thu, 24 Dec 2026 09:02:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7AC510FACE;
 Thu, 24 Dec 2026 09:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102935; x=1829638935;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=bUmbbFk50MSbV/f4yQgfxBmNq2pofGHVNWEgih1kJjI=;
 b=DEYfxPgay10OyNMsWpcv0pxEq4S/WVEgkszSG7gGBfUNjVJEwywlAYxm
 W0ChwfgfogXio/N77T5HxoWDY3LIWaG48ZBvw2F3AhHJOMYMy9XIyTVDY
 ddqHooEkgi8fZarVnG96AOek2t4I2PtAhoROLN045cP3lAA9RonjYBGfC
 1Ao3SkqsKLygTCLJRS92cMvLaAKzxcbXfzvlQQ6CmgleXunwiwOKOj/0C
 0VvhAu/uAjA3N7E2Txbjubbevg8dHZViB3pCXXeV8XIjyMrVZgtG1qsgf
 p0IVJ2U97oRoB/m4DBa3kKIUsTrDoB35cGSnV4ZZ+Bz4U/u5rKO1gwRaX g==;
X-CSE-ConnectionGUID: hsZb/KOkRBurJsnpxbPFSA==
X-CSE-MsgGUID: nyu4dMwhSxqGpIKYic5Hrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354282"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354282"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:15 -0800
X-CSE-ConnectionGUID: 3FvFHEtwSgOZDsGMCJvDFg==
X-CSE-MsgGUID: Yb7AfcGhTZKJWQCh3Fm/VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274753"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:13 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:52 +0530
Subject: [PATCH v8 07/19] drm/i915/dp: Account for the symbol TG in the SST
 BW calculations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-7-c193173c6215@intel.com>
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

With the symbol based timing generator the stream is padded per line with
the LL symbol cycle granularity, which the pixel based timing generator
based BW model doesn't account for. As the link config and the TU are
sized from that model, nothing guaranteed that the Data M/N of the symbol
based timing generator fits the link.

Compute the LL symbol cycle counts of a stream, and from them the
effective bpp (EFF_PIX_BPP_LL_SYM), and use that with the SSC and FEC
margin of drm_dp_bw_margin_overhead() for the BW of the stream. A stream
whose LL symbol timings don't fit the timing generator registers has no
valid BW, so it is pruned already in the mode validation and the link
config search, there is no fallback to the pixel based timing generator.
The remaining SST paths and MST follow in separate patches.

The SSC margin is reserved whenever SSC may be used, as the Data M/N has
to fit with the spread of the PLL too.

The timing generator is not used yet, intel_dp_use_symbol_tg() still
returns false.

v8: Reserve the SSC BW margin also for SST when SSC may be used, as the
    Data M/N has to fit with the SSC spread too (Sashiko, Chaitanya)
    Do the effective data rate multiplication in 64 bit, as the effective
    bpp of a tiny Htotal mode can be large (Sashiko)
    Reject streams whose effective bpp doesn't fit the u16 of the Link M/N
    computation (Sashiko)
    Split from the MST BW calculation, the remaining SST paths and the
    pruning patches (Chaitanya)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 162 ++++++++++++++++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_dp.h |   9 ++
 2 files changed, 161 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 6ea45f3aabdbb615f9cd11b3873c7721691265e5..643261170ae6d73d29e4c3cb94e2f5d0aebdc650 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -438,7 +438,7 @@ int intel_dp_link_required(int link_clock, int lane_count,
 int intel_dp_effective_data_rate(int pixel_clock, int bpp_x16,
 				 int bw_overhead)
 {
-	return DIV_ROUND_UP_ULL(mul_u32_u32(pixel_clock * bpp_x16, bw_overhead),
+	return DIV_ROUND_UP_ULL(mul_u32_u32(pixel_clock, bpp_x16) * bw_overhead,
 				1000000 * 16 * 8);
 }
 
@@ -1306,6 +1306,17 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 	return true;
 }
 
+/*
+ * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
+ * SST/MST, but only once all the pieces needed for that are in place, which is
+ * done by a later patch.
+ */
+bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
+			    bool is_mst, bool is_uhbr)
+{
+	return false;
+}
+
 static int
 intel_dp_get_max_m_n_ratio(struct intel_display *display)
 {
@@ -1551,7 +1562,7 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 			continue;
 		}
 
-		if (mode_rate > max_rate && !dsc) {
+		if ((mode_rate < 0 || mode_rate > max_rate) && !dsc) {
 			status = MODE_CLOCK_HIGH;
 			continue;
 		}
@@ -1898,7 +1909,7 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
 								 link_config.rate,
 								 link_config.lane_count);
 
-			if (mode_rate <= link_avail) {
+			if (mode_rate >= 0 && mode_rate <= link_avail) {
 				pipe_config->lane_count = link_config.lane_count;
 				pipe_config->pipe_bpp = bpp;
 				pipe_config->port_clock = link_config.rate;
@@ -2106,7 +2117,7 @@ static bool is_bw_sufficient_for_dsc_config(struct intel_connector *connector, b
 						    output_format, link_bpp_x16,
 						    bw_overhead_flags);
 
-	return available_bw >= required_bw;
+	return required_bw >= 0 && available_bw >= required_bw;
 }
 
 static int dsc_compute_link_config(struct intel_atomic_state *state,
@@ -3701,6 +3712,15 @@ intel_dp_queue_modeset_retry_for_link(struct intel_atomic_state *state,
 	}
 }
 
+/* Whether the link may use SSC, i.e. the Data M/N must fit with the SSC spread too */
+static bool intel_dp_symbol_tg_ssc_allowed(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	return intel_panel_use_ssc(display) &&
+	       intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5;
+}
+
 static void intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_crtc_state *crtc_state,
 						     int *dsc_slices, int *link_bpp_x16)
 {
@@ -3786,10 +3806,117 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	return 0;
 }
 
+/* Number of symbols the transcoder link layer processes in a symbol cycle */
+#define LL_SYMBOLS_PER_CYCLE	4
+
+struct intel_dp_symbol_tg_cycles {
+	int hactive;
+	int hblank;
+	int chunk;
+};
+
+/* dsc_slices is 0 for an uncompressed stream */
+static void intel_dp_symbol_tg_calc_cycles(int hdisplay, int htotal,
+					   int link_bpp_x16, int dsc_slices,
+					   enum intel_output_format output_format,
+					   bool is_uhbr,
+					   struct intel_dp_symbol_tg_cycles *cycles)
+{
+	int symbol_size = is_uhbr ? 32 : 8;
+	int hblank_pixels;
+
+	cycles->chunk = 0;
+
+	if (dsc_slices) {
+		int slice_width = DIV_ROUND_UP(hdisplay, dsc_slices);
+		int chunk_bytes = DIV_ROUND_UP(slice_width * link_bpp_x16, 16 * 8);
+
+		cycles->chunk = DIV_ROUND_UP(chunk_bytes * 8,
+					     LL_SYMBOLS_PER_CYCLE * symbol_size);
+		cycles->hactive = dsc_slices * (cycles->chunk + 1);
+	} else {
+		int hact_width = hdisplay;
+		int pix_bpp_x16 = link_bpp_x16;
+
+		/* YUV 4:2:0 without DSC: half the Hactive at twice the bpp */
+		if (output_format == INTEL_OUTPUT_FORMAT_YCBCR420) {
+			hact_width /= 2;
+			pix_bpp_x16 *= 2;
+		}
+
+		cycles->hactive = DIV_ROUND_UP(DIV_ROUND_UP(hact_width, LL_SYMBOLS_PER_CYCLE) *
+					       pix_bpp_x16, 16 * symbol_size);
+	}
+
+	hblank_pixels = htotal - hdisplay;
+	cycles->hblank = DIV_ROUND_UP(DIV_ROUND_UP(hblank_pixels, LL_SYMBOLS_PER_CYCLE) *
+				      link_bpp_x16, 16 * symbol_size);
+
+	/* DP 2.1: the minimum Hblank is 5 LL symbol cycles for 8b/10b, 3 for 128b/132b */
+	cycles->hblank = max(cycles->hblank, is_uhbr ? 3 : 5);
+}
+
+static bool intel_dp_symbol_tg_cycles_in_range(const struct intel_dp_symbol_tg_cycles *cycles)
+{
+	return cycles->hactive + cycles->hblank <= TRANS_LLSYM_HTOTAL_MASK + 1 &&
+		cycles->chunk <= TRANS_LLSYM_CHUNK_SIZE_MASK;
+}
+
+/*
+ * Get the bpp and the BW overhead to use for the BW calculations of a stream
+ * using the symbol based timing generator. The symbol based timing generator
+ * pads the stream per line with the LL symbol cycle (4 symbols) granularity,
+ * which is accounted for by the effective bpp (EFF_PIX_BPP_LL_SYM), so only the
+ * SSC and FEC margin applies on top of it.
+ *
+ * Returns -EINVAL if the stream's LL symbol timings don't fit the symbol based
+ * timing generator.
+ */
+int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
+				 int hdisplay, int htotal,
+				 int link_bpp_x16, int dsc_slice_count,
+				 enum intel_output_format output_format,
+				 bool is_uhbr, unsigned long bw_overhead_flags,
+				 int *bw_bpp_x16, int *bw_overhead)
+{
+	struct intel_dp_symbol_tg_cycles cycles;
+	int symbol_size = is_uhbr ? 32 : 8;
+
+	intel_dp_symbol_tg_calc_cycles(hdisplay, htotal, link_bpp_x16,
+				       dsc_slice_count, output_format, is_uhbr,
+				       &cycles);
+
+	if (!intel_dp_symbol_tg_cycles_in_range(&cycles))
+		return -EINVAL;
+
+	if (is_uhbr)
+		bw_overhead_flags |= DRM_DP_BW_OVERHEAD_UHBR;
+
+	/*
+	 * The Data M/N must fit with the SSC spread as well, see
+	 * intel_dp_compute_symbol_tg(), so reserve the SSC margin also for SST.
+	 */
+	if (intel_dp_symbol_tg_ssc_allowed(intel_dp))
+		bw_overhead_flags |= DRM_DP_BW_OVERHEAD_SSC_REF_CLK;
+
+	/* EFF_PIX_BPP_LL_SYM = EFF_HTOTAL_LL_SYM_CYC_CNT * SYMBOL_SIZE * 4 / Htotal */
+	*bw_bpp_x16 = DIV_ROUND_UP((cycles.hactive + cycles.hblank) *
+				   LL_SYMBOLS_PER_CYCLE * symbol_size * 16, htotal);
+
+	/* The effective bpp is passed on to the Link M/N computation as a u16 */
+	if (*bw_bpp_x16 > U16_MAX)
+		return -EINVAL;
+
+	*bw_overhead = max(drm_dp_bw_margin_overhead(bw_overhead_flags),
+			   intel_dp_bw_fec_overhead(bw_overhead_flags & DRM_DP_BW_OVERHEAD_FEC));
+
+	return 0;
+}
+
 /*
- * The required data bandwidth of a stream. The timings, the output format and
- * the DSC slice count are needed for taking the symbol based timing generator
- * into account.
+ * The required data bandwidth of a stream, taking into account the symbol
+ * based timing generator, if that is used. Returns -EINVAL if the stream
+ * doesn't fit the symbol based timing generator.
  */
 int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
 				  int link_clock, int lane_count,
@@ -3798,9 +3925,24 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
 				  enum intel_output_format output_format,
 				  int link_bpp_x16, unsigned long bw_overhead_flags)
 {
-	return intel_dp_link_required(link_clock, lane_count,
-				      mode_clock, mode_hdisplay,
-				      link_bpp_x16, bw_overhead_flags);
+	struct intel_dp *intel_dp = is_mst ? connector->mst.dp :
+					     intel_attached_dp(connector);
+	bool is_uhbr = drm_dp_is_uhbr_rate(link_clock);
+	int bw_bpp_x16, bw_overhead, ret;
+
+	if (!intel_dp_use_symbol_tg(connector, is_mst, is_uhbr))
+		return intel_dp_link_required(link_clock, lane_count,
+					      mode_clock, mode_hdisplay,
+					      link_bpp_x16, bw_overhead_flags);
+
+	ret = intel_dp_symbol_tg_bw_params(intel_dp, mode_hdisplay, mode_htotal,
+					   link_bpp_x16, dsc_slice_count,
+					   output_format, is_uhbr, bw_overhead_flags,
+					   &bw_bpp_x16, &bw_overhead);
+	if (ret)
+		return ret;
+
+	return intel_dp_effective_data_rate(mode_clock, bw_bpp_x16, bw_overhead);
 }
 
 int
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index c0e5310a991606dcbee57df71295002bfc40aae0..d3b3689b56147869d5c999053aa9a399851aebd8 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -16,6 +16,7 @@ enum port;
 struct drm_connector_state;
 struct drm_dp_desc;
 struct drm_dp_vsc_sdp;
+struct drm_display_mode;
 struct drm_encoder;
 struct drm_modeset_acquire_ctx;
 struct intel_atomic_state;
@@ -218,6 +219,14 @@ int intel_dp_dsc_min_src_input_bpc(void);
 int intel_dp_dsc_min_src_compressed_bpp(void);
 int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 				const struct drm_connector_state *conn_state);
+bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
+			    bool is_mst, bool is_uhbr);
+int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
+				 int hdisplay, int htotal,
+				 int link_bpp_x16, int dsc_slice_count,
+				 enum intel_output_format output_format,
+				 bool is_uhbr, unsigned long bw_overhead_flags,
+				 int *bw_bpp_x16, int *bw_overhead);
 int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
 				  int link_clock, int lane_count,
 				  int mode_clock, int mode_hdisplay, int mode_htotal,

-- 
2.25.1

