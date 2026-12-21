Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFB0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JfwHmN/5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 390B010E0EE;
	Mon, 21 Dec 2026 11:29:29 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A51C10E19F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:29:23 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce1525052a1so1645559a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797852563; x=1798457363; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KHtSo50qO00hI4uKfvCWvIKgeVs2JYn4Icr1Yz6quQY=;
 b=JfwHmN/5l1dJtd+mvAubjjMh4ZYYa32eodm3m/OUd69A0jHUp9sqiTF8kcFjSx2UJY
 YvP+BtH5T6bdKO6x5KDenUVnGuTleXIzaMhhy4IBHuWSyzYh3AGV9dcZ8sN7w9xWhRc7
 moVyVjlVqJA9luDvPBay7JMACRAQ2GRVT2heSfKDoqPv3z/RQaJES5aHNR+poiSza6jm
 t8UodIlcr9vu5JlST699nNcmTfCcLhXutveJ+e/4AjE3xBR5HCMhR6ItHW59l87ngajY
 BrvaVqVC/nRKmFpO62vRsQWiFu9vRaZFulGaKT372Qv/h8+Tvr6HiNPNlERf/4acxlGJ
 wMbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797852563; x=1798457363;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KHtSo50qO00hI4uKfvCWvIKgeVs2JYn4Icr1Yz6quQY=;
 b=gAkgpq+JghYkAjSQb8A5yKs+HA/3S/ypSbcXTfgT8VbEZ5UWD9QqBx38hObC3+skbW
 AMXAjoJZE0UlfeuvY4wPVCtu9/3c5LvjiqnqCkUAzGOtabZ3sFIUTLBhcPYLmNGfv6s8
 HhoJvYnUX4p19w3ol45vQ8xNMiGY/h46SmVbscLJQem+HjGlWFWcHjcsquHhmAxUkCU6
 UnTQpXgzhfQFrncIh95hKLeQf6DmwWEM/2U9e8VzD9oDFW7Zfcy1qmxVlhjxdumWzQAn
 oUS7XsRAqFOX5rRceIMfH8U+v5NTzP3N46PymIzZBP2cptqmtgTsu7ZQhrIjYwXGk2N1
 m68w==
X-Forwarded-Encrypted: i=1;
 AL+hErHGj0XgaDLxmKmL9TiThgSjbHtAqtuwpjsMf/sXHODCBIxCb1YqLndvlAMJDy/tvPLNTS+uYnpNZSY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkd+cP96RssV0VsBRkkQ1IvkDUY1JmBq6UponGCCo+1kuTtILu
 SxZjWIK+esG0GfpWVCi5roeLf9VfkZALesy674lpIJvhQHiC25hD3lwGq22//zPmgkL/Xq9E0dR
 oKl2YZY8=
X-Gm-Gg: AZFdTZecJTyZ9hRKwsGEr1EVV7GZe1wUt9rqkm6iPoxGI5SQFttomy27EgVK2zqZPVa
 iuUcCr/qhw3Ybzghu54ENwb4pV3NIMWAjt3OVjqO9/fyGLXIykpmnrZkgdzCwvtUMfC0M0nK26b
 d6qmJI5aKatcR4f33tI5eblP5uH5gZcf+G+LmfDlOHYhWkwUlWmGBgYtZwrqSa77vAlAmMedwsn
 UA0S9II9sx1Ecee7KgockTriwPu16tMSa6b9qrVvg+CdiZVLkstThTYTZlHGd+UeEM+exvwFvBC
 jP3Vt3iSy38GvsdMqMtdQaziy61HitnAScjRqbFfqo9LLS2AW4TTD4dTRE2WsHfsrqSe7cR4wGD
 n77U5pnEqE06pE4NQxK67xMfeps9GWaaF+dtNLkKkAwZCEwSnfbJ/WY9iUKm1dEA0+0cwsT11fl
 2viIdcbqQNS4tb4kB+IKDcQWGLo3nCAnrN9YxefzDDo6y4+w9ZBfiV+DH+8ta91YUn+65y4N0du
 0smMorjWwajbpU8NVUwV/MdfNWScgO493XoLVLQhaKCKINw0ab5KBB7hXORUywhAwiauyHPhU/x
 HOZuZ/eIgShVAFU9ZWxksyr7Eb4EkAtKbNWSwD7bVCohPIJzVEY7mOPZ7m8vmbBvey2drS1X/Ni
 L0Mk/7H9J
X-Received: by 2002:a05:6a20:9042:b0:42d:4238:d366 with SMTP id
 adf61e73a8af0-42d4238d865mr3371874637.59.1797852562893; 
 Mon, 21 Dec 2026 03:29:22 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d361551sm5727803a12.30.2026.12.21.03.29.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:29:22 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v11 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 21 Dec 2026 19:29:04 +0800
Message-Id: <4e053b1147a442bc7da3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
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
 drivers/gpu/drm/drm_edid.c | 234 ++++++++++++++++++++++++++++++++++++-
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 241 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..3b1a83ddba1e 100644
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
@@ -7228,13 +7397,76 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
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

