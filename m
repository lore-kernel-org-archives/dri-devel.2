Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483E5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fGH29E7E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BECC10F518;
	Tue, 29 Dec 2026 10:25:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48C5610F4E4;
 Tue, 29 Dec 2026 10:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539900; x=1830075900;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=T4zYz7/otR+jZjWhypgVb3ymjIZqYUuTpsevqz9kszs=;
 b=fGH29E7E9uHT/0NPyCgbezSItUgiJgicauo/5CvAPvlfktLtQFMK6MXq
 BAIaHTeDoDtUXAVTBxHepPxRqoSOmSPzh/3J4jXmBBs7LP1X7Tr0IqJHa
 Tx3yrPGd1d8F2ZF7KNW5rX4a4aNTPqZwFxQUo1FhEtqZ2oFsgzqyZKwoq
 iO75sXhsd+pVFcWmpvL4BEwKJJGfJGgiqDU0k0qwqdpjpa//F/Rq4nI+k
 WULZEn6jE4V/rGkDzJZ9MpQekj2Op8cttHKspPaU2Q0wmPdBJGDwJ7HDr
 13wAAecvpNna6id7hga1RpHOl+1brlpA5Qi9d+G/0PtWS8Y9phzBxkyYH Q==;
X-CSE-ConnectionGUID: SVFATpV9SXCj6YZanHp/JA==
X-CSE-MsgGUID: eSFDtMCDSyCwcGcehbBP1A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7366993"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7366993"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:24:59 -0800
X-CSE-ConnectionGUID: lIx40IIwQ/q1P4++PHaCcg==
X-CSE-MsgGUID: kGc0SGw1TqCnzLdRdjGCpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20488554"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 02:24:56 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 15:48:38 +0530
Subject: [PATCH v9 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v9-13-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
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

The Data M/N of the DP symbol based timing generator accounts for the
spread of the PLL, so it must match if the PLL actually used has SSC
enabled. That isn't the case for the TBT PLL, which is used without SSC
when a Type-C port is in the TBT alt mode, and it is known only once the
active PLL is selected, which for a Type-C port happens when enabling it.
With a mismatch the symbol timing generator drifts relative to the pixel
clock.

Select the Data M/N computed for the SSC disabled or enabled case
whenever the active port DPLL is selected.

v8: Split the DPLL hook and the fastset handling to separate patches
    (Chaitanya)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c       | 27 +++++++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_dp.h       |  1 +
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c |  4 ++++
 3 files changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 893629a810bbef8feac204f62f8319ee52e9008f..ca411a337672a0d54dd10eafe5f006f30778df33 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -4071,6 +4071,33 @@ static int intel_dp_cmp_u128(const u64 a[2], const u64 b[2])
 	return 0;
 }
 
+/* Set the active Data M/N from the SSC disabled (0) / enabled (1) variant */
+static void intel_dp_symbol_tg_set_mn(struct intel_dp_symbol_tg *tg, bool ssc_enabled)
+{
+	const struct intel_dp_symbol_tg_mn *mn = &tg->mn[ssc_enabled];
+
+	tg->data_m[0] = mn->data_m[0];
+	tg->data_m[1] = mn->data_m[1];
+	tg->data_n[0] = mn->data_n[0];
+	tg->data_n[1] = mn->data_n[1];
+}
+
+/*
+ * Select the Data M/N matching the SSC state of the active PLL, from the
+ * variants computed by intel_dp_compute_symbol_tg().
+ */
+void intel_dp_symbol_tg_select_mn(struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+	struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
+
+	if (!tg->enable)
+		return;
+
+	intel_dp_symbol_tg_set_mn(tg, intel_dpll_hw_state_ssc_enabled(display,
+								      &crtc_state->dpll_hw_state));
+}
+
 /* Compute the DP link layer (LL) symbol based timing generator parameters */
 int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 			       struct intel_crtc_state *crtc_state,
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 27e9bd7c40da12b811ec7a1902efb13f34969e25..0f92cf6ad0acd3307b9af662ac43043c63ec6fee 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -232,6 +232,7 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
 				  int dsc_slice_count,
 				  enum intel_output_format output_format,
 				  int link_bpp_x16, unsigned long bw_overhead_flags);
+void intel_dp_symbol_tg_select_mn(struct intel_crtc_state *crtc_state);
 int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 			       struct intel_crtc_state *crtc_state,
 			       const struct drm_connector_state *conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
index 2601c3b903984995d28ba37d84457ced49eba938..eca0189843e1449141f242afefaa38cf9b0940ac 100644
--- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
@@ -35,6 +35,7 @@
 #include "intel_display_utils.h"
 #include "intel_dkl_phy.h"
 #include "intel_dkl_phy_regs.h"
+#include "intel_dp.h"
 #include "intel_dpio_phy.h"
 #include "intel_dpll.h"
 #include "intel_dpll_mgr.h"
@@ -3314,6 +3315,9 @@ void icl_set_active_port_dpll(struct intel_crtc_state *crtc_state,
 
 	crtc_state->intel_dpll = port_dpll->pll;
 	crtc_state->dpll_hw_state = port_dpll->hw_state;
+
+	/* The DP symbol TG Data M/N depends on if the active PLL uses SSC */
+	intel_dp_symbol_tg_select_mn(crtc_state);
 }
 
 static void icl_update_active_dpll(struct intel_atomic_state *state,

-- 
2.25.1

