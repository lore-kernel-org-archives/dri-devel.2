Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D27606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CSKIYAd+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 265C310F93D;
	Mon, 14 Dec 2026 17:54:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4391A10F934;
 Mon, 14 Dec 2026 17:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797270889; x=1828806889;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WCiBIN/vYVirG8ZYnJVigbnBSrX3qhYCsDvy+lQ7Acs=;
 b=CSKIYAd+MT0hNrg9DIGKHrjp1i5tBsCerSFFQrA0FLMJea0L5igJOIOO
 tmksFMqi079t6Al/V0MJvmc3O7jAVfiq0k+dz1GM0qc8QtMmHGExOPF0c
 s2wh+Gq/CP/qZVIWdgeTa9W1S+mqFBfscB9RZsdpQtXO3kx1uEqjlMjmV
 uKp2k5O8GpK39vNy4JcTNJ3iNA33ZwCGay/qmhpZEHZdD8PYDeQN+4Gwe
 uO9hmxG9kXvxN1l0Y7uzi61n+z6pTItVFqPB8893OAru9FlK9dydo7D0J
 OlhjB9dGM+QbmuAEag+krk5nNM86OIWQezkjgwGYpM+ku+ri5YLOi96rt w==;
X-CSE-ConnectionGUID: xNoOrexFT72SWAj31zqGpw==
X-CSE-MsgGUID: OTT9EMDkT1a+Tc/Qd6XW+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6291333"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6291333"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:36 -0800
X-CSE-ConnectionGUID: DnrYvjH0Qwa9dnjBklb2hg==
X-CSE-MsgGUID: +QUZYJ7fSe28abqTftvfmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16521420"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:31 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH v3 4/6] drm/displayid: add displayid_is_cta_block()
Date: Mon, 14 Dec 2026 19:54:00 +0200
Message-ID: <3999b4b7243bb93b49040703ed264e6db17060ca.1797270804.git.jani.nikula@intel.com>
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
index 59fff48971cf..07ec5683d419 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -243,5 +243,7 @@ u8 displayid_primary_use(const struct displayid_iter *iter);
 bool displayid_is_block(const struct displayid_block *block,
 			const struct displayid_iter *iter,
 			enum displayid_data_block_id data_block_id);
+bool displayid_is_cta_block(const struct displayid_block *block,
+			    const struct displayid_iter *iter);
 
 #endif
-- 
2.47.3

