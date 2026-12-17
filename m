Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D0606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwQbiZjN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FEDF10EB86;
	Thu, 17 Dec 2026 17:36:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12E6110EFBA;
 Thu, 17 Dec 2026 17:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528986; x=1829064986;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UN434icxHOQoFWQO7ofaspqTqv+8S2uWsfD+d8VDWEE=;
 b=mwQbiZjNqHIJhVsU+E+Yr4IoutybyD8fhQ64vnRuD+0bZVmCzxOxLzkL
 op6dCmz4Kuu8D3ykCRU3PBLLOfalxEqYCT6P28t9QF95L6jI7aBtuivdz
 /M9SKomF0k3MSSeNhweqsw4CYP0FCuhTi3IFatYJpIUS7nYPLnpN4xud5
 nmEiM1kvfiOcFukvhQYyKqMLue+xXdDuTa9WeclHmAbldqigx111F3/Xq
 fTHEZ7BEnitdthhfsASysDVVPeCkWOstImHmzwtQpNI5lZB0qfd1hv1FF
 QjRWk0L6JgDPWVl4oqKMJ0TxqCBIeNb+gh8c5JDbVOQiApJc+3ayMTM5A g==;
X-CSE-ConnectionGUID: rW3K6bxWRhSq+pHTxI2I1A==
X-CSE-MsgGUID: iTAJ3lPVQC6r+1qLu0QQSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6707698"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6707698"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:26 -0800
X-CSE-ConnectionGUID: HatvQDrRQKuI7GfPgUzM4A==
X-CSE-MsgGUID: JuXPCYwWTP2+h9BRnfLdQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17475018"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:24 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, jani.nikula@intel.com, jeevan.b@intel.com
Subject: [PATCH v4 1/4] drm/xe/display: remove xe display kunit tests
Date: Thu, 17 Dec 2026 19:36:13 +0200
Message-ID: <aabaf483f1d189cb3e4441339aaf3a859b6475cd.1797528775.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797528775.git.jani.nikula@intel.com>
References: <cover.1797528775.git.jani.nikula@intel.com>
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

In preparation for creating a dedicated display module, remove the
display kunit tests from xe. They were duplicated between i915 and xe,
and still remain in i915 after this, and will be migrated from i915 to
the dedicated module in subsequent changes.

v2: Also remove .kunitconfig-display (Sashiko)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_link_caps.c   |  7 -------
 .../gpu/drm/i915/display/intel_dp_link_training.c   |  7 -------
 drivers/gpu/drm/xe/.gitignore                       |  1 -
 drivers/gpu/drm/xe/.kunitconfig-display             | 11 -----------
 drivers/gpu/drm/xe/Makefile                         |  3 ---
 drivers/gpu/drm/xe/display/tests/Makefile           | 13 -------------
 6 files changed, 42 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/.kunitconfig-display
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
diff --git a/drivers/gpu/drm/xe/.gitignore b/drivers/gpu/drm/xe/.gitignore
index 6dad8a5a2135..8778bf132674 100644
--- a/drivers/gpu/drm/xe/.gitignore
+++ b/drivers/gpu/drm/xe/.gitignore
@@ -2,4 +2,3 @@
 *.hdrtest
 /generated
 /xe_gen_wa_oob
-!.kunitconfig-display
diff --git a/drivers/gpu/drm/xe/.kunitconfig-display b/drivers/gpu/drm/xe/.kunitconfig-display
deleted file mode 100644
index 17020aa4ded3..000000000000
--- a/drivers/gpu/drm/xe/.kunitconfig-display
+++ /dev/null
@@ -1,11 +0,0 @@
-CONFIG_EXPERT=y
-CONFIG_MODULES=y
-CONFIG_KUNIT=y
-CONFIG_PCI=y
-CONFIG_DEBUG_FS=y
-CONFIG_BLK_DEV_INITRD=y
-CONFIG_MAGIC_SYSRQ=y
-CONFIG_DRM=m
-CONFIG_DRM_XE=m
-CONFIG_DRM_XE_DISPLAY=y
-CONFIG_DRM_XE_KUNIT_TEST=m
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

