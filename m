Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+wk9BnN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6172210F519;
	Tue, 29 Dec 2026 10:25:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1929610F4DB;
 Tue, 29 Dec 2026 10:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539907; x=1830075907;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=9CWiYhOveIvo2O9a5Ltc8DeqSKf5p94vRrP21v4suJk=;
 b=R+wk9BnNwd1H+HyDn7p7rVwmjA+NimltBk59cbGZVsQiVE4NTHUX6Jv3
 XGlvrfYEtkFwpP+bkaadPrO18vSyDRT+zVxpWmDPmE+BBiFZ8AFlL/v0v
 lJcNNV14FfVDeo0N01zpd6UZrd+O0DUxjMJHt9L+oNL6pKpF+oQGsv37H
 cDCseJJvXBWgOXBX6pIKFX7ddDKwZyOyHY1GDEMe78ntyEXHoFQpU3dVy
 AqrjfkvG8/9GiUNq2kHRb84nINXLpmxjTQ/S8u21aPzNbThQ3ltZ5d4fx
 gfE/eEKacRAEjUauLhoBIwnS5bhGXd1LdD+Niy+wGKBGTmf/wjSUFaEF4 Q==;
X-CSE-ConnectionGUID: EKEI3Lp/RCmzs8inkWq3jw==
X-CSE-MsgGUID: D6rotaygSgCe/aGl5EtArA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7367002"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7367002"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:25:06 -0800
X-CSE-ConnectionGUID: bj/BfpKjQcadhT2stDHzxQ==
X-CSE-MsgGUID: MEElfHuxTPClWDwyaFRiMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20488577"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 02:25:03 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 15:48:41 +0530
Subject: [PATCH v9 16/19] drm/i915/audio: Program the Hblank Early count
 for the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v9-16-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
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

Bspec: 68849, 68922, 68943, 69961
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c   | 67 +++++++++++++++++++++++++---
 drivers/gpu/drm/i915/display/intel_display.c | 22 ++++++---
 2 files changed, 77 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index 32f8c5e55319fbbf5a10558d067cc5e05f242b01..26c4e042d86550a25735447ee5ac79e3b4c6282b 100644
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
@@ -495,6 +515,7 @@ static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
 {
 	unsigned int h_active, h_total, pixel_clk;
 	unsigned int link_clk, lanes;
+	u64 hblank_room;
 
 	h_active = crtc_state->hw.adjusted_mode.hdisplay;
 	h_total = crtc_state->hw.adjusted_mode.htotal;
@@ -502,8 +523,27 @@ static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
 	link_clk = crtc_state->port_clock;
 	lanes = crtc_state->lane_count;
 
-	return ((h_total - h_active) * link_clk - 12 * pixel_clk) /
-		(pixel_clk * (48 / lanes + 2));
+	/* Do the math in 64 bit, the hblank * link_clk product can overflow 32 bit */
+	hblank_room = (u64)(h_total - h_active) * link_clk;
+	if (hblank_room <= 12ULL * pixel_clk)
+		return 0;
+
+	return div64_u64(hblank_room - 12ULL * pixel_clk,
+			 (u64)pixel_clk * (48 / lanes + 2));
+}
+
+static int symbol_tg_hblank_start_count(const struct intel_dp_symbol_tg *tg)
+{
+	if (tg->hactive >= 96)
+		return HBLANK_START_COUNT_96;
+	else if (tg->hactive >= 64)
+		return HBLANK_START_COUNT_64;
+	else if (tg->hactive >= 32)
+		return HBLANK_START_COUNT_32;
+	else if (tg->hactive >= 16)
+		return HBLANK_START_COUNT_16;
+	else
+		return HBLANK_START_COUNT_8;
 }
 
 static void enable_audio_dsc_wa(struct intel_encoder *encoder,
@@ -513,6 +553,7 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
 	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
 	unsigned int hblank_early_prog, samples_room;
 	unsigned int val;
+	bool set_samples_per_line = false;
 
 	if (DISPLAY_VER(display) < 11)
 		return;
@@ -524,9 +565,18 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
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
@@ -539,6 +589,10 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
 		else
 			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
 
+		set_samples_per_line = true;
+	}
+
+	if (set_samples_per_line) {
 		/* Get samples room value required */
 		val &= ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
 		samples_room = calc_samples_room(crtc_state);
@@ -562,7 +616,8 @@ static void hsw_audio_codec_enable(struct intel_encoder *encoder,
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

-- 
2.25.1

