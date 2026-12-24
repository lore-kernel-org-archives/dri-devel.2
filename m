Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD6A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIHsYTLX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0577410FCF6;
	Thu, 24 Dec 2026 09:02:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A076B10FCF6;
 Thu, 24 Dec 2026 09:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102942; x=1829638942;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=skACcWQY5LfqKzIdK1+8MCvCxFTkSTj32uoZrGqt3Mw=;
 b=kIHsYTLXgGF8sGnmD2/+1VDq/hGUHg68PUbKLVuCQp120vnMQlyDinQQ
 HyJhIUlxl5GTXCyPD7xWC6teFdQhL95w9yy9aErtWCe3wfvrxopf9zgAt
 JtNWE7ItAWXSgkR3gQ5dku1oTzo2D4OebQclqmAL/3iFvLXPqR/q20Q7B
 q+Pc/CRAyVEk6WTXddFEyeBzTSKoabGFbDdSykgCiA6uWrGZWNbRq1zNv
 UFtAUoQGAFubtpSam+mWYnVOF/H+ESaPYWeWxDyh6PmZNRhi2u+uQSoZJ
 SwjV45OXcfiwpX6P2SzJf0u73UCiGLWWw7xc4g/O+IhqdqyZ01u2CQLw9 Q==;
X-CSE-ConnectionGUID: f75Q5sCiQ7CflUInCTvbIA==
X-CSE-MsgGUID: 0VDqVDgNSqGRWld3SQbQIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354303"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354303"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:21 -0800
X-CSE-ConnectionGUID: RLEYEJNjRE+7ThWHUFvhrA==
X-CSE-MsgGUID: iLnTrHMeRSiF1CflIvL6OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274782"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:19 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:55 +0530
Subject: [PATCH v8 10/19] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-10-c193173c6215@intel.com>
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

Xe3p has a DP link layer (LL) symbol based timing generator, which
makes the per-line symbol insertion for 8b/10b MST and 128b/132b
SST/MST compliant with the DP 2.1 hblank symbol cycle count, reducing
the line-to-line hblank jitter that some sinks can't handle.

Compute the LL symbol HACT/HTOTAL/CHUNK_SIZE of a stream and its Data
M/N for the SST, eDP and MST streams using the timing generator. The
Data M/N registers are 128 bits wide, so the Data M/N is computed as 128
bit values, without reducing them apart from the GCDs of the pixel
clock/link rate and of the SSC efficiency, to keep the full precision.

The PLL used, and with that if SSC is enabled, is only known later, so
compute the Data M/N for both the SSC disabled and enabled case.

The link config search already made sure the stream fits the timing
generator, so a stream not fitting here is a bug, which is warned about.

The timing generator is not used yet, intel_dp_use_symbol_tg() still
returns false.

v3: Move crtc parameters, checker and dump to new patch (Suraj)
v4: dpcd caps bases ssc capability => intel_panel_use_ssc (Suraj)
    Use gcd() from linux/gcd.h
v5: Replace the MSO/eDP splitter check with a drm_WARN_ON(), MSO is
    only used with 8b/10b SST.
    Use crtc_hdisplay/crtc_htotal to match crtc_clock
    Compute the Data M/N for both the SSC disabled and enabled case, as
    the PLL used (TBT PLL: no SSC) is only known later
v8: Don't fill in a default Data M/N, the PLL selection does it
    (Chaitanya)
    Split the BW model, the Min Hblank skip and the PLL handling to
    separate patches (Chaitanya)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c     | 144 ++++++++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_dp.h     |   3 +
 drivers/gpu/drm/i915/display/intel_dp_mst.c |   5 +
 3 files changed, 152 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index a06b98c9177963506c2512ead64122dcc2c68f4a..76d35f8a73ff291fdeba8471b9346e0156f24411 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -26,6 +26,7 @@
  */
 
 #include <linux/export.h>
+#include <linux/gcd.h>
 #include <linux/i2c.h>
 #include <linux/iopoll.h>
 #include <linux/log2.h>
@@ -4002,6 +4003,145 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
 	return intel_dp_effective_data_rate(mode_clock, bw_bpp_x16, bw_overhead);
 }
 
+/* 64 x 64 -> 128 bit multiplication, result as {lo, hi} */
+static void intel_dp_mul_u64_u64(u64 a, u64 b, u64 res[2])
+{
+	res[0] = a * b;
+	res[1] = mul_u64_u64_shr(a, b, 64);
+}
+
+/* Compare two {lo, hi} 128 bit values */
+static int intel_dp_cmp_u128(const u64 a[2], const u64 b[2])
+{
+	if (a[1] != b[1])
+		return a[1] > b[1] ? 1 : -1;
+
+	if (a[0] != b[0])
+		return a[0] > b[0] ? 1 : -1;
+
+	return 0;
+}
+
+/* Compute the DP link layer (LL) symbol based timing generator parameters */
+int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
+			       struct intel_crtc_state *crtc_state,
+			       const struct drm_connector_state *conn_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+	const struct drm_display_mode *adjusted_mode =
+					&crtc_state->hw.adjusted_mode;
+	struct intel_connector *connector = to_intel_connector(conn_state->connector);
+	struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
+	bool is_uhbr = intel_dp_is_uhbr(crtc_state);
+	int symbol_size = is_uhbr ? 32 : 8;
+	struct intel_dp_symbol_tg_cycles cycles;
+	int hactive_cycles, hblank_cycles, chunk_cycles;
+	int dsc_slices, link_bpp_x16;
+	u32 ch_num, ch_den, ssc_num, ssc_den, spread_x1000, link_rate_mbps;
+	u32 rate_gcd, ssc_gcd;
+	u64 data_m[2][2], data_n[2][2];
+	bool ssc_allowed;
+	int ssc;
+
+	memset(tg, 0, sizeof(*tg));
+
+	/* The symbol based timing generator is used for 8b/10b MST and 128b/132b SST/MST */
+	if (!intel_dp_use_symbol_tg(connector,
+				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
+				    is_uhbr))
+		return 0;
+
+	/* MSO is only used with 8b/10b SST, where the symbol TG isn't used */
+	if (drm_WARN_ON(display->drm, crtc_state->splitter.enable))
+		return -EINVAL;
+
+	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
+
+	intel_dp_symbol_tg_calc_cycles(adjusted_mode->crtc_hdisplay,
+				       adjusted_mode->crtc_htotal, link_bpp_x16,
+				       dsc_slices, crtc_state->output_format,
+				       is_uhbr, &cycles);
+	hactive_cycles = cycles.hactive;
+	hblank_cycles = cycles.hblank;
+	chunk_cycles = cycles.chunk;
+
+	/* The link config search already checked that the timings fit. */
+	if (drm_WARN(display->drm, !intel_dp_symbol_tg_cycles_in_range(&cycles),
+		     "LL symbol timings out of range (hactive %d, hblank %d, chunk %d)\n",
+		     hactive_cycles, hblank_cycles, chunk_cycles))
+		return -EINVAL;
+
+	if (is_uhbr) {
+		ch_num = 1568768;
+		ch_den = 1622115;
+	} else if (crtc_state->fec_enable) {
+		ch_num = 51200;
+		ch_den = 65537;
+	} else {
+		ch_num = 8;
+		ch_den = 10;
+	}
+
+	/*
+	 * spread_x1000 is the spread in % multiplied by 1000, so 500 means 0.5%.
+	 * ssc_den * spread_x1000 / (200 * 1000) is ssc_den * (Spread_Amount / 200).
+	 *
+	 * With 0.5% spread: 100000 * 500 / 200000 = 250, so ssc_num = 99750.
+	 * The efficiency is 99750 / 100000 = 0.9975, which equals 1 - 0.5 / 200.
+	 * With no SSC the spread is 0, so ssc_num = ssc_den and the efficiency
+	 * is 1.
+	 *
+	 * SSC is used only if both the panel/VBT policy and the sink allow it,
+	 * same as for the PHY PLL programming. The PLL that will be used, and
+	 * with that if SSC is enabled, is only known when the PLLs are computed,
+	 * and for Type-C ports at the time of enabling the port, as the TBT PLL
+	 * is used without SSC. So compute the Data M/N for both the SSC enabled
+	 * and the SSC disabled case, intel_dp_symbol_tg_select_mn() selects the
+	 * one matching the PLL.
+	 */
+	ssc_den = 100000;
+	ssc_allowed = intel_dp_symbol_tg_ssc_allowed(intel_dp);
+
+	/* The link rate in Mbps, port_clock is in 10 kbps units */
+	link_rate_mbps = crtc_state->port_clock / 100;
+
+	rate_gcd = gcd(adjusted_mode->crtc_clock, link_rate_mbps);
+
+	for (ssc = 0; ssc < 2; ssc++) {
+		spread_x1000 = ssc && ssc_allowed ? 500 : 0;
+		ssc_num = ssc_den - DIV_ROUND_CLOSEST(ssc_den * spread_x1000, 200 * 1000);
+		ssc_gcd = gcd(ssc_num, ssc_den);
+
+		intel_dp_mul_u64_u64((u64)(adjusted_mode->crtc_clock / rate_gcd) *
+				     LL_SYMBOLS_PER_CYCLE * symbol_size * ch_den,
+				     (u64)(hactive_cycles + hblank_cycles) * (ssc_den / ssc_gcd),
+				     data_m[ssc]);
+		intel_dp_mul_u64_u64((u64)(link_rate_mbps / rate_gcd) * crtc_state->lane_count *
+				     adjusted_mode->crtc_htotal * 1000,
+				     (u64)ch_num * (ssc_num / ssc_gcd),
+				     data_n[ssc]);
+
+		/* The link config search already checked that the stream fits. */
+		if (drm_WARN(display->drm, intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0,
+			     "LL symbol data M/N ratio exceeds 1.0 (SSC %s)\n",
+			     str_enabled_disabled(ssc)))
+			return -EINVAL;
+	}
+
+	tg->enable = true;
+	tg->hactive = hactive_cycles;
+	tg->htotal = hactive_cycles + hblank_cycles;
+	tg->chunk_size = chunk_cycles;
+	for (ssc = 0; ssc < 2; ssc++) {
+		tg->mn[ssc].data_m[0] = data_m[ssc][0];
+		tg->mn[ssc].data_m[1] = data_m[ssc][1];
+		tg->mn[ssc].data_n[0] = data_n[ssc][0];
+		tg->mn[ssc].data_n[1] = data_n[ssc][1];
+	}
+
+	return 0;
+}
+
 int
 intel_dp_compute_config(struct intel_atomic_state *state,
 			struct intel_encoder *encoder,
@@ -4100,6 +4240,10 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
 	}
 
+	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
+	if (ret)
+		return ret;
+
 	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index d3b3689b56147869d5c999053aa9a399851aebd8..325ad3e03d9cb3498d46774733ec91bdb49228dc 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -233,6 +233,9 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
 				  int dsc_slice_count,
 				  enum intel_output_format output_format,
 				  int link_bpp_x16, unsigned long bw_overhead_flags);
+int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
+			       struct intel_crtc_state *crtc_state,
+			       const struct drm_connector_state *conn_state);
 
 int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
 void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index f40e2f3d1f6dd5061ef295c57cf40b0179ed73da..c8d06ec94a474172ef3c91f7a749c8ff23c57764 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -794,6 +794,11 @@ static int mst_stream_compute_link_for_joined_pipes(struct intel_atomic_state *s
 			return -EINVAL;
 	}
 
+	ret = intel_dp_compute_symbol_tg(connector->mst.dp,
+					 pipe_config, conn_state);
+	if (ret)
+		return ret;
+
 	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
 	if (ret)
 		return ret;

-- 
2.25.1

