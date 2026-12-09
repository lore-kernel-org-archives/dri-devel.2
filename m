Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4FA606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndBIgdUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFC311121AF;
	Wed,  9 Dec 2026 11:19:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCF91121C4;
 Wed,  9 Dec 2026 11:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815165; x=1828351165;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=q5Cc02pMHIxVin/aMfKPobTmTCGiNWbFNln3sKnyZ24=;
 b=ndBIgdUc3/lYi4ShVAv2x3Ro1PVFYnaaR5b9AXNtlnhD7LG8D6mrjZEh
 0XlAsZki/vINeEqKVm6oq01F2iTAe0hVNWniOLc7I9ozrmIRJtFq4EN49
 UpE8FaVYRzkW+She5uqx/P6y2zfP4bvnWXZ/yQJFiZ2G7/nf2SviM3KQJ
 ypB3nDRhhFbkVckVpx7zyTvtZP7KIia8hscK+x5cOWPNIEp5UuC6+tqLd
 LB1zUJoPxpKihVL06E49Im6i6zBuK2APEG26XZ20+c4wYJUg4rOgTtDRw
 700vfCKmI8cHUhDBLdigSP6HI5dZCdtJIDg/278OJm2Co5ikAFQDQ2Jui w==;
X-CSE-ConnectionGUID: UR+p8F3VQVawjIIp/lirDA==
X-CSE-MsgGUID: d0THNJZASHq9yuzELWw0wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687706"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687706"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:25 -0800
X-CSE-ConnectionGUID: cm3G9wDtQI2yeoNR49J+oA==
X-CSE-MsgGUID: +QgfyD+eSiOZrqm/87T3pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054098"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:23 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 4/9] drm/xe: remove final compat i915 header
Date: Wed,  9 Dec 2026 13:18:55 +0200
Message-ID: <a72d5eb206f95c77c349f0b3a7e0e6fd69cc569b.1796814624.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the last compat header user has been removed, remove the final
i915_reg_defs.h compat header, and all references to the subdirectory.

This is a small victory in the long saga of making display independent
of the i915 and xe core drivers. Yay! \o/

v2: Also remove compat-i915-headers from MAINTAINERS (Sashiko)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 MAINTAINERS                                            | 1 -
 drivers/gpu/drm/xe/Makefile                            | 3 +--
 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h | 6 ------
 3 files changed, 1 insertion(+), 9 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 0c117eac98c5..dd13a1e16ab3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13390,7 +13390,6 @@ L:	intel-xe@lists.freedesktop.org
 S:	Supported
 F:	drivers/gpu/drm/i915/display/
 F:	drivers/gpu/drm/xe/display/
-F:	drivers/gpu/drm/xe/compat-i915-headers
 F:	include/drm/intel/
 
 INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moorestown and derivative)
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356c..3bfffdf5cbf6 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -216,7 +216,6 @@ endif
 
 # i915 Display compat #defines and #includes
 subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
-	-I$(src)/compat-i915-headers \
 	-I$(srctree)/drivers/gpu/drm/i915/display/
 
 # Rule to build display code shared with i915
@@ -391,7 +390,7 @@ endif
 # header test
 hdrtest_find_args := -not -path xe_rtp_helpers.h
 ifneq ($(CONFIG_DRM_XE_DISPLAY),y)
-	hdrtest_find_args += -not -path display/\* -not -path compat-i915-headers/\* -not -path xe_display.h
+	hdrtest_find_args += -not -path display/\* -not -path xe_display.h
 endif
 
 always-$(CONFIG_DRM_XE_WERROR) += \
diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
deleted file mode 100644
index 723279c975b1..000000000000
--- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
+++ /dev/null
@@ -1,6 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/*
- * Copyright © 2023 Intel Corporation
- */
-
-#include "../../i915/i915_reg_defs.h"
-- 
2.47.3

