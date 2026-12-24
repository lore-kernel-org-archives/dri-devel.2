Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0539606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UCW1WFbO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FD5910EB56;
	Thu, 24 Dec 2026 09:02:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9C6310E1A3;
 Thu, 24 Dec 2026 09:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102922; x=1829638922;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=Gimz92uuasD3sAjyUX42ZuvdnYx5T4azZUV69vU1U9o=;
 b=UCW1WFbOb/l3VQb7pe6LsR2nyj6d8sTA93Dnbwxk3kJ9Qv3fd/01v2RE
 +RZC/gCWqhfz1rL/K/AlzN2vFDwcqF3lVgEfVsB+SmH04ITz2zDneKqvZ
 O++zjQTOlowKE4GZLJKvRK1og81jzcqqjUKz8mXfUPp0ruHF6330yci5V
 kc1UcmZZv9PSvwMtRLkFg+2QzG7TKkjQdlIcOCYRkHDWueVBbnXBZomtp
 0XQ4ZICHRu4heA06ezius6Yuewd/0kyGDXOSYULcgdpXZQn0I0dnJEWhL
 vF8cTyjUTAl8NOfJZn9nDTBJyyK2kZ9FlOqY+YelipGqGqjE1/kWEi3JL g==;
X-CSE-ConnectionGUID: CVcJG+KpQZeY+0Y9Z3Vx+w==
X-CSE-MsgGUID: ktOfDH9gS9SVaegIZxzREA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354257"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354257"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:01 -0800
X-CSE-ConnectionGUID: G5C3nHmBQfu03QnxUpdqyQ==
X-CSE-MsgGUID: x2AftbCWTtOk+4cGjdeXTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274664"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:01:59 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:46 +0530
Subject: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-1-c193173c6215@intel.com>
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

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc91116843c61cf2f2f131947e5b8ef..385732653ae03de94211cc123edc0aeb774b94a1 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3684,13 +3684,25 @@ intel_dp_queue_modeset_retry_for_link(struct intel_atomic_state *state,
 	}
 }
 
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
 int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 				const struct drm_connector_state *conn_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 	const struct drm_display_mode *adjusted_mode =
 					&crtc_state->hw.adjusted_mode;
-	struct intel_connector *connector = to_intel_connector(conn_state->connector);
 	int symbol_size = intel_dp_is_uhbr(crtc_state) ? 32 : 8;
 	/*
 	 * min symbol cycles is 3(BS,VBID, BE) for 128b/132b and
@@ -3698,7 +3710,6 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	 */
 	int min_sym_cycles = intel_dp_is_uhbr(crtc_state) ? 3 : 5;
 	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
-	int num_joined_pipes = intel_crtc_num_joined_pipes(crtc_state);
 	int min_hblank;
 	int max_lane_count = 4;
 	int hactive_sym_cycles, htotal_sym_cycles;
@@ -3712,22 +3723,7 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
 		return 0;
 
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
-
-	if (crtc_state->dsc.compression_enable)
-		link_bpp_x16 = crtc_state->dsc.compressed_bpp_x16;
-	else
-		link_bpp_x16 = intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
-								   crtc_state->pipe_bpp);
+	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
 
 	/* Calculate min Hblank Link Layer Symbol Cycle Count for 8b/10b MST & 128b/132b */
 	hactive_sym_cycles = drm_dp_link_symbol_cycles(max_lane_count,

-- 
2.25.1

