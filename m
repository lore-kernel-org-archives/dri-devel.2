Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8723606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n8js/P8s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5739010E913;
	Fri, 11 Dec 2026 11:48:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D242C10E913
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796989722; x=1828525722;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Jtq7n5K8ZWPrViA97eT7iIj/KADiIB1VbU4oO/6cKn0=;
 b=n8js/P8sB9DVjHXjPT81ge//dGPa65kvSY0f2W5Oi607xWXXo9R8VW9O
 zI9sHMSEYuDFa/++PlBpstueLPaLYYpcZgXgvJIytC3sQHWYBk48cfbYS
 FPReifRxoUpxYz2No8rlY4d+Q9yQ9v8jpe/XCThjNGZlkwWQzX4FJObsm
 2Uncp/ZvCjHT9rtYWhzVgLmtoGxcbn2XqUfWZRfE0xEdf82eh0P7HqxuF
 FIQ+0q8MS5jjzvFxZo8ud00TejUhPRvejU9G/g+u9qSJTpECB7pWPa/Pq
 93Xcq18/oPtr86upWLP4C3ZecHQDDD37Fruyq7NsKLI3ha9Ei4FuUHCGA g==;
X-CSE-ConnectionGUID: OnXTyOasTxG0B1k1Km/zZw==
X-CSE-MsgGUID: unzLp/jSRQSAvWHWSEykzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5924748"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5924748"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:48:41 -0800
X-CSE-ConnectionGUID: dB2Kw/6HSXaYwzqw2FI3Yg==
X-CSE-MsgGUID: I14okXf6TcqlEYjK2+HElQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15731342"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:48:41 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH] drm: fix kernel-doc issues in include/drm
Date: Fri, 11 Dec 2026 13:48:37 +0200
Message-ID: <20261211114837.236296-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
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

Fix a handful of kernel-doc issues in include/drm.

Found using 'make HEADER_CHECK=include/drm headercheck'.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 include/drm/drm_connector.h    | 4 ++--
 include/drm/drm_pagemap_util.h | 2 +-
 include/drm/drm_ras.h          | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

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
index 19169b42b891..d12bbcb85b34 100644
--- a/include/drm/drm_pagemap_util.h
+++ b/include/drm/drm_pagemap_util.h
@@ -32,7 +32,7 @@ struct drm_pagemap_peer {
 
 /**
  * struct drm_pagemap_owner_list - Keeping track of peers and owners
- * @peer: List of peers.
+ * @peers: List of peers.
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

