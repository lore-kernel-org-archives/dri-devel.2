Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A391A606A334
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gef73jBG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 142AA1128E8;
	Thu, 10 Dec 2026 08:59:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 092031128ED;
 Thu, 10 Dec 2026 08:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893174; x=1828429174;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=u7nLFsGtqeUmz0KG5BBQObA+/p10n5mbI4luFfPimZ4=;
 b=gef73jBGLX4L26TOLUPdr9G5OMNDHKRGbpaTllGlhvCxekqrPLpeZynG
 ESBWURUkYiIf5UV8o0FeLwb4HnJi9kL3ifj2Hq5BpCpX8+JMXyb2JCwFb
 F2ZaBNh43BIc51tRklGxpTLuWGNq8Esv/NmKH1pLtrTj3twM+fZNsVICa
 rxZHwx+Yz+qfWDAvADaqcMHdj3OLvwxg2wgvWgK9EJfKgf0i3D6LsV4+F
 9AJFrYgr1YEDhO8oXEVJyQlojgbRg1esMHC+qt7VlREFFg1+9OmTEXq35
 V2jMVinhfw8J1z36qAw/1Kn1/Szo9wx9VspXkQWJScFhrqdekmnbGRsat g==;
X-CSE-ConnectionGUID: kO3vbP9pT9SpVNzL4gsQ7A==
X-CSE-MsgGUID: QSAXxRjpQ266It5S5pPUAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5811758"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5811758"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:33 -0800
X-CSE-ConnectionGUID: Q6HxZTsJT0GxRfyaMpisNg==
X-CSE-MsgGUID: C4BDhjPzSfCVIUwvesnzMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17481460"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:31 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 6/6] drm/edid: use container_of_const() to get at the
 enclosing displayid struct
Date: Thu, 10 Dec 2026 10:58:58 +0200
Message-ID: <4a6f78de8d55d054befa95244c567454e221aa8c.1796893097.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796893097.git.jani.nikula@intel.com>
References: <cover.1796893097.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v2:
- Also convert struct displayid_product_id_block
- Use typeof(*ptr)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_edid.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b0bfcd283b2c..6292f8c3fb59 100644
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
@@ -6800,8 +6800,8 @@ static void drm_get_monitor_range(struct drm_connector *connector,
 static void drm_parse_vesa_mso_data(struct drm_connector *connector,
 				    const struct displayid_block *block)
 {
-	struct displayid_vesa_vendor_specific_block *vesa =
-		(struct displayid_vesa_vendor_specific_block *)block;
+	const struct displayid_vesa_vendor_specific_block *vesa =
+		container_of_const(block, typeof(*vesa), base);
 	struct drm_display_info *info = &connector->display_info;
 
 	if (block->num_bytes < 3) {
@@ -7156,7 +7156,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 					  const struct displayid_block *block)
 {
-	struct displayid_detailed_timing_block *det = (struct displayid_detailed_timing_block *)block;
+	const struct displayid_detailed_timing_block *det =
+		container_of_const(block, typeof(*det), base);
 	int i;
 	int num_timings;
 	struct drm_display_mode *newmode;
@@ -7168,7 +7169,7 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 
 	num_timings = block->num_bytes / 20;
 	for (i = 0; i < num_timings; i++) {
-		struct displayid_detailed_timings_1 *timings = &det->timings[i];
+		const struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
 		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
 						      block->rev & 0x7);
@@ -7213,7 +7214,8 @@ static struct drm_display_mode *drm_mode_displayid_formula(struct drm_device *de
 static int add_displayid_formula_modes(struct drm_connector *connector,
 				       const struct displayid_block *block)
 {
-	const struct displayid_formula_timing_block *formula_block = (struct displayid_formula_timing_block *)block;
+	const struct displayid_formula_timing_block *formula_block =
+		container_of_const(block, typeof(*formula_block), base);
 	int num_timings;
 	struct drm_display_mode *newmode;
 	int num_modes = 0;
@@ -7819,7 +7821,8 @@ EXPORT_SYMBOL(drm_hdmi_vendor_infoframe_from_display_mode);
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

