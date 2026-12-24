Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE61606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYixqjPn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 654B910FDE4;
	Thu, 24 Dec 2026 09:02:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2689210FDD9;
 Thu, 24 Dec 2026 09:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102957; x=1829638957;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=e7meDTuVRKYMR9XglOoj7a5cMyqQTWO71b3d+CFmz/o=;
 b=KYixqjPnQusFpkWpFyxvFZA0gG9JhACoBc62/yEiaaFg28EGSl2hLkG6
 2DzdUdiQA5rvOK8jCrMe6isDPvfM1sB2BeSHpZnzOU9zLhgA3A7YtuJYd
 3tn1lp2biafQe+og2F3PHf5BWdvmxC0AexEhlU/5iFECNi29GDvmvTYnQ
 sGpfs0LxeGAqHhJz/XgeOlkC4enTN3SsMIKSX9kjv6aLY4xWnFxFdLuje
 oGICZO3/M8iQQY9XGromzifLQ7Uv4TKcFymrzvf0jfYyK+jWHEJivQ2Qr
 3YeqMxUCXPA+BhvUX/SrAoobwVEX2dDOLj3Lp/1pwV4fqjGPSdUaeIimg g==;
X-CSE-ConnectionGUID: P+cLWhbrTJCGc/y+XQUzmg==
X-CSE-MsgGUID: ZFZBf/+oSBiFshT81SSwKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354349"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354349"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:37 -0800
X-CSE-ConnectionGUID: chLaxlp9TPaJ8LDf+vMWzg==
X-CSE-MsgGUID: q/7TaibgQX2B54zbR/0Eeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274861"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:35 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:27:02 +0530
Subject: [PATCH v8 17/19] drm/i915/dp: Don't limit the Link M/N ratio with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-17-c193173c6215@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The limit on the Link M/N ratio only applies to the pixel based timing
generator, there is no such restriction when the symbol based timing
generator is used. Pass the connector and the link rate to the Link M/N
ratio limit helpers, to be able to tell if the symbol timing generator
is used.

v8: Pass the connector to the helpers instead of the display

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c     | 38 ++++++++++++++++++++---------
 drivers/gpu/drm/i915/display/intel_dp.h     |  5 ++--
 drivers/gpu/drm/i915/display/intel_dp_mst.c |  6 +++--
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 10e145d89cc138cc57f0fcd642f8a3bf41d967af..7afd3303b9922ae513a0cb87e6a40f3d930a8ea4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1319,8 +1319,14 @@ bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 }
 
 static int
-intel_dp_get_max_m_n_ratio(struct intel_display *display)
+intel_dp_get_max_m_n_ratio(const struct intel_connector *connector, bool is_mst, int link_rate)
 {
+	struct intel_display *display = to_intel_display(connector);
+
+	/* No Link M/N ratio limit with the symbol based timing generator */
+	if (intel_dp_use_symbol_tg(connector, is_mst, drm_dp_is_uhbr_rate(link_rate)))
+		return INT_MAX;
+
 	if (DISPLAY_VER(display) >= 35)
 		return 22;
 
@@ -1346,11 +1352,14 @@ intel_dp_can_bypass_m_n_limit(struct intel_display *display, int link_rate,
 		intel_display_can_bypass_m_n_limit(display, m_n_ratio, cpu_transcoder);
 }
 
-bool intel_dp_can_support_m_n(struct intel_display *display,
+bool intel_dp_can_support_m_n(const struct intel_connector *connector,
 			      const struct intel_crtc_state *crtc_state,
 			      int pixel_clock, int link_rate)
 {
-	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(display);
+	struct intel_display *display = to_intel_display(connector);
+	bool is_mst = crtc_state &&
+		      intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
+	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(connector, is_mst, link_rate);
 	enum transcoder cpu_transcoder = TRANSCODER_A;
 	u32 link_m, link_n;
 	int m_n_ratio;
@@ -1369,11 +1378,15 @@ bool intel_dp_can_support_m_n(struct intel_display *display,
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
@@ -1440,9 +1453,9 @@ bool intel_dp_dotclk_valid(struct intel_display *display,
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
@@ -1455,7 +1468,7 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
 	intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
 				      INTEL_DP_LINK_CAPS_FILTER_ALL);
 	for_each_dp_link_config(&iter, &link_config) {
-		if (intel_dp_can_support_m_n(display, NULL, m_n_pixel_clock,
+		if (intel_dp_can_support_m_n(connector, NULL, m_n_pixel_clock,
 					     link_config.rate)) {
 			found = true;
 
@@ -1624,7 +1637,7 @@ intel_dp_mode_valid(struct drm_connector *_connector,
 			return status;
 	}
 
-	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
+	if (!intel_dp_mode_valid_m_n(connector, target_clock))
 		return MODE_CLOCK_HIGH;
 
 	/*
@@ -2896,7 +2909,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
 
 	intel_dp_link_caps_iter_start(&iter, link_caps, order, limits->link_config_filter);
 	for_each_dp_link_config(&iter, &link_config) {
-		if (!intel_dp_can_support_m_n(display, crtc_state, pixel_clock,
+		if (!intel_dp_can_support_m_n(connector, crtc_state, pixel_clock,
 					      link_config.rate))
 			continue;
 
@@ -2909,7 +2922,8 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
 		drm_dbg_kms(display->drm,
 			    "[CONNECTOR:%d:%s] No link config with a Link M/N ratio <= %d\n",
 			    connector->base.base.id, connector->base.name,
-			    intel_dp_get_max_m_n_ratio(display));
+			    intel_dp_get_max_m_n_ratio(connector, false,
+						       crtc_state->port_clock));
 
 		return false;
 	}
@@ -4268,7 +4282,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
 				       &pipe_config->dp_m_n);
 
-		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
+		intel_dp_check_m_n_ratio(connector, pipe_config, &pipe_config->dp_m_n);
 	}
 
 	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index ad8ccdecc49a057a8009acdfa638ed3b1b5c9bf2..dcd79e6b714f556da333e7e6db230028a51ae28a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -262,14 +262,15 @@ bool intel_dp_joiner_candidate_valid(struct intel_connector *connector,
 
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
index c8d06ec94a474172ef3c91f7a749c8ff23c57764..2f72a4d4e1b0377c752c7a5de3d9f2b6b27a1c84 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -486,7 +486,7 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 		return slots;
 	}
 
-	intel_dp_check_m_n_ratio(crtc_state, &crtc_state->dp_m_n);
+	intel_dp_check_m_n_ratio(connector, crtc_state, &crtc_state->dp_m_n);
 
 	if (!dsc)
 		crtc_state->pipe_bpp = fxp_q4_to_int(bpp_x16);
@@ -1649,7 +1649,9 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 						  min_link_bpp_x16,
 						  bw_overhead_flags);
 
-	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
+	/* The symbol based timing generator has no Link M/N ratio limit */
+	if (!intel_dp_use_symbol_tg(connector, true, drm_dp_is_uhbr_rate(max_link_clock)) &&
+	    !intel_dp_can_support_m_n(connector, NULL, mode->clock, max_link_clock)) {
 		*status = MODE_CLOCK_HIGH;
 		return 0;
 	}

-- 
2.25.1

