Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459E4606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FW4q5szj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4B2510F5B6;
	Mon, 21 Dec 2026 12:08:12 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6DF810F5A8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:07:57 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f71d900664so8016775ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797854877; x=1798459677; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YBK8xQGuuUyPchluGseYauZ1zoHpCqF6MrntuB4xX3Y=;
 b=FW4q5szj7vLy5JhrptPx2zciLccREO4h3KHPhK2wGaC/n5ujJKg/tBf4qI3mQQZX27
 sILOu66i3R0LWBOxKWVWYdneXH7dxJgZwREhwMb2Wrhq52c705Smge69DJDqlN51itt0
 UaVR1KZaQ9XO5cO2KRruqynjRkayKwAwC5fMrQtd/o+fsCYxSw1NBXkxAiI+dO1IGkrT
 FnsF3pD02dVdL3l5mtevfK30rGhrr9rDc9spD9sctI5HsAftsB0uLi2c9B35br/NQMNH
 am8W2qC8UrayljdVyNtVSmJRcmpv/j5pW/6guoiEu1NMWJ3MzxZwxzsCPdb2gJ8vnoej
 BuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854877; x=1798459677;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YBK8xQGuuUyPchluGseYauZ1zoHpCqF6MrntuB4xX3Y=;
 b=ORRL+tXM3maUuvxwJraP2CDKGNegyV/Vd5+XT/yrjqleyTFgsOYZaM/PFr6IgBadpi
 Mu9takVkkErpI/vktBtW03XUj9dGv9MuR5ojUTpQF1GCxi61HqaHk+6r6hE1AMv86Ri0
 e0F5ijJchIx1PEZWG+oDJsOZCjjthlTEOVsR2wUFoh17KqC1E1MFPq7z1x8dEa0+h7sq
 B95e/9EDa+EC/e1pmSCd4gKuFHh5h2JmHTwaa7O94xpyfWzjAOX1AQ6/jX5frK0cwYU0
 8psqA15HcDc1l/mH+TFFjcVIilCxwcQRTg8c4GcbtFSxudUgvgyRLKx/OxSFpapdfaUi
 +glA==
X-Gm-Message-State: AB4q+uEB456F+YMCABbnzCS8uOwX8ZjkVcLEj8rBfMZ3tOTRG+82X2i9
 +1qwxwqHVPu7uCFVbTUS+mYzWjAGypV/A4OhHdNcnD1uh57Y01hCXOMQqvfntzWUcHQm/LUJe9R
 v5aHOA94=
X-Gm-Gg: AZFdTZcGtreikhSS5RrQA3etuywERMsM1VADTINnn8L16w1xgC/6zm7jxTXQh1Vx99T
 tPnxBBFCaUh9wn+q6ZZYqEQGHh0N35gLTum9ihW+ckjdA0Kp0LdgQWaC+8lIoxa3U0CtA/bu6MS
 MIJkAyTnrvSj85xE/Skkx9iCZKnkNPQLylnql9mjYk/OZWxvVr+w3boP3xEwXGdk95WEr/VJngw
 3NUb6v79hxRgrd20j8WgU8EjxGmAs8nracG3yk+XEQxJe4lb1nGJXS6eCgnbImhFgHY1y3w0gaD
 BS+OX77bgxumgTj5r92WvuIKYc6+CH0GityDSUMkDW702aNv1pc4CIYB9RUjMrD9TMSH0R1aM96
 aUfh3vXDKsHpSOA+O7GUFGWgwOvG6Jkk+pom8HFbbCmgK2thJYOL5FMWUIDgvr/ZluAwZyeG8VE
 XY9hAyilFg9gDA0VGxgxbpvMmXC3USMsUTN/nD0B3N8Hhe2ASEo+IvtZgREWfrbNDznb1552WYK
 gahQ2Yr47GjStkHtYoQByfRsg3oEq/g+T2jgrh+0hNCw+HiDiY2i6j/4rErz6VrXinCY0zOUjOJ
 DI9slnKOawQi6nBeSvl4zQPsJ74WtFwcoh2J2+iS+nMJnKMQxN+xTfzmSztlnEFyn9EoS5SU2fz
 /G08mbiLU
X-Received: by 2002:a17:903:324d:b0:2f5:34d5:54ee with SMTP id
 d9443c01a7336-2f58cffc11bmr52735405ad.36.1797854876729; 
 Mon, 21 Dec 2026 04:07:56 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f72cf31eaesm20540655ad.17.2026.12.21.04.07.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:07:56 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 sashiko-bot@kernel.org
Subject: [PATCH v12 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 21 Dec 2026 20:07:49 +0800
Message-Id: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some eDP panels advertise several detailed timings with the same native
resolution but a different refresh rate, and the preferred (first detailed)
timing is not the highest refresh rate one. Drivers that need a stable
anchor for VRR based refresh rate switching cannot rely on the EDID
preferred timing in that case: anchoring the pipe on the low refresh rate
clock family makes every switch to the high refresh rate require a full
modeset and the panel blinks.

Add a new EDID quirk that makes the mode probing promote the highest
refresh rate mode of the preferred mode's resolution to be the preferred
mode. The candidates are limited to the timing descriptors of the panel
itself by running the fixup right after the detailed timings have been
added.

The DisplayID paths can also provide the preferred mode, and they run
after the base EDID block has been parsed. Handle them as well: if no
preferred mode exists yet, a valid DisplayID preferred flag is honoured
(preferring the highest refresh rate mode of that resolution), and
otherwise a DisplayID mode only becomes the preferred mode when it
matches the current preferred mode's resolution and has a higher refresh
rate. Following commit 2bd0db4b3f0b ("drm/i915: Allow panel fixed modes
to have differing sync polarities"), the resolution and flag matching
ignores the sync polarity, as detailed timings and drm_cvt_mode() output
can legitimately differ in polarity.

The refresh rate comparison is done with cross multiplication to avoid
truncation from drm_mode_vrefresh(), and the timings are sanity checked
before being used, so an unusable descriptor leaves the preferred mode
alone.

The promoted mode is flagged as preferred in addition to the original
preferred timing, whose flag is left in place. The fixup runs before the
mode validation and pruning in the mode probing helpers, so if the
promoted mode can not be driven (for example on a degraded DP link) and
gets pruned, the connector still has the original preferred timing and
is never left without a preferred mode.

Quirked panels:

- BOE NE140QD0-ML1
- BOE NS140WU1-M62
- CSOT MNE007DX1-3
- CSOT MNE007QB5-2
- TMA TM140ADXY03

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 232 ++++++++++++++++++++++++++++++++++++-
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 239 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..3c01cbab7508 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -195,7 +195,6 @@ static const struct edid_quirk {
 
 	/* BOE model on HP Pavilion 15-n233sl reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('B', 'O', 'E', 0x78b, BIT(EDID_QUIRK_FORCE_6BPC)),
-
 	/* CPT panel of Asus UX303LA reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('C', 'P', 'T', 0x17df, BIT(EDID_QUIRK_FORCE_6BPC)),
 
@@ -312,6 +311,17 @@ static const struct edid_quirk {
 
 	/* HP ZR24w DP AUX DPCD access requires probing to prevent corruption. */
 	EDID_QUIRK('H', 'W', 'P', 0x2869, BIT(DRM_EDID_QUIRK_DP_DPCD_PROBE)),
+
+	/* BOE NE140QD0-ML1: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x390f, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* BOE NS140WU1-M62: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x3921, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007DX1-3: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('C', 'S', 'W', 0x14a3, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007QB5-2: anchor VRR on the highest refresh rate fixed mode */
+	EDID_QUIRK('C', 'S', 'W', 0x14a6, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* TMA TM140ADXY03: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('T', 'M', 'A', 0x2174, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
 };
 
 /*
@@ -3076,6 +3086,161 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/* Returns true if @a has a strictly higher refresh rate than @b. */
+static bool mode_vrefresh_gt(const struct drm_display_mode *a,
+			     const struct drm_display_mode *b)
+{
+	u64 a_num = a->clock, b_num = b->clock;
+	u64 a_den, b_den;
+
+	/* Match drm_mode_vrefresh() semantics for interlaced, doublescan and
+	 * multi-frame (vscan > 1) timings.
+	 */
+	if (a->flags & DRM_MODE_FLAG_INTERLACE)
+		a_num *= 2;
+	if (b->flags & DRM_MODE_FLAG_INTERLACE)
+		b_num *= 2;
+
+	a_den = (u64)a->htotal * a->vtotal;
+	b_den = (u64)b->htotal * b->vtotal;
+
+	if (a->flags & DRM_MODE_FLAG_DBLSCAN)
+		a_den *= 2;
+	if (a->vscan > 1)
+		a_den *= a->vscan;
+
+	if (b->flags & DRM_MODE_FLAG_DBLSCAN)
+		b_den *= 2;
+	if (b->vscan > 1)
+		b_den *= b->vscan;
+
+	/* Avoid integer truncation of the vrefresh computation. */
+	return a_num * b_den > b_num * a_den;
+}
+
+/* Match the mode flags ignoring the sync polarity, following the precedent
+ * of commit 2bd0db4b3f0b ("drm/i915: Allow panel fixed modes to have
+ * differing sync polarities"): detailed timings and drm_cvt_mode() output
+ * can legitimately differ in sync polarity.
+ */
+static bool mode_flags_match(const struct drm_display_mode *a,
+			     const struct drm_display_mode *b)
+{
+	const unsigned int sync_polarity = DRM_MODE_FLAG_PHSYNC |
+					   DRM_MODE_FLAG_NHSYNC |
+					   DRM_MODE_FLAG_PVSYNC |
+					   DRM_MODE_FLAG_NVSYNC;
+
+	return (a->flags & ~sync_polarity) == (b->flags & ~sync_polarity);
+}
+
+static bool mode_is_valid_timing(const struct drm_display_mode *mode)
+{
+	return mode->clock && mode->htotal && mode->vtotal &&
+	       mode->hdisplay && mode->vdisplay &&
+	       mode->hdisplay <= mode->hsync_start &&
+	       mode->hsync_start <= mode->hsync_end &&
+	       mode->hsync_end <= mode->htotal &&
+	       mode->vdisplay <= mode->vsync_start &&
+	       mode->vsync_start <= mode->vsync_end &&
+	       mode->vsync_end <= mode->vtotal;
+}
+
+/*
+ * Prefer the highest refresh rate mode among the descriptor modes in the
+ * range [@first, @end) matching the preferred mode's resolution.
+ *
+ * Some eDP panels provide several detailed timings with the same resolution
+ * but a different refresh rate, and the first (preferred) one is not the
+ * highest refresh rate. Drivers that need a stable anchor for VRR based
+ * refresh rate switching cannot rely on the EDID preferred timing in that
+ * case. Promote the highest refresh rate mode with the same resolution to be
+ * the preferred mode.
+ *
+ * The range must only contain the panel's own timing descriptors: the base
+ * block and extension detailed timings, never the CVT, standard,
+ * established or CEA modes.
+ *
+ * @preferred_hint can carry a preferred mode found in a previously scanned
+ * descriptor range, so that all descriptor ranges are scanned against the
+ * same preferred mode.
+ *
+ * Returns the preferred mode, or NULL if no preferred mode was found or it
+ * was not a valid timing. The PREFERRED flag is added to the promoted mode
+ * without being cleared from the original preferred mode: if the promoted
+ * mode is later pruned by mode_valid() checks (for example on a degraded
+ * link), the connector still has the original preferred timing.
+ */
+static struct drm_display_mode *
+edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
+				  struct drm_display_mode *first,
+				  struct list_head *end,
+				  struct drm_display_mode *preferred_hint)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode, *candidate;
+
+	if (!first)
+		return NULL;
+
+	preferred_mode = preferred_hint;
+
+	if (!preferred_mode) {
+		for (cur_mode = first; &cur_mode->head != end;
+		     cur_mode = list_next_entry(cur_mode, head)) {
+			if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+				preferred_mode = cur_mode;
+				break;
+			}
+		}
+	}
+
+	/* No preferred mode was marked by the EDID parsing, do not fabricate
+	 * one here.
+	 */
+	if (!preferred_mode)
+		return NULL;
+
+	if (!mode_is_valid_timing(preferred_mode)) {
+		drm_dbg_kms(connector->dev,
+			    "[CONNECTOR:%d:%s] invalid preferred timing, not fixing up\n",
+			    connector->base.id, connector->name);
+		return NULL;
+	}
+
+	/* Do not replace the preferred mode on a vrefresh tie. */
+	candidate = preferred_mode;
+
+	for (cur_mode = first; &cur_mode->head != end;
+	     cur_mode = list_next_entry(cur_mode, head)) {
+		if (cur_mode->hdisplay != preferred_mode->hdisplay ||
+		    cur_mode->vdisplay != preferred_mode->vdisplay)
+			continue;
+
+		if (!mode_flags_match(cur_mode, preferred_mode))
+			continue;
+
+		if (!mode_is_valid_timing(cur_mode))
+			continue;
+
+		if (mode_vrefresh_gt(cur_mode, candidate))
+			candidate = cur_mode;
+	}
+
+	if (candidate != preferred_mode) {
+		drm_dbg_kms(connector->dev,
+			    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
+			    " replaced by " DRM_MODE_FMT "\n",
+			    connector->base.id, connector->name,
+			    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
+
+		preferred_mode = candidate;
+	}
+
+	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
+
+	return preferred_mode;
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7209,6 +7374,8 @@ static int add_displayid_detailed_modes(struct drm_connector *connector,
 static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 					 const struct drm_edid *drm_edid)
 {
+	struct list_head *base_last_mode, *detailed_last_mode, *last_mode;
+	struct drm_display_mode *preferred_mode = NULL;
 	int num_modes = 0;
 
 	if (!drm_edid)
@@ -7228,13 +7395,76 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	 *
 	 * XXX order for additional mode types in extension blocks?
 	 */
+	base_last_mode = connector->probed_modes.prev;
 	num_modes += add_detailed_modes(connector, drm_edid);
+	detailed_last_mode = connector->probed_modes.prev;
+
+	/*
+	 * Do this right after the detailed timings were added, so that the
+	 * candidates are limited to the panel's own timing descriptors.
+	 * Start from the first mode added by add_detailed_modes(), so that
+	 * modes already on probed_modes from an earlier probe are not
+	 * scanned.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    !list_empty(&connector->probed_modes) &&
+	    base_last_mode->next != &connector->probed_modes)
+		preferred_mode =
+			edid_fixup_preferred_max_vrefresh(connector,
+				list_entry(base_last_mode->next,
+					   struct drm_display_mode, head),
+				&connector->probed_modes, NULL);
+
 	num_modes += add_cvt_modes(connector, drm_edid);
 	num_modes += add_standard_modes(connector, drm_edid);
 	num_modes += add_established_modes(connector, drm_edid);
 	num_modes += add_cea_modes(connector, drm_edid);
 	num_modes += add_alternate_cea_modes(connector, drm_edid);
+
+	last_mode = connector->probed_modes.prev;
 	num_modes += add_displayid_detailed_modes(connector, drm_edid);
+
+	/*
+	 * The DisplayID detailed timings are added after the CVT, standard,
+	 * established and CEA modes, which do not come from the panel's own
+	 * timing descriptors. Scan the two descriptor ranges, the base block
+	 * and extension detailed timings and the DisplayID detailed timings,
+	 * separately so that a non-descriptor mode can not be promoted to the
+	 * preferred mode. If the base EDID block had no preferred mode at
+	 * all, the base block detailed timings were never scanned either, so
+	 * scan them against the DisplayID preferred mode instead of leaving a
+	 * valid higher refresh rate detailed timing unpromoted.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    !list_empty(&connector->probed_modes) &&
+	    last_mode->next != &connector->probed_modes) {
+		/* Was the preferred mode already found in the base block? */
+		bool base_preferred = preferred_mode;
+
+		/*
+		 * Scan the DisplayID detailed timings, keeping a preferred
+		 * mode found in the base block scan, or finding one among
+		 * the DisplayID timings.
+		 */
+		preferred_mode =
+			edid_fixup_preferred_max_vrefresh(connector,
+				list_entry(last_mode->next,
+					   struct drm_display_mode, head),
+				&connector->probed_modes, preferred_mode);
+
+		/*
+		 * If the preferred mode comes from the DisplayID timings,
+		 * the base block detailed timings were not scanned against
+		 * it yet.
+		 */
+		if (preferred_mode && !base_preferred &&
+		    base_last_mode->next != detailed_last_mode->next)
+			edid_fixup_preferred_max_vrefresh(connector,
+				list_entry(base_last_mode->next,
+					   struct drm_display_mode, head),
+				detailed_last_mode->next, preferred_mode);
+	}
+
 	if (drm_edid->edid->features & DRM_EDID_FEATURE_CONTINUOUS_FREQ)
 		num_modes += add_inferred_modes(connector, drm_edid);
 
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index a2617aa34edf..cf9d9b2640b8 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -113,6 +113,14 @@ enum drm_edid_quirk {
 	/* Do a dummy read before DPCD accesses, to prevent corruption. */
 	DRM_EDID_QUIRK_DP_DPCD_PROBE,
 
+	/*
+	 * The panel advertises several refresh rates for the same resolution,
+	 * but the EDID preferred (first detailed) timing is not the highest
+	 * refresh rate one. Prefer the highest refresh rate mode so that the
+	 * driver has a stable anchor for VRR based refresh rate switching.
+	 */
+	DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE,
+
 	DRM_EDID_QUIRK_NUM,
 };
 
-- 
2.34.1

