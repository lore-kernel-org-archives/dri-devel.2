Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713A3606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CYk0B5k0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A91B31121DE;
	Wed,  9 Dec 2026 11:19:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D44F1121D7;
 Wed,  9 Dec 2026 11:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815169; x=1828351169;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jiOnHTjGRKAp2IgIvqfiUJR8QhCFBxF5fMsJZLB/uIA=;
 b=CYk0B5k0DNTHH7ygvBbivQKVAyhihiRAt6zePMl0KBR42aKtZS9kTuKG
 PgETIyY2Cpq+NCq1cF8gWS7Dp8LmdHUq3m3AVAofQ66+bEhs+ZnL6seCy
 rAHZ0rTconZVKd9uDQ0qjqTL/6w7QTFHTt46L5vO1CRakJg1NXgC+PQ7v
 YGDBhIIqkRacZ5n7F99u6S9jY3JHNilPK36PQrftYlgLQ10+goCW6MvFj
 6TJJ3TZzFOkXi8qIGIuwG/N23Wr8dSFesp8F84A14gabej+jCM9d6Nold
 MXLGPjuw8Yq+fuwACb6Zy3r2SGPabMl8/+WbNIYVaGiOgJ7ddtcRzkEUo Q==;
X-CSE-ConnectionGUID: bvGZEeTVQ2CxplRZj6W43w==
X-CSE-MsgGUID: TN78sivrRBC2cWCYwMLNCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5789258"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5789258"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:17 -0800
X-CSE-ConnectionGUID: wDUv8fIURaubjZNrlCMPKQ==
X-CSE-MsgGUID: YgNJoGODSlO+EHn3zaZ4dA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15132350"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:15 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, jani.nikula@intel.com,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH 2/9] drm/i915/de: Nuke driver_is_i915()
Date: Wed,  9 Dec 2026 13:18:53 +0200
Message-ID: <bbdee1e301afa1ce2a125511fe2238f935397606.1796814624.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Now that both i915 and xe use the same mmio funcs for
TGL+ we can unify the intel_de_init() if-ladders for
the two drivers and get rid of driver_is_i915().

Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_de.c | 49 ++++++++-----------------
 1 file changed, 15 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
index 9fec9229c9ae..b05535178690 100644
--- a/drivers/gpu/drm/i915/display/intel_de.c
+++ b/drivers/gpu/drm/i915/display/intel_de.c
@@ -594,46 +594,27 @@ static const struct intel_mmio_funcs ptl_mmio_funcs = {
 	.write = ptl_mmio_write,
 };
 
-static bool driver_is_i915(void)
-{
-#ifdef I915
-	return true;
-#else
-	return false;
-#endif
-}
-
 void intel_de_init(struct intel_display *display)
 {
 	display->mmio.regs = intel_parent_mmio_regs(display);
 
 	spin_lock_init(&display->mmio.lock);
 
-	/*
-	 * TODO: enable unclaimed register detection
-	 * (ideally without the lock) for xe and get
-	 * rid of driver_is_i915().
-	 */
-	if (driver_is_i915()) {
-		if (DISPLAY_VER(display) >= 12)
-			display->mmio.funcs = &tgl_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 9 ||
-			 display->platform.broadwell || display->platform.haswell)
-			display->mmio.funcs = &hsw_mmio_funcs;
-		else if (display->platform.valleyview || display->platform.cherryview)
-			display->mmio.funcs = &vlv_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 6)
-			display->mmio.funcs = &snb_mmio_funcs;
-		else
-			display->mmio.funcs = &i9xx_mmio_funcs;
-	} else {
-		if (DISPLAY_VER(display) >= 30)
-			display->mmio.funcs = &ptl_mmio_funcs;
-		else if (DISPLAY_VER(display) >= 20)
-			display->mmio.funcs = &lnl_mmio_funcs;
-		else
-			display->mmio.funcs = &tgl_mmio_funcs;
-	}
+	if (DISPLAY_VER(display) >= 30)
+		display->mmio.funcs = &ptl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 20)
+		display->mmio.funcs = &lnl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 12)
+		display->mmio.funcs = &tgl_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 9 ||
+		 display->platform.broadwell || display->platform.haswell)
+		display->mmio.funcs = &hsw_mmio_funcs;
+	else if (display->platform.valleyview || display->platform.cherryview)
+		display->mmio.funcs = &vlv_mmio_funcs;
+	else if (DISPLAY_VER(display) >= 6)
+		display->mmio.funcs = &snb_mmio_funcs;
+	else
+		display->mmio.funcs = &i9xx_mmio_funcs;
 
 	if (display->mmio.funcs->check_for_unclaimed_mmio)
 		WRITE_ONCE(display->mmio.unclaimed_mmio_check, true);
-- 
2.47.3

