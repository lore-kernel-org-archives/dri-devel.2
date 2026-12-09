Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7D7606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFCHB7ba
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7D841121D1;
	Wed,  9 Dec 2026 11:19:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 400E11121CB;
 Wed,  9 Dec 2026 11:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815161; x=1828351161;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CJVxI2K0mbq38lVtInHQ0S1BUT3fxqSUZVsWwOLPPzI=;
 b=SFCHB7baYm7/Qz77Kb3UVnQW3irPpyUkmBV6WVZFLMPQ900D8utWDf+q
 NGWtHX7LSJj3ukFCQfVx+yXX5fndieK0kWomEeyRgOVp/HbH/iABT795d
 f+m1vAjZbx+87BGAr2Iy4mr5Bj2rLgI139Mrf5+Rdu9xZN0Z/fJrstZrh
 dt9yQX7CD8cAZ1x4kG4V/xHlImKDVxYfRWbP82vXG7ptfLXywm2pANC1E
 5wtaG98eSYlo4SDYkXZQX2RJzvRq1uZReM/Q4wXDD9IS1NUSVV1/XcYOi
 4EQSmHaK6o0tgt/WdZsXjse6QMWzoTnhqLQka13apB53ug1cpTqqPyIyy A==;
X-CSE-ConnectionGUID: 1cAzw2ngQ5+ATPRjeksfbw==
X-CSE-MsgGUID: w72IGR9TSmieaVKpN4xmow==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687699"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687699"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:21 -0800
X-CSE-ConnectionGUID: A41GPxkfQayf0DYSKfHOiw==
X-CSE-MsgGUID: ruLhvTC4SeOteqWUpJEedg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054071"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:19 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 3/9] drm/i915: add shared register definition file
Date: Wed,  9 Dec 2026 13:18:54 +0200
Message-ID: <01f381ba3e1cf0b1019a5fed052b6691e0aafa46.1796814624.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Type: text/plain; charset=UTF-8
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

The last direct i915 core file include from display is i915_reg_defs.h
for the i915_reg_t type and _MMIO() macro. Add a shared reg_type.h file
for them. Call the type __intel_reg_t, and typedef in each user to avoid
using the wrong types.

It would be preferrable for i915 and display each have their own types
and macros, but due to the GVT display register usage and all the
includes, it gets a bit complicated. This is the easiest way out for the
time being.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 .../gpu/drm/i915/display/intel_display_reg_defs.h |  7 +++++--
 drivers/gpu/drm/i915/i915_reg_defs.h              |  8 +++-----
 include/drm/intel/reg_type.h                      | 15 +++++++++++++++
 3 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 include/drm/intel/reg_type.h

diff --git a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
index d50bcebd58e5..e9bb3966c70b 100644
--- a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
+++ b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
@@ -6,9 +6,12 @@
 #ifndef __INTEL_DISPLAY_REG_DEFS_H__
 #define __INTEL_DISPLAY_REG_DEFS_H__
 
-#include "i915_reg_defs.h"
+#include <drm/intel/pick.h>
+#include <drm/intel/reg_bits.h>
+#include <drm/intel/reg_type.h>
 
-typedef i915_reg_t intel_reg_t;
+/* FIXME: drop the dependency on reg_type.h */
+typedef __intel_reg_t intel_reg_t;
 
 #define INTEL_REG_INVALID _MMIO(0)
 
diff --git a/drivers/gpu/drm/i915/i915_reg_defs.h b/drivers/gpu/drm/i915/i915_reg_defs.h
index e897d3ccbf9e..2885a7d65d14 100644
--- a/drivers/gpu/drm/i915/i915_reg_defs.h
+++ b/drivers/gpu/drm/i915/i915_reg_defs.h
@@ -8,12 +8,10 @@
 
 #include <drm/intel/pick.h>
 #include <drm/intel/reg_bits.h>
+#include <drm/intel/reg_type.h>
 
-typedef struct {
-	u32 reg;
-} i915_reg_t;
-
-#define _MMIO(r) ((const i915_reg_t){ .reg = (r) })
+/* FIXME: drop the dependency on reg_type.h */
+typedef __intel_reg_t i915_reg_t;
 
 typedef struct {
 	u32 reg;
diff --git a/include/drm/intel/reg_type.h b/include/drm/intel/reg_type.h
new file mode 100644
index 000000000000..784b81af76bf
--- /dev/null
+++ b/include/drm/intel/reg_type.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: MIT */
+/* Copyright © 2026 Intel Corporation */
+
+#ifndef __DRM_INTEL_REG_TYPE_H__
+#define __DRM_INTEL_REG_TYPE_H__
+
+#include <linux/types.h>
+
+typedef struct {
+	u32 reg;
+} __intel_reg_t;
+
+#define _MMIO(r) ((const __intel_reg_t){ .reg = (r) })
+
+#endif
-- 
2.47.3

