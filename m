Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA95606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVMs7tC6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1592610F6D0;
	Tue, 29 Dec 2026 15:43:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE0DD10F671;
 Tue, 29 Dec 2026 15:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559022; x=1830095022;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=rSd1GRbrm0VSyoQ9x2ldXzKZJysb5JE61A9WFr+0O6U=;
 b=gVMs7tC67VkAafHAkpr2pFvDFXo+z9MqNIcCXU160+is/ISY0QXdnWFw
 X7OvQSmU1nGZqFg/nqH1f4EzEfucncu3D1qdzq9Ax3fbZEV48h8dQouuA
 ZuDHOY4teQrkvQMggRITafeEwT2voy1zIHuPIMjVR7HS3KGThCf4inKii
 o4nBVl6ufjGoXeV741VqDh5Kx2cM213CYD5HawrfRnw27FGABA846Zitq
 PIOYahp7JVlJjZ17/j7gjyktg0AbKQFc9ARKZbVuJTeA2FVmdBw4yDlY/
 Z4G9T2TinkOToybFYKXY7PvWCkXJOVFl8ZI5neV3TLEmcgZ99x9+oetEK w==;
X-CSE-ConnectionGUID: pkrIBHIuQUWy72VQedOq8w==
X-CSE-MsgGUID: faxGpFl8QDaBoR5mZMv70g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429171"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429171"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:43:41 -0800
X-CSE-ConnectionGUID: eXfqVKN5R1GMT/Zr+jVrJw==
X-CSE-MsgGUID: tQa0Oz3PSv6K9yts6aamTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249394"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:43:39 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:35 +0530
Subject: [PATCH v11 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-1-e306d093b529@intel.com>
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

Move the DSC slice count and link bpp determination out of
intel_dp_compute_min_hblank() into a helper, so that it can be shared
with the upcoming DP symbol based timing generator computation.
No functional change.

v3: change intel_dp_get_sclice_and_link_bpp -> intel_dp_compute_ (Suraj)

v8: Use the slice count already in the slice config instead of
    recomputing it, drop the connector argument and the error path
    (Sashiko)
v9: Return void from intel_dp_compute_min_hblank() and drop its unused
    conn_state argument, drop the redundant dsc_slices initialization
    (Sashiko)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c     | 47 ++++++++++++-----------------
 drivers/gpu/drm/i915/display/intel_dp.h     |  3 +-
 drivers/gpu/drm/i915/display/intel_dp_mst.c |  4 +--
 3 files changed, 21 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index b643d9d9a663f0a01cb06eb63b5f8989c154de32..92e3c3c12b91b9bbd2d6f58b4f72296ea9761828 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3688,13 +3688,24 @@ intel_dp_queue_modeset_retry_for_link(struct intel_atomic_state *state,
 	}
 }
 
-int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
-				const struct drm_connector_state *conn_state)
+static void intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_crtc_state *crtc_state,
+						     int *dsc_slices, int *link_bpp_x16)
+{
+	if (crtc_state->dsc.compression_enable) {
+		*dsc_slices = intel_dsc_line_slice_count(&crtc_state->dsc.slice_config);
+		*link_bpp_x16 = crtc_state->dsc.compressed_bpp_x16;
+	} else {
+		*dsc_slices = 0;
+		*link_bpp_x16 = intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
+								    crtc_state->pipe_bpp);
+	}
+}
+
+void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 	const struct drm_display_mode *adjusted_mode =
 					&crtc_state->hw.adjusted_mode;
-	struct intel_connector *connector = to_intel_connector(conn_state->connector);
 	int symbol_size = intel_dp_is_uhbr(crtc_state) ? 32 : 8;
 	/*
 	 * min symbol cycles is 3(BS,VBID, BE) for 128b/132b and
@@ -3702,36 +3713,20 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	 */
 	int min_sym_cycles = intel_dp_is_uhbr(crtc_state) ? 3 : 5;
 	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
-	int num_joined_pipes = intel_crtc_num_joined_pipes(crtc_state);
 	int min_hblank;
 	int max_lane_count = 4;
 	int hactive_sym_cycles, htotal_sym_cycles;
-	int dsc_slices = 0;
+	int dsc_slices;
 	int link_bpp_x16;
 
 	if (DISPLAY_VER(display) < 30)
-		return 0;
+		return;
 
 	/* MIN_HBLANK should be set only for 8b/10b MST or for 128b/132b SST/MST */
 	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
-		return 0;
-
-	if (crtc_state->dsc.compression_enable) {
-		dsc_slices = intel_dp_dsc_get_slice_count(connector,
-							  adjusted_mode->crtc_clock,
-							  adjusted_mode->crtc_hdisplay,
-							  num_joined_pipes);
-		if (!dsc_slices) {
-			drm_dbg(display->drm, "failed to calculate dsc slice count\n");
-			return -EINVAL;
-		}
-	}
+		return;
 
-	if (crtc_state->dsc.compression_enable)
-		link_bpp_x16 = crtc_state->dsc.compressed_bpp_x16;
-	else
-		link_bpp_x16 = intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
-								   crtc_state->pipe_bpp);
+	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
 
 	/* Calculate min Hblank Link Layer Symbol Cycle Count for 8b/10b MST & 128b/132b */
 	hactive_sym_cycles = drm_dp_link_symbol_cycles(max_lane_count,
@@ -3773,8 +3768,6 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	}
 
 	crtc_state->min_hblank = min_hblank;
-
-	return 0;
 }
 
 int
@@ -3875,9 +3868,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
 	}
 
-	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
-	if (ret)
-		return ret;
+	intel_dp_compute_min_hblank(pipe_config);
 
 	/* FIXME: abstract this better */
 	if (pipe_config->splitter.enable)
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 98185459dc3324980e5fb6d5d399d1333291de8e..20b4217460a18cc42894aba580154643cc3f7f3b 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -216,8 +216,7 @@ bool intel_dp_has_connector(struct intel_dp *intel_dp,
 int intel_dp_dsc_max_src_input_bpc(struct intel_display *display);
 int intel_dp_dsc_min_src_input_bpc(void);
 int intel_dp_dsc_min_src_compressed_bpp(void);
-int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
-				const struct drm_connector_state *conn_state);
+void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state);
 
 int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
 void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index 0d9f0b653fba792d7e03009fa8abc402315abf6a..d9e2de24907e3f5aa208716466f90139f075a315 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -739,9 +739,7 @@ static int mst_stream_compute_link_for_joined_pipes(struct intel_atomic_state *s
 			return -EINVAL;
 	}
 
-	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
-	if (ret)
-		return ret;
+	intel_dp_compute_min_hblank(pipe_config);
 
 	return 0;
 }

-- 
2.25.1

