Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6746460A260C
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6Nlmgh4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD848112903;
	Thu, 10 Dec 2026 08:59:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9207D1128D3;
 Thu, 10 Dec 2026 08:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893168; x=1828429168;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gzd0SNo3SJKUtLKIic27vJ88KF7tLp2biy9fPKhHjBc=;
 b=Z6Nlmgh4uGSD0UoYz4wdGECU5n1NbcaqzVvY/v5TE1/i0OM2aesDiCxK
 hgGTmVYLtachDJd57492MBfVrNvovo+LZwk0DcRhekO9cHGacqez2HsFJ
 MnKwOGJ5wtPBypDXooI4AnkvxlNcuHxNXzVo0MnAy8OK6m/vxFAMs/9bm
 reF53cQGpX/C+5G5AmijKtF+pOQVsJhu+u2plNiYkofRyZ+ueTqB+JwyW
 gBk9oR27MRFo7vKDU9FSiJZflDFbu9DfQyfDAsbHQhrlY0d1i1RuwyJI/
 LFwtRC5ceKywUqNJ6ZwviMO2Lf6CiMj9W/9k7J+I3Rk7s5OONgM7m9x81 w==;
X-CSE-ConnectionGUID: FHGrrVGrSnab2d92qTU3rg==
X-CSE-MsgGUID: j+SxFbNbRQuj5HKZmCnUaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884246"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884246"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:28 -0800
X-CSE-ConnectionGUID: wEWNsYGNSdqSi3z1nCV8HQ==
X-CSE-MsgGUID: PmttNHQ9SqyTjO5+8fKBKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15544033"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:27 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 5/6] drm/edid: use displayid_is_block() and
 displayid_is_cta_block()
Date: Thu, 10 Dec 2026 10:58:57 +0200
Message-ID: <ff8fb69d7f442d937cfaddea6a2b5fe5db9b2cdc.1796893097.git.jani.nikula@intel.com>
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
 drivers/gpu/drm/drm_edid.c | 41 +++++++++++---------------------------
 1 file changed, 12 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b57a193df391..b0bfcd283b2c 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -2798,15 +2798,6 @@ int drm_edid_get_product_id(const struct drm_edid *drm_edid,
 }
 EXPORT_SYMBOL(drm_edid_get_product_id);
 
-static bool displayid_is_product_id_block(const struct displayid_iter *iter,
-					  const struct displayid_block *block)
-{
-	return (displayid_version(iter) < DISPLAY_ID_STRUCTURE_VER_20 &&
-		block->tag == DATA_BLOCK_PRODUCT_ID) ||
-		(displayid_version(iter) == DISPLAY_ID_STRUCTURE_VER_20 &&
-		 block->tag == DATA_BLOCK_2_PRODUCT_ID);
-}
-
 /**
  * drm_edid_get_displayid_product_id - Get the vendor and product identification from DisplayID
  * @drm_edid: EDID
@@ -2831,7 +2822,8 @@ int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
 		const struct displayid_product_id_block *prod_id =
 			(struct displayid_product_id_block *)block;
 
-		if (!displayid_is_product_id_block(&iter, block))
+		if (!displayid_is_block(block, &iter, DATA_BLOCK_PRODUCT_ID) &&
+		    !displayid_is_block(block, &iter, DATA_BLOCK_2_PRODUCT_ID))
 			continue;
 
 		if (block->num_bytes < sizeof(*prod_id) - sizeof(prod_id->base))
@@ -4341,7 +4333,7 @@ static bool drm_edid_has_cta_extension(const struct drm_edid *drm_edid)
 	/* CEA blocks can also be found embedded in a DisplayID block */
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (block->tag == DATA_BLOCK_CTA) {
+		if (displayid_is_cta_block(block, &iter)) {
 			found = true;
 			break;
 		}
@@ -5227,7 +5219,7 @@ static const void *__cea_db_iter_displayid_next(struct cea_db_iter *iter)
 	const struct displayid_block *block;
 
 	displayid_iter_for_each(block, &iter->displayid_iter) {
-		if (block->tag != DATA_BLOCK_CTA)
+		if (!displayid_is_cta_block(block, &iter->displayid_iter))
 			continue;
 
 		/*
@@ -6873,7 +6865,7 @@ static void drm_update_mso(struct drm_connector *connector,
 
 	displayid_iter_edid_begin(drm_edid, &iter);
 	displayid_iter_for_each(block, &iter) {
-		if (block->tag == DATA_BLOCK_2_VENDOR_SPECIFIC)
+		if (displayid_is_block(block, &iter, DATA_BLOCK_2_VENDOR_SPECIFIC))
 			drm_parse_vesa_mso_data(connector, block);
 	}
 	displayid_iter_end(&iter);
@@ -6993,8 +6985,7 @@ static void update_displayid_info(struct drm_connector *connector,
 			base_section_header_processed = true;
 		}
 
-		if (displayid_version(&iter) == DISPLAY_ID_STRUCTURE_VER_20 &&
-		    block->tag == DATA_BLOCK_2_DISPLAY_PARAMETERS)
+		if (displayid_is_block(block, &iter, DATA_BLOCK_2_DISPLAY_PARAMETERS))
 			drm_displayid_parse_display_params(connector, block);
 	}
 	displayid_iter_end(&iter);
@@ -7259,11 +7250,11 @@ static int add_displayid_detailed_modes(struct drm_connector *connector,
 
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
@@ -7888,15 +7879,6 @@ static void drm_parse_tiled_block(struct drm_connector *connector,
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
@@ -7907,7 +7889,8 @@ static void _drm_update_tile_info(struct drm_connector *connector,
 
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

