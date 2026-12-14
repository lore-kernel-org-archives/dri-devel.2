Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8353606A336
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L+NOy5Kx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BA1410F9AC;
	Mon, 14 Dec 2026 19:22:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 037B210EBFB;
 Mon, 14 Dec 2026 19:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276160; x=1828812160;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dhOrVBfcjktLx1X8YsJPbu2aAMOiGClexmvqOK5h+Dg=;
 b=L+NOy5KxNe/qLiklK8FxyippP9W6LV6qj8Sb94bRIZfBHC2WmIMxuy+R
 ilZKLp+k68X41B6Xxr0UFMY+uxOdEoT59idb94jaVNsf6i8Nuo39ChSpk
 c/Eb9fAnCvpS/7qT3DNvfd71S4Lwn9+jgKGIGkUHqpSmclpbVWcMhzccl
 vWvCqlJbjxWHQGqNYybIUFM07DG/kHukil3lQ4uZm8n+VFDHk43snJTmP
 RKTuyeV/KHTupNXh9G5lOIzBP6fs8diyANLMRyXA22thw9iGWGMcOzoGS
 dgcBy2/qeUj6uwj388FjMmLO8jb5VV6DC/zGWcyTMm+PK5R6jENabRH/W Q==;
X-CSE-ConnectionGUID: s1AHi7q9QiKerZkPOdBQ1g==
X-CSE-MsgGUID: by4Fpel5Qj6RWyjY5m/jaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388682"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6388682"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:40 -0800
X-CSE-ConnectionGUID: hUW34ADlTnm7D2xyXcy0Pg==
X-CSE-MsgGUID: oSRk7x+VSV+ljmG0tQNnDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17189638"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:37 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com, ryszard.knop@intel.com,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org
Subject: [PATCH 1/3] drm/i915: remove local Makefile header test
Date: Mon, 14 Dec 2026 21:22:23 +0200
Message-ID: <0903e1b366f154d2c96bc1c4d1a7d44d3e0435cd.1797275828.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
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

Since commit 26d665bef44f ("kbuild: add header check facility as a
manually run static analyzer"), there's no need to carry local Makefile
hacks to run header checks. Remove them.

For the same effect, run:

$ make HEADER_CHECK="$(find drivers/gpu/drm/i915/ -type f -name '*.h' -not -name 'intel_vbt_defs.h')" headercheck

With intel_vbt_defs.h fixed that could be just:

$ make HEADER_CHECK=drivers/gpu/drm/i915 headercheck

The upside is that the above is generic and part of the kbuild
Makefiles. The downside is that you have to run it separately, as it's
not part of the regular build.

Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/.gitignore |  2 --
 drivers/gpu/drm/i915/Makefile   | 17 -----------------
 2 files changed, 19 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/.gitignore

diff --git a/drivers/gpu/drm/i915/.gitignore b/drivers/gpu/drm/i915/.gitignore
deleted file mode 100644
index 81972dce1aff..000000000000
--- a/drivers/gpu/drm/i915/.gitignore
+++ /dev/null
@@ -1,2 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-*.hdrtest
diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
index ba7eecfffdca..5e84c27c711b 100644
--- a/drivers/gpu/drm/i915/Makefile
+++ b/drivers/gpu/drm/i915/Makefile
@@ -444,20 +444,3 @@ obj-$(CONFIG_DRM_I915_GVT_KVMGT) += gvt/
 ifdef CONFIG_DRM_I915_WERROR
     cmd_checkdoc = PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none -Werror $<
 endif
-
-# header test
-
-# exclude some broken headers from the test coverage
-no-header-test := \
-	display/intel_vbt_defs.h
-
-always-$(CONFIG_DRM_I915_WERROR) += \
-	$(patsubst %.h,%.hdrtest, $(filter-out $(no-header-test), \
-		$(shell cd $(src) && find * -name '*.h')))
-
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S -o /dev/null -x c /dev/null -include $<; \
-		$(KERNELDOC) -none -Werror $<; touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
-- 
2.47.3

