Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D64C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjHuTVAO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D56910FDE8;
	Thu, 24 Dec 2026 09:02:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 886ED10FDC0;
 Thu, 24 Dec 2026 09:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102961; x=1829638961;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=itO7hUERB4IyqN3yutL6ghzvumnqGWtOjl0i8yxwHw4=;
 b=OjHuTVAOjrcPfliRL5flJ1MjuY6SkQ4O104U5bSTwvc9+lPuJDp2s1pE
 KV60z3OSNzaVaG+xeC4Sa0KL2zlVap77+Pf+VwIdDXlWwWhW3cH2e/uFo
 LsZecgLjqe4rXRRjiIUhCfYqHRbW1Uy5hk/Hqcjc/mJQ0PsUjCiDoVGvF
 yUlp9bdYrDq1KWiR14J8qAk6iY7r004Atp1PnmTYbQQnlx8Fb7p73KBhQ
 /cfzOgAFqkTX5qTmSAgUuDR/RI2oY05McWHoZi1cJypJvyjpG040Z3fxx
 x6qg6cx6uIfDhsA7O8P3TbTMmrUIJPw+t75w6uqX1o+UrUXP1C33mMg/G A==;
X-CSE-ConnectionGUID: Kxys2LUQRMGQiFvvwGAr3w==
X-CSE-MsgGUID: Z164z+yBRS+gJyUuRPLyDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354355"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354355"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:41 -0800
X-CSE-ConnectionGUID: Y5bikOyzQ6umQZhB2E7BAA==
X-CSE-MsgGUID: oB3ylLyWRw2NtZvLcFaO1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274871"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:39 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:27:04 +0530
Subject: [PATCH v8 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-19-c193173c6215@intel.com>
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

Add the i915_dp_disable_symbol_tg debugfs file to the DP connectors, to
use the pixel based timing generator instead of the symbol based one for
the stream of that connector. This allows testing and falling back per
connector, for instance for a single MST stream or sink.

v6: The global knob was dropped (Jani N), see the enable patch
v8: Add the knob back as a per connector one, as it allows testing and
    falling back per connector (Chaitanya)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_debugfs.c | 3 +++
 drivers/gpu/drm/i915/display/intel_display_types.h   | 3 +++
 drivers/gpu/drm/i915/display/intel_dp.c              | 9 +++++++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
index 3289535650aa2a8126b6adae7567d1f0665ce29c..48c3b1ddae688ff0086a17508714b4c893ef9165 100644
--- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
+++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
@@ -1354,6 +1354,9 @@ void intel_connector_debugfs_add(struct intel_connector *connector)
 	    connector_type == DRM_MODE_CONNECTOR_eDP) {
 		debugfs_create_file("i915_joiner_force_enable", 0644, root,
 				    connector, &i915_joiner_fops);
+
+		debugfs_create_bool("i915_dp_disable_symbol_tg", 0644, root,
+				    &connector->dp.disable_symbol_tg);
 	}
 
 	if (connector_type == DRM_MODE_CONNECTOR_DSI ||
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 3551186b7d22de0a306b1290ef902d15acc47a9a..33f53df6c42f80b7e193deb03f66b9d93ddca4e9 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -558,6 +558,9 @@ struct intel_connector {
 		u8 dsc_throughput_quirk:1;
 		u8 dsc_decompression_enabled:1;
 
+		/* Debugfs knob: use the pixel based DP timing generator instead */
+		bool disable_symbol_tg;
+
 		struct {
 			struct {
 				int rgb_yuv444;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 0eaa10267ec3a384f6ac39edb5c2b931ec3a4d8d..5094c2a0cc14b4d66268cd4ca878613f2b27ef9a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1307,13 +1307,18 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 	return true;
 }
 
-/* The symbol based timing generator is used for 8b/10b MST and 128b/132b SST/MST */
+/*
+ * The symbol based timing generator is used for 8b/10b MST and 128b/132b
+ * SST/MST, unless disabled by the i915_dp_disable_symbol_tg connector debugfs
+ * knob.
+ */
 bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 			    bool is_mst, bool is_uhbr)
 {
 	struct intel_display *display = to_intel_display(connector);
 
-	return HAS_DP_SYMBOL_TG(display) && (is_mst || is_uhbr);
+	return HAS_DP_SYMBOL_TG(display) && !connector->dp.disable_symbol_tg &&
+		(is_mst || is_uhbr);
 }
 
 static int

-- 
2.25.1

