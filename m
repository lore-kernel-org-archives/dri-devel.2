Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72381606A680
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8HXgYP8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B29AA10F90E;
	Mon, 14 Dec 2026 17:54:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB1A010EC3C;
 Mon, 14 Dec 2026 17:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797270857; x=1828806857;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LSdx3AJIy5U/vZMc0sjw136vp9TEGucwa3OGrirO7RQ=;
 b=L8HXgYP8gC9bxscWWGQpk9Fi2p6c5BUwt0TnnubG9KZ08tfbTcS3/6dO
 mik2EeapckuFPhFofZJeUbTReO6hVUnnfq8rOduAzJ4EMR57ACreiApHf
 XODzaClpWFyhEyCGUDMkfSLRnZkuzlcAS9Rqfy32dn689VhDjCw9M+k/T
 v/e7Nuv11Gm0yXI1UWBHAKm/aYXG8Y09kRy4k/0+hLivD7JyB+FLGfAID
 CFNEVjgLLYP9QjQfcgrxPwmxIVFEq0hW7q5Ka9BAhl6/oS0wvaKf23TAd
 Uq6PHlsrrGd/2URa7aU5odwj6gBWTuHes5KiySJOBU17wEN6XvzW05wZC Q==;
X-CSE-ConnectionGUID: zHyYD0T+SciXdXBsGr1aCQ==
X-CSE-MsgGUID: 9wlX3J9vSM296Bsr0Mym/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6209388"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6209388"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:16 -0800
X-CSE-ConnectionGUID: tZ6x9n3HQVONOJVMWcmrtQ==
X-CSE-MsgGUID: Vt1hT1D6QDenOG9/RtXC1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16638303"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:15 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH v3 1/6] drm/displayid: add displayid_block_rev() helper for
 block revision
Date: Mon, 14 Dec 2026 19:53:57 +0200
Message-ID: <01e65d84e24ffb825f4f45a01c550a97f527cbed.1797270804.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The revision needs masking, add a helper to make the user side
cleaner.

Convert displayid_parse_dynamic_video_timing() to use it, and drop the
extra check requiring the reserved bits to be zero.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

Could also convert changes from commit 8de994c733c0 ("drm/edid: Don't
mark DisplayID Type VII YCbCr 4:2:0 timings preferred") but that
requires a backmerge from Linus' tree to drm-misc-next.
---
 drivers/gpu/drm/drm_displayid_internal.h | 9 ++++++++-
 drivers/gpu/drm/drm_edid.c               | 7 +------
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index 4f1b3aaec62c..4e23e1497d34 100644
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
 struct displayid_product_id_block {
 	struct displayid_block base;
 	u8 vendor_id[3];
diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index bc50b80db3cc..d8e013354168 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6807,14 +6807,9 @@ displayid_parse_dynamic_video_timing(struct drm_connector *connector,
 	if (block->num_bytes != 9)
 		return;
 
-	/* Specification requires rev bits [7:1] to be zero */
-	if (block->rev & 0xFE)
-		return;
-
 	min_vfreq = dvt->min_vfreq;
 
-	/* rev bits [2:0] nonzero: max_vfreq is a 10-bit value */
-	if (block->rev & 0x07)
+	if (displayid_block_rev(block) > 0)
 		max_vfreq = dvt->max_vfreq_lo | ((u16)(dvt->max_vfreq_hi_flags & 0x3) << 8);
 	else
 		max_vfreq = dvt->max_vfreq_lo;
-- 
2.47.3

