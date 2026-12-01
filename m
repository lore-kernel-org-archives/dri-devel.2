Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E37606A329
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+BQ81KF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EAAB10F97F;
	Tue,  1 Dec 2026 14:42:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CA1710E49E;
 Tue,  1 Dec 2026 14:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796136165; x=1827672165;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=R+8Z6HBM1WrrTWtTytkXl2UEzd5eXXcPSf0dOmoOZd0=;
 b=e+BQ81KFbwfG80FYTE8YIrWnpOuns3u/tsztilREBdT8VKpioSyQNvn7
 AnhKQ05Y6FyjNlTSG/H05t0uOynPOSbcPcbWcHREvD4lG17ilF2qQxSx7
 GjLBR9bZi0oYHaMIuV7mMJ4verQh2f6Zfx+It8OnkRgsLV4hrltJRYl9b
 G/J1uMevKVK+2BFj2HSblZ8XuZoTWfxC8iHHWOMhT5Rs3HZ7Go0HM3vMz
 VCqL6jCjPHeI+Lz0FrmNRZfqDvylOTDdZyyRVdsfHcgYxBapY/mD6WzA7
 VezM42FD2eqrG0DGfxfNT+yh4JvQJBAvAGdsaEd0EQj6t922jiwta6bgI w==;
X-CSE-ConnectionGUID: 1QGVY024TdKb75OlYpG5yA==
X-CSE-MsgGUID: /EaRgZ3jTpeR8Gv/y8bxBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5015012"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5015012"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:40 -0800
X-CSE-ConnectionGUID: /1PfETg3RmKLyLdg3e6pAQ==
X-CSE-MsgGUID: tEIyWR/NT2GISaBD1NfMfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13494019"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH 1/6] drm/displayid: add displayid_block_rev() helper for block
 revision
Date: Tue,  1 Dec 2026 16:42:26 +0200
Message-ID: <2683940f77f29960e6e5af29800e689db9db88d9.1796136101.git.jani.nikula@intel.com>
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

The revision needs masking, add a helper to make the user side cleaner.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

This would be useful with e.g. [1], but better to not make it depend on
this as it needs backporting.

[1] https://lore.kernel.org/r/20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com
---
 drivers/gpu/drm/drm_displayid_internal.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index ef7e6c9bd4db..0557fe6a628f 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -97,12 +97,19 @@ struct displayid_header {
 	u8 ext_count;
 } __packed;
 
+#define DISPLAYID_BLOCK_REV_MASK		0x07
+
 struct displayid_block {
 	u8 tag;
-	u8 rev;
+	u8 rev;			/* see DISPLAYID_BLOCK_REV_MASK */
 	u8 num_bytes;
 } __packed;
 
+static inline int displayid_block_rev(const struct displayid_block *block)
+{
+	return block->rev & DISPLAYID_BLOCK_REV_MASK;
+}
+
 struct displayid_tiled_block {
 	struct displayid_block base;
 	u8 tile_cap;
-- 
2.47.3

