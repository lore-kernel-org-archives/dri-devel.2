Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5F9606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G3g7iguR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F67310F9A8;
	Mon, 14 Dec 2026 19:23:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DDBC10F9A8;
 Mon, 14 Dec 2026 19:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276170; x=1828812170;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DR+hM0WBxe2MKjMs3lVKzhUFVV+W4+tPYj2tZAT5Oug=;
 b=G3g7iguRD7zEFlzehyThikhHCc79CS3VlSBMr8T0Yj+aYwBJsmSKf8Gn
 mXomgK1E02GP5xhaTqchXjE5lbm/5lQFatkGFUp1HcclTUoDlYRICVJJ6
 ABJyn7N1uNsIs780mvk9OfMD3l5qg3tdgi3t3qqM7dJ8ho2nTE81iT7+N
 d9vz3dGbm4rA82Km3jAjea1y+EkstUcLewWOtD8zDvXvWO3RLC2zNjM8x
 EATFvpHv4MgCjhsx+rW3TMjpQ2IBjxmVxCloVD5MvWwU2BfVAGXwYoFUU
 jT1Yqw2xkvEH3U+ZgPFikMwK9NW7p6KeJi+IrWmXPvdSEfVV7JSixmLC2 A==;
X-CSE-ConnectionGUID: vswMBhMHSD6W8GruUBxVlQ==
X-CSE-MsgGUID: KurvjWFoRPKZyqwyE6fUJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6168527"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6168527"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:50 -0800
X-CSE-ConnectionGUID: 1J3QVj9bQ6mwVVllvESRhQ==
X-CSE-MsgGUID: ufmJWQ4gTFGBx5qmMq16Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16541477"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:47 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com, ryszard.knop@intel.com,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org
Subject: [PATCH 3/3] drm: remove local Makefile header test and Kconfig
Date: Mon, 14 Dec 2026 21:22:25 +0200
Message-ID: <1de626470f10fe7744321ec0c9b1a7ba3fa1665a.1797275828.git.jani.nikula@intel.com>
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
hacks to run header checks. Remove them, along with the DRM_HEADER_TEST
kconfig option, and the recursion into include/drm/Makefile. Linus added
the depends on BROKEN to the DRM_HEADER_TEST due to the generated
dependency tracking files.

For the same effect, run:

$ make HEADER_CHECK="$(find drivers/gpu/drm -maxdepth 1 -type f -name '*.h') drivers/gpu/drm/display include/drm" headercheck

The upside is that the above is generic and part of the kbuild
Makefiles. The downside is that you have to run it separately, as it's
not part of the regular build.

Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 Kbuild                        |  1 -
 drivers/gpu/drm/Kconfig.debug | 11 -----------
 drivers/gpu/drm/Makefile      | 18 ------------------
 include/Kbuild                |  1 -
 include/drm/Makefile          | 18 ------------------
 5 files changed, 49 deletions(-)
 delete mode 100644 include/Kbuild
 delete mode 100644 include/drm/Makefile

diff --git a/Kbuild b/Kbuild
index a6a0192dea08..1f68c6571c9a 100644
--- a/Kbuild
+++ b/Kbuild
@@ -114,4 +114,3 @@ obj-$(CONFIG_SAMPLES)	+= samples/
 obj-$(CONFIG_NET)	+= net/
 obj-y			+= virt/
 obj-y			+= $(ARCH_DRIVERS)
-obj-$(CONFIG_DRM_HEADER_TEST)	+= include/
diff --git a/drivers/gpu/drm/Kconfig.debug b/drivers/gpu/drm/Kconfig.debug
index b909cd0a619f..591104f0af6a 100644
--- a/drivers/gpu/drm/Kconfig.debug
+++ b/drivers/gpu/drm/Kconfig.debug
@@ -25,17 +25,6 @@ config DRM_WERROR
 
 	  If in doubt, say N.
 
-config DRM_HEADER_TEST
-	bool "Ensure DRM headers are self-contained and pass kernel-doc"
-	depends on DRM && EXPERT && BROKEN
-	default n
-	help
-	  Ensure the DRM subsystem headers both under drivers/gpu/drm and
-	  include/drm compile, are self-contained, have header guards, and have
-	  no kernel-doc warnings.
-
-	  If in doubt, say N.
-
 config DRM_DEBUG_MM
 	bool "Insert extra checks and debug info into the DRM range managers"
 	default n
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923..4a9b8ecb97ef 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -238,21 +238,3 @@ obj-$(CONFIG_DRM_SPRD) += sprd/
 obj-$(CONFIG_DRM_LOONGSON) += loongson/
 obj-$(CONFIG_DRM_POWERVR) += imagination/
 obj-$(CONFIG_DRM_VERISILICON_DC) += verisilicon/
-
-# Ensure drm headers are self-contained and pass kernel-doc
-hdrtest-files := \
-	$(shell cd $(src) && find . -maxdepth 1 -name 'drm_*.h') \
-	$(shell cd $(src) && find display -name '*.h')
-
-always-$(CONFIG_DRM_HEADER_TEST) += \
-	$(patsubst %.h,%.hdrtest, $(hdrtest-files))
-
-# Include the header twice to detect missing include guard.
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = \
-		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
-		 PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(if $(CONFIG_WERROR)$(CONFIG_DRM_WERROR),-Werror) $<; \
-		touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
diff --git a/include/Kbuild b/include/Kbuild
deleted file mode 100644
index 5e76a599e2dd..000000000000
--- a/include/Kbuild
+++ /dev/null
@@ -1 +0,0 @@
-obj-$(CONFIG_DRM_HEADER_TEST)	+= drm/
diff --git a/include/drm/Makefile b/include/drm/Makefile
deleted file mode 100644
index 48fae3f167c7..000000000000
--- a/include/drm/Makefile
+++ /dev/null
@@ -1,18 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-# Ensure drm headers are self-contained and pass kernel-doc
-hdrtest-files := \
-	$(shell cd $(src) && find * -name '*.h' 2>/dev/null)
-
-always-$(CONFIG_DRM_HEADER_TEST) += \
-	$(patsubst %.h,%.hdrtest, $(hdrtest-files))
-
-# Include the header twice to detect missing include guard.
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = \
-		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
-		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(if $(CONFIG_WERROR)$(CONFIG_DRM_WERROR),-Werror) $<; \
-		touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
-- 
2.47.3

