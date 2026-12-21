Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F16C606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SB/aWitQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E987210E253;
	Mon, 21 Dec 2026 06:39:03 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A736010E28C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:38:44 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3bba3afdf60so13617a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797835124; x=1798439924; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UsLDcUkfHjtA4k9Z2uxZNJo+M5CC5HDCx6EomKNDI4o=;
 b=SB/aWitQjaHNqce28sqIhywKd0CAXZPM2Wc12MzpxvUL66qm5QVVDRtCkcx17t+5Sc
 Fo7EPg/AC9jmGQDM+zKhtJhhLbT6e58JLMk8QqQVHhLFYP645XLCnUuhCJ31E/4DC956
 vb21lwc2xkElrcqcfRJ/lST/w/KUSz3xRhQ37oEdhjxh0BBohfcHDBJ8dXHcFl4hNwQF
 IQREOmrhT/NpHC+e+D4RsU5nDMayrt9nnJtTNHTbt7VjZeXDbA4K2lttpYYwaZH3F8iV
 Po+ELJSVXJa5ydjyF4imEq9ru4txZxKsExr47DoVLxNlHqaoHSVdAUHGStPl04kI6aNB
 RfDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797835124; x=1798439924;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UsLDcUkfHjtA4k9Z2uxZNJo+M5CC5HDCx6EomKNDI4o=;
 b=N1HM5VrphMO1qJp9ANhfPUZLq0nOrJ5fUia7r+rc3clno6QnInA07w34bTH2c/0ls0
 b/gUTKf9f264+VmJw8gsBmIKgOo9/2DQtXw3mCuSJO/GfUpvgiipiRLZB0OgY5FEuUms
 /OjNKL+Yb0Zk5R2eF/9mo0ynPBZnWxmXN0W6TFA8Ary59zWBkccbnR5sNzjrXlS/pOEI
 ifl3YxMalZzFDLrbtya+WOlCKGWfugvgy6MR7OHZvB4OMphZ0Pk7Tn3G4ZThDFmI+tiT
 Y5iTIWHm/BpQ+AxvnxVm7RYxrCQLeh3p6RKk4sfJJyuSrjBOnqmeDXdKPd5T0BOjIqhH
 oMLw==
X-Forwarded-Encrypted: i=1;
 AL+hErFD8B/x19nVW1wXTJ579+AqKnwKaGx64gW6b/hMCcUIPJZeN7Mb71gdbx9A7WAvROri046MfsoeiGg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEu+45uPydE5uUcg09bKskKtbqtqLOVX4DGe+my925oM/xffq5o
 dVCLY0db9hh9jB8YbHnXO3Ve84MprQQfaPfjBsx00wM+8nsDJURjINIsNp8sgSV8X/4=
X-Gm-Gg: AZFdTZfB1XfM/kj6233RZGBO7roUw+ZwKkGKGwUl5WW+SU+sAlvUTVeQqjy3gxow4cj
 rdMEgiy6/FBP1QG3cCEQsGEMegODW/eoYnzvKGG8gBeNey67Vtbeq0z/pCP4rAlPxOLunT35OiE
 b3fRySwp/WTq/AxSSZ3oMiOM2kmp+B992ZVxw5ZSw+qnZ9eC+s4EVR0VN0tqd/brwgpT77P66ul
 siJD9LnODSt/laz1OXP6+PIvYxYnd9iwC59KEAXCbxv+FzWlAy4EIJaEwG2nyYNSAAja/7gcdHH
 DUp1DUVOfxs9r4Wif525zMrGMGekvNMbz9TO8Flto+fOr2U8dA1rTL5CDRXSyDt8F8NMYFB3p78
 wcKJfpoF/TWesWbHnJXEnMldrjxeJB/7YxCF6PINjHJmtf0MV+Nu0GLDCXq7w1Ld/Ak3tjN1f3n
 N9MUOuP/oAtkmbDKW5eCKt15JEWz9b6+EUdUXqmGW1FAvmvldumVG8eASyo9sISuhAxy+1zHMc3
 z2okdZ2f8cSOw2GVchF0iaxs3iTYkt2ZRZaaDgxO5XYDpkZNBQNUpmth8ZZLkVUsw45PZRP7ywu
 91OdsIoVCkyJVcWIhDMMDmNRPbQ0gHVcpcNG2HdHDggUNlglpSGEzSZCHBTVKG1NriS6ZRlCjvF
 2Q1bIdHF3
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id
 98e67ed59e1d1-3bb7f335a7bmr1591828a91.40.1797835124018; 
 Sun, 20 Dec 2026 22:38:44 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24629fba4sm4581989b3a.55.2026.12.20.22.38.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:38:43 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v7 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 21 Dec 2026 14:38:35 +0800
Message-Id: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
References: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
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
 drivers/gpu/drm/drm_edid.c | 260 ++++++++++++++++++++++++++++++++++++-
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 267 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..0be25db9b93e 100644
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
@@ -3076,6 +3086,221 @@ static void edid_fixup_preferred(struct drm_connector *connector)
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
+ * Prefer the highest refresh rate mode among the descriptor modes starting
+ * at @first matching the preferred mode's resolution.
+ *
+ * Some eDP panels provide several detailed timings with the same resolution
+ * but a different refresh rate, and the first (preferred) one is not the
+ * highest refresh rate. Drivers that need a stable anchor for VRR based
+ * refresh rate switching cannot rely on the EDID preferred timing in that
+ * case. Promote the highest refresh rate mode with the same resolution to be
+ * the preferred mode.
+ *
+ * Should be called right after the timing descriptors have been added, to
+ * make sure the candidates only come from the panel's own timing
+ * descriptors: the base block detailed timings for the first call, and the
+ * modes added by add_displayid_detailed_modes() for the second one.
+ */
+static void
+edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
+				  struct drm_display_mode *first)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode = NULL, *candidate = NULL;
+
+	if (!first)
+		return;
+
+	list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	/* No preferred mode was marked by the EDID parsing, do not fabricate
+	 * one here.
+	 */
+	if (!preferred_mode)
+		return;
+
+	if (!mode_is_valid_timing(preferred_mode)) {
+		drm_dbg_kms(connector->dev,
+			    "[CONNECTOR:%d:%s] invalid preferred timing, not fixing up\n",
+			    connector->base.id, connector->name);
+		return;
+	}
+
+	list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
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
+		if (!candidate || mode_vrefresh_gt(cur_mode, candidate))
+			candidate = cur_mode;
+	}
+
+	if (!candidate || candidate == preferred_mode)
+		return;
+
+	drm_dbg_kms(connector->dev,
+		    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
+		    " replaced by " DRM_MODE_FMT "\n",
+		    connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head)
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	candidate->type |= DRM_MODE_TYPE_PREFERRED;
+}
+
+/*
+ * Handle the preferred mode coming from DisplayID rather than the base EDID
+ * block. With the highest refresh rate fixup a DisplayID preferred flag does
+ * not blindly override the previously picked preferred mode: the new mode
+ * only becomes the preferred mode if it matches the resolution (ignoring
+ * sync polarity) and mode flags of the current preferred mode and has a
+ * higher refresh rate.
+ */
+static void edid_prefer_displayid_mode(struct drm_connector *connector,
+				       struct drm_display_mode *newmode)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode = NULL;
+
+	if (!newmode)
+		return;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	if (!preferred_mode) {
+		/* Honour a valid DisplayID preferred flag, but never fabricate
+		 * a preferred mode the EDID did not ask for. The promotion of
+		 * a higher refresh rate DisplayID mode is done afterwards by
+		 * edid_fixup_preferred_max_vrefresh(), restricted to the
+		 * DisplayID timing descriptors.
+		 */
+		if (!(newmode->type & DRM_MODE_TYPE_PREFERRED) ||
+		    !mode_is_valid_timing(newmode))
+			newmode->type &= ~DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	if (!mode_is_valid_timing(preferred_mode)) {
+		/* The current preferred mode is invalid and will be pruned
+		 * later. Move the preferred flag to a valid DisplayID mode,
+		 * so that the connector does not end up without a preferred
+		 * mode, or with several of them.
+		 */
+		preferred_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+		if (!(newmode->type & DRM_MODE_TYPE_PREFERRED) ||
+		    !mode_is_valid_timing(newmode))
+			newmode->type &= ~DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	/* The quirk overrides the DisplayID preferred flag with the highest
+	 * refresh rate fixup, drop the flag from the incoming mode.
+	 */
+	newmode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	if (newmode->hdisplay != preferred_mode->hdisplay ||
+	    newmode->vdisplay != preferred_mode->vdisplay)
+		return;
+
+	if (!mode_flags_match(newmode, preferred_mode))
+		return;
+
+	if (!mode_is_valid_timing(newmode))
+		return;
+
+	if (!mode_vrefresh_gt(newmode, preferred_mode))
+		return;
+
+	drm_dbg_kms(connector->dev,
+		    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
+		    " replaced by DisplayID " DRM_MODE_FMT "\n",
+		    connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(newmode));
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head)
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+	newmode->type |= DRM_MODE_TYPE_PREFERRED;
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7119,6 +7344,9 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7179,6 +7407,9 @@ static int add_displayid_formula_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7209,6 +7440,7 @@ static int add_displayid_detailed_modes(struct drm_connector *connector,
 static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 					 const struct drm_edid *drm_edid)
 {
+	struct list_head *last_mode;
 	int num_modes = 0;
 
 	if (!drm_edid)
@@ -7229,12 +7461,38 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	 * XXX order for additional mode types in extension blocks?
 	 */
 	num_modes += add_detailed_modes(connector, drm_edid);
+
+	/*
+	 * Do this right after the detailed timings were added, so that the
+	 * candidates are limited to the panel's own timing descriptors.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+		edid_fixup_preferred_max_vrefresh(connector,
+			list_first_entry_or_null(&connector->probed_modes,
+						 struct drm_display_mode, head));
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
+	 * timing descriptors. Restrict the fixup to the modes added by
+	 * add_displayid_detailed_modes() so that a non-descriptor mode can
+	 * not be promoted to the preferred mode.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    !list_empty(&connector->probed_modes) &&
+	    last_mode->next != &connector->probed_modes)
+		edid_fixup_preferred_max_vrefresh(connector,
+			list_entry(last_mode->next, struct drm_display_mode, head));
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

