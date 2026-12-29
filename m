Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB282606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXzgubge
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 278D410F650;
	Tue, 29 Dec 2026 14:54:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D766510E774;
 Tue, 29 Dec 2026 14:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556041; x=1830092041;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=rSd1GRbrm0VSyoQ9x2ldXzKZJysb5JE61A9WFr+0O6U=;
 b=TXzgubgexGb+HkqC1BgRGHT/pNSn4Ts1HiJuW8D3M7zJS+E9yh67VmoM
 q5Ejz3ZSldDEcc9p5mxzyoUVHRrOL+idSRUsErCaeZJza2YP8A8q8l0fx
 TpBtFrE/E5zOlpIWV7UoH65JhWK7INL1Fk+0C10IlGvqi4b1AbBR2ihMh
 0vLk0w0P4KndCveoeUi6GuLlcQevbfasz+SC26ZUoma9bacK0TpCtNDB9
 +xUZORm6otON6Yr1SirXLUxw31reICe7OOrhOZgB4zYgqz5N9NF8o8JjZ
 XXIKuE7NtwxY2zkXGtQohMGpTBmWl7D6jhPSptAyQe/p3g7F7LjJX+5xL Q==;
X-CSE-ConnectionGUID: +p4rc0FmS5KUIW3asjuMBA==
X-CSE-MsgGUID: 6VlOxTk/T76udfBks/1bRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359270"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359270"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:00 -0800
X-CSE-ConnectionGUID: NbTpIPXQRmqd4f8qayb9Wg==
X-CSE-MsgGUID: hJicAnLyRJ216plUjIn20w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528374"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:53:59 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:17:59 +0530
Subject: [PATCH v10 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-1-cdaa1f51f953@intel.com>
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

