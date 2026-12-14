Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496B1606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SPTGa13P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCBC210F3D7;
	Mon, 14 Dec 2026 09:28:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA83610F3D7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797240492; x=1828776492;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=2FN7h90KfOxSza/aw3U0C76/jzrfLcrQkBJl5jZ5Kz8=;
 b=SPTGa13PCDSTpgfYkrDsjj+bE4QXm/Be51cZqPTIfvkMlflNFdxMvNnW
 hRmStqk6ODe1+DN5LJBxRl9dlGI9UPzU4dLKbhsXpSZpKiQwvQKjD0qJz
 5/h9FDkETvUkyveyxxfxRRqS6Gc0kIIk3yRpj6sI5HevTuai0wGP5RFrz
 j8hRm+zXc9SJUb4Prmx7DluP16ncd7ihgzO6eC9pF5IAalyTLFf6jNNHX
 +fszHnpbNXjbW2s6J7MgYzf9OhD160IG2S36brzNBH0gTGNZFRwmtZ1d0
 XzabYbudR28Jg/tYAZHeOpjYF05vK5F/w2ZObRSTqNNhT7CdChozv7TGm g==;
X-CSE-ConnectionGUID: LFqhgBXvTBmu2bn4dVD0Ag==
X-CSE-MsgGUID: eUi7q7G5Qt6lqwcjRcrldA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6266511"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6266511"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:28:12 -0800
X-CSE-ConnectionGUID: TG1Q3naYTn+XTHmvXNdIzg==
X-CSE-MsgGUID: MFK+rosATBS6N6HGG0Yxmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16609715"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:28:10 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Jani Nikula <jani.nikula@intel.com>,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm: fix kernel-doc issues in include/drm
Date: Mon, 14 Dec 2026 11:28:06 +0200
Message-ID: <20261214092806.885381-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211114837.236296-1-jani.nikula@intel.com>
References: <20261211114837.236296-1-jani.nikula@intel.com>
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

Fix a handful of kernel-doc issues in include/drm.

Found using 'make HEADER_CHECK=include/drm headercheck'.

v2: Remove @peer from struct drm_pagemap_owner_list (Sashiko)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 include/drm/drm_connector.h    | 4 ++--
 include/drm/drm_pagemap_util.h | 1 -
 include/drm/drm_ras.h          | 4 ++--
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 2f9dd780809f..d9aa372939bd 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -265,10 +265,10 @@ struct drm_hdmi_vrr_cap {
 	/** @fva: flag for Fast VActive (Quick Frame Transport) support */
 	bool fva;
 
-	/** @mcnmvrr: flag for Negative M VRR support */
+	/** @cnmvrr: flag for Negative M VRR support */
 	bool cnmvrr;
 
-	/** @mcinema_vrr: flag for Cinema VRR support */
+	/** @cinema_vrr: flag for Cinema VRR support */
 	bool cinema_vrr;
 
 	/** @mdelta: flag for limited frame-to-frame compensation support */
diff --git a/include/drm/drm_pagemap_util.h b/include/drm/drm_pagemap_util.h
index 19169b42b891..34fa879505d2 100644
--- a/include/drm/drm_pagemap_util.h
+++ b/include/drm/drm_pagemap_util.h
@@ -32,7 +32,6 @@ struct drm_pagemap_peer {
 
 /**
  * struct drm_pagemap_owner_list - Keeping track of peers and owners
- * @peer: List of peers.
  *
  * The owner list defines the scope where we identify peers having fast interconnects
  * and a common owner. Typically a driver has a single global owner list to
diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
index 26bc9006f0d7..1c1fee8b4add 100644
--- a/include/drm/drm_ras.h
+++ b/include/drm/drm_ras.h
@@ -82,9 +82,9 @@ struct drm_ras_node {
 
 	/** @error_counter_range: Range of valid Error IDs for this node. */
 	struct {
-		/** @first: First valid Error ID. */
+		/** @error_counter_range.first: First valid Error ID. */
 		u32 first;
-		/** @last: Last valid Error ID. Mandatory entry. */
+		/** @error_counter_range.last: Last valid Error ID. Mandatory entry. */
 		u32 last;
 	} error_counter_range;
 
-- 
2.47.3

