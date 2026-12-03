Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B055F606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv8dHNwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1359E10EB62;
	Thu,  3 Dec 2026 20:40:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07FFA10EB4D;
 Thu,  3 Dec 2026 20:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796330436; x=1827866436;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=AeUVvwFZ83zBGxCnWALL9SxPiDaCkJtOyoZPFyADgj0=;
 b=fv8dHNwRYms9coV6zO5YGfOdgn87xn9AFR6WRXxXyyPhXJ9gz2Ba5bMt
 RmioxxM//zEAtkVdkk28Y3llxQnRcG9N6OjglzS5j+K6+VGum/cIC/7Pb
 QcQnYeIwNmr5Yxv8GHfk3YL8WhQ6BtkcZPjG1Dt1cAUvSEsybfm+2YZ5L
 rCSpWzZNrqz385uY+JJJ3yjOV9AXArusar3FBkygWt74INDEewAFMN01M
 GYsT+NowXBlHc4+GwtB8oj1vweJtBfqNyNbNvlYwCpn4jP18PmJ3DxEW6
 L/hdWbeafDD51PJKwqtaXpkRz3mHeSD7ICs41odVFC5Gm9dXJtFsQilps A==;
X-CSE-ConnectionGUID: aeWlPimEQiu2PRUOQjex5g==
X-CSE-MsgGUID: 2kD6T+oKROKqwhRV2mJc2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5191423"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5191423"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:40:35 -0800
X-CSE-ConnectionGUID: XqV7/gQOQ1GAuWQGzMG1pw==
X-CSE-MsgGUID: /5rHzoBwSJKf26UhZzUutg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13762209"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.190])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:40:30 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org, jani.nikula@intel.com,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Uma Shankar <uma.shankar@intel.com>, Dave Airlie <airlied@redhat.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Date: Thu,  3 Dec 2026 22:40:10 +0200
Message-ID: <20261203204011.28738-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To break patterns, you have to break patterns.

After 12+ years of drm/i915 maintainership, it's time to move on.

Jani out, Uma in.

Fixes: 47f956477dc6 ("MAINTAINERS: Updates for drm/i915")
Cc: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Uma Shankar <uma.shankar@intel.com>
Acked-by: Dave Airlie <airlied@redhat.com>
Acked-by: Simona Vetter <simona.vetter@ffwll.ch>
Acked-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Acked-by: Tvrtko Ursulin <tursulin@ursulin.net>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
---
 MAINTAINERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index eb441f2a371a..941e64018d3b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13381,8 +13381,8 @@ F:	drivers/mtd/devices/mtd_intel_dg.c
 F:	include/linux/intel_dg_nvm_aux.h
 
 INTEL DRM DISPLAY FOR XE AND I915 DRIVERS
-M:	Jani Nikula <jani.nikula@linux.intel.com>
 M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
+M:	Uma Shankar <uma.shankar@intel.com>
 L:	intel-gfx@lists.freedesktop.org
 L:	intel-xe@lists.freedesktop.org
 S:	Supported
@@ -13392,10 +13392,10 @@ F:	drivers/gpu/drm/xe/compat-i915-headers
 F:	include/drm/intel/
 
 INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moorestown and derivative)
-M:	Jani Nikula <jani.nikula@linux.intel.com>
 M:	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
 M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
 M:	Tvrtko Ursulin <tursulin@ursulin.net>
+M:	Uma Shankar <uma.shankar@intel.com>
 L:	intel-gfx@lists.freedesktop.org
 S:	Supported
 W:	https://drm.pages.freedesktop.org/intel-docs/
-- 
2.47.3

