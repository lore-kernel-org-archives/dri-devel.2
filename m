Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6C2606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fgd36yCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CB6310E8A8;
	Thu, 10 Dec 2026 08:59:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F55710E8C7;
 Thu, 10 Dec 2026 08:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893149; x=1828429149;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=u6sFJx5N+Is1OU+r52noBP2UPnLj75XMKc5GpTU5wUU=;
 b=Fgd36yCxpPe1fbhs1ocbIkSDxoIjHI9tnYh5hho22++4uoeoLgI9qaGq
 4e+zDZGj+bVhUYjTWurKOjpJ1it4NAMGPopX6rZ2TlQsumTzsRdpuYQZD
 SFw+PWmp00G3T20yPDoIl3givlemDGvoLcZCHGLlpeYGjFPFqCMK7RByu
 RUq0dOVhqFzAPYM8+oKydRSwu+ClZ/B6c4jnnMY8On7nHeD5uLYWwUnCb
 w7G34QVcKqx7hUHCRf9V8pCWcO/A+baSakkHTD+iuAHJwlh9f4LCGXf8h
 rWfn6cWjxvnac4cDk3WDLyYEph7m9rZiGxnOXiWb9Qfr7axN0YNX40JeD A==;
X-CSE-ConnectionGUID: wukzv6HERzOpT0m3HsvRaQ==
X-CSE-MsgGUID: fNYFriLiT/KweWjtCM8hAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884202"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884202"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:09 -0800
X-CSE-ConnectionGUID: JZNtp/tsQu2ie/3VYR+XdQ==
X-CSE-MsgGUID: CcFZWVrCT9OyoK8ESrrqZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15543961"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:07 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 1/6] drm/displayid: add displayid_block_rev() helper for
 block revision
Date: Thu, 10 Dec 2026 10:58:53 +0200
Message-ID: <19fbd16f71e1666ed949679b31966a26f936aca3.1796893097.git.jani.nikula@intel.com>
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
index 2177c19cae4c..e47c2289ddc8 100644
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
-- 
2.47.3

