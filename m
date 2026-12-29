Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55929606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqauHTJL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C1FB10F68F;
	Tue, 29 Dec 2026 14:54:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E04C10F688;
 Tue, 29 Dec 2026 14:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556078; x=1830092078;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=WjfLfTQMjzv9fN1owaMDPKw84Qhg0rw8UbjBa0bhyj0=;
 b=SqauHTJLS+etg5sz5GFUIqPeDaggPq+UzN7lKIAtNo5g6SUD3NGagCzX
 7ivov2Tvyqm0G6xWHj0PqIRAgDjDwNi/q0rjKCCWBxOIvc+u91FiO7pSQ
 b+ACZknLru13cXg9Vx5EH/PUrU01+YIXjxiDOmYjJclaRdeESh1Ai9Ea6
 t5XW8cNifMcjZNSxI1zdPGjBpk1Yso2iuk8T3QmtwbNqVvEc91zcXi34W
 ppTySQYKUo2AdRlI7ua1I04CSpwoFnBO7qbggcYvuRoNfyRBFjx8ojOH2
 y6Mwp7KeHInDFqHAdo7TEwu1y0bm6xRhviz6WeWw271UBO4ONFV4/ZCID Q==;
X-CSE-ConnectionGUID: /GEGkYKsTSixg63/vTMKOw==
X-CSE-MsgGUID: PN4MnnlAQUu3/cgKytD4eA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359339"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359339"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:38 -0800
X-CSE-ConnectionGUID: vl8CAfaLQFGPHqK4p5xsYQ==
X-CSE-MsgGUID: awvu/nk+QK2Nu7rfPYRObw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528501"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:54:36 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:18:15 +0530
Subject: [PATCH v10 17/19] drm/i915/dp: Don't limit the Link M/N ratio with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-17-cdaa1f51f953@intel.com>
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
index 0222062519592aabadf5faefd2c827740299e960..868631bccaf8e1a8c3972592104475af324c4071 100644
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
@@ -2939,7 +2958,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
 
 	intel_dp_link_caps_iter_start(&iter, link_caps, order, limits->link_config_filter);
 	for_each_dp_link_config(&iter, &link_config) {
-		if (!intel_dp_can_support_m_n(display, crtc_state, pixel_clock,
+		if (!intel_dp_can_support_m_n(connector, crtc_state, pixel_clock,
 					      link_config.rate))
 			continue;
 
@@ -2952,7 +2971,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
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
index e80d0a2713e7ab63af663ce95acac261cd8c9390..8975d2379ad2acc72bf3822731c6c06bf00485c7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -265,14 +265,15 @@ bool intel_dp_joiner_candidate_valid(struct intel_connector *connector,
 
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
index ff1fa3e7b8f49ffa3be3d0e57986c98dfbef9cb9..02132f0b3d2d37b636c51aa5faf93be5c91f2a0f 100644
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

