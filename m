Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAF9606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nAxQYQTx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A3810E423;
	Wed,  9 Dec 2026 09:37:00 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 213221120A4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:36:54 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce12f7fb764so310935a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 01:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796809013; x=1797413813; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8OwDElpjjjW9fndixAoDlPb7bdKfkmaCuBFlzFX/E24=;
 b=nAxQYQTxWvWSNDgT7ZtfJ+XjBHLNCDwCNChO7xnak5VpqfhKjzaU2FX5GXa1Lf/Fav
 vyg59otBWsnWeYV28UN2phEiNVTArkk9ltsR35WXHU76JWgW3fbI6+P6+lu3wR40sGfb
 FAXBoJVwRU9R3vNliI3oRc3VufFzzXiV/PuXIqFoyRw+8lTk39uCCr/V+HqMSzryl/A6
 /YLHu02adefdc/3ngHNdCxXcNmr1uvNMlDuNfkUMgeCGiFYG9Ok2aXZcOHKMO/mdcGfF
 32a2gx/Z74h/uejGSREaT6awU/KJ4HRsFMnphXiTkynadRcw+4sMJVRF2e2IfZvLZsaS
 V6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796809013; x=1797413813;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8OwDElpjjjW9fndixAoDlPb7bdKfkmaCuBFlzFX/E24=;
 b=TDGEkFrOtyLUI1H4T7Gwq6wo2BB4NOY8Jd3cZhWx5KBpBsLo4YeaSvz3lhY3iK7298
 3ahWhorrcK6mAwZsgBEcnlbPJojQ5RXkBvT5QVYgKTR5brItJtHv++gd40rqbH8rZlTS
 BiMnJna131KDxPdwROKfRS3m8BMOVhK1DRvXs6SjdcYX8qjyhEyf+YHMV3FpSPwrydb4
 TXuekWdHSZSfYsbtiwXtrzdQXen9hOySR534UiS1oTi5Bc3Hq74XyFsgZVdLc6Uq5l1n
 glyjN3HyoeEzHZ+yVvFZy/pUgyj2sq06q1VxZ3tK/51SLIHddczjmr1YOZzAuBL3LmMu
 qWwA==
X-Gm-Message-State: AB4q+uEyrOyB30PObLxF5k799w6qt9pNmlbaxHfmApqWA4grabKe5unE
 erfAPbN7STY4yM3OOaRvyAhwKMbWTSMeGL3h3DeAalBGyoZZWKLZm8DYiHXZM32Nvx0=
X-Gm-Gg: AZFdTZcb4iY29DKTKmqTCM4rHmgqe2E99OHOpQ0gR+2CFvHsmDVArnJe361vTKKXEAE
 c/4X8sZD0uAzlNfFLZ6H0KVi9rIFn7WWHMmSYKPPzcbbUhWiItMCMrrWFL+9AXFgz/a5DZZ9xLg
 MtK27Y9JoDIrwI2zRRK0/oAhuEHMC8DS7b+u4/JopN/PjNyUo9ENlsTLxIOooSS/hoNxxXG+m1j
 hv6xIBZbqDSiilpuEpxSIFrvsbY119ED6zwAOEtWdCg+7qWuoohr0VOhEC3TB5a9gnx/KxnAHLr
 tsTg7uKoBSUmIy7fWD/LqxiO+RVg3zCWVA7RxZ5UCjDHcr1GD9uE3i+W9Kq2Gwetgxx2vwimfMP
 ADciPFS6VdvMGypfwHlgghUdHN6aBUtdXKLQNvqIN1WfMOhMFfHCCX1oRDxSejvvbl2REV0kzQx
 fP3ozXKrELMaOxYj2/EgGXu7zSYz5Rge1JzoHnKOjP4tuOyerD47nU6hNNWNkj+AIJjlbKVjGaF
 QCO3MWGEjY16FUCYjAsxu5bJhGNwXT5U7ISS6v2nrLREkcMEXv0hFn+OuWdXcfdf4o9/J5Tb8+0
 decXufOaoEEJgEDVulWjmxXPa8pIrd9gpYrtMI0yFyqEkbj3BzObs8BYMRTH9so=
X-Received: by 2002:a17:90a:d88c:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3b86f38ca70mr2534752a91.61.1796809013528; 
 Wed, 09 Dec 2026 01:36:53 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b881ff9fc8sm1593003a91.0.2026.12.09.01.36.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:36:53 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, dri-misc@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Wed,  9 Dec 2026 17:36:10 +0800
Message-Id: <20261209093611.1839943-2-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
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

The DisplayID paths can also provide the preferred mode, and they run both
before and after the base EDID block, depending on the block order. Handle
them as well: a DisplayID mode that is flagged preferred overrides the
earlier pick, and otherwise it can become the preferred mode when it has
the same resolution and a higher refresh rate.

The refresh rate comparison is done with cross multiplication to avoid
truncation from drm_mode_vrefresh(), and the timings are sanity checked
before being used, so an unusable descriptor leaves the preferred mode
alone.

Quirked panels:

- BOE NE140QD0-ML1
- BOE NS140WU1-M62
- CSOT MNE007DX1-1
- CSOT MNE007QB5-1
- TMA TM140ADXY02

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 166 +++++++++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 174 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..c8ac06d35c28 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -196,6 +196,17 @@ static const struct edid_quirk {
 	/* BOE model on HP Pavilion 15-n233sl reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('B', 'O', 'E', 0x78b, BIT(EDID_QUIRK_FORCE_6BPC)),
 
+	/* BOE NE140QD0-ML1: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x390f, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* BOE NS140WU1-M62: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('B', 'O', 'E', 0x3921, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007DX1-1: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('C', 'S', 'W', 0x1481, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* CSOT MNE007QB5-1: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('C', 'S', 'W', 0x1491, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+	/* TMA TM140ADXY02: preferred timing is not the highest refresh rate */
+	EDID_QUIRK('T', 'M', 'A', 0x2153, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE)),
+
 	/* CPT panel of Asus UX303LA reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('C', 'P', 'T', 0x17df, BIT(EDID_QUIRK_FORCE_6BPC)),
 
@@ -3076,6 +3087,147 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/* Returns true if @a has a strictly higher refresh rate than @b. */
+static bool mode_vrefresh_gt(const struct drm_display_mode *a,
+			     const struct drm_display_mode *b)
+{
+	/* Avoid integer truncation of the vrefresh computation. */
+	return (u64)a->clock * b->htotal * b->vtotal >
+	       (u64)b->clock * a->htotal * a->vtotal;
+}
+
+static bool mode_is_valid_timing(const struct drm_display_mode *mode)
+{
+	return mode->clock && mode->htotal && mode->vtotal &&
+	       mode->hdisplay && mode->vdisplay &&
+	       mode->hdisplay <= mode->htotal &&
+	       mode->vdisplay <= mode->vtotal &&
+	       mode->hsync_start <= mode->htotal &&
+	       mode->hsync_end <= mode->htotal &&
+	       mode->hsync_start <= mode->hsync_end &&
+	       mode->vsync_start <= mode->vtotal &&
+	       mode->vsync_end <= mode->vtotal &&
+	       mode->vsync_start <= mode->vsync_end;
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
+	struct drm_display_mode *cur_mode, *preferred_mode, *candidate = NULL;
+
+	if (list_empty(&connector->probed_modes))
+		return;
+
+	preferred_mode = list_first_entry(&connector->probed_modes,
+					  struct drm_display_mode, head);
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
+ * block: either it overrides the previously picked preferred mode, or, for the
+ * highest refresh rate fixup, it can become the new preferred mode if it has
+ * the same resolution and a higher refresh rate.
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
+		if (newmode->type & DRM_MODE_TYPE_PREFERRED)
+			return;
+
+		newmode->type |= DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	if (newmode->type & DRM_MODE_TYPE_PREFERRED) {
+		list_for_each_entry(cur_mode, &connector->probed_modes, head)
+			cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+
+		newmode->type |= DRM_MODE_TYPE_PREFERRED;
+		return;
+	}
+
+	if (newmode->hdisplay != preferred_mode->hdisplay ||
+	    newmode->vdisplay != preferred_mode->vdisplay)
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
@@ -7119,6 +7271,9 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7179,6 +7334,9 @@ static int add_displayid_formula_modes(struct drm_connector *connector,
 		if (!newmode)
 			continue;
 
+		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE))
+			edid_prefer_displayid_mode(connector, newmode);
+
 		drm_mode_probed_add(connector, newmode);
 		num_modes++;
 	}
@@ -7229,6 +7387,14 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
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

