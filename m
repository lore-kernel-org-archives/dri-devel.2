Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2C1606A680
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HVuNaZ36
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86D981128EE;
	Thu, 10 Dec 2026 08:59:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C82881128FB;
 Thu, 10 Dec 2026 08:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893165; x=1828429165;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=cnMRwcj7ZQ7nv5Cf5Km15DTYKkfCy0GytEVamuVgH/o=;
 b=HVuNaZ36Gg77zT3jhiwf5UshyC9SmxCrZC41mWTQqrWgd3DNBsFpj3XW
 dqft1zXW4JSKuIaeCE5k9dt7Bn/tdsFY+T3txS07NcPD/JOP0r0eNh8j0
 s3Cy+ageW/JidOVL0zmxD++0Hpgsj/FmpjAt7vN4w4Urw9hedsk9xbszd
 zZR+PO4Jw+NBcZrXx6nc8fzL+KkTgw+iWG0+t9lo3i0KZ3++QCCYbLOcn
 H+0RejkMvbmcMMAGW4Sa4Bl5rZwN4PBif9gBZOhw5D+JENx2J5u02+GxG
 CcBu5zM2zMPqkh5o53/nbOvrkeIZ1oZARK+6sXNYJAU9H7siWwKynXH3q Q==;
X-CSE-ConnectionGUID: 8XAE2dlxT++T8pmxcm3qJg==
X-CSE-MsgGUID: UflatzboQt2YQGP3IbHHDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884236"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884236"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:24 -0800
X-CSE-ConnectionGUID: XtSZBcFySSe+LW1LDhkjvA==
X-CSE-MsgGUID: tkVWLk5dQUKN1qCO2YVMfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15544018"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:22 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 4/6] drm/displayid: add displayid_is_cta_block()
Date: Thu, 10 Dec 2026 10:58:56 +0200
Message-ID: <878135e8412f769ae611ad9d35f08975dfbc2b78.1796893097.git.jani.nikula@intel.com>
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
index 7c735b186d33..d5d6dd1f0e52 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -229,5 +229,7 @@ u8 displayid_primary_use(const struct displayid_iter *iter);
 bool displayid_is_block(const struct displayid_block *block,
 			const struct displayid_iter *iter,
 			enum displayid_data_block_id data_block_id);
+bool displayid_is_cta_block(const struct displayid_block *block,
+			    const struct displayid_iter *iter);
 
 #endif
-- 
2.47.3

