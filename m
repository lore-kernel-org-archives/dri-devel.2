Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F1E606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7l1JKkd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B174E1121D0;
	Wed,  9 Dec 2026 11:19:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4898F1121D0;
 Wed,  9 Dec 2026 11:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815173; x=1828351173;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=z6pUjaEbprmXKKg/6PyaCdXgX27wfNeJUHRJK1hoaNE=;
 b=T7l1JKkdj0rG9bjBIkfI8Bj0kmVZVh8xWEzpGqTmj2DCO+aPmEq3+HVa
 9DjtsrNTgAN93ll1DthJA5SlKMZ4L+OxfvNCMKB1MizSZr2D4GR8FN6HX
 4nSzHts5jf3CLs9bqSDLRBBnYadFbk0LkiAcOmmTK6snLqUNpgtQSogGJ
 k6EiLEl0x3QqiixNiKx7kP2hDiwEdMqhxaKGi3LlJngawKmSa8MzX4GIc
 0SfwCSIsQlP0Zl2WXc6iQmRIJAD4cYQt22RYejqUspiEYhmP0dMXJxsWG
 WraTPX0eC7BNtohWzmi5u9HUv8Z6Q4ktRV4JZo8yT1BQlO0K36icFFZdD g==;
X-CSE-ConnectionGUID: SHWtMnyOTdCW/r+YOV7csw==
X-CSE-MsgGUID: WVIjkG/CStSQX0o3rOsyIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687711"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687711"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:33 -0800
X-CSE-ConnectionGUID: DXKHSF7oQY6EeEJhOBR4ng==
X-CSE-MsgGUID: 85sagaBKTn68W9IxWYGpJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054118"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:31 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 6/9] drm: Add Kconfig.transitional for transitional Kconfig
 symbols
Date: Wed,  9 Dec 2026 13:18:57 +0200
Message-ID: <ab44dd150ed3bb5c45e19bc55cc1886683b23e9e.1796814624.git.jani.nikula@intel.com>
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

Transitional Kconfig symbols are useful for migrating configuration
options. Such symbols can't have dependencies, only type and help.

Unfortunately, conditional sourcing of a Kconfig file turns into
dependencies for the symbols contained in the file. With the drm
subsystem being included from drivers/video/Kconfig within "if
HAS_IOMEM", and almost everything in drivers/gpu/drm/Kconfig being
within "if DRM", basically all the drm symbols have dependencies. And
thus can't be transitional.

As a workaround, add a Kconfig.transitional file for drm subsystem
transitional symbols, included unconditionally from
drivers/video/Kconfig.

It's an empty file for starters, to not conflate the workaround with the
symbols being added.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/Kconfig.transitional | 6 ++++++
 drivers/video/Kconfig                | 3 +++
 2 files changed, 9 insertions(+)
 create mode 100644 drivers/gpu/drm/Kconfig.transitional

diff --git a/drivers/gpu/drm/Kconfig.transitional b/drivers/gpu/drm/Kconfig.transitional
new file mode 100644
index 000000000000..b332010ca4ec
--- /dev/null
+++ b/drivers/gpu/drm/Kconfig.transitional
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+# Kconfig file for storing temporary and transitional drm subsystem Kconfig
+# symbols. Sourced unconditionally from drivers/video/Kconfig, because
+# conditional sourcing turns into dependencies, which transitional symbols can't
+# have.
diff --git a/drivers/video/Kconfig b/drivers/video/Kconfig
index a7144d275f54..2272890b09a6 100644
--- a/drivers/video/Kconfig
+++ b/drivers/video/Kconfig
@@ -62,6 +62,9 @@ config HDMI
 
 endif # HAS_IOMEM
 
+# Deliberately outside of if HAS_IOMEM to not generate dependencies
+source "drivers/gpu/drm/Kconfig.transitional"
+
 config FIRMWARE_EDID
 	bool "Enable firmware EDID"
 	depends on EFI_GENERIC_STUB || X86
-- 
2.47.3

