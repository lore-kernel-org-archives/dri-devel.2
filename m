Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BB0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtRDMLl8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04C1410F738;
	Tue, 29 Dec 2026 15:44:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 821EC10F72F;
 Tue, 29 Dec 2026 15:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559039; x=1830095039;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=nbI7TTmzm0FfJ9ACccnv8o9iuHYMS/no167VF+YwuTc=;
 b=VtRDMLl83k9cnjGWRIrcU1BIZX3Ja3OJIwouT0PF7y60h2sD3eazi4nn
 g6DGxUqGPf6fbH09j/18jwNYF5v60R7CBr6E46I7MmGqFx8C3D8F+kLwq
 B+Xyzyz/6E4PvIAKm4T0X+FAFgI3lc4TyHu2oCAWOB3hBPjBUIgy3DBn1
 cF+RGFi6ikcX8ecpiH89TJZtp5d47baar664WwcZmxd31tkoHmDDbHsJY
 whSBWSnEjR4tqJgxreQOw0CVzmNcGBwLy645hrUDIRKYLyWw7P7/UUq8E
 rPjS+hYqzscJ/qJm4R/wZL4kyyhw39Y1SFboCQ+ZSrVZlGD65LkdQqU+n Q==;
X-CSE-ConnectionGUID: 46gzrQArTdGOPTnhcfDulA==
X-CSE-MsgGUID: sqTUxTWUQQOtP2ElfqUQ/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429190"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429190"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:43:59 -0800
X-CSE-ConnectionGUID: scQZbTjjRvSfM2LHWqeM+A==
X-CSE-MsgGUID: h/UDq1y9TGyjlZ9FLH3kzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249490"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:43:57 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:43 +0530
Subject: [PATCH v11 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-9-e306d093b529@intel.com>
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

With the symbol based timing generator the BW of an MST stream is also
calculated from the effective bpp of the LL symbol timings, for the TU
of the local link and for the PBN of the payload. Do this in the MST TU
computation, rejecting the bpp candidates whose LL symbol timings don't
fit the timing generator.

Reserve the SSC margin also for the local link when SSC may be used, as
the Data M/N has to fit with the SSC spread too.

Use the crtc_clock and crtc_hdisplay for the DSC slice count of the link
config search, to match the slice config the stream is finally computed
with. Calculate the PBN in 64 bit, as the effective bpp can be large.

v8: Use the crtc_clock/crtc_hdisplay for the DSC slice count of the
    MST/UHBR link config search, matching the final slice config
    (Sashiko)
    Do the PBN multiplication in 64 bit (Sashiko)
    Split from the SST BW calculation patch (Chaitanya)
v9: Reword the SSC margin description, the local link gets the margin
    only if the symbol TG allows SSC (Sashiko)
    Reject the bpp candidates whose effective data rate doesn't fit the
    local link before computing the Data M/N, to avoid truncating it
    (Sashiko)
    Calculate the remote TU from the PBN in 64 bit, to avoid overflowing
    the 20.12 fixed point PBN (Sashiko)
v10: Drop the MST mode validation from the commit message, it is not changed
    by the patch (Sashiko)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_mst.c | 112 +++++++++++++++++++++++-----
 1 file changed, 92 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index 3ad105799684a9a6bd647bf305c9839c5d034933..a6f6186d0cd085e000400ea37cc4ec25b1e59b0a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -176,22 +176,61 @@ static int intel_dp_mst_max_dpt_bpp(const struct intel_crtc_state *crtc_state,
 			 mul_u32_u32(adjusted_mode->crtc_clock, 1030000));
 }
 
-static int intel_dp_mst_bw_overhead(const struct intel_crtc_state *crtc_state,
-				    bool ssc, int dsc_slice_count, int bpp_x16)
+static unsigned long intel_dp_mst_bw_overhead_flags(const struct intel_crtc_state *crtc_state,
+						    bool ssc)
 {
-	const struct drm_display_mode *adjusted_mode =
-		&crtc_state->hw.adjusted_mode;
 	unsigned long flags = DRM_DP_BW_OVERHEAD_MST;
 
 	flags |= ssc ? DRM_DP_BW_OVERHEAD_SSC_REF_CLK : 0;
 	flags |= crtc_state->fec_enable ? DRM_DP_BW_OVERHEAD_FEC : 0;
 
+	return flags;
+}
+
+static int intel_dp_mst_bw_overhead(const struct intel_crtc_state *crtc_state,
+				    bool ssc, int dsc_slice_count, int bpp_x16)
+{
+	const struct drm_display_mode *adjusted_mode =
+		&crtc_state->hw.adjusted_mode;
+
 	return intel_dp_link_bw_overhead(crtc_state->port_clock,
 					 crtc_state->lane_count,
 					 adjusted_mode->hdisplay,
 					 dsc_slice_count,
 					 bpp_x16,
-					 flags);
+					 intel_dp_mst_bw_overhead_flags(crtc_state, ssc));
+}
+
+/*
+ * Get the bpp and the BW overhead to use for the BW calculations of a stream,
+ * accounting for the symbol based timing generator, if that is used. Returns
+ * -EINVAL if the stream doesn't fit the symbol based timing generator.
+ */
+static int intel_dp_mst_bw_params(struct intel_dp *intel_dp,
+				  const struct intel_connector *connector,
+				  const struct intel_crtc_state *crtc_state,
+				  bool ssc, int dsc_slice_count, int link_bpp_x16,
+				  int *bw_bpp_x16, int *bw_overhead)
+{
+	const struct drm_display_mode *adjusted_mode =
+		&crtc_state->hw.adjusted_mode;
+	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
+
+	if (intel_dp_use_symbol_tg(connector, is_mst, intel_dp_is_uhbr(crtc_state)))
+		return intel_dp_symbol_tg_bw_params(intel_dp,
+						    adjusted_mode->crtc_hdisplay,
+						    adjusted_mode->crtc_htotal,
+						    link_bpp_x16, dsc_slice_count,
+						    crtc_state->output_format,
+						    intel_dp_is_uhbr(crtc_state),
+						    intel_dp_mst_bw_overhead_flags(crtc_state, ssc),
+						    bw_bpp_x16, bw_overhead);
+
+	*bw_bpp_x16 = link_bpp_x16;
+	*bw_overhead = intel_dp_mst_bw_overhead(crtc_state, ssc, dsc_slice_count,
+						link_bpp_x16);
+
+	return 0;
 }
 
 static void intel_dp_mst_compute_m_n(const struct intel_crtc_state *crtc_state,
@@ -221,7 +260,7 @@ static int intel_dp_mst_calc_pbn(int pixel_clock, int bpp_x16, int bw_overhead)
 	 * TODO: Use drm_dp_calc_pbn_mode() instead, once it's converted
 	 * to calculate PBN with the BW overhead passed to it.
 	 */
-	return DIV_ROUND_UP(effective_data_rate * 64, 54 * 1000);
+	return DIV_ROUND_UP_ULL(mul_u32_u32(effective_data_rate, 64), 54 * 1000);
 }
 
 static int intel_dp_mst_dsc_get_slice_count(const struct intel_connector *connector,
@@ -232,8 +271,8 @@ static int intel_dp_mst_dsc_get_slice_count(const struct intel_connector *connec
 	int num_joined_pipes = intel_crtc_num_joined_pipes(crtc_state);
 
 	return intel_dp_dsc_get_slice_count(connector,
-					    adjusted_mode->clock,
-					    adjusted_mode->hdisplay,
+					    adjusted_mode->crtc_clock,
+					    adjusted_mode->crtc_hdisplay,
 					    num_joined_pipes);
 }
 
@@ -325,8 +364,9 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 	drm_WARN_ON(display->drm, min_bpp_x16 % bpp_step_x16 || max_bpp_x16 % bpp_step_x16);
 
 	for (bpp_x16 = max_bpp_x16; bpp_x16 >= min_bpp_x16; bpp_x16 -= bpp_step_x16) {
-		int local_bw_overhead;
+		int local_bw_overhead, local_bw_bpp_x16;
 		int link_bpp_x16;
+		int ret;
 
 		drm_dbg_kms(display->drm, "Trying bpp " FXP_Q4_FMT "\n", FXP_Q4_ARGS(bpp_x16));
 
@@ -340,21 +380,47 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 			intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
 							    fxp_q4_to_int(bpp_x16));
 
-		local_bw_overhead = intel_dp_mst_bw_overhead(crtc_state,
-							     false, dsc_slice_count, link_bpp_x16);
+		/*
+		 * With the symbol based timing generator the BW is calculated
+		 * from the effective bpp of the LL symbol timings, and the
+		 * candidate is rejected if these don't fit the timing generator.
+		 */
+		ret = intel_dp_mst_bw_params(intel_dp, connector, crtc_state, false,
+					     dsc_slice_count, link_bpp_x16,
+					     &local_bw_bpp_x16, &local_bw_overhead);
+		if (ret) {
+			drm_dbg_kms(display->drm,
+				    "LL symbol timings don't fit with bpp " FXP_Q4_FMT "\n",
+				    FXP_Q4_ARGS(bpp_x16));
+			continue;
+		}
+
+		/*
+		 * Reject the candidate if the stream doesn't fit the local link,
+		 * which also keeps the Data M/N computation from truncating.
+		 */
+		if (intel_dp_effective_data_rate(adjusted_mode->crtc_clock,
+						 local_bw_bpp_x16,
+						 local_bw_overhead) >
+		    intel_dp_max_link_data_rate(intel_dp, crtc_state->port_clock,
+						crtc_state->lane_count))
+			continue;
 
 		intel_dp_mst_compute_m_n(crtc_state,
 					 local_bw_overhead,
-					 link_bpp_x16,
+					 local_bw_bpp_x16,
 					 &crtc_state->dp_m_n);
 
 		if (is_mst) {
-			int remote_bw_overhead;
-			int remote_tu;
+			int remote_bw_overhead, remote_bw_bpp_x16;
+			int remote_tu, remote_pbn;
 			fixed20_12 pbn;
 
-			remote_bw_overhead = intel_dp_mst_bw_overhead(crtc_state,
-								      true, dsc_slice_count, link_bpp_x16);
+			ret = intel_dp_mst_bw_params(intel_dp, connector, crtc_state, true,
+						     dsc_slice_count, link_bpp_x16,
+						     &remote_bw_bpp_x16, &remote_bw_overhead);
+			if (drm_WARN_ON(display->drm, ret))
+				continue;
 
 			/*
 			 * The TU size programmed to the HW determines which slots in
@@ -370,10 +436,12 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 			 * crtc_state->dp_m_n.tu), provided that the driver doesn't
 			 * enable SSC on the corresponding link.
 			 */
-			pbn.full = dfixed_const(intel_dp_mst_calc_pbn(adjusted_mode->crtc_clock,
-								      link_bpp_x16,
-								      remote_bw_overhead));
-			remote_tu = DIV_ROUND_UP(pbn.full, mst_state->pbn_div.full);
+			remote_pbn = intel_dp_mst_calc_pbn(adjusted_mode->crtc_clock,
+							   remote_bw_bpp_x16,
+							   remote_bw_overhead);
+			/* The 20.12 fixed point PBN could overflow, so do the division in 64 bit */
+			remote_tu = DIV_ROUND_UP_ULL((u64)remote_pbn << 12,
+						     mst_state->pbn_div.full);
 
 			/*
 			 * Aligning the TUs ensures that symbols consisting of multiple
@@ -384,6 +452,10 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 			 */
 			remote_tu = ALIGN(remote_tu, 4 / crtc_state->lane_count);
 
+			/* Doesn't fit the link, avoid overflowing the PBN below */
+			if (remote_tu > mst_state->total_avail_slots)
+				continue;
+
 			/*
 			 * Also align PBNs accordingly, since MST core will derive its
 			 * own copy of TU from the PBN in drm_dp_atomic_find_time_slots().

-- 
2.25.1

