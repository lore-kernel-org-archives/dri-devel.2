Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1CE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VULZ9q0Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C37B10E029;
	Mon, 21 Dec 2026 06:04:41 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF0410E029
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:34 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce41378f809so1823529a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797833074; x=1798437874; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wj1/oZjR8g71ndBdKHoFW8xY/GcsoaC0Dle0wlIM5H0=;
 b=VULZ9q0YJim+IT+Pk5c8ggmwnxrp1wMudTHtK9XEY2/BIJwoqf9fD8SXOB7H8QnqBC
 kiT9DzSwkvtwfYu/Qagh/quixZUYaJfuIAsdHE++C2V+1iLgR/1JcNGBd/abwr4sTIj6
 ltgaAbT1Fs4nOzAgJKWoX4SXdG8GhOdg57r+c/Bjg+QeDus35wzURn+IQiCucUdRiIO7
 iVY8sTWW0lNsMnryW9FQX6pOsekAfBEyNc2FY9K2NmX0hlIQNsKXcBFRQkvKM5j0/G4A
 KQ1KYCEZuMKfcPy/dE2gZn/jV8ABJwugn4qQTL/Qp85okoGTnnTOICpOkOktOVuzDdmp
 MaoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797833074; x=1798437874;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wj1/oZjR8g71ndBdKHoFW8xY/GcsoaC0Dle0wlIM5H0=;
 b=Owio4cbUJcHPmD9eoLkYf/uQXCqnXcpdXpDOVCX0iBOKvCh6fARW4eGRchspKOnwFX
 kC14/McERiq3aLMyFOsnspck0bhMqzQoODyI+MyyD/GUIwl8Xw63sqrSyCD9yKMpWN2x
 cVlKyNlAQ6TJass9FZMrs1nblua0bGOBEqXvHBNY2UOsoi+xwIReVUMaqCf46Rrk8yQ/
 GChgjKZ32SfK114+rwmi52uA1S05y1tZQv/Qw+GR6AAnk1gpaNkzaLbQ3lIFgo8ONyTW
 bdvXpgzE/cjkzm72kJdOoRP1xm80hpf1PYSIzDVshs5mStXyJpe0zFxpAFsXKSDFMpiV
 HpYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHNSM5DeTq8KSLM6mzAvzUuI0bPWvlmV8Hd9lLCSshE87GSirWCRNqq9kz8cKlslKWdwXf9XKzXI6w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uENS6bnSV+YPQQFU5gsc2nzkjb2r8TbzrcN+eTBcfuNUYd5DXwp
 39teGdoIDJqVRdXoILcSepj58OKvYxdLf6v7Sz6CBjWSuZa+MwsrGKTdUk77o5T5SAs=
X-Gm-Gg: AZFdTZeCJBjUjMvpVLrv+QN57UX8gmTkdR5aSH8/d1d+GJcOXKhUYlCtaL6BUcTxdy2
 /n04RzmfVhLVQxh3b55trRYHKX0o9jwwMr+Fit2tOfGwB/+Im6nYYmsT2A8Q4GCTgrIxnVzkDU0
 xaD3XuOtLKYxA1t6KgTv/nrDPFAhxzG9WZz3oCu2S3i5WlvCnWgU3zs6nqVzqae5k+YdGWjiyUr
 I5HfNyema6OJbPomVVSKsuWoPBUU3/rX8zuXkdQ6hf84WPburm004bBjTzG3czmNtk5xpSRx19p
 FHLBsZUClksT7j9KRd3SdkK/1MZUTMTJ7O0OU1sB5ytuUY6idGTMshDCFhYwg8zSstELwYi0zup
 OXqHGuJ90Gfl0Sjzg6XTViVXFw/k1sW/uNBDBYaiJlGg2A54OBL1vXNsR/mSoKjzdakNF03H0wi
 2om2vZBMlTExj6abt9mT/fVCklMIXJHCpuWCvHXiSoTkT/i0at9PJhHw04AH/VyFnGE93q3GNUn
 xVdwquC2jo21YxFh6Wi+6eui8C+zImmjMXDIW0dFfFuwrj3YMR0coU0BouFqfGzMCai9da2hC90
 gvJaVpytIs78HtLWxtYJlpWIiGeH1cDgIXjzLozyJXM4TqHKv/o2sIR1+PyUxR58LRv44KVou0F
 Jiry0OyzieJQNOXjckokTonrQw3Bf1A==
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id
 adf61e73a8af0-42cb679ab5amr5900881637.29.1797833073656; 
 Sun, 20 Dec 2026 22:04:33 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a258sm4753327a12.8.2026.12.20.22.04.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:04:33 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v6 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 21 Dec 2026 14:04:26 +0800
Message-Id: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
References: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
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
 drivers/gpu/drm/drm_edid.c | 256 ++++++++++++++++++++++++++++++++++++-
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 263 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..08c9028044ee 100644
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
@@ -3076,6 +3086,236 @@ static void edid_fixup_preferred(struct drm_connector *connector)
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
+ * Prefer the highest refresh rate mode among the modes matching the preferred
+ * mode's resolution.
+ *
+ * Some eDP panels provide several detailed timings with the same resolution
+ * but a different refresh rate, and the first (preferred) one is not the
+ * highest refresh rate. Drivers that need a stable anchor for VRR based
+ * refresh rate switching cannot rely on the EDID preferred timing in that
+ * case. Promote the highest refresh rate mode with the same resolution to be
+ * the preferred mode.
+ *
+ * Should be called right after the detailed timings have been added, to make
+ * sure the candidates only come from the panel's own timing descriptors.
+ */
+static void
+edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode = NULL, *candidate = NULL;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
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
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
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
+		struct drm_display_mode *best = NULL;
+
+		/* Honour a valid DisplayID preferred flag, but never fabricate
+		 * a preferred mode the EDID did not ask for.
+		 */
+		if (!(newmode->type & DRM_MODE_TYPE_PREFERRED) ||
+		    !mode_is_valid_timing(newmode)) {
+			newmode->type &= ~DRM_MODE_TYPE_PREFERRED;
+			return;
+		}
+
+		/* Modes added before this one may include a higher refresh
+		 * rate timing of the same resolution; prefer the highest one
+		 * instead of the first DisplayID preferred flag.
+		 */
+		list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+			if (cur_mode->hdisplay != newmode->hdisplay ||
+			    cur_mode->vdisplay != newmode->vdisplay)
+				continue;
+
+			if (!mode_flags_match(cur_mode, newmode))
+				continue;
+
+			if (!mode_is_valid_timing(cur_mode))
+				continue;
+
+			if (!best || mode_vrefresh_gt(cur_mode, best))
+				best = cur_mode;
+		}
+
+		if (best && mode_vrefresh_gt(best, newmode)) {
+			newmode->type &= ~DRM_MODE_TYPE_PREFERRED;
+			best->type |= DRM_MODE_TYPE_PREFERRED;
+		}
+		return;
+	}
+
+	if (!mode_is_valid_timing(preferred_mode)) {
+		/* The current preferred mode is invalid and will be pruned
+		 * later; keep a valid DisplayID preferred flag so that the
+		 * connector does not end up without a preferred mode.
+		 */
+		if (!mode_is_valid_timing(newmode))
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
+	if (!mode_is_valid_timing(newmode) || !mode_is_valid_timing(preferred_mode))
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
@@ -7119,6 +7359,9 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7179,6 +7422,9 @@ static int add_displayid_formula_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7229,6 +7475,14 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	 * XXX order for additional mode types in extension blocks?
 	 */
 	num_modes += add_detailed_modes(connector, drm_edid);
+
+	/*
+	 * Do this right after the detailed timings were added, so that the
+	 * candidates are limited to the panel's own timing descriptors.
+	 */
+	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+		edid_fixup_preferred_max_vrefresh(connector);
+
 	num_modes += add_cvt_modes(connector, drm_edid);
 	num_modes += add_standard_modes(connector, drm_edid);
 	num_modes += add_established_modes(connector, drm_edid);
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

