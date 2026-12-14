Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCE5606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MtSzGcds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E3EB10F93A;
	Mon, 14 Dec 2026 17:54:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A15410F92A;
 Mon, 14 Dec 2026 17:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797270882; x=1828806882;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AyUGZ0K/brraSHVmOARlmZ2TrvDR4QXkGcTTh1kFycs=;
 b=MtSzGcdssplxEOTXtiF/dJ9zS7XgRmT6XJal14v5YplsxjL68bD+IrQ1
 oO4tn7Sadedf0t7gljuwZhtqxn6ezM1A4waK/tOna4OUgY+95xcUpwpn+
 h+hftSwKstNSsh19zDv4pa9G5/Mwe5fZLIVEGzb6CuBv0rtTBK5S9Vts5
 sDGpR4APlbVB0ARM/i3ijZIt8W4gCe+bvppkrsiZK0RHfG1xthgl9xogl
 Dcl0pN+hj7e/3SmFLmj0dkFY6uJ4j37aW62NevqLHQyrrqLWxlypCsTJt
 8rT7SkhZW7S5xR8DZzVglgfn5PGTK5E0IDhTpWBlJCheua1+BKNGFK4Ub A==;
X-CSE-ConnectionGUID: jqCiaEQzRdSzJV8yKXQhEQ==
X-CSE-MsgGUID: 5AYtYYY0S9yVCJGfvGBBfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6328741"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6328741"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:41 -0800
X-CSE-ConnectionGUID: KZ/GSBdRSBuW9ODzZ+X4KA==
X-CSE-MsgGUID: 6sS5CnykTqWnirYW00navA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16644531"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:40 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH v3 6/6] drm/edid: use container_of_const() to get at the
 enclosing displayid struct
Date: Mon, 14 Dec 2026 19:54:02 +0200
Message-ID: <c0308de713c08d6e47a1b92f4eb8d14588a7ffc0.1797270804.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797270804.git.jani.nikula@intel.com>
References: <cover.1797270804.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Directly casting from struct displayid_block to the more specific
displayid structs does work, but also allows arbitrary casting, and
currently also casts const away.

Use container_of_const() instead, keeping constness and actually
ensuring struct displayid_block is contained within the target struct.

v3:
- Also convert struct displayid_dynamic_video_timing_block
- Also convert struct displayid_display_params_block (Sashiko)

v2:
- Also convert struct displayid_product_id_block
- Use typeof(*ptr)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_edid.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index c0f9fceea749..2d19f4cd1dd8 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -2820,7 +2820,7 @@ int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
 		const struct displayid_product_id_block *prod_id =
-			(struct displayid_product_id_block *)block;
+			container_of_const(block, typeof(*prod_id), base);
 
 		if (!displayid_is_block(block, &iter, DATA_BLOCK_PRODUCT_ID) &&
 		    !displayid_is_block(block, &iter, DATA_BLOCK_2_PRODUCT_ID))
@@ -6779,7 +6779,7 @@ displayid_parse_dynamic_video_timing(struct drm_connector *connector,
 				     const struct displayid_block *block)
 {
 	const struct displayid_dynamic_video_timing_block *dvt =
-		(const struct displayid_dynamic_video_timing_block *)block;
+		container_of_const(block, typeof(*dvt), base);
 	struct drm_display_info *info = &connector->display_info;
 	u16 min_vfreq, max_vfreq;
 
@@ -6851,8 +6851,8 @@ static void drm_get_monitor_range(struct drm_connector *connector,
 static void drm_parse_vesa_mso_data(struct drm_connector *connector,
 				    const struct displayid_block *block)
 {
-	struct displayid_vesa_vendor_specific_block *vesa =
-		(struct displayid_vesa_vendor_specific_block *)block;
+	const struct displayid_vesa_vendor_specific_block *vesa =
+		container_of_const(block, typeof(*vesa), base);
 	struct drm_display_info *info = &connector->display_info;
 
 	if (block->num_bytes < 3) {
@@ -6987,9 +6987,9 @@ static void
 drm_displayid_parse_display_params(struct drm_connector *connector,
 				   const struct displayid_block *block)
 {
-	struct drm_display_info *info = &connector->display_info;
 	const struct displayid_display_params_block *params =
-		(const struct displayid_display_params_block *)block;
+		container_of_const(block, typeof(*params), base);
+	struct drm_display_info *info = &connector->display_info;
 	u8 tech;
 
 	if (block->num_bytes < sizeof(*params) - sizeof(params->base)) {
@@ -7206,7 +7206,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 					  const struct displayid_block *block)
 {
-	struct displayid_detailed_timing_block *det = (struct displayid_detailed_timing_block *)block;
+	const struct displayid_detailed_timing_block *det =
+		container_of_const(block, typeof(*det), base);
 	int i;
 	int num_timings;
 	struct drm_display_mode *newmode;
@@ -7218,7 +7219,7 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 
 	num_timings = block->num_bytes / 20;
 	for (i = 0; i < num_timings; i++) {
-		struct displayid_detailed_timings_1 *timings = &det->timings[i];
+		const struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
 		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
 						      block->rev & 0x7);
@@ -7263,7 +7264,8 @@ static struct drm_display_mode *drm_mode_displayid_formula(struct drm_device *de
 static int add_displayid_formula_modes(struct drm_connector *connector,
 				       const struct displayid_block *block)
 {
-	const struct displayid_formula_timing_block *formula_block = (struct displayid_formula_timing_block *)block;
+	const struct displayid_formula_timing_block *formula_block =
+		container_of_const(block, typeof(*formula_block), base);
 	int num_timings;
 	struct drm_display_mode *newmode;
 	int num_modes = 0;
@@ -7869,7 +7871,8 @@ EXPORT_SYMBOL(drm_hdmi_vendor_infoframe_from_display_mode);
 static void drm_parse_tiled_block(struct drm_connector *connector,
 				  const struct displayid_block *block)
 {
-	const struct displayid_tiled_block *tile = (struct displayid_tiled_block *)block;
+	const struct displayid_tiled_block *tile =
+		container_of_const(block, typeof(*tile), base);
 	u16 w, h;
 	u8 tile_v_loc, tile_h_loc;
 	u8 num_v_tile, num_h_tile;
-- 
2.47.3

