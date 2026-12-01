Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23CC606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WE5dwlUw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4079110F9A6;
	Tue,  1 Dec 2026 14:43:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3119310F999;
 Tue,  1 Dec 2026 14:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796136181; x=1827672181;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=causwBfQOTJQK5MgrOpgLHRb2sxGjJ+Xaai6wCPR9Gs=;
 b=WE5dwlUwqFh74+i0DQf0SOz+0wh6pnZbxz8CGjjdGZkXMLc9HTLaISoA
 Y++DOGNEY/5L2hze0T77iJZBzoNQGIKJHHYqAayc2ISlKJlpETO89EhEn
 dF0K07NN3eXoh0fs9jWhU49TDMcD+bLEXmCMBPy5lJJbiCGSD+iwOgVyW
 LJND4/ttxrLqC4fyfzQl7hNH2FkGJVntlNpHboGnh16WZUEGK4hjimNIi
 AVthKICSewD4qSpaS6yf9MBMPLL2HVYgcftQXsOnmxiaYFA9xM6GTeu8F
 myF591s1YNTfro/YGUEo5goF4r2TuZ5c2x/04MhCUI3EIdAIlMIK8FQBA w==;
X-CSE-ConnectionGUID: XVpuFYSESfi2Jw/rHhs6wQ==
X-CSE-MsgGUID: zubNUKk7TfuIJD9B20rccA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5085890"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5085890"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:43:01 -0800
X-CSE-ConnectionGUID: MMs8V14gRBObAFj2yj6BSg==
X-CSE-MsgGUID: Oq+nX9ZDT068g0UXLTLgBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13387859"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:59 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH 6/6] drm/edid: use container_of_const() to get at the
 enclosing displayid struct
Date: Tue,  1 Dec 2026 16:42:31 +0200
Message-ID: <83a63743366ac41a2ed947b9d72f884b439a40be.1796136101.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796136101.git.jani.nikula@intel.com>
References: <cover.1796136101.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Directly casting from struct displayid_block to the more specific
displayid structs does work, but also allows arbitrary casting, and
currently also casts const away.

Use container_of_const() instead, keeping constness and actually
ensuring struct displayid_block is contained within the target struct.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_edid.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index f366997ee914..8b19ee73fcd4 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6745,8 +6745,8 @@ static void drm_get_monitor_range(struct drm_connector *connector,
 static void drm_parse_vesa_mso_data(struct drm_connector *connector,
 				    const struct displayid_block *block)
 {
-	struct displayid_vesa_vendor_specific_block *vesa =
-		(struct displayid_vesa_vendor_specific_block *)block;
+	const struct displayid_vesa_vendor_specific_block *vesa =
+		container_of_const(block, struct displayid_vesa_vendor_specific_block, base);
 	struct drm_display_info *info = &connector->display_info;
 
 	if (block->num_bytes < 3) {
@@ -7100,7 +7100,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 					  const struct displayid_block *block)
 {
-	struct displayid_detailed_timing_block *det = (struct displayid_detailed_timing_block *)block;
+	const struct displayid_detailed_timing_block *det =
+		container_of_const(block, struct displayid_detailed_timing_block, base);
 	int i;
 	int num_timings;
 	struct drm_display_mode *newmode;
@@ -7112,7 +7113,7 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 
 	num_timings = block->num_bytes / 20;
 	for (i = 0; i < num_timings; i++) {
-		struct displayid_detailed_timings_1 *timings = &det->timings[i];
+		const struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
 		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
 		if (!newmode)
@@ -7156,7 +7157,8 @@ static struct drm_display_mode *drm_mode_displayid_formula(struct drm_device *de
 static int add_displayid_formula_modes(struct drm_connector *connector,
 				       const struct displayid_block *block)
 {
-	const struct displayid_formula_timing_block *formula_block = (struct displayid_formula_timing_block *)block;
+	const struct displayid_formula_timing_block *formula_block =
+		container_of_const(block, struct displayid_formula_timing_block, base);
 	int num_timings;
 	struct drm_display_mode *newmode;
 	int num_modes = 0;
@@ -7762,7 +7764,8 @@ EXPORT_SYMBOL(drm_hdmi_vendor_infoframe_from_display_mode);
 static void drm_parse_tiled_block(struct drm_connector *connector,
 				  const struct displayid_block *block)
 {
-	const struct displayid_tiled_block *tile = (struct displayid_tiled_block *)block;
+	const struct displayid_tiled_block *tile =
+		container_of_const(block, struct displayid_tiled_block, base);
 	u16 w, h;
 	u8 tile_v_loc, tile_h_loc;
 	u8 num_v_tile, num_h_tile;
-- 
2.47.3

