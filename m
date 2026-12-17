Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F049B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X4j29iCD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D15810E8C1;
	Thu, 17 Dec 2026 04:52:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB49010E075
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797483114; x=1829019114;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=+D0cfvytTeNWitgFCT12kpVwXMg9oxnAByUjjQ2oRnQ=;
 b=X4j29iCDU2240A6wSlaRPZKOe9JmssQFpTF9fod8nKpv+In/5D6js536
 FyBblKgqBZX22ls+R4MFBwuIHkRMeyzl/xy1WxtbyJSgBOza0Z/XSwDgs
 12WPwopajvHGTh79iWta9fu238NhvSbqV8KNz6STJeqsY0Fel4RBVYfMJ
 7JI4/6pfbPiSv5j5mn3iNrJ+JDNHK9jNqOci0+GxRe01+K5zG91JFFkyi
 tw+/m2k05Nf6JokSMlOjejcOHC7O62mjkL/1k+1Q0nCMpjftNkEktZTVQ
 fIhIFUcSF6ETxzLr2tcJdqzKid7XRaX84TU4RRb3RtxkxCIgBL+s4t8yq w==;
X-CSE-ConnectionGUID: k1YPiz5oTOCUJIlo96166A==
X-CSE-MsgGUID: JRC2RVfhTL6txYndXPSiGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="164518"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="164518"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:51:54 -0800
X-CSE-ConnectionGUID: KdbM4VBkQ9e1OSZthHijzw==
X-CSE-MsgGUID: aoWZesOgTSWqaDiQ7SzEJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19548979"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
 by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 20:51:50 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 Eriksen Xie <xiaolu.xie@intel.com>
Subject: [PATCH v3] drm/edid: Don't prefer reduced blanking for standard
 timings on EDID < 1.4
Date: Thu, 17 Dec 2026 12:49:55 +0800
Message-ID: <20261217044955.1359487-1-xiaolu.xie@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

drm_monitor_supports_rb() can only read the reduced blanking flag from
the range limits descriptor on EDID 1.4. For older EDIDs it just assumes
that every digital sink supports reduced blanking.

drm_mode_std() uses that to prefer the reduced blanking variant of a
standard timing. The preference was added by
commit f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduced-blanking modes")
and only took effect once
commit 383a6d5fdd9a ("drm/edid: Add the reduced blanking DMT modes to the DMT list")
added the RB entries to the DMT table.

As a result a sink that lists, for example, 1920x1200@60 as a standard
timing (DMT 0x45, 193.25 MHz) gets DMT 0x44 (154.0 MHz, RB) instead,
even if its EDID is 1.3 with only GTF range limits and never claims RB
support. 1680x1050@60 and 1280x800@60 are replaced the same way. A DELL
P2715Q (EDID 1.3) is one such sink.

The EDID of that DELL P2715Q (edid-decode: EDID 1.3, standard timings
include DMT 0x45 1920x1200@60, GTF range limits 29-75 Hz V, 31-140 kHz H,
max dotclock 600 MHz, no reduced blanking flag):

    00 ff ff ff ff ff ff 00 10 ac ce 40 4c 35 33 32
    1d 1b 01 03 80 3c 22 78 ea ee 95 a3 54 4c 99 26
    0f 50 54 a5 4b 00 d1 00 d1 c0 b3 00 a9 40 81 80
    81 00 71 4f 01 01 b8 ce 00 50 f0 70 5a 80 18 10
    8a 00 55 50 21 00 00 1e 00 00 00 ff 00 34 30 46
    48 46 37 37 48 32 33 35 4c 0a 00 00 00 fc 00 44
    45 4c 4c 20 50 32 37 31 35 51 0a 20 00 00 00 fd
    00 1d 4b 1f 8c 3c 00 0a 20 20 20 20 20 20 01 ff
    02 03 3b f1 55 61 60 5f 5e 5d 10 1f 20 05 14 04
    13 12 11 03 02 16 15 07 06 01 23 09 1f 07 83 01
    00 00 6d 03 0c 00 10 00 00 3c 20 00 60 03 02 01
    67 d8 5d c4 01 78 c8 00 e2 0f 03 08 e8 00 30 f2
    70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 04 74 00
    30 f2 70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 02
    3a 80 18 71 38 2d 40 58 2c 45 00 55 50 21 00 00
    1e 00 00 00 00 00 00 00 00 00 00 00 00 00 00 43

Where the support is only a guess, keep the plain DMT mode if it is
within the sink's range limits and only fall back to the reduced
blanking mode when it is not, or when there is no range limits
descriptor. That keeps RB for sinks that need it to fit their pixel
clock limit. EDID 1.4 sinks that explicitly declare reduced blanking are
unchanged.

Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
---
v3: Address the Sashiko AI review of v2:
    - Only prefer the plain DMT mode if the range limits give a max pixel
      clock; with it unspecified there is nothing to show the higher
      pixel clock of the plain mode is fine, so keep the RB fallback.
    - Don't look for the range limits descriptor on EDID 1.0.
    - Keep the plain DMT mode across the RB lookup instead of freeing it
      and looking it up again.
    Not added: a Fixes: tag, the heuristic is 14 years old and this changes
    which mode is picked rather than fixing a regression.

v2: Don't nest drm_for_each_detailed_block() in drm_mode_std() (Jani).
    Look up the range limits descriptor once in add_standard_modes() and
    pass it down. Rebased on current drm-misc-next.
    https://lore.kernel.org/r/20261217043148.1355264-1-xiaolu.xie@intel.com

v1 review: https://lists.freedesktop.org/archives/dri-devel/2026-December/627582.html

 drivers/gpu/drm/drm_edid.c | 65 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 62 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index cb1e9e522..a6b5413dd 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -155,6 +155,7 @@ static const u8 amd_vsdb_min_len[] = {
 struct detailed_mode_closure {
 	struct drm_connector *connector;
 	const struct drm_edid *drm_edid;
+	const struct detailed_timing *range;
 	bool preferred;
 	int modes;
 };
@@ -3402,12 +3403,20 @@ drm_gtf2_mode(struct drm_device *dev,
 	return mode;
 }
 
+static bool std_dmt_mode_in_range(const struct drm_edid *drm_edid,
+				  const struct drm_display_mode *mode,
+				  const struct detailed_timing *range);
+
 /*
  * Take the standard timing params (in this case width, aspect, and refresh)
  * and convert them into a real mode using CVT/GTF/DMT.
+ *
+ * @range is the monitor range limits descriptor of the sink, or NULL if it
+ * has none. It is only looked at before EDID 1.4.
  */
 static struct drm_display_mode *drm_mode_std(struct drm_connector *connector,
 					     const struct drm_edid *drm_edid,
+					     const struct detailed_timing *range,
 					     const struct std_timing *t)
 {
 	struct drm_device *dev = connector->dev;
@@ -3473,10 +3482,29 @@ static struct drm_display_mode *drm_mode_std(struct drm_connector *connector,
 
 	/* check whether it can be found in default mode table */
 	if (drm_monitor_supports_rb(drm_edid)) {
+		/*
+		 * Before EDID 1.4 reduced blanking support is only guessed, so
+		 * don't let the guess replace the timing the sink listed: keep
+		 * the plain DMT mode if it is within the sink's range limits.
+		 */
+		struct drm_display_mode *plain = NULL;
+
+		if (range && drm_edid->edid->revision < 4) {
+			plain = drm_mode_find_dmt(dev, hsize, vsize,
+						  vrefresh_rate, false);
+			if (plain &&
+			    std_dmt_mode_in_range(drm_edid, plain, range))
+				return plain;
+		}
+
 		mode = drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate,
 					 true);
-		if (mode)
+		if (mode) {
+			drm_mode_destroy(dev, plain);
 			return mode;
+		}
+		if (plain)
+			return plain;
 	}
 	mode = drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate, false);
 	if (mode)
@@ -3735,6 +3763,22 @@ static bool mode_in_range(const struct drm_display_mode *mode,
 	return true;
 }
 
+/*
+ * Whether a standard timing's plain DMT mode may be used instead of the
+ * guessed reduced blanking one: it has to be within the range limits, and the
+ * range limits have to give a max pixel clock, otherwise there is nothing to
+ * show that the higher pixel clock of the plain mode is fine.
+ */
+static bool std_dmt_mode_in_range(const struct drm_edid *drm_edid,
+				  const struct drm_display_mode *mode,
+				  const struct detailed_timing *range)
+{
+	if (!range_pixel_clock(drm_edid->edid, (const u8 *)range))
+		return false;
+
+	return mode_in_range(mode, drm_edid, range);
+}
+
 static bool valid_inferred_mode(const struct drm_connector *connector,
 				const struct drm_display_mode *mode)
 {
@@ -4025,7 +4069,8 @@ do_standard_modes(const struct detailed_timing *timing, void *c)
 		const struct std_timing *std = &data->data.timings[i];
 		struct drm_display_mode *newmode;
 
-		newmode = drm_mode_std(connector, closure->drm_edid, std);
+		newmode = drm_mode_std(connector, closure->drm_edid,
+				       closure->range, std);
 		if (newmode) {
 			drm_mode_probed_add(connector, newmode);
 			closure->modes++;
@@ -4033,6 +4078,15 @@ do_standard_modes(const struct detailed_timing *timing, void *c)
 	}
 }
 
+static void find_range_limits(const struct detailed_timing *timing, void *c)
+{
+	struct detailed_mode_closure *closure = c;
+
+	if (!closure->range &&
+	    is_display_descriptor(timing, EDID_DETAIL_MONITOR_RANGE))
+		closure->range = timing;
+}
+
 /*
  * Get standard modes from EDID and add them. Standard modes can be calculated
  * using the appropriate standard (DMT, GTF, or CVT). Grab them from EDID and
@@ -4047,10 +4101,15 @@ static int add_standard_modes(struct drm_connector *connector,
 		.drm_edid = drm_edid,
 	};
 
+	/* Only EDID 1.1 to 1.3 needs the range limits, see drm_mode_std() */
+	if (drm_edid->edid->revision >= 1 && drm_edid->edid->revision < 4)
+		drm_for_each_detailed_block(drm_edid, find_range_limits,
+					    &closure);
+
 	for (i = 0; i < EDID_STD_TIMINGS; i++) {
 		struct drm_display_mode *newmode;
 
-		newmode = drm_mode_std(connector, drm_edid,
+		newmode = drm_mode_std(connector, drm_edid, closure.range,
 				       &drm_edid->edid->standard_timings[i]);
 		if (newmode) {
 			drm_mode_probed_add(connector, newmode);
-- 
2.43.0

