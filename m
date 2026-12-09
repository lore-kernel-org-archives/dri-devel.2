Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99B4606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RmxgC5mR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21DBB1121C9;
	Wed,  9 Dec 2026 11:19:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 828CE1121E2;
 Wed,  9 Dec 2026 11:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815182; x=1828351182;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PZGDCaSBtsHblQd9fE5Og6/9sKVw4307AO2kd8x5WGU=;
 b=RmxgC5mRYQHQKbpe1y5pMIz/WaIxQVG8CqeEXPmZztQ2x5SS1nJb19/1
 oyoJ8uSz8SLPFzZGZgcXz6t2DN9H2wWyxQ2QZWXZ3VgXYYogH21AcAEA1
 Ql0BLqnlkz4hkY53MJM6YJhrUNPLj5yJ94kD8rUN4yASZjAtNiXoMA3QQ
 6cV0GNurS8s16XHwuD1AssRxjfoWUh6Y6fVobSMMfxwmDlttgE5DXe1H9
 N1Br5mlmBmC9du7MwPCgrFmWiK2QQGyzA378Eom6EA+Jm7GrlyYFaQ5Qa
 7SIQVfBjnHBqU+BAHc2/i7H8U76xdoFBW5rX0zv8DkztnBr0TO6s2MT3V w==;
X-CSE-ConnectionGUID: 3uKmScdCSyWwQdz7jfqLEg==
X-CSE-MsgGUID: NUvFIJxVTvCp/bzGzF5anA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5789334"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5789334"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:42 -0800
X-CSE-ConnectionGUID: FD1ZQJLqTAGWt28y31O5Zg==
X-CSE-MsgGUID: gfOb7HMSSX6vf7+ss7TO/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15132494"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:40 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 8/9] drm/intel-display: use intel_display for TRACE_SYSTEM
Date: Wed,  9 Dec 2026 13:18:59 +0200
Message-ID: <d57610c9f17bfcb23ca0561903cf6c270ad07c13.1796814624.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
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

Use dedicated TRACE_SYSTEM identifier.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_trace.h | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_trace.h b/drivers/gpu/drm/i915/display/intel_display_trace.h
index 0cd1eed0bccf..8c9bbbd25ab3 100644
--- a/drivers/gpu/drm/i915/display/intel_display_trace.h
+++ b/drivers/gpu/drm/i915/display/intel_display_trace.h
@@ -4,11 +4,7 @@
  */
 
 #undef TRACE_SYSTEM
-#ifdef I915
-#define TRACE_SYSTEM i915
-#else
-#define TRACE_SYSTEM xe
-#endif
+#define TRACE_SYSTEM intel_display
 
 #if !defined(__INTEL_DISPLAY_TRACE_H__) || defined(TRACE_HEADER_MULTI_READ)
 #define __INTEL_DISPLAY_TRACE_H__
-- 
2.47.3

