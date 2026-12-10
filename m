Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59554606A69F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMqQAgpD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 921DF1128F5;
	Thu, 10 Dec 2026 08:59:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02CE51128D3;
 Thu, 10 Dec 2026 08:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893159; x=1828429159;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=iZlzJBfy5mFnARW2UAtj1WjV+lG0F60mZztzOVOgVYs=;
 b=ZMqQAgpDrrvqz7ErzAJOLdxAF17eiZOZJc9apTLrb2vNEdPhmTMQpzi7
 +HqZOyXcw7MX873wzoSkK6naEOQtz7rcE6Xl10zpR1ou31qOX95u6NgOu
 Ay2jsAFXJMkXElBzlW6elqW5RhmLBjv2t6G1LvLzgJY1VAUCGuBZE89Yn
 244/1rH7KTwE5TVdH/cHHtvC6NR8MYNyCx2ZlRNhuopYbf0ddEaDSLSqy
 1+FpUrrn7Y3qNNxDosEjHG9idKUjtPTPIspZsky8hhPufaMVekwuq749W
 Fbixzrdpve1hf80WL8UYj88FFAdLKX3ADoWOyp9bNcafoC3AO1kwdy3TN A==;
X-CSE-ConnectionGUID: sz+wjFq7SQmJq/PeHiTNkQ==
X-CSE-MsgGUID: 1DDx+kc/SzWoJ4Dxy0PjVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5788903"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5788903"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:18 -0800
X-CSE-ConnectionGUID: fqlwBuitRYu4iJ/11yvSaQ==
X-CSE-MsgGUID: VzLej9oiRR6ZVQJk0kR9Kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15560277"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:15 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 3/6] drm/displayid: add displayid_is_block() for checking
 data block ids
Date: Thu, 10 Dec 2026 10:58:55 +0200
Message-ID: <99aed144ec343f7025862083685877c52ca56255.1796893097.git.jani.nikula@intel.com>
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
index 4c79e849bf6b..7c735b186d33 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -226,4 +226,8 @@ void displayid_iter_end(struct displayid_iter *iter);
 u8 displayid_version(const struct displayid_iter *iter);
 u8 displayid_primary_use(const struct displayid_iter *iter);
 
+bool displayid_is_block(const struct displayid_block *block,
+			const struct displayid_iter *iter,
+			enum displayid_data_block_id data_block_id);
+
 #endif
-- 
2.47.3

