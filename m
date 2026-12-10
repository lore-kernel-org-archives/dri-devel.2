Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D01606A68C
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ow/bSrNW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D659911290E;
	Thu, 10 Dec 2026 08:59:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BFA310E81F;
 Thu, 10 Dec 2026 08:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893153; x=1828429153;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=33xN0jOKKjgXZqADmq1s3gkRBbr0Ca3siXh4DH6zTfY=;
 b=Ow/bSrNWbqlb7APYinXRSyIsIf/oPlTcaTVAZQvt6msF6gAmBJsx2ZZo
 oXS0YGQyQb4OrP73M/p+p2SHHSTCkLiIYIxK0yE5/YxEcCDMPK8VtA5Lu
 JH/z1IwSkOxV4bherY8IwcK34mldczul4ui0/uenZetTIWNJG9zH7owmO
 alVAC83YFmA63gjDJG4zkeYE8J+lb5ZTWYMXexRgjF3yH91ZmeeINTYj7
 i1whleVnQ8SL/veOapx1UK1VvnfwfvmStm11MGkTU3+67DenEdXe4IWly
 mkuhEjeqlKe3mi26br3wGCM4LYQw+5KRqQar5ohLVqLZWV2QRKhmncUvs g==;
X-CSE-ConnectionGUID: Vdx4sOoXTWKDgmlnrAB7Mg==
X-CSE-MsgGUID: Oe7EtlmLSki1HkQGbPKKnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884213"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884213"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:13 -0800
X-CSE-ConnectionGUID: ED+sFb8QTyubpur8FQwX4A==
X-CSE-MsgGUID: Vnap3rZpRiuFIfehlnTcTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15543975"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:12 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 2/6] drm/displayid: convert data block ids to enum
 displayid_data_block_id
Date: Thu, 10 Dec 2026 10:58:54 +0200
Message-ID: <25124fd208213e692d62f09f46202a605a69a01e.1796893097.git.jani.nikula@intel.com>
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It'll be helpful for the subsequent changes to have the data block ids
grouped in an enum.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

Review tip: git show --color-words
---
 drivers/gpu/drm/drm_displayid_internal.h | 76 ++++++++++++------------
 1 file changed, 39 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index e47c2289ddc8..4c79e849bf6b 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -33,42 +33,44 @@ struct drm_edid;
 /* DisplayID Structure versions */
 #define DISPLAY_ID_STRUCTURE_VER_20		0x20
 
-/* DisplayID Structure v1r2 Data Blocks */
-#define DATA_BLOCK_PRODUCT_ID			0x00
-#define DATA_BLOCK_DISPLAY_PARAMETERS		0x01
-#define DATA_BLOCK_COLOR_CHARACTERISTICS	0x02
-#define DATA_BLOCK_TYPE_1_DETAILED_TIMING	0x03
-#define DATA_BLOCK_TYPE_2_DETAILED_TIMING	0x04
-#define DATA_BLOCK_TYPE_3_SHORT_TIMING		0x05
-#define DATA_BLOCK_TYPE_4_DMT_TIMING		0x06
-#define DATA_BLOCK_VESA_TIMING			0x07
-#define DATA_BLOCK_CEA_TIMING			0x08
-#define DATA_BLOCK_VIDEO_TIMING_RANGE		0x09
-#define DATA_BLOCK_PRODUCT_SERIAL_NUMBER	0x0a
-#define DATA_BLOCK_GP_ASCII_STRING		0x0b
-#define DATA_BLOCK_DISPLAY_DEVICE_DATA		0x0c
-#define DATA_BLOCK_INTERFACE_POWER_SEQUENCING	0x0d
-#define DATA_BLOCK_TRANSFER_CHARACTERISTICS	0x0e
-#define DATA_BLOCK_DISPLAY_INTERFACE		0x0f
-#define DATA_BLOCK_STEREO_DISPLAY_INTERFACE	0x10
-#define DATA_BLOCK_TILED_DISPLAY		0x12
-#define DATA_BLOCK_VENDOR_SPECIFIC		0x7f
-#define DATA_BLOCK_CTA				0x81
-
-/* DisplayID Structure v2r0 Data Blocks */
-#define DATA_BLOCK_2_PRODUCT_ID			0x20
-#define DATA_BLOCK_2_DISPLAY_PARAMETERS		0x21
-#define DATA_BLOCK_2_TYPE_7_DETAILED_TIMING	0x22
-#define DATA_BLOCK_2_TYPE_8_ENUMERATED_TIMING	0x23
-#define DATA_BLOCK_2_TYPE_9_FORMULA_TIMING	0x24
-#define DATA_BLOCK_2_DYNAMIC_VIDEO_TIMING	0x25
-#define DATA_BLOCK_2_DISPLAY_INTERFACE_FEATURES	0x26
-#define DATA_BLOCK_2_STEREO_DISPLAY_INTERFACE	0x27
-#define DATA_BLOCK_2_TILED_DISPLAY_TOPOLOGY	0x28
-#define DATA_BLOCK_2_CONTAINER_ID		0x29
-#define DATA_BLOCK_2_TYPE_10_FORMULA_TIMING	0x2a
-#define DATA_BLOCK_2_VENDOR_SPECIFIC		0x7e
-#define DATA_BLOCK_2_CTA_DISPLAY_ID		0x81
+enum displayid_data_block_id {
+	/* DisplayID Structure v1r2 Data Blocks */
+	DATA_BLOCK_PRODUCT_ID			= 0x00,
+	DATA_BLOCK_DISPLAY_PARAMETERS		= 0x01,
+	DATA_BLOCK_COLOR_CHARACTERISTICS	= 0x02,
+	DATA_BLOCK_TYPE_1_DETAILED_TIMING	= 0x03,
+	DATA_BLOCK_TYPE_2_DETAILED_TIMING	= 0x04,
+	DATA_BLOCK_TYPE_3_SHORT_TIMING		= 0x05,
+	DATA_BLOCK_TYPE_4_DMT_TIMING		= 0x06,
+	DATA_BLOCK_VESA_TIMING			= 0x07,
+	DATA_BLOCK_CEA_TIMING			= 0x08,
+	DATA_BLOCK_VIDEO_TIMING_RANGE		= 0x09,
+	DATA_BLOCK_PRODUCT_SERIAL_NUMBER	= 0x0a,
+	DATA_BLOCK_GP_ASCII_STRING		= 0x0b,
+	DATA_BLOCK_DISPLAY_DEVICE_DATA		= 0x0c,
+	DATA_BLOCK_INTERFACE_POWER_SEQUENCING	= 0x0d,
+	DATA_BLOCK_TRANSFER_CHARACTERISTICS	= 0x0e,
+	DATA_BLOCK_DISPLAY_INTERFACE		= 0x0f,
+	DATA_BLOCK_STEREO_DISPLAY_INTERFACE	= 0x10,
+	DATA_BLOCK_TILED_DISPLAY		= 0x12,
+	DATA_BLOCK_VENDOR_SPECIFIC		= 0x7f,
+	DATA_BLOCK_CTA				= 0x81,
+
+	/* DisplayID Structure v2r0 Data Blocks */
+	DATA_BLOCK_2_PRODUCT_ID			= 0x20,
+	DATA_BLOCK_2_DISPLAY_PARAMETERS		= 0x21,
+	DATA_BLOCK_2_TYPE_7_DETAILED_TIMING	= 0x22,
+	DATA_BLOCK_2_TYPE_8_ENUMERATED_TIMING	= 0x23,
+	DATA_BLOCK_2_TYPE_9_FORMULA_TIMING	= 0x24,
+	DATA_BLOCK_2_DYNAMIC_VIDEO_TIMING	= 0x25,
+	DATA_BLOCK_2_DISPLAY_INTERFACE_FEATURES	= 0x26,
+	DATA_BLOCK_2_STEREO_DISPLAY_INTERFACE	= 0x27,
+	DATA_BLOCK_2_TILED_DISPLAY_TOPOLOGY	= 0x28,
+	DATA_BLOCK_2_CONTAINER_ID		= 0x29,
+	DATA_BLOCK_2_TYPE_10_FORMULA_TIMING	= 0x2a,
+	DATA_BLOCK_2_VENDOR_SPECIFIC		= 0x7e,
+	DATA_BLOCK_2_CTA_DISPLAY_ID		= 0x81,
+};
 
 /* DisplayID Structure v1r2 Product Type */
 #define PRODUCT_TYPE_EXTENSION			0
@@ -100,7 +102,7 @@ struct displayid_header {
 #define DISPLAYID_BLOCK_REV_MASK		0x07
 
 struct displayid_block {
-	u8 tag;
+	u8 tag;			/* see enum displayid_data_block_id */
 	u8 rev;			/* see DISPLAYID_BLOCK_REV_MASK */
 	u8 num_bytes;
 } __packed;
-- 
2.47.3

