Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3140F606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VjkTM8/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9915110EE01;
	Mon, 21 Dec 2026 09:00:59 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12F5A10EE01
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:00:54 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so1800090a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797843653; x=1798448453; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+36T62A9Q7/8fbbqhaxlY6N2Dgjp6xM+03AxJUwyzBQ=;
 b=VjkTM8/Jg1wVgphiDeHZ4ImvTnBzblPEqNKjxZYEd4E7Vx8qg8vbfGCZ7nW7LRHxDt
 eA5llFkYHHMgvXpVehyOtGHidG1TcdmoacEGQrwYaB6/sGQUOMyQwohw1unuMig5pREd
 uvD8Ke5ksDUhAuJQoH/5S/qNEAiOqgtKRr4i13MeOpXBgXWyTq5131MHRnHhpxofBQe4
 9Vr0kfI7PHHq2BJtLxgOppVD20qzVReG6zsrX4uYXwnE629c5jBTpEXdGJBzcSWV1+DD
 B210uYZEGwYw/r5sE4aePiCT6GtTNC+70vEqFWdBUWBs9CXurhv94qRFgDnprfxJqgYQ
 3I7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797843653; x=1798448453;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+36T62A9Q7/8fbbqhaxlY6N2Dgjp6xM+03AxJUwyzBQ=;
 b=BQWS94gNW7B/byTRzZqX/EZ8FF1e45GqwNDuL1f7HG1xOL2doEfGIrXddqpKLIXLN/
 LMxfVdnA1ASbID5BLpNQDACACzTsmdhGixrmNFSAPgQdg1N+0KDqLVy1/QsBrWcUb4gs
 8Gz3VbuVxacKLIW9VuG1eBDn9wjHcGTOzTF9NKvy08mVTUTFcqgfF/cgnPLlg3VzkDs4
 rosuZGaLbwqoEcSh7Z+/Lf9zCkubU/aUQEkKwRgad+DI5yGKTy5nWkyAN0jVOOgFp5vL
 YiR06/I/rKThQt9rmrfg1ifQ4K7tUoLrNq9M6TdATik3+fdtI6yP+CAVzNr7u6+YyA9t
 dJlw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7c2+a9MudgE/Fq9cp8hDqJqEu0N1lHbsWou+tLlb5Aphb07nFkJd73ST6w3AF1WFB6RLne6rlKkw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUNfx8VUWTwj0fpGzz/9CzosSPqWrZ1QKBmdc+6nn8GWp8Rhiu
 lQyIEapm8Qegn/vrqzy5Nf8z1tNYl3lFda5PZCrUhh2b2BEFPOZLVX8EjcqeubUnKVpdxQpfzZb
 LDlyXIMo=
X-Gm-Gg: AZFdTZeHIiT1xP6PVnC8LMRLS08kfY3GCcTms0QwONfzNgbsKGwlrbd1d6U5Dr7AoWx
 /IOoNxvi3hZ8GUf0hPFrR/Ua1fBTEaokmj/nOHy9FEHjIKrloXIfGP6MHoywHniiZ2KbNVuwFom
 hOvF3x+WmOsSXe6sGgFC3Z97CaYry1LnDcgjN6PHkNdzHm9AzRJ+3Yo/L1k14SluITYlDf7HLqh
 9cCqgx6TSyzkdQdv2b6Ox1ZPSzUUSBI0sTKP112IhG/i01UCSk7f17nN+dhT8zHp0BoWIZpXJCq
 s1kJZg/bemu63DXeB5TsIT9JZF1konKRlJpGTej4/2XoX2uRSKC/exAwO+s2kUnEBufWzuCJ6j7
 Ks15eRq2xcF/FLg6sNte50fdMe4py6OKMxd/KJNBAitIFNc8yUWKQp4LwFFhEUUZDT5EGdfoHOD
 XtKmqX8wGiuUX49vO7pTlGmdBV6WL3wURbrO7hlT85Ev3B/4GWmijsO9jZ4YtE+VoGqu4hMl1Td
 81c/l5BObkfXm3JskjS0TDVmnP4CkQOk7EMb2chRiwEgfcQE6OiTDH4kPHGlBLsI+Om0fToNFff
 9IUNrWOV0cpO0ahr/bmHWEsQUltq0GRjXzErxgDsmtBfFuwyzhV4vKe4qoO22Mp3mJHccSw8naG
 7IFYxfIrs
X-Received: by 2002:a17:90b:380d:b0:3bb:72f7:ed4a with SMTP id
 98e67ed59e1d1-3bb72f7f038mr2642466a91.6.1797843653455; 
 Mon, 21 Dec 2026 01:00:53 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm11447838a91.3.2026.12.21.01.00.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:00:52 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v10 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 21 Dec 2026 17:00:31 +0800
Message-Id: <e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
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

Quirked panels:

- BOE NE140QD0-ML1
- BOE NS140WU1-M62
- CSOT MNE007DX1-3
- CSOT MNE007QB5-2
- TMA TM140ADXY03

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 227 ++++++++++++++++++++++++++++++++++++-
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 234 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..5535a5a342f2 100644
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
@@ -3076,6 +3086,163 @@ static void edid_fixup_preferred(struct drm_connector *connector)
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
+ * was not a valid timing. The PREFERRED flag is normalized to the returned
+ * mode across the whole probed_modes list, so that pre-existing flags from
+ * an earlier probe or from other ranges are cleared.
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
+	list_for_each_entry(cur_mode, &connector->probed_modes, head)
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
+
+	return preferred_mode;
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7209,6 +7376,8 @@ static int add_displayid_detailed_modes(struct drm_connector *connector,
 static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 					 const struct drm_edid *drm_edid)
 {
+	struct list_head *base_last_mode, *detailed_last_mode, *last_mode;
+	struct drm_display_mode *preferred_mode = NULL;
 	int num_modes = 0;
 
 	if (!drm_edid)
@@ -7228,13 +7397,69 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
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
+		if (preferred_mode)
+			edid_fixup_preferred_max_vrefresh(connector,
+				list_entry(last_mode->next,
+					   struct drm_display_mode, head),
+				&connector->probed_modes, preferred_mode);
+		else
+			preferred_mode =
+				edid_fixup_preferred_max_vrefresh(connector,
+					list_entry(last_mode->next,
+						   struct drm_display_mode, head),
+					&connector->probed_modes, NULL);
+
+		if (preferred_mode &&
+		    base_last_mode->next != detailed_last_mode->head.next)
+			edid_fixup_preferred_max_vrefresh(connector,
+				list_entry(base_last_mode->next,
+					   struct drm_display_mode, head),
+				detailed_last_mode->head.next, preferred_mode);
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

