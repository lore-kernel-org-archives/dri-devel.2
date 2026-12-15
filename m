Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611EB606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=POOlg9IH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F39BB10FFCD;
	Tue, 15 Dec 2026 14:59:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0860210FFE4;
 Tue, 15 Dec 2026 14:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346750; x=1828882750;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DMFP7oz7G1Yw4MqqtbX9r2LeVPKxfdQ91f9EGVzD4ys=;
 b=POOlg9IHe3dtnG8MgK7uZFDSMKgOtI0akgc4cVtRGW6Fx0u4rT8N7QZS
 hPLOsgjoSesAYzkPOpF/PSJrqC5aa7Bl9zT/y+kvEZHaNbeRgxY3FLCVL
 1K64yBxKn19yMW4Y1CPMpNECxIGWnPNhGeDWPc346R7PG4Fik9wZt+Fu5
 ygMXfvBmyWl8gcoC1QJQ0la55UIfSGRZHzPmy/ov5GHJyJ6qUngf4Ul/P
 lHPWvNivh8Gp0YZifN1B9YGaKotGIOIJeTGzFlGVGt3VG4fanPyZa9atr
 jX2Rs9tcPwkHYTWMA5KO41A/4SB9lmabSEyE8pO3Ek/CW/SWkG7/uBtY/ w==;
X-CSE-ConnectionGUID: iLh8DlHkTXGTtbx4w7camQ==
X-CSE-MsgGUID: 6Xff8t3eTJKbQBA2p7fTXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283190"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283190"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:08 -0800
X-CSE-ConnectionGUID: pOhAh4BJQ9+DJsQPCzotLw==
X-CSE-MsgGUID: 5sjkOLqRRWuB4BOcn8tiJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282172"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:59:07 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 11/11] drm/i915/cursor: Expose the color pipeline
Date: Tue, 15 Dec 2026 20:05:58 +0530
Message-ID: <20261215143558.3437547-12-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose a color pipeline on the cursor plane for display version 12 and
newer, consisting of a 3x3 CSC followed by the tone mapper, which is
exposed as a multiplier.

The pipeline can only be set by an atomic commit. The legacy cursor
ioctls cannot set it, but keep one that is already set by taking the
slow path, see the previous patch.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color_pipeline.c | 10 +++++++++-
 drivers/gpu/drm/i915/display/intel_cursor.c         |  4 ++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
index adfe8536ab18..f7236fe40986 100644
--- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
+++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
@@ -52,6 +52,11 @@ static const enum intel_color_block sdr_plane_yuv_pipeline[] = {
 	INTEL_PLANE_CB_POST_CSC_LUT,
 };
 
+static const enum intel_color_block cursor_pipeline[] = {
+	INTEL_PLANE_CB_CSC_3X3,
+	INTEL_PLANE_CB_TM_MULTIPLIER,
+};
+
 static const u64 intel_plane_supported_csc_ff =
 		BIT(DRM_COLOROP_FM_YCBCR601_FULL_RGB) |
 		BIT(DRM_COLOROP_FM_YCBCR601_LIMITED_RGB) |
@@ -149,7 +154,10 @@ int _intel_color_pipeline_plane_init(struct drm_plane *plane, struct drm_prop_en
 	int ret = 0;
 	int i;
 
-	if (intel_color_plane_has_3dlut(display, pipe, to_intel_plane(plane)->id)) {
+	if (to_intel_plane(plane)->id == PLANE_CURSOR) {
+		pipeline = cursor_pipeline;
+		pipeline_len = ARRAY_SIZE(cursor_pipeline);
+	} else if (intel_color_plane_has_3dlut(display, pipe, to_intel_plane(plane)->id)) {
 		pipeline = xe3plpd_primary_plane_pipeline;
 		pipeline_len = ARRAY_SIZE(xe3plpd_primary_plane_pipeline);
 	} else if (icl_is_hdr_plane(display, to_intel_plane(plane)->id)) {
diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/drm/i915/display/intel_cursor.c
index 4f7ca5f4feba..fad4aa84db29 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor.c
+++ b/drivers/gpu/drm/i915/display/intel_cursor.c
@@ -14,6 +14,7 @@
 
 #include "intel_atomic.h"
 #include "intel_color.h"
+#include "intel_color_pipeline.h"
 #include "intel_crtc.h"
 #include "intel_cursor.h"
 #include "intel_cursor_regs.h"
@@ -1257,6 +1258,9 @@ intel_cursor_plane_create(struct intel_display *display,
 	drm_plane_create_blend_mode_property(&cursor->base,
 					     BIT(DRM_MODE_BLEND_PREMULTI));
 
+	if (DISPLAY_VER(display) >= 12)
+		intel_color_pipeline_plane_init(&cursor->base, pipe);
+
 	zpos = DISPLAY_RUNTIME_INFO(display)->num_sprites[pipe] + 1;
 	drm_plane_create_zpos_immutable_property(&cursor->base, zpos);
 
-- 
2.50.1

