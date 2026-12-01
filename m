Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958D3606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FfgOOlVi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05AA710F9A3;
	Tue,  1 Dec 2026 14:43:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6715010F992;
 Tue,  1 Dec 2026 14:42:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796136178; x=1827672178;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6ogcfUaWB2Ne2S923gF5y/Sywiyg4ZZboFnMg/2eKdw=;
 b=FfgOOlVi7J10NPoAQcJJOoVcCbBQgpnoSrdqi4yTKHEeM2v9IPqieRu6
 rxXoSdcIg7dyOREJ2aRp0rh8ozGZ/AbKnjPzds6q+yhgrN5puEKbSqll1
 qduLwtWe9ohNHS9WwAq1zwxfTNnmvz2v4sIgCIyjaKneE8PmBKIrSwgxa
 j7SKKunvx/I+2FRUAeH0wsbRUhZRoEQEJo5tSt4uv0WTbk770eWpZi7Jo
 uJwVbb/tT4yrLbZfNtqYVgFNoqGfmqV8/V1lOlri72iXzKUhjAK0CCMj7
 8PwTd+uUka1Clf2m+xVqUzsR/BKgnZ+5TVJp+O0GDpiV7W3ZT41rnHax3 g==;
X-CSE-ConnectionGUID: RNU4CewVRKanjAj+FpOYGA==
X-CSE-MsgGUID: RdixnWt5RZy43aXfn6Z7dA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4956318"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4956318"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:57 -0800
X-CSE-ConnectionGUID: rEN3O1e5Qn6iUM0GCQ+vyQ==
X-CSE-MsgGUID: adatZI1HS/6PlfXcV1yiDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13583175"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:55 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH 5/6] drm/edid: use displayid_is_block() and
 displayid_is_cta_block()
Date: Tue,  1 Dec 2026 16:42:30 +0200
Message-ID: <2a6f7a494a37cbdc3f438c71435224ff5e978df8.1796136101.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the DisplayID structure version aware data block checks. The checks
becomes stricter by checking the version in a few places.

drm_update_mso():
- DATA_BLOCK_2_VENDOR_SPECIFIC

add_displayid_detailed_modes():
- DATA_BLOCK_TYPE_1_DETAILED_TIMING
- DATA_BLOCK_2_TYPE_7_DETAILED_TIMING
- DATA_BLOCK_2_TYPE_9_FORMULA_TIMING
- DATA_BLOCK_2_TYPE_10_FORMULA_TIMING

Hopefully, the DisplayID in the wild don't actually have this messed
up. Fingers crossed.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_edid.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..f366997ee914 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -4278,7 +4278,7 @@ static bool drm_edid_has_cta_extension(const struct drm_edid *drm_edid)
 	/* CEA blocks can also be found embedded in a DisplayID block */
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (block->tag == DATA_BLOCK_CTA) {
+		if (displayid_is_cta_block(block, &iter)) {
 			found = true;
 			break;
 		}
@@ -5164,7 +5164,7 @@ static const void *__cea_db_iter_displayid_next(struct cea_db_iter *iter)
 	const struct displayid_block *block;
 
 	displayid_iter_for_each(block, &iter->displayid_iter) {
-		if (block->tag != DATA_BLOCK_CTA)
+		if (!displayid_is_cta_block(block, &iter->displayid_iter))
 			continue;
 
 		/*
@@ -6810,7 +6810,7 @@ static void drm_update_mso(struct drm_connector *connector,
 
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (block->tag == DATA_BLOCK_2_VENDOR_SPECIFIC)
+		if (displayid_is_block(block, &iter, DATA_BLOCK_2_VENDOR_SPECIFIC))
 			drm_parse_vesa_mso_data(connector, block);
 	}
 	displayid_iter_end(&iter);
@@ -6930,8 +6930,7 @@ static void update_displayid_info(struct drm_connector *connector,
 			base_section_header_processed = true;
 		}
 
-		if (displayid_version(&iter) == DISPLAY_ID_STRUCTURE_VER_20 &&
-		    block->tag == DATA_BLOCK_2_DISPLAY_PARAMETERS)
+		if (displayid_is_block(block, &iter, DATA_BLOCK_2_DISPLAY_PARAMETERS))
 			drm_displayid_parse_display_params(connector, block);
 	}
 	displayid_iter_end(&iter);
@@ -7194,11 +7193,11 @@ static int add_displayid_detailed_modes(struct drm_connector *connector,
 
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (block->tag == DATA_BLOCK_TYPE_1_DETAILED_TIMING ||
-		    block->tag == DATA_BLOCK_2_TYPE_7_DETAILED_TIMING)
+		if (displayid_is_block(block, &iter, DATA_BLOCK_TYPE_1_DETAILED_TIMING) ||
+		    displayid_is_block(block, &iter, DATA_BLOCK_2_TYPE_7_DETAILED_TIMING))
 			num_modes += add_displayid_detailed_1_modes(connector, block);
-		else if (block->tag == DATA_BLOCK_2_TYPE_9_FORMULA_TIMING ||
-			 block->tag == DATA_BLOCK_2_TYPE_10_FORMULA_TIMING)
+		else if (displayid_is_block(block, &iter, DATA_BLOCK_2_TYPE_9_FORMULA_TIMING) ||
+			 displayid_is_block(block, &iter, DATA_BLOCK_2_TYPE_10_FORMULA_TIMING))
 			num_modes += add_displayid_formula_modes(connector, block);
 	}
 	displayid_iter_end(&iter);
@@ -7823,15 +7822,6 @@ static void drm_parse_tiled_block(struct drm_connector *connector,
 	}
 }
 
-static bool displayid_is_tiled_block(const struct displayid_iter *iter,
-				     const struct displayid_block *block)
-{
-	return (displayid_version(iter) < DISPLAY_ID_STRUCTURE_VER_20 &&
-		block->tag == DATA_BLOCK_TILED_DISPLAY) ||
-		(displayid_version(iter) == DISPLAY_ID_STRUCTURE_VER_20 &&
-		 block->tag == DATA_BLOCK_2_TILED_DISPLAY_TOPOLOGY);
-}
-
 static void _drm_update_tile_info(struct drm_connector *connector,
 				  const struct drm_edid *drm_edid)
 {
@@ -7842,7 +7832,8 @@ static void _drm_update_tile_info(struct drm_connector *connector,
 
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (displayid_is_tiled_block(&iter, block))
+		if (displayid_is_block(block, &iter, DATA_BLOCK_TILED_DISPLAY) ||
+		    displayid_is_block(block, &iter, DATA_BLOCK_2_TILED_DISPLAY_TOPOLOGY))
 			drm_parse_tiled_block(connector, block);
 	}
 	displayid_iter_end(&iter);
-- 
2.47.3

