Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3E6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5HjBWyQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2584310FDC1;
	Thu, 24 Dec 2026 09:02:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C7610FC0A;
 Thu, 24 Dec 2026 09:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102939; x=1829638939;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=8UhEdlQBc4lHISrMJnp0Q6pCbs1OkntkrjyZ0uxjoZc=;
 b=K5HjBWyQ9JruEEjiTvQmzTNzkXfPl/cCmcT1zobmgiqQRK1DZbv8tVs6
 ALHQzlbepR2WfbC2oq5qFJWo3t9eF7onXOoALmUSuGZ5h5S/8tvaVluq9
 l157Cge7m7cU/ouGRAEAiE9SqpPXBi36SbcQG9EqdwtVSiCwpuQgg+9vL
 mm9GN4VpcE/22I4TbAXiMQ0nfZBrD7iKyw1zXVmZErbivpyavDOnGXVAa
 z826NVNmNSBAz/n4vj2Mm72Vrf/XI40j4dgBVGgnuuK/g/GOpD0n50VIg
 aUKkBRdpCisXydHIkKh/isRXuXrGt3W2gthTtQYtzp4M7mfM89gTF2xP+ Q==;
X-CSE-ConnectionGUID: ibDN2L2oT32YErtuqvRpHg==
X-CSE-MsgGUID: XHcm8UqRST+whJGh0gchwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354295"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354295"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:19 -0800
X-CSE-ConnectionGUID: UJaRnBAKRgubmwIvmDKR/Q==
X-CSE-MsgGUID: 1+nc7FupTQajV2dziwhBTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274765"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:17 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:54 +0530
Subject: [PATCH v8 09/19] drm/i915/dp: Account for the symbol TG in the MST
 BW calculations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-9-c193173c6215@intel.com>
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

With the symbol based timing generator the BW of an MST stream is also
calculated from the effective bpp of the LL symbol timings, for the TU
of the local link and for the PBN of the payload. Do this in the MST TU
computation, rejecting the bpp candidates whose LL symbol timings don't
fit the timing generator, and in the MST mode validation.

Use the same SSC margin for the local link as for the payload, as the
Data M/N has to fit with the SSC spread too.

Use the crtc_clock and crtc_hdisplay for the DSC slice count of the link
config search, to match the slice config the stream is finally computed
with. Calculate the PBN in 64 bit, as the effective bpp can be large.

v8: Use the crtc_clock/crtc_hdisplay for the DSC slice count of the
    MST/UHBR link config search, matching the final slice config
    (Sashiko)
    Do the PBN multiplication in 64 bit (Sashiko)
    Split from the SST BW calculation patch (Chaitanya)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_mst.c | 89 +++++++++++++++++++++++------
 1 file changed, 72 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index c85b060a1dad767320974161c08a5f80737b4447..f40e2f3d1f6dd5061ef295c57cf40b0179ed73da 100644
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
 
@@ -340,21 +380,36 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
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
 
 		intel_dp_mst_compute_m_n(crtc_state,
 					 local_bw_overhead,
-					 link_bpp_x16,
+					 local_bw_bpp_x16,
 					 &crtc_state->dp_m_n);
 
 		if (is_mst) {
-			int remote_bw_overhead;
+			int remote_bw_overhead, remote_bw_bpp_x16;
 			int remote_tu;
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
@@ -371,7 +426,7 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
 			 * enable SSC on the corresponding link.
 			 */
 			pbn.full = dfixed_const(intel_dp_mst_calc_pbn(adjusted_mode->crtc_clock,
-								      link_bpp_x16,
+								      remote_bw_bpp_x16,
 								      remote_bw_overhead));
 			remote_tu = DIV_ROUND_UP(pbn.full, mst_state->pbn_div.full);
 
@@ -1617,7 +1672,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
 	if (ret)
 		return ret;
 
-	if (mode_rate > max_rate ||
+	if (mode_rate < 0 || mode_rate > max_rate ||
 	    drm_dp_calc_pbn_mode(mode->clock, min_link_bpp_x16) > port->full_pbn) {
 		*status = MODE_CLOCK_HIGH;
 		return 0;

-- 
2.25.1

