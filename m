Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BD8606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YMuOhiry
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD1210F017;
	Tue, 22 Dec 2026 18:31:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DF3110E56F;
 Tue, 22 Dec 2026 18:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964300; x=1829500300;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SUQh/Hm2gBRk7x5Orjnyv1uUf/wxQwBK6toV+3LM8Aw=;
 b=YMuOhiry97QzuSFyPP8al5x7Qf7wGrMRDkb1P9MNSuKFHPoRVzzgiHbA
 QxUGGUBALOsISqt2rhdD3hXA/fLIK0++7Jb/F/V9dR8ri43Hyo0lGKzfI
 3BQ9tb1Xor6RJ6DNbm5weZBpTAhdbwgNm8CoDSZLrAi6X6N7VYXji+dT2
 g9UTa5xgHdt40cVaupyRYsu97UPt2SfjtUkMmGBS5ik1bLezU3YoSML2x
 UPGU2v0wdSSFVxJHoZdWjeQoVXtt9NTuaBJx7qDPIO8qB8OhHadJ7eJ6d
 pzo+ACWtUTHvUdWZJel1FVNGhd3zMdxgxVrSzBsHrwyCQKTo5Gaunx4ij Q==;
X-CSE-ConnectionGUID: S88hMTIMSQ6gfxyFyx9LrA==
X-CSE-MsgGUID: tkhcLs7xS8Ce5W+2THM2ZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041073"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041073"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:40 -0800
X-CSE-ConnectionGUID: BubbckfRQBmoFyqy6NrgdQ==
X-CSE-MsgGUID: Sgxm0FpRQjaDH65orDzVrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16244017"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:38 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 07/20] drm/i915/alpm: Enable debugfs for DP2.1
Date: Wed, 23 Dec 2026 00:00:13 +0530
Message-ID: <20261222183110.3466923-8-animesh.manna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222183110.3466923-1-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable ALPM debug info through lobf debug info.

As LOBF debugfs entries are now created for both DP and eDP connectors,
rename i915_edp_lobf_debug/i915_edp_lobf_info to i915_lobf_debug/
i915_lobf_info. The connector type is already part of the debugfs path.

v2: cosmetic change. [Suraj]
v3: Use common api instead of DISPLAY_VER check in multiple places. [Jani]
v4: Add display-version check as it dropped for EDP.
v5:
- Rename debugfs entries to i915_lobf_debug/i915_lobf_info. [Jouni]
- Rebase on intel_alpm_source_supported() taking intel_dp and skip
  MST connectors as they have no fixed encoder.

Cc: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 31 ++++++++++++++---------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index a1d2e957a238..e17fdf1635c6 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -684,7 +684,7 @@ void intel_alpm_lobf_enable(const struct intel_crtc_state *new_crtc_state)
 	}
 }
 
-static int i915_edp_lobf_info_show(struct seq_file *m, void *data)
+static int i915_lobf_info_show(struct seq_file *m, void *data)
 {
 	struct intel_connector *connector = m->private;
 	struct intel_display *display = to_intel_display(connector);
@@ -718,10 +718,10 @@ static int i915_edp_lobf_info_show(struct seq_file *m, void *data)
 	return ret;
 }
 
-DEFINE_SHOW_ATTRIBUTE(i915_edp_lobf_info);
+DEFINE_SHOW_ATTRIBUTE(i915_lobf_info);
 
 static int
-i915_edp_lobf_debug_get(void *data, u64 *val)
+i915_lobf_debug_get(void *data, u64 *val)
 {
 	struct intel_connector *connector = data;
 	struct intel_dp *intel_dp = enc_to_intel_dp(connector->encoder);
@@ -732,7 +732,7 @@ i915_edp_lobf_debug_get(void *data, u64 *val)
 }
 
 static int
-i915_edp_lobf_debug_set(void *data, u64 val)
+i915_lobf_debug_set(void *data, u64 val)
 {
 	struct intel_connector *connector = data;
 	struct intel_dp *intel_dp = enc_to_intel_dp(connector->encoder);
@@ -742,8 +742,8 @@ i915_edp_lobf_debug_set(void *data, u64 val)
 	return 0;
 }
 
-DEFINE_SIMPLE_ATTRIBUTE(i915_edp_lobf_debug_fops,
-			i915_edp_lobf_debug_get, i915_edp_lobf_debug_set,
+DEFINE_SIMPLE_ATTRIBUTE(i915_lobf_debug_fops,
+			i915_lobf_debug_get, i915_lobf_debug_set,
 			"%llu\n");
 
 void intel_alpm_lobf_debugfs_add(struct intel_connector *connector)
@@ -751,15 +751,22 @@ void intel_alpm_lobf_debugfs_add(struct intel_connector *connector)
 	struct intel_display *display = to_intel_display(connector);
 	struct dentry *root = connector->base.debugfs_entry;
 
-	if (DISPLAY_VER(display) < 20 ||
-	    connector->base.connector_type != DRM_MODE_CONNECTOR_eDP)
+	if (DISPLAY_VER(display) < 20)
+		return;
+
+	if (connector->base.connector_type != DRM_MODE_CONNECTOR_eDP &&
+	    connector->base.connector_type != DRM_MODE_CONNECTOR_DisplayPort)
+		return;
+
+	if (connector->mst.dp ||
+	    !intel_alpm_source_supported(intel_attached_dp(connector)))
 		return;
 
-	debugfs_create_file("i915_edp_lobf_debug", 0644, root,
-			    connector, &i915_edp_lobf_debug_fops);
+	debugfs_create_file("i915_lobf_debug", 0644, root,
+			    connector, &i915_lobf_debug_fops);
 
-	debugfs_create_file("i915_edp_lobf_info", 0444, root,
-			    connector, &i915_edp_lobf_info_fops);
+	debugfs_create_file("i915_lobf_info", 0444, root,
+			    connector, &i915_lobf_info_fops);
 }
 
 void intel_alpm_disable(struct intel_dp *intel_dp)
-- 
2.43.0

