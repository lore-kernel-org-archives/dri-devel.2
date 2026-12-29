Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDB6606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a66MYQtq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 203EF10F697;
	Tue, 29 Dec 2026 14:54:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98C6110F669;
 Tue, 29 Dec 2026 14:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556076; x=1830092076;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=vKTS+FLm7DZw/ciTYbrL536zi+CojEm/fBKZwqUbk7A=;
 b=a66MYQtqrMMMQqAxbMh/WDcTCH9JM/2QNT9h59L0z6yrBel4ZLjf327d
 auuCtTeOWPmVo1Ddj9uyX4pqJglA04JQbaKOkdD3NeALwk6SwnWde1xLB
 L7pp5sT9zYTxHrktUec/behRkWiiuV18bCaHgU1bydX+gXcOm3af/6VC1
 aLLc992zhWKjrWGAj/ARs4jUSnuk3FgSn1v34aJjQWRZQ/Om7k62x5LPw
 Hw9vwtGLGKx5v2i0NX8vTbrPSMuPo6MZWstZa1O5YT1cs442v6SrHrKNy
 Isxh5MtPXgrwv1+St/uKvVUOzQU+rkkO/j45/8A9x0GX3WwF+p35vW7IO Q==;
X-CSE-ConnectionGUID: h+USwb+jTDC+GJ/ed2Aa1A==
X-CSE-MsgGUID: 4u3R03B6SJmaPuBR8Zfa9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359334"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359334"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:36 -0800
X-CSE-ConnectionGUID: tr9uU4x8T2WkP4scJq9AWw==
X-CSE-MsgGUID: 3QVWAvpaQLGtzkhw2z301Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528498"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:54:34 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:18:14 +0530
Subject: [PATCH v10 16/19] drm/i915/audio: Program the Hblank Early count
 for the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-16-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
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

The Hblank Early count of the audio and the Early Count Scaling of the
transcoder are a pair: with the symbol based timing generator the count
is in symbols, 96 of them (rolled down to fit the Hactive symbol count)
with x1 scaling. Program the count along with the scaling, and clear the
scaling again when disabling the transcoder.

Run the audio programming also for MST streams using the symbol timing
generator, and program the samples per line limit for it as for the 4k
DSC case. Clear the per-transcoder audio state when disabling the audio,
so that it doesn't leak to the next mode.

v4: Program the Hblank Early count paired with the x1 scaling
v5: Audio: pick the Hblank Early count in symbols, rolled down to fit the
    Hactive symbol count of the symbol TG, in enable_audio_dsc_wa()
v8: Run the audio WA also for the symbol TG on MST (Suraj, Sashiko)
    Clear the per-transcoder AUD_CONFIG_BE fields on audio disable
    (Sashiko)
    Program the samples per line limit for the symbol TG as for 4k DSC
    (Sashiko)
    Split from the timing generator programming patch (Chaitanya)
v9: Calculate the samples room in 64 bit, to avoid the overflow with the
    high UHBR link clocks and the underflow with a narrow Hblank (Sashiko)
v10: Calculate the samples room with the link symbol clock, the MST time
     slots and the crtc timings, and keep the limit at 1 for a narrow Hblank
     Convert the Hactive LL symbol cycles to symbols for the Hblank Early
     count
     Force a full modeset for the symbol TG read out from the BIOS, the Early
     Count Scaling is not read out (Sashiko)

Bspec: 68849, 68922, 68943, 69961
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c   | 91 ++++++++++++++++++++++++----
 drivers/gpu/drm/i915/display/intel_display.c | 22 +++++--
 drivers/gpu/drm/i915/display/intel_dp.c      | 15 ++++-
 drivers/gpu/drm/i915/display/intel_dp.h      |  4 ++
 4 files changed, 112 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index 32f8c5e55319fbbf5a10558d067cc5e05f242b01..d78be6b67143b970a3c09cd0a7532a05599b6a76 100644
--- a/drivers/gpu/drm/i915/display/intel_audio.c
+++ b/drivers/gpu/drm/i915/display/intel_audio.c
@@ -401,6 +401,24 @@ static void intel_audio_sdp_split_update(const struct intel_crtc_state *crtc_sta
 		     enable && crtc_state->sdp_split_enable ? AUD_ENABLE_SDP_SPLIT : 0);
 }
 
+static void disable_audio_dsc_wa(struct intel_display *display,
+				 enum transcoder cpu_transcoder)
+{
+	u32 clear = HBLANK_START_COUNT_MASK(cpu_transcoder) |
+		NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
+
+	if (DISPLAY_VER(display) < 11)
+		return;
+
+	if (DISPLAY_VER(display) == 11)
+		clear |= HBLANK_EARLY_ENABLE_ICL(cpu_transcoder);
+	else
+		clear |= HBLANK_EARLY_ENABLE_TGL(cpu_transcoder);
+
+	/* Don't leave the per-transcoder state behind for the next mode */
+	intel_de_rmw(display, AUD_CONFIG_BE, clear, 0);
+}
+
 static void hsw_audio_codec_disable(struct intel_encoder *encoder,
 				    const struct intel_crtc_state *old_crtc_state,
 				    const struct drm_connector_state *old_conn_state)
@@ -438,6 +456,8 @@ static void hsw_audio_codec_disable(struct intel_encoder *encoder,
 	if (intel_display_wa(display, INTEL_DISPLAY_WA_14020863754))
 		intel_de_rmw(display, AUD_CHICKENBIT_REG3, DACBE_DISABLE_MIN_HBLANK_FIX, 0);
 
+	disable_audio_dsc_wa(display, cpu_transcoder);
+
 	intel_audio_sdp_split_update(old_crtc_state, false);
 
 	mutex_unlock(&display->audio.mutex);
@@ -493,17 +513,51 @@ static unsigned int calc_hblank_early_prog(struct intel_encoder *encoder,
 
 static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
 {
+	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
 	unsigned int h_active, h_total, pixel_clk;
-	unsigned int link_clk, lanes;
+	u64 link_clk, hblank_room;
+	unsigned int lanes;
 
-	h_active = crtc_state->hw.adjusted_mode.hdisplay;
-	h_total = crtc_state->hw.adjusted_mode.htotal;
-	pixel_clk = crtc_state->hw.adjusted_mode.clock;
-	link_clk = crtc_state->port_clock;
+	h_active = adjusted_mode->crtc_hdisplay;
+	h_total = adjusted_mode->crtc_htotal;
+	pixel_clk = adjusted_mode->crtc_clock;
 	lanes = crtc_state->lane_count;
 
-	return ((h_total - h_active) * link_clk - 12 * pixel_clk) /
-		(pixel_clk * (48 / lanes + 2));
+	/* The 128b/132b symbol clock is lower than the 8b/10b one for the same rate */
+	link_clk = intel_dp_link_symbol_clock(crtc_state->port_clock);
+
+	/* An MST stream gets only its allocated share (time slots) of the link */
+	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST))
+		link_clk = div_u64(link_clk * min(crtc_state->dp_m_n.tu, 64u), 64);
+
+	/* Do the math in 64 bit, the hblank * link_clk product can overflow 32 bit */
+	hblank_room = (u64)(h_total - h_active) * link_clk;
+	if (hblank_room <= 12ULL * pixel_clk)
+		return 1;
+
+	/*
+	 * 0 would mean "All Samples available in buffer", i.e. no throttling,
+	 * so keep the limit at 1 sample for a narrow Hblank.
+	 */
+	return max_t(u64, 1, div64_u64(hblank_room - 12ULL * pixel_clk,
+				       (u64)pixel_clk * (48 / lanes + 2)));
+}
+
+static int symbol_tg_hblank_start_count(const struct intel_dp_symbol_tg *tg)
+{
+	/* The Hblank Early count is in symbols, tg->hactive in LL symbol cycles */
+	int hactive_symbols = tg->hactive * LL_SYMBOLS_PER_CYCLE;
+
+	if (hactive_symbols >= 96)
+		return HBLANK_START_COUNT_96;
+	else if (hactive_symbols >= 64)
+		return HBLANK_START_COUNT_64;
+	else if (hactive_symbols >= 32)
+		return HBLANK_START_COUNT_32;
+	else if (hactive_symbols >= 16)
+		return HBLANK_START_COUNT_16;
+	else
+		return HBLANK_START_COUNT_8;
 }
 
 static void enable_audio_dsc_wa(struct intel_encoder *encoder,
@@ -513,6 +567,7 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
 	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
 	unsigned int hblank_early_prog, samples_room;
 	unsigned int val;
+	bool set_samples_per_line = false;
 
 	if (DISPLAY_VER(display) < 11)
 		return;
@@ -524,9 +579,18 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
 	else if (DISPLAY_VER(display) >= 12)
 		val |= HBLANK_EARLY_ENABLE_TGL(cpu_transcoder);
 
-	if (crtc_state->dsc.compression_enable &&
-	    crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
-	    crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
+	if (crtc_state->dp_symbol_tg.enable) {
+		/*
+		 * The Hblank Early count and the Early Count Scaling (x1,
+		 * programmed in intel_enable_transcoder()) are a pair.
+		 */
+		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
+		val |= HBLANK_START_COUNT(cpu_transcoder,
+					  symbol_tg_hblank_start_count(&crtc_state->dp_symbol_tg));
+		set_samples_per_line = true;
+	} else if (crtc_state->dsc.compression_enable &&
+		   crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
+		   crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
 		/* Get hblank early enable value required */
 		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
 		hblank_early_prog = calc_hblank_early_prog(encoder, crtc_state);
@@ -539,6 +603,10 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
 		else
 			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
 
+		set_samples_per_line = true;
+	}
+
+	if (set_samples_per_line) {
 		/* Get samples room value required */
 		val &= ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
 		samples_room = calc_samples_room(crtc_state);
@@ -562,7 +630,8 @@ static void hsw_audio_codec_enable(struct intel_encoder *encoder,
 	mutex_lock(&display->audio.mutex);
 
 	/* Enable Audio WA for 4k DSC usecases */
-	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP))
+	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) ||
+	    crtc_state->dp_symbol_tg.enable)
 		enable_audio_dsc_wa(encoder, crtc_state);
 
 	intel_audio_sdp_split_update(crtc_state, true);
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index a08a448c8945e3d4aa9da690aa576de3f7c86506..ecd3b2dcb1770ad313887d257bdeb2695dda2f06 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -529,9 +529,18 @@ void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
 		return;
 	}
 
-	/* Wa_1409098942:adlp+ */
-	if (DISPLAY_VER(display) >= 13 &&
-	    new_crtc_state->dsc.compression_enable) {
+	/*
+	 * The Hblank Early count is in symbols with the DP symbol TG, no scaling.
+	 * The matching count is programmed by the audio code, see
+	 * enable_audio_dsc_wa().
+	 */
+	if (new_crtc_state->dp_symbol_tg.enable) {
+		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
+		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
+				      TRANSCONF_PIXEL_COUNT_SCALING_X1);
+	} else if (DISPLAY_VER(display) >= 13 &&
+		   new_crtc_state->dsc.compression_enable) {
+		/* Wa_1409098942:adlp+ */
 		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
 		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
 				      TRANSCONF_PIXEL_COUNT_SCALING_X4);
@@ -583,9 +592,10 @@ void intel_disable_transcoder(const struct intel_crtc_state *old_crtc_state)
 	if (!display->platform.i830)
 		val &= ~TRANSCONF_ENABLE;
 
-	/* Wa_1409098942:adlp+ */
-	if (DISPLAY_VER(display) >= 13 &&
-	    old_crtc_state->dsc.compression_enable)
+	/* Wa_1409098942:adlp+, and the Hblank Early scaling of the DP symbol TG */
+	if ((DISPLAY_VER(display) >= 13 &&
+	     old_crtc_state->dsc.compression_enable) ||
+	    old_crtc_state->dp_symbol_tg.enable)
 		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
 
 	intel_de_write(display, TRANSCONF(display, cpu_transcoder), val);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index fa80bb147e5a1457ad5b2ae80e177bab3ec76e02..0222062519592aabadf5faefd2c827740299e960 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3917,9 +3917,6 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
 	crtc_state->min_hblank = min_hblank;
 }
 
-/* Number of symbols the transcoder link layer processes in a symbol cycle */
-#define LL_SYMBOLS_PER_CYCLE	4
-
 struct intel_dp_symbol_tg_cycles {
 	int hactive;
 	int hblank;
@@ -4755,6 +4752,18 @@ bool intel_dp_initial_fastset_check(struct intel_encoder *encoder,
 		fastset = false;
 	}
 
+	/*
+	 * The Early Count Scaling paired with the audio Hblank Early count is
+	 * not read out, so the BIOS state can't be trusted for a fastset.
+	 */
+	if (crtc_state->dp_symbol_tg.enable) {
+		drm_dbg_kms(display->drm,
+			    "[ENCODER:%d:%s] Forcing full modeset due to the DP symbol TG being enabled\n",
+			    encoder->base.base.id, encoder->base.name);
+		crtc_state->uapi.mode_changed = true;
+		fastset = false;
+	}
+
 	if (CAN_PANEL_REPLAY(intel_dp)) {
 		drm_dbg_kms(display->drm,
 			    "[ENCODER:%d:%s] Forcing full modeset to compute panel replay state\n",
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 0f92cf6ad0acd3307b9af662ac43043c63ec6fee..e80d0a2713e7ab63af663ce95acac261cd8c9390 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -97,6 +97,10 @@ bool intel_dp_is_uhbr(const struct intel_crtc_state *crtc_state);
 bool intel_dp_has_dsc(const struct intel_connector *connector);
 int intel_dp_link_symbol_size(int rate);
 int intel_dp_link_symbol_clock(int rate);
+
+/* Number of symbols the transcoder link layer processes in a symbol cycle */
+#define LL_SYMBOLS_PER_CYCLE	4
+
 bool intel_dp_is_port_edp(struct intel_display *display, enum port port);
 enum irqreturn intel_dp_hpd_pulse(struct intel_digital_port *dig_port,
 				  bool long_hpd);

-- 
2.25.1

