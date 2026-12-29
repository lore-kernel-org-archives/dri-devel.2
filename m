Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F437606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y+2twcEu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 262F010F735;
	Tue, 29 Dec 2026 15:44:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DEA910F73A;
 Tue, 29 Dec 2026 15:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559049; x=1830095049;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=h/uk7TCKCYlZSXBpCTZBWDMRAnOqKmP97GL0t1BN7QY=;
 b=Y+2twcEu0xwBMKwGRUNXShk3F38o7QnhbhYJt/DO/2uip8RJFsUpCjHa
 iPQ49Tw3BrbrGwAi/lmpBjuGZYXV+238a2GGFFlTXIVAhRu0Oax579PQh
 rPg4HMjBEaGyeUvpDEckOwMh3XroebrFQXMi0dqhA2WaBJ2WtHqkKF/eS
 4YqsNARMmrCNa8UWDQ/CFID0/JVMr4HhZHcmwmEL+3P7Ml9nDlntrvh6r
 w0oUJ8oNoeYmDnDTCLPQ7vZQATQl4TU5mlMVuCOPe2qv2qQ8yknHb3BiT
 JqvOUl5yiUdoK8J3tYc3xIUv/Qd2waTeeU8OdIiYpkKjYjELFhkcb2rx/ g==;
X-CSE-ConnectionGUID: 3bK3exGsSFelvtBhs8bfmA==
X-CSE-MsgGUID: 62Kpdy0YRXibeAOcYqNd3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429201"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429201"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:44:06 -0800
X-CSE-ConnectionGUID: 50Ou6urURUO/oJgRslIoLA==
X-CSE-MsgGUID: 6z/Mf+lgTt2W6GPqWdXYHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249508"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:44:04 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:46 +0530
Subject: [PATCH v11 12/19] drm/i915/dpll: Add a hook to query if a DPLL
 state has SSC enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-12-e306d093b529@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an is_ssc_enabled() DPLL manager hook and
intel_dpll_hw_state_ssc_enabled() to query if a DPLL state has SSC
enabled, implemented for the xe3plpd DPLLs. This is needed to select the
Data M/N of the DP symbol based timing generator matching the PLL used.

v8: Split from the Data M/N selection patch (Chaitanya)
v9: Document that the SSC state query is valid only on platforms whose
    DPLL manager tracks it, and warns otherwise (Sashiko)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c | 31 +++++++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_dpll_mgr.h |  2 ++
 2 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
index b28fa4785c60a7b0edc38a2fce54653ee92080bd..2601c3b903984995d28ba37d84457ced49eba938 100644
--- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
@@ -120,6 +120,7 @@ struct intel_dpll_mgr {
 			      const struct intel_dpll_hw_state *dpll_hw_state);
 	bool (*compare_hw_state)(const struct intel_dpll_hw_state *a,
 				 const struct intel_dpll_hw_state *b);
+	bool (*is_ssc_enabled)(const struct intel_dpll_hw_state *dpll_hw_state);
 };
 
 static void
@@ -4726,6 +4727,11 @@ static bool xe3plpd_compare_hw_state(const struct intel_dpll_hw_state *_a,
 	return intel_lt_phy_pll_compare_hw_state(a, b);
 }
 
+static bool xe3plpd_is_ssc_enabled(const struct intel_dpll_hw_state *dpll_hw_state)
+{
+	return dpll_hw_state->ltpll.ssc_enabled;
+}
+
 static const struct intel_dpll_mgr xe3plpd_pll_mgr = {
 	.dpll_info = xe3plpd_plls,
 	.compute_dplls = xe3plpd_compute_dplls,
@@ -4735,6 +4741,7 @@ static const struct intel_dpll_mgr xe3plpd_pll_mgr = {
 	.update_ref_clks = icl_update_dpll_ref_clks,
 	.dump_hw_state = xe3plpd_dump_hw_state,
 	.compare_hw_state = xe3plpd_compare_hw_state,
+	.is_ssc_enabled = xe3plpd_is_ssc_enabled,
 };
 
 enum intel_dpll_id dg2_port_to_pll_id(enum port port)
@@ -5107,6 +5114,30 @@ void intel_dpll_release(struct intel_atomic_state *state,
 	dpll_mgr->put_dplls(state, crtc);
 }
 
+/**
+ * intel_dpll_hw_state_ssc_enabled - check if a DPLL state has SSC enabled
+ * @display: intel_display device
+ * @dpll_hw_state: the DPLL state to check
+ *
+ * This must be called only on platforms whose DPLL manager tracks the SSC
+ * state, calling it on other platforms is a bug and triggers a warning.
+ *
+ * Returns:
+ * True if the DPLL state is for a DPLL with spread spectrum clocking enabled,
+ * false otherwise (also if the platform's DPLL manager doesn't track the SSC
+ * state, after warning about that).
+ */
+bool intel_dpll_hw_state_ssc_enabled(struct intel_display *display,
+				     const struct intel_dpll_hw_state *dpll_hw_state)
+{
+	const struct intel_dpll_mgr *dpll_mgr = display->dpll.mgr;
+
+	if (drm_WARN_ON_ONCE(display->drm, !dpll_mgr || !dpll_mgr->is_ssc_enabled))
+		return false;
+
+	return dpll_mgr->is_ssc_enabled(dpll_hw_state);
+}
+
 /**
  * intel_dpll_update_active - update the active DPLL for a CRTC/encoder
  * @state: atomic state
diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.h b/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
index f4b84733a58c420491e29313cc1265a9ceaea2f8..6a1d7786f07ef41bdd9bd70f554632e6ceafb7ec 100644
--- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
@@ -463,6 +463,8 @@ void intel_dpll_update_ref_clks(struct intel_display *display);
 void intel_dpll_readout_hw_state(struct intel_display *display);
 void intel_dpll_sanitize_state(struct intel_display *display);
 
+bool intel_dpll_hw_state_ssc_enabled(struct intel_display *display,
+				     const struct intel_dpll_hw_state *dpll_hw_state);
 void intel_dpll_dump_hw_state(struct intel_display *display,
 			      struct drm_printer *p,
 			      const struct intel_dpll_hw_state *dpll_hw_state);

-- 
2.25.1

