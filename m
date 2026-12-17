Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F55F606A680
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q+i6GpJg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89AB8113286;
	Thu, 17 Dec 2026 17:36:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7621D10F017;
 Thu, 17 Dec 2026 17:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797528991; x=1829064991;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FqMYfPw+5DPUpXWriyKozVdggPqCkzYb0Bekt5r7fGQ=;
 b=Q+i6GpJgp/I00y1NswaW6QBooxl009BzGSOVvbW8gM1eQLS16LNzg4W3
 VV1mosa/1Jnb1JOOqN2tl7KgO85bvuicj/qvZuV6Wm8qHpqVn1zDYIYE2
 e00/td+DpNPGfXNr7KN/Zl1ufV8WEdXcYCEAymJNCn5iDZ+mR+0Cz+ATR
 Rkl+e5QH06iBsBVpcHGI+Ue9aj4CtQkUWu2LS5cLXmxpeQ7tiScr+mzlO
 F9s6/eDRPquAblfH+4L9sQoNP0O4fEMTWUpRPCQD6VCIdZSaL0Rb+F7lH
 Ck2gxG7JrApcFldBJSAKZqjQ5anj8r31cpjD6UEJhVmfC6gYOBclJImZZ Q==;
X-CSE-ConnectionGUID: SqutZKJ2SmyDTuGWspgzgg==
X-CSE-MsgGUID: dK533m95SNKEPfKfwZEKrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6707707"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6707707"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:30 -0800
X-CSE-ConnectionGUID: BK0vz9IHTYG/RUjAoyNwoQ==
X-CSE-MsgGUID: Vo5SY+jPSnisSWcsLu6pAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17475026"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:28 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, jani.nikula@intel.com, jeevan.b@intel.com
Subject: [PATCH v4 2/4] drm: Add Kconfig.transitional for transitional Kconfig
 symbols
Date: Thu, 17 Dec 2026 19:36:14 +0200
Message-ID: <d83ee835f317e01cc7a55cd261ed742d7bb6434b.1797528775.git.jani.nikula@intel.com>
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

See also [1].

[1] https://lore.kernel.org/r/782a2b14339bf1c3406375d8750d27af38175f5d@intel.com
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

