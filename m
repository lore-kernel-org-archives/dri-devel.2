Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67C0606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkyINUkX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DEBA1121D8;
	Wed,  9 Dec 2026 11:19:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 507B71121E9;
 Wed,  9 Dec 2026 11:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815169; x=1828351169;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LWBh/01gHTEf0QV/3NaeNGkd/ydnfSOoKqi1mBstPgU=;
 b=lkyINUkXHFMqfszP2jQvb5Ds3in0fRUHtKAgXtBTViLVhiNX+61Jb3oF
 YoQ375xEh+UN9Vy0BYdV//q1Sd3Dm1Q+CVc2Uht33BD1N+PQDKzF+zxu1
 W7LvjwbwRBser2FRZHzEZmQw1VGIygFgsgUkWPTFYbbvlUDao4imPBLzU
 LseDIKm2LhZCLuB6ebjbdYXhq0Hr85n2c5unCvqsn32/qoFBMDSAttxFn
 V1hsUAuuH4Lyz54BHIq/RVyPrWdS2anyiPsSP/X1JCiNar/BDHmm4Audp
 5d5k9AAhQwA2XxAlmUu0St5z6VyKVEUsZ3vP+n9tnrBCkJJeLPuCFfmgT w==;
X-CSE-ConnectionGUID: txgs5cLiTDS+ySQhm9LI7g==
X-CSE-MsgGUID: /e7ZKINFSjKtfNQYL/0nOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687708"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687708"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:29 -0800
X-CSE-ConnectionGUID: 8XIkMeozSw22uHjuBWWLRw==
X-CSE-MsgGUID: H3mAXRweRi62K3ILoA5s2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054111"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:27 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 5/9] drm/xe/display: remove xe display kunit tests
Date: Wed,  9 Dec 2026 13:18:56 +0200
Message-ID: <6b4b8d386338c07d0dc0ae46b32c1efdc7dcd80a.1796814624.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for creating a dedicated display module, remove the
display kunit tests from xe. They were duplicated between i915 and xe,
and still remain in i915 after this, and will be migrated from i915 to
the dedicated module in subsequent changes.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_link_caps.c   |  7 -------
 .../gpu/drm/i915/display/intel_dp_link_training.c   |  7 -------
 drivers/gpu/drm/xe/Makefile                         |  3 ---
 drivers/gpu/drm/xe/display/tests/Makefile           | 13 -------------
 4 files changed, 30 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/display/tests/Makefile

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
index abec3e2519ca..f8b7a23987b7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
@@ -1306,13 +1306,6 @@ const struct intel_dp_link_caps_test_ops i915_display_dp_link_caps_test_ops = {
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_caps_test_ops);
 
-#else
-
-const struct intel_dp_link_caps_test_ops intel_display_dp_link_caps_test_ops = {
-	INTEL_DP_LINK_CAPS_TEST_OPS_INIT
-};
-EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_link_caps_test_ops);
-
 #endif	/* I915 */
 
 #undef INTEL_DP_LINK_CAPS_TEST_OPS_INIT
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a6..5b84694f7f82 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -2841,13 +2841,6 @@ const struct intel_dp_link_training_test_ops i915_display_dp_link_training_test_
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_training_test_ops);
 
-#else
-
-const struct intel_dp_link_training_test_ops intel_display_dp_link_training_test_ops = {
-	INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
-};
-EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_link_training_test_ops);
-
 #endif	/* I915 */
 
 #undef INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 3bfffdf5cbf6..1350e28ff05b 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -383,9 +383,6 @@ xe-$(CONFIG_DRM_XE_DP_TUNNEL) += \
 
 obj-$(CONFIG_DRM_XE) += xe.o
 obj-$(CONFIG_DRM_XE_KUNIT_TEST) += tests/
-ifeq ($(CONFIG_DRM_XE_DISPLAY),y)
-	obj-$(CONFIG_DRM_XE_KUNIT_TEST) += display/tests/
-endif
 
 # header test
 hdrtest_find_args := -not -path xe_rtp_helpers.h
diff --git a/drivers/gpu/drm/xe/display/tests/Makefile b/drivers/gpu/drm/xe/display/tests/Makefile
deleted file mode 100644
index c71686458072..000000000000
--- a/drivers/gpu/drm/xe/display/tests/Makefile
+++ /dev/null
@@ -1,13 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
-	-I$(srctree)/drivers/gpu/drm/i915/display/
-
-# Rule to build display code shared with i915
-$(obj)/i915-display/tests/%.o: $(srctree)/drivers/gpu/drm/i915/display/tests/%.c FORCE
-	$(call cmd,force_checksrc)
-	$(call if_changed_rule,cc_o_c)
-
-obj-$(CONFIG_DRM_XE_KUNIT_TEST) += xe_display_test.o
-xe_display_test-y = \
-		i915-display/tests/intel_dp_link_test.o
-- 
2.47.3

