Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D38606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hzmhsDuj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A3811288E;
	Thu, 10 Dec 2026 08:14:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E6A910E15B;
 Thu, 10 Dec 2026 08:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796890482; x=1828426482;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=2ag4GbnuTljlXKYqDmxIX0k5ssmKCWuw+crQeaA+oDg=;
 b=hzmhsDujjnCFdY8obsIiSRUXkIHjrNHJfT1wD4k0mks95/TV93aoxohJ
 MtwethRLKkPigj9sIjZiSFljfvXxY6xJbly3RRPR821vmiN1Psc+YMXCc
 wR/X5A8ofLUnFAWtba9ec6aLd83D3XaDK3INqV9yaF9+bIao6IC6AT24p
 /4uW8nZXJVjC3lyvFYoClBDAFR6w1rQub1m6sOrckuWpfdATSh298iT8l
 Xca8amlPkgWASzqNv7/hLgFcag/sFGhEnKeIefcg0fnVgaZjF5dycJn56
 L0BvlKzorZgA9JksXmFXHDVovo8tSq5TVZ4hShhDO4aFntKBkDU0+jUNp A==;
X-CSE-ConnectionGUID: 2XnQOh3pRLyjlOwtfRDc/Q==
X-CSE-MsgGUID: XXZh+RClQ1iIPpJv3cZCNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5956587"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5956587"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:14:42 -0800
X-CSE-ConnectionGUID: MAai4OriQuOj8UKGs8zMAg==
X-CSE-MsgGUID: wax1qF6qRPKs/JDY/Np6aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15479110"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa006.jf.intel.com with ESMTP; 10 Dec 2026 00:14:39 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 10 Dec 2026 13:39:11 +0530
Subject: [PATCH v7 13/13] drm/i915/dp: Enable the DP symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-vlk-64036-dp-symbol-tg-v7-13-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable symbol TG for 8b/10b MST and 128b/132b SST/MST on the platforms
supporting it.

v6: dropped debugfs knob (Jani N)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_core.h  |  5 ++++
 .../gpu/drm/i915/display/intel_display_debugfs.c   |  3 ++
 drivers/gpu/drm/i915/display/intel_dp.c            | 32 ++++++++++------------
 3 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/gpu/drm/i915/display/intel_display_core.h
index 99fda50b0d1f397d54558fc3599dcb56e431fc36..b691fb12dd42f529e6c7610e7ca60bebcfadda86 100644
--- a/drivers/gpu/drm/i915/display/intel_display_core.h
+++ b/drivers/gpu/drm/i915/display/intel_display_core.h
@@ -398,6 +398,11 @@ struct intel_display {
 		u32 mmio_base;
 	} dsi;
 
+	struct {
+		/* Debugfs knob: use the pixel based DP timing generator instead */
+		bool disable_symbol_tg;
+	} dp;
+
 	struct {
 		const struct dram_info *info;
 	} dram;
diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
index 3289535650aa2a8126b6adae7567d1f0665ce29c..08e11700d4ea9b6b2b3c8d3045ab45ad8d29d076 100644
--- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
+++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
@@ -838,6 +838,9 @@ void intel_display_debugfs_register(struct intel_display *display)
 	debugfs_create_file("i915_fifo_underrun_reset", 0644, debugfs_root,
 			    display, &i915_fifo_underrun_reset_ops);
 
+	debugfs_create_bool("i915_dp_disable_symbol_tg", 0644, debugfs_root,
+			    &display->dp.disable_symbol_tg);
+
 	drm_debugfs_create_files(intel_display_debugfs_list,
 				 ARRAY_SIZE(intel_display_debugfs_list),
 				 debugfs_root, display->drm->primary);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index d812078de245a54e942f14cdc4d6a49f9bb6abd0..efcc704f18693c63b23f46bf00234162d4d3cba6 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1308,13 +1308,13 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 }
 
 /*
- * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
- * SST/MST, but only once all the pieces needed for that are in place, which is
- * done by a later patch.
+ * The symbol based timing generator is used for 8b/10b MST and 128b/132b
+ * SST/MST, unless disabled by the i915_dp_disable_symbol_tg debugfs knob.
  */
 bool intel_dp_use_symbol_tg(struct intel_display *display, bool is_mst, bool is_uhbr)
 {
-	return false;
+	return HAS_DP_SYMBOL_TG(display) && !display->dp.disable_symbol_tg &&
+		(is_mst || is_uhbr);
 }
 
 static int
@@ -4060,7 +4060,7 @@ int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 
 	/* MSO is only used with 8b/10b SST, where the symbol TG isn't used */
 	if (drm_WARN_ON(display->drm, crtc_state->splitter.enable))
-		return 0;
+		return -EINVAL;
 
 	ret = intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, connector,
 						       &dsc_slices, &link_bpp_x16);
@@ -4075,12 +4075,11 @@ int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 	hblank_cycles = cycles.hblank;
 	chunk_cycles = cycles.chunk;
 
-	if (!intel_dp_symbol_tg_cycles_in_range(&cycles)) {
-		drm_dbg_kms(display->drm,
-			    "LL symbol timings out of range (hactive %d, hblank %d, chunk %d), using pixel TG\n",
-			    hactive_cycles, hblank_cycles, chunk_cycles);
-		return 0;
-	}
+	/* The link config search already checked that the timings fit. */
+	if (drm_WARN(display->drm, !intel_dp_symbol_tg_cycles_in_range(&cycles),
+		     "LL symbol timings out of range (hactive %d, hblank %d, chunk %d)\n",
+		     hactive_cycles, hblank_cycles, chunk_cycles))
+		return -EINVAL;
 
 	if (is_uhbr) {
 		ch_num = 1568768;
@@ -4133,12 +4132,11 @@ int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
 				     (u64)ch_num * (ssc_num / ssc_gcd),
 				     data_n[ssc]);
 
-		if (intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0) {
-			drm_dbg_kms(display->drm,
-				    "LL symbol data M/N ratio exceeds 1.0 (SSC %s), using pixel TG\n",
-				    str_enabled_disabled(ssc));
-			return 0;
-		}
+		/* The link config search already checked that the stream fits. */
+		if (drm_WARN(display->drm, intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0,
+			     "LL symbol data M/N ratio exceeds 1.0 (SSC %s)\n",
+			     str_enabled_disabled(ssc)))
+			return -EINVAL;
 	}
 
 	tg->enable = true;

-- 
2.25.1

