Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFEC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UHvLUX76
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA55710F75B;
	Tue, 29 Dec 2026 15:44:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D935F10F74B;
 Tue, 29 Dec 2026 15:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559060; x=1830095060;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=PCgboxQUtGmGhtbLEPNcwlcSWioKUXA5rfobEjl+Pz4=;
 b=UHvLUX76PQhjxs1A3cDJwdo3E4AM+bGyMUvUWKVLnwnDmzXVI+WctEMi
 kZmy2DCJZXN9OfEooENCRxk5MD3ZEPd1bvzHmvYv9KZW38RVGyOP/yka3
 yKwxvxyRSKSUz4lNxZogkgSLPUTQUAK0Tc5Lz27BvRGJdu9nXzvCPJHj9
 VcLPAZMpSJcqGuY+Ls4hwXAuSTRY+YynmeHIIUrS7C15OwAQTdBOmAaOV
 5Z04xK3vPu1/ub2Ylh0EjuGGJlBSRqW2NGW90HvQEDin/t/X5swBJ4iyq
 nnL09uZARssBHSoecYwl67HDWmNN/cWF8rVLtsiQpvkr8ilyJYCO7hYna A==;
X-CSE-ConnectionGUID: k2wsuG9sS1S3VBC0mxwRRw==
X-CSE-MsgGUID: XNAWr2AQSHSbNzM4rRkeqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429214"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429214"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:44:19 -0800
X-CSE-ConnectionGUID: GRn8HkaeQJCkomMrJaji8g==
X-CSE-MsgGUID: 9vphHrcgTmuIqYKoNdh+vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249546"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:44:17 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:52 +0530
Subject: [PATCH v11 18/19] drm/i915/dp: Enable the DP symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-18-e306d093b529@intel.com>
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

Enable symbol TG for 8b/10b MST and 128b/132b SST/MST on the platforms
supporting it.

v6: dropped debugfs knob (Jani N)
v8: Split the pixel TG fallback removal to the compute patch and the
    debugfs knob to a separate patch (Chaitanya)
v9: Don't use the symbol TG with eDP MSO, which is only supported with
    8b/10b SST, instead of hitting the MSO warning in the compute
    function with a UHBR link rate (Chaitanya, Sashiko)
    Validate the modes with the max 8b/10b config, if they don't fit the
    UHBR one with the symbol TG, as the BW can be limited, e.g. by a DP
    tunnel (Sashiko)
v10: Also validate DSC modes with the max 8b/10b config when the UHBR
    symbol TG DSC stream does not fit, e.g. with a DP tunnel (Sashiko)
    Skip the 8b/10b fallback of the mode validation with use_max_params
    (Sashiko)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 83 +++++++++++++++++++++++++++++++--
 1 file changed, 79 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index cb91337d0bcecb7ebaf9f1af8b81fdbaa9e5e847..dd3a027bab32c85a01c3d883c8b4e00f34c50ccc 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1304,14 +1304,25 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 }
 
 /*
- * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
- * SST/MST, but only once all the pieces needed for that are in place, which is
- * done by a later patch.
+ * The symbol based timing generator is used for 8b/10b MST and 128b/132b
+ * SST/MST, but not with eDP MSO, which is only supported with 8b/10b SST.
  */
 bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 			    bool is_mst, bool is_uhbr)
 {
-	return false;
+	struct intel_display *display = to_intel_display(connector);
+
+	if (!HAS_DP_SYMBOL_TG(display))
+		return false;
+
+	/*
+	 * TODO: Revisit the MSO exclusion: either cap the eDP MSO link rates to
+	 * 8b/10b, or add MSO support to the symbol TG.
+	 */
+	if (!connector->mst.dp && enc_to_intel_dp(connector->encoder)->mso_link_count)
+		return false;
+
+	return is_mst || is_uhbr;
 }
 
 /* The max Link M/N ratio with the pixel based timing generator */
@@ -1520,6 +1531,7 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 	struct intel_dp *intel_dp = intel_attached_dp(connector);
 	enum intel_output_format output_format;
 	int max_rate, mode_rate, max_lanes, max_link_clock;
+	int fallback_link_clock = 0, fallback_lanes = 0;
 	struct intel_dp_link_config max_bw_config;
 	u16 dsc_max_compressed_bpp = 0;
 	enum drm_mode_status status;
@@ -1547,6 +1559,53 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 						  mode->htotal, 0, output_format,
 						  link_bpp_x16, 0);
 
+	/*
+	 * A UHBR config with the symbol TG can require more BW than an 8b/10b
+	 * config with the pixel TG for the same mode. If the available BW is
+	 * limited (e.g. by a DP tunnel) so that the mode only fits with 8b/10b,
+	 * validate the mode with the max 8b/10b config, both without and with
+	 * DSC. Not with use_max_params, then only the max config is used.
+	 */
+	if (drm_dp_is_uhbr_rate(max_link_clock) && !intel_dp->use_max_params) {
+		struct intel_dp_link_caps_iter iter;
+		struct intel_dp_link_config config;
+		struct intel_dp_link_caps_order order = {
+			.key = INTEL_DP_LINK_CAPS_ORDER_KEY_BW,
+			.dir = INTEL_DP_LINK_CAPS_ORDER_DIR_DESC,
+		};
+
+		intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
+					      INTEL_DP_LINK_CAPS_FILTER_ALL);
+		for_each_dp_link_config(&iter, &config) {
+			int rate, req;
+
+			if (drm_dp_is_uhbr_rate(config.rate))
+				continue;
+
+			rate = intel_dp_max_link_data_rate(intel_dp, config.rate,
+							   config.lane_count);
+
+			fallback_link_clock = config.rate;
+			fallback_lanes = config.lane_count;
+
+			req = intel_dp_stream_link_required(connector, false,
+							    config.rate, config.lane_count,
+							    target_clock, mode->hdisplay,
+							    mode->htotal, 0, output_format,
+							    link_bpp_x16, 0);
+			if ((mode_rate < 0 || mode_rate > max_rate) &&
+			    req >= 0 && req <= rate) {
+				max_link_clock = config.rate;
+				max_lanes = config.lane_count;
+				max_rate = rate;
+				mode_rate = req;
+			}
+
+			break;
+		}
+		intel_dp_link_caps_iter_end(&iter);
+	}
+
 	/*
 	 * We cannot determine the required pipe‑join count before knowing whether
 	 * DSC is needed, nor can we determine DSC need without knowing the pipe
@@ -1609,6 +1668,22 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 								   output_format, pipe_bpp,
 								   bw_overhead_flags);
 			}
+
+			/*
+			 * The symbol TG DSC stream can need more BW than the
+			 * pixel TG one, retry with the max 8b/10b config.
+			 */
+			if (!dsc && !intel_dp_is_edp(intel_dp) && fallback_link_clock &&
+			    drm_dp_is_uhbr_rate(max_link_clock) &&
+			    drm_dp_sink_supports_fec(connector->dp.fec_capability))
+				dsc = intel_dp_mode_valid_with_dsc(connector, false,
+								   fallback_link_clock,
+								   fallback_lanes,
+								   target_clock, mode->hdisplay,
+								   mode->htotal,
+								   num_joined_pipes,
+								   output_format, pipe_bpp,
+								   DRM_DP_BW_OVERHEAD_FEC);
 		}
 
 		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {

-- 
2.25.1

