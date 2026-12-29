Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B353606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFcLtLnE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA5C910F756;
	Tue, 29 Dec 2026 15:44:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5075F10F73D;
 Tue, 29 Dec 2026 15:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559057; x=1830095057;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=e8zSRQwLg4KrDpl8MecCW7iSusX90ZBw1wOLkDSAa8g=;
 b=RFcLtLnEbREL78AnCMABTeMzuCHU07k+PHnNrrPpLTDWp51ldVb6UUX8
 iHlGe3Fph67E19+aaVspCicq1T9tA3ohX6JmMCmEhBrKzNYITe6GCcZxP
 41dtN3KCFFJolIe9rbyuoG3B3h3EHZuTBTV1LwI7rJ6BS5u7jBoLPE9ri
 eYx5LQxnaRKV1cXGeHWyi8xv1+S7kCNPiwL2hw1EZcCsXtFJN6UhtpCnv
 Suaqpdgy7Xh8DvleVzWS2sLT7QyV2dnqmLXrScwZtGTu1TNZ2G6/6Y0ok
 IZlc6rMrxgoUO656YzIjZ2Sek+W3kZ+WbK2VCLBnVEIYlk4P+CB/4wp8I Q==;
X-CSE-ConnectionGUID: e63Iwc3dRNSgq/d0T+pr7w==
X-CSE-MsgGUID: ybWmf9TER/OVxNKMvXfWog==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429212"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429212"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:44:17 -0800
X-CSE-ConnectionGUID: 55NEA19TRKq9CWvzPxB+Bg==
X-CSE-MsgGUID: 2IiynwzYQCiH1DZottgrmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249540"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:44:15 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:51 +0530
Subject: [PATCH v11 17/19] drm/i915/dp: Don't limit the Link M/N ratio with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-17-e306d093b529@intel.com>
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
index c14ad04f07bd94cc866fc667a198181eb1cbf8f9..cb91337d0bcecb7ebaf9f1af8b81fdbaa9e5e847 100644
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
@@ -4316,7 +4335,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
 				       &pipe_config->dp_m_n);
 
-		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
+		intel_dp_check_m_n_ratio(connector, pipe_config, &pipe_config->dp_m_n);
 	}
 
 	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 396a498e76f2efa3e930b13a3c9454fa43e77372..f62068823accfb942c344d5de9532bcc3b9eab41 100644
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
index 6ee1e37e4529a9883b9915dbf1317427d9a950d1..8dd60ff36869a1beb235df6d99f384514404295c 100644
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

