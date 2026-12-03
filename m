Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F97606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEVmvKvX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CB9E10EB4D;
	Thu,  3 Dec 2026 20:40:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0D0C10EB4D;
 Thu,  3 Dec 2026 20:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796330442; x=1827866442;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=E/rqGQH6V4QiA67Toyn5P9aZDEKr6a0QjrkP0TVypn8=;
 b=PEVmvKvXpYU9DTw2S1zwePBTgSx9ZPTI749J6YvPjSKBf/OcSRiw+W3A
 WHEHMH0uW1aW3xuVx1y1hKcY/nCV+zGZL5K2aExKxJrTC7wT1ub2REMP7
 folUhR+7oWEH1CBCFKZmtUeGs1LUljLSNjTzAx8GnlndF1+tDwVhVU8fX
 +9CQGd/187Zk/BVg6fI5vrQpY06Nkr3hY2cquvI3z4kYZe+jbqNzOl6Lz
 hU6qSXk1GraGVFHsHj2hTcNCnojRvt55S+Wu1/bJK4lLlREwTGEHay9Kq
 HzB/nyITJixIEq6YgfdeGI1UKXco4WR26CEMK72oG0ht5MENiTNfYN14L g==;
X-CSE-ConnectionGUID: WKN/8eUWRiSJTemY/vZ13w==
X-CSE-MsgGUID: p8HyBReJR9CS4apywhlehw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5222324"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5222324"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:40:41 -0800
X-CSE-ConnectionGUID: Dsj4+jklSUqq8iXyDaDS2g==
X-CSE-MsgGUID: JIr9zgaiRXSpbvdl03yDTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13692429"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.190])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:40:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org, jani.nikula@intel.com,
 Dave Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>
Subject: [PATCH 2/2] CREDITS: Add Jani Nikula
Date: Thu,  3 Dec 2026 22:40:11 +0200
Message-ID: <20261203204011.28738-2-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203204011.28738-1-jani.nikula@intel.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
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

As I move on from drm/i915 and Intel display maintainership, it's a good
time to add myself to CREDITS.

Cc: Dave Airlie <airlied@redhat.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 CREDITS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..dd5a1028cda8 100644
--- a/CREDITS
+++ b/CREDITS
@@ -3087,6 +3087,13 @@ S: 2364 Old Trail Drive
 S: Reston, Virginia 20191
 S: USA
 
+N: Jani Nikula
+E: jani@nikula.dev
+D: The drm/i915 driver, DRM subsystem, Sphinx-based documentation system
+D: drm/i915 and Intel display maintainer 2014-2026
+D: drm-misc maintainer 2016-2017
+S: Finland
+
 N: Sekhar Nori
 E: nori.sekhar@gmail.com
 D: Maintainer of Texas Instruments DaVinci machine support, contributor
-- 
2.47.3

