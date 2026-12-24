Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25691606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TgjNiOnQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2487610FB5B;
	Thu, 24 Dec 2026 09:02:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D76410FB5B;
 Thu, 24 Dec 2026 09:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102937; x=1829638937;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=Bzarw2zQYfgCHKGx9u/Hp7aY1f/UjjEQKhLkXYZPqis=;
 b=TgjNiOnQo4Pl2bMFIazBhFI54uRFSNG7fZj0gRL0L3YLx3pakx9kUO8F
 oQsA22Kcigbe6Oz212w4SHIvkNMAJHcl4v5X2ZGeMMEBnqeA9pPKYHsoY
 oFvy8rAUidv574ZiNppQ8GKLB+fci+R3KEkTTyuHTlCb/WJJgC00sgfPi
 J4u+wIQ1ySi28Y4PxH3gnGZAhLcu+yMoplqb5N3NYcDxxrZFIQ0ws/oBv
 a13o8cKN1UmnD/CYU1xFPPVpr6R3mnK0DB50TIoNXHv4XrqEw91lxDaSE
 2IwpxFvYY1jW0wEtOw+P9EL5NjpU+E5soIYqzvz8v+Em728GMJ+RaHRar Q==;
X-CSE-ConnectionGUID: zFTbrMaHRJm7s+rQ1m9ViQ==
X-CSE-MsgGUID: vUxjCkvkRuKaYiKJziTOkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354289"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354289"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:17 -0800
X-CSE-ConnectionGUID: cW2Ot54eSb6ElqP31gnjXg==
X-CSE-MsgGUID: z36iN6Q0TOi1f4muqfWbzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274757"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:15 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:53 +0530
Subject: [PATCH v8 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-8-c193173c6215@intel.com>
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

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c            | 57 ++++++++++++++++++++++
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  2 +-
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 643261170ae6d73d29e4c3cb94e2f5d0aebdc650..a06b98c9177963506c2512ead64122dcc2c68f4a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -2418,6 +2418,35 @@ static int dsc_compute_compressed_bpp(struct intel_atomic_state *state,
 		if (!intel_dp_get_connector_max_link_config(connector, limits, &max_link_config))
 			return -EINVAL;
 
+		/*
+		 * The link config search is bypassed, so check here that the
+		 * stream fits the symbol TG, if it is used with the max link
+		 * config.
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
+			if (!dsc_slice_count ||
+			    !is_bw_sufficient_for_dsc_config(connector, false,
+							     max_link_config.rate,
+							     max_link_config.lane_count,
+							     adjusted_mode->crtc_clock,
+							     adjusted_mode->hdisplay,
+							     adjusted_mode->htotal,
+							     dsc_slice_count,
+							     pipe_config->output_format,
+							     max_bpp_x16, 0))
+				return -EINVAL;
+		}
+
 		pipe_config->port_clock = max_link_config.rate;
 		pipe_config->lane_count = max_link_config.lane_count;
 
@@ -3027,6 +3056,34 @@ int intel_dp_config_required_rate(struct intel_connector *connector,
 	int link_bpp_x16 = crtc_state->dsc.compression_enable ?
 		crtc_state->dsc.compressed_bpp_x16 :
 		fxp_q4_from_int(crtc_state->pipe_bpp);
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
index 8bef697f92b1af33196f8273acce49e7faf748cb..39fbb5004c1250bd356a82cb9b19535bf05aab60 100644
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

