Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8216606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aCfEXePr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1100D10F92D;
	Mon, 14 Dec 2026 17:55:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 066EA10F92D;
 Mon, 14 Dec 2026 17:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797270895; x=1828806895;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7kipl3Uj+cGXjYmHCjC/ZBBAvvFgIFqDauWHJKwFxGk=;
 b=aCfEXePr7Vy5c9zAtglbkAqWJigO2Wn7b+y8DrJIWXWM6nfQmfVzPS5f
 XAcNvqI5BXC08RcFfieiZhUcYqEbqvZ2YylLl4FRESkLEgyr6t2PI0Pef
 6IBScRJUnvdadDqdD/tRDSkeAPTUzSi29FKxlSOKtpTBZHd/Bw/B+cprj
 TWJBxNaS6LT+pUCqmtXJiLl6ymV3Y7Hmr6+2ErCJLkCxQn3sz1hgszMDy
 N3M6tvSynQJVCmjHHCYRfFEl/VDf8SWMWjZlchOFpyOJxswGXfGhob53d
 zq9dgkfaNZSPD9WG9ds1/7I10UTYdsoWriKxSnXeRyTgSMN+MPd5xzFKk g==;
X-CSE-ConnectionGUID: tWUzoa3cRp2+Jp7psnR9zA==
X-CSE-MsgGUID: zDOzknimTq2UWMTTLo9eUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6291325"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6291325"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:29 -0800
X-CSE-ConnectionGUID: YMkYvv6bT1y1M6Yi7Pwv/w==
X-CSE-MsgGUID: Pyf/TJupSZCh81GGOI0VsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16521408"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:27 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH v3 3/6] drm/displayid: add displayid_is_block() for checking
 data block ids
Date: Mon, 14 Dec 2026 19:53:59 +0200
Message-ID: <efc11c394a6f3335b2dbe8d79528955699ed6f9b.1797270804.git.jani.nikula@intel.com>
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

The data block ids are DisplayID structure version specific. Add a
structure version aware helper for checking block ids.

There's a small catch here as DATA_BLOCK_CTA ==
DATA_BLOCK_2_CTA_DISPLAY_ID, so it'll match for both structure versions.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_displayid.c          | 43 ++++++++++++++++++++++++
 drivers/gpu/drm/drm_displayid_internal.h |  4 +++
 2 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/drm_displayid.c b/drivers/gpu/drm/drm_displayid.c
index 58d0bb6d2676..95ce292d971d 100644
--- a/drivers/gpu/drm/drm_displayid.c
+++ b/drivers/gpu/drm/drm_displayid.c
@@ -202,3 +202,46 @@ u8 displayid_primary_use(const struct displayid_iter *iter)
 {
 	return iter->primary_use;
 }
+
+static bool displayid_data_block_id_is_v1(enum displayid_data_block_id data_block_id)
+{
+	switch (data_block_id) {
+	case DATA_BLOCK_PRODUCT_ID ... DATA_BLOCK_TILED_DISPLAY:
+	case DATA_BLOCK_VENDOR_SPECIFIC:
+	case DATA_BLOCK_CTA:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool displayid_data_block_id_is_v2(enum displayid_data_block_id data_block_id)
+{
+	switch (data_block_id) {
+	case DATA_BLOCK_2_PRODUCT_ID ... DATA_BLOCK_2_TYPE_10_FORMULA_TIMING:
+	case DATA_BLOCK_2_VENDOR_SPECIFIC:
+	case DATA_BLOCK_2_CTA_DISPLAY_ID:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/*
+ * Return true if the block is data_block_id, taking DisplayID structure version
+ * from iter into account.
+ *
+ * This needs to be aware that DATA_BLOCK_CTA == DATA_BLOCK_2_CTA_DISPLAY_ID.
+ */
+bool displayid_is_block(const struct displayid_block *block,
+			const struct displayid_iter *iter,
+			enum displayid_data_block_id data_block_id)
+{
+	if (block->tag != data_block_id)
+		return false;
+
+	if (displayid_version(iter) < DISPLAY_ID_STRUCTURE_VER_20)
+		return displayid_data_block_id_is_v1(data_block_id);
+	else
+		return displayid_data_block_id_is_v2(data_block_id);
+}
diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index c6c37a116f56..59fff48971cf 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -240,4 +240,8 @@ void displayid_iter_end(struct displayid_iter *iter);
 u8 displayid_version(const struct displayid_iter *iter);
 u8 displayid_primary_use(const struct displayid_iter *iter);
 
+bool displayid_is_block(const struct displayid_block *block,
+			const struct displayid_iter *iter,
+			enum displayid_data_block_id data_block_id);
+
 #endif
-- 
2.47.3

