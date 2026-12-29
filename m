Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD142606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=enF24xSE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E5110F508;
	Tue, 29 Dec 2026 10:25:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7996310F4CD;
 Tue, 29 Dec 2026 10:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539909; x=1830075909;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=VH5uinh40XqlxcIOVPdjUa82SHcDcVyltOpS1Gn3R24=;
 b=enF24xSEss9UI+Ib1drP50N/VmcUfy6eHn7cpjSiQYKZpdd+KRmoCAat
 bWGVxC5ydtSHIAnRGFrySY/3YMHYTNSAAT4cagVtpcReG5S1ftubuqAcz
 IsFbAw3HJnjwaUVURtqEVhJ5UrDy8xU+KcNNGrNai1Kd5w6WSzfMJc9NG
 BXTsnQrrQJ6I69SwnuExCBm9SoeKNn4/8VA5CIOd8fSLnJQS9BB9M0gsa
 FfU/jj9cRBuQvSB8pqsfGcUwKRBaI9xbXvAjk27CZt0Bn+u/AsRUgn7K1
 I3rbG4tRl6PwPQvpts5FbFvujc8Btb00hEAxNirmVnSrn7brvlT7Eo0Dd w==;
X-CSE-ConnectionGUID: 5XmcXr3gQaKDuqiKFYShIw==
X-CSE-MsgGUID: FAvWL0K8RvCvxcW9lLfSHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7367007"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7367007"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:25:09 -0800
X-CSE-ConnectionGUID: kZinPhthQyW9aMZPOSyP2g==
X-CSE-MsgGUID: EfHOmHihSQqtrlmGn6hRyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20488588"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 02:25:06 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 15:48:42 +0530
Subject: [PATCH v9 17/19] drm/i915/dp: Don't limit the Link M/N ratio with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v9-17-b7226080d648@intel.com>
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

The limit on the Link M/N ratio only applies to the pixel based timing
generator, there is no such restriction when the symbol based timing
generator is used. Pass the connector and the link rate to the Link M/N
ratio limit helpers, to be able to tell if the symbol timing generator
is used.

v8: Pass the connector to the helpers instead of the display
v9: Derive is_mst from the MST connector if there is no crtc state, and
    drop the duplicate symbol TG check from the MST mode validation
    Log the pixel TG max Link M/N ratio when no link config fits, instead
    of depending on the not yet computed port clock (Sashiko)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c     | 45 ++++++++++++++++++++---------
 drivers/gpu/drm/i915/display/intel_dp.h     |  5 ++--
 drivers/gpu/drm/i915/display/intel_dp_mst.c |  4 +--
 3 files changed, 37 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index ca411a337672a0d54dd10eafe5f006f30778df33..92d0c84c06387d782c34ebf9843bebf10b79ad02 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1314,8 +1314,8 @@ bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 	return false;
 }
 
-static int
-intel_dp_get_max_m_n_ratio(struct intel_display *display)
+/* The max Link M/N ratio with the pixel based timing generator */
+static int intel_dp_pixel_tg_max_m_n_ratio(struct intel_display *display)
 {
 	if (DISPLAY_VER(display) >= 35)
 		return 22;
@@ -1326,6 +1326,18 @@ intel_dp_get_max_m_n_ratio(struct intel_display *display)
 	return 10;
 }
 
+static int
+intel_dp_get_max_m_n_ratio(const struct intel_connector *connector, bool is_mst, int link_rate)
+{
+	struct intel_display *display = to_intel_display(connector);
+
+	/* No Link M/N ratio limit with the symbol based timing generator */
+	if (intel_dp_use_symbol_tg(connector, is_mst, drm_dp_is_uhbr_rate(link_rate)))
+		return INT_MAX;
+
+	return intel_dp_pixel_tg_max_m_n_ratio(display);
+}
+
 static int intel_dp_link_m_n_ratio(u32 link_m, u32 link_n)
 {
 	if (!link_n)
@@ -1342,11 +1354,14 @@ intel_dp_can_bypass_m_n_limit(struct intel_display *display, int link_rate,
 		intel_display_can_bypass_m_n_limit(display, m_n_ratio, cpu_transcoder);
 }
 
-bool intel_dp_can_support_m_n(struct intel_display *display,
+bool intel_dp_can_support_m_n(const struct intel_connector *connector,
 			      const struct intel_crtc_state *crtc_state,
 			      int pixel_clock, int link_rate)
 {
-	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(display);
+	struct intel_display *display = to_intel_display(connector);
+	bool is_mst = crtc_state ? intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST) :
+				   !!connector->mst.dp;
+	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(connector, is_mst, link_rate);
 	enum transcoder cpu_transcoder = TRANSCODER_A;
 	u32 link_m, link_n;
 	int m_n_ratio;
@@ -1365,11 +1380,15 @@ bool intel_dp_can_support_m_n(struct intel_display *display,
 	return intel_dp_can_bypass_m_n_limit(display, link_rate, m_n_ratio, cpu_transcoder);
 }
 
-void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
+void intel_dp_check_m_n_ratio(const struct intel_connector *connector,
+			      const struct intel_crtc_state *crtc_state,
 			      struct intel_link_m_n *m_n)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
-	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(display);
+	int max_m_n_ratio =
+		intel_dp_get_max_m_n_ratio(connector,
+					   intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
+					   crtc_state->port_clock);
 	int m_n_ratio;
 
 	m_n->bypass_m_n_ratio_limit = false;
@@ -1436,9 +1455,9 @@ bool intel_dp_dotclk_valid(struct intel_display *display,
 	return target_clock <= effective_dotclk_limit;
 }
 
-static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
+static bool intel_dp_mode_valid_m_n(struct intel_connector *connector, int pixel_clock)
 {
-	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
 	int m_n_pixel_clock = intel_dp_mso_pixel_clock(intel_dp, pixel_clock);
 	struct intel_dp_link_caps_order order = {
 		.key = INTEL_DP_LINK_CAPS_ORDER_KEY_RATE_LANE,
@@ -1451,7 +1470,7 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
 	intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
 				      INTEL_DP_LINK_CAPS_FILTER_ALL);
 	for_each_dp_link_config(&iter, &link_config) {
-		if (intel_dp_can_support_m_n(display, NULL, m_n_pixel_clock,
+		if (intel_dp_can_support_m_n(connector, NULL, m_n_pixel_clock,
 					     link_config.rate)) {
 			found = true;
 
@@ -1658,7 +1677,7 @@ intel_dp_mode_valid(struct drm_connector *_connector,
 			return status;
 	}
 
-	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
+	if (!intel_dp_mode_valid_m_n(connector, target_clock))
 		return MODE_CLOCK_HIGH;
 
 	/*
@@ -2936,7 +2955,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
 
 	intel_dp_link_caps_iter_start(&iter, link_caps, order, limits->link_config_filter);
 	for_each_dp_link_config(&iter, &link_config) {
-		if (!intel_dp_can_support_m_n(display, crtc_state, pixel_clock,
+		if (!intel_dp_can_support_m_n(connector, crtc_state, pixel_clock,
 					      link_config.rate))
 			continue;
 
@@ -2949,7 +2968,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
 		drm_dbg_kms(display->drm,
 			    "[CONNECTOR:%d:%s] No link config with a Link M/N ratio <= %d\n",
 			    connector->base.base.id, connector->base.name,
-			    intel_dp_get_max_m_n_ratio(display));
+			    intel_dp_pixel_tg_max_m_n_ratio(display));
 
 		return false;
 	}
@@ -4313,7 +4332,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
 				       &pipe_config->dp_m_n);
 
-		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
+		intel_dp_check_m_n_ratio(connector, pipe_config, &pipe_config->dp_m_n);
 	}
 
 	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 0f92cf6ad0acd3307b9af662ac43043c63ec6fee..26986e3fd52ac21b1bc2ecc6968c6bcc0ceccc1a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -261,14 +261,15 @@ bool intel_dp_joiner_candidate_valid(struct intel_connector *connector,
 
 u8 intel_dp_as_sdp_transmission_time(void);
 
-bool intel_dp_can_support_m_n(struct intel_display *display,
+bool intel_dp_can_support_m_n(const struct intel_connector *connector,
 			      const struct intel_crtc_state *crtc_state,
 			      int pixel_clock, int link_rate);
 
 int intel_dp_link_init(struct intel_dp *intel_dp);
 void intel_dp_link_cleanup(struct intel_dp *intel_dp);
 
-void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
+void intel_dp_check_m_n_ratio(const struct intel_connector *connector,
+			      const struct intel_crtc_state *crtc_state,
 			      struct intel_link_m_n *m_n);
 
 #endif /* __INTEL_DP_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index be40579657de2a5a97b330d45c297808f4b67993..49d52b8bd11a6eef98ed8c1b147014171ffac9b7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -503,7 +503,7 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 		return slots;
 	}
 
-	intel_dp_check_m_n_ratio(crtc_state, &crtc_state->dp_m_n);
+	intel_dp_check_m_n_ratio(connector, crtc_state, &crtc_state->dp_m_n);
 
 	if (!dsc)
 		crtc_state->pipe_bpp = fxp_q4_to_int(bpp_x16);
@@ -1648,7 +1648,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	max_rate = intel_dp_max_link_data_rate(intel_dp,
 					       max_link_clock, max_lanes);
 
-	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
+	if (!intel_dp_can_support_m_n(connector, NULL, mode->clock, max_link_clock)) {
 		*status = MODE_CLOCK_HIGH;
 		return 0;
 	}

-- 
2.25.1

