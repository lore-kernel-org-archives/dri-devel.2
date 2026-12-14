Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9CB606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gCYL/Tyi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A05E10F997;
	Mon, 14 Dec 2026 19:22:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71EDD10F997;
 Mon, 14 Dec 2026 19:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276165; x=1828812165;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xW81MOjnhxj5tihTWpq36NK7y7Dq+UJaitau4GFSYYc=;
 b=gCYL/Tyi4H35thHW/3b+BksMnonQHXl/5VdjwUa/3KnnovK9g0/VUjO5
 aVECYF4DmK0Yi1zXqpM1rQZjp90W89ThQ6XKavZwYV6bo5J/oBaFoTqIR
 vjtlvcwUNDQOerX8DG7DXLOXTUAYgV3LVPBmEH55gDuwr5INa/0mhjbEJ
 IFsRCsirhicOUxC9RqD81ipgVqth1UQDySp4foecvdcT678CFpuck8SuA
 BxreotHSFxqUhNmBumymBeZ0N1JfUSbXc+xCYae95a9NtIDtwfdGANkQl
 pt9t4DZco1xxhqnPmpXCPehh4QFEcEHc6OSyvv8zeNknhKqNh+y7CDkdw Q==;
X-CSE-ConnectionGUID: uVyo/HSQRwePPHBDSL4dEg==
X-CSE-MsgGUID: 5ZqR57qHRZC+f6QZyN+/ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388688"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6388688"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:45 -0800
X-CSE-ConnectionGUID: DdB0+upCR7y7Z4kxb1sGwA==
X-CSE-MsgGUID: 1rhafwL8RIe0XDkw3DsllQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17189648"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:42 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com, ryszard.knop@intel.com,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org
Subject: [PATCH 2/3] drm/xe: remove local Makefile header test
Date: Mon, 14 Dec 2026 21:22:24 +0200
Message-ID: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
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

$ make HEADER_CHECK="$(find drivers/gpu/drm/xe/ -type f -name '*.h' -not -name 'xe_rtp_helpers.h')" headercheck

With xe_rtp_helpers.h fixed that could be just:

$ make HEADER_CHECK=drivers/gpu/drm/xe headercheck

The upside is that the above is generic and part of the kbuild
Makefiles. The downside is that you have to run it separately, as it's
not part of the regular build.

Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/xe/.gitignore |  1 -
 drivers/gpu/drm/xe/Makefile   | 19 -------------------
 2 files changed, 20 deletions(-)

diff --git a/drivers/gpu/drm/xe/.gitignore b/drivers/gpu/drm/xe/.gitignore
index 6dad8a5a2135..c9354cf0bf93 100644
--- a/drivers/gpu/drm/xe/.gitignore
+++ b/drivers/gpu/drm/xe/.gitignore
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-*.hdrtest
 /generated
 /xe_gen_wa_oob
 !.kunitconfig-display
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 3bfffdf5cbf6..59612b703e85 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -386,22 +386,3 @@ obj-$(CONFIG_DRM_XE_KUNIT_TEST) += tests/
 ifeq ($(CONFIG_DRM_XE_DISPLAY),y)
 	obj-$(CONFIG_DRM_XE_KUNIT_TEST) += display/tests/
 endif
-
-# header test
-hdrtest_find_args := -not -path xe_rtp_helpers.h
-ifneq ($(CONFIG_DRM_XE_DISPLAY),y)
-	hdrtest_find_args += -not -path display/\* -not -path xe_display.h
-endif
-
-always-$(CONFIG_DRM_XE_WERROR) += \
-	$(patsubst %.h,%.hdrtest, $(shell cd $(src) && find * -name '*.h' $(hdrtest_find_args)))
-
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S -o /dev/null -x c /dev/null -include $< -include $<; \
-		$(srctree)/scripts/kernel-doc -none -Werror $<; touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
-
-uses_generated_oob := $(addprefix $(obj)/, $(xe-y))
-$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_device_wa_oob.h
-- 
2.47.3

