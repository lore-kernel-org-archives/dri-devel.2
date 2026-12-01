Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF4A606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FRKFevxy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3FFA10F994;
	Tue,  1 Dec 2026 14:42:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 291C410F98A;
 Tue,  1 Dec 2026 14:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796136173; x=1827672173;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=VdPciJvPQp6nDF21G/ICPGgA7HnY/jrnesOnbR5uPjo=;
 b=FRKFevxybFh0KoeTaThPSiWAogWLMPMskwbm5RU8qMNDUAOeqAqANmry
 G6iZKF8EZbOtSpLWhKhyOu6T163uALZenQIm10D25Rz2t5ARHm5DPLX3Z
 dKtkkV/pRx2CGy0YSXrpJpqFhw2N0UGs9n00AXb0031Op04R1UlDhNVGu
 JEsbeYhjYAvgyhhtl7OOxXC7nPUBdoDA3AiBC87YdiYSL4mKn1jyF8px6
 CkR1+dG3nlcNFgPqaei/TYC0xV0Q3w4eDRJwbXk9QwRsTf0PoJ85uU4b2
 ZxKNwsDTj24rValnY7/xZkbyrrc6jKWquYDE24IWpD7WipYdYi/Gwv011 g==;
X-CSE-ConnectionGUID: RBkpUg9KRcSKBSTCOXHbeQ==
X-CSE-MsgGUID: /npkta3ER9CNSVjmbvcZaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5085844"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5085844"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:52 -0800
X-CSE-ConnectionGUID: Ch1VWdogTfWSJpUSj2R2sQ==
X-CSE-MsgGUID: HdiD8USjR3eHBxnqaf8eog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13387811"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:42:51 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH 4/6] drm/displayid: add displayid_is_cta_block()
Date: Tue,  1 Dec 2026 16:42:29 +0200
Message-ID: <29c754d4995b469e5e624e09b66952f8eba0993f.1796136101.git.jani.nikula@intel.com>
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

Add separate helper for CTA because DATA_BLOCK_CTA ==
DATA_BLOCK_2_CTA_DISPLAY_ID. On the caller side, checking for both would
be redundant, but checking for only one would look wrong and would
perhaps deserve a comment. Having the helper improves clarity and has a
central place for the comment.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/drm_displayid.c          | 7 +++++++
 drivers/gpu/drm/drm_displayid_internal.h | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_displayid.c b/drivers/gpu/drm/drm_displayid.c
index 95ce292d971d..91cadc941dc2 100644
--- a/drivers/gpu/drm/drm_displayid.c
+++ b/drivers/gpu/drm/drm_displayid.c
@@ -245,3 +245,10 @@ bool displayid_is_block(const struct displayid_block *block,
 	else
 		return displayid_data_block_id_is_v2(data_block_id);
 }
+
+bool displayid_is_cta_block(const struct displayid_block *block,
+			    const struct displayid_iter *iter)
+{
+	/* Works for both DATA_BLOCK_CTA and DATA_BLOCK_2_CTA_DISPLAY_ID */
+	return displayid_is_block(block, iter, DATA_BLOCK_CTA);
+}
diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index b73eb6641fa8..4556f8496884 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -218,5 +218,7 @@ u8 displayid_primary_use(const struct displayid_iter *iter);
 bool displayid_is_block(const struct displayid_block *block,
 			const struct displayid_iter *iter,
 			enum displayid_data_block_id data_block_id);
+bool displayid_is_cta_block(const struct displayid_block *block,
+			    const struct displayid_iter *iter);
 
 #endif
-- 
2.47.3

