Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BA6606A6B9
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g0zyTPdN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A35F10E21F;
	Mon, 14 Dec 2026 08:16:55 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEA8910E43C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:16:48 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso1514605a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 00:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797236208; x=1797841008; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YlqCEFrrvyLQedgJT94gp5uia2sGHcMO6lXcKbRwbso=;
 b=g0zyTPdNvUNRdbsZDj41KuXGOmV3R/PnJMsGmY5fM4U9rywrzapmzn7SkVJqz2MSjx
 wCNu318ZaEpsFh8H6Pu+OsmihVeo9FBfYs0EhOzupLAuNFoDAtT5Bzzvw2kEmvhWY/oz
 OwQyU//Jvi+X0dRYAvPJ2sZAVLsvIf0SiQ9YGtJHuo/igiPav/9syHsYBsR7TnR/149y
 OPBEEWsRg6a8cfgKfVDbMcaqEITJpMyySqdt/Sufda0Hr8KSWPjECK+aGGA9kx9/O7Ra
 5AknPJ++kRTYAvV9r+XdtIDwVHhYlOfdpx3/eIGzopEswEZ371CUvqQ7r09Q22O+u0Ux
 0bMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797236208; x=1797841008;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YlqCEFrrvyLQedgJT94gp5uia2sGHcMO6lXcKbRwbso=;
 b=g/AuyvSDtPPbV4hiNM5PtggVHEZvUfVfdXLWhJ/CQ1pTXDnQ6bccftZeJXmlGtWSm5
 y93guaDOFEtfnvoV6y43C2PtigMNUXGXU1byTNBXsvbrLnTkVLLzDQXEk04m3ByRf7SZ
 izfXRbn8yxN+OkrkoU0jUnMjmwAj9i3dI2YZ3Rf9rGmvUkXuwaZ5SdcI2/+GWK81Oz/E
 ELcGU1L2AISS22CZyz69teDj9EISZdUVdtGQI+Vm1HEMNYwEaRJZ31NyP3UW916JaTRo
 GXRdwdaUA99H+PNgTAoD58M0lbSgS+S6ySuOS8PQGW19v3HWt+lbhWBQvJL7w8r/vfrB
 ZaQQ==
X-Gm-Message-State: AB4q+uHWEMVnuG3FpOimEsqCuV/hHosUOad0cxxHfsJHkgu28dJqbWVH
 hRWZOWS5J+uRZFDn3b0BPJcyOdJ9rX/OvStQcDKagHcVKnSYOrgRAccb3egIZhk3ds0=
X-Gm-Gg: AZFdTZeKsiqMajV/9nyxmljuhtfVaIqah2EIeBDNmeGRWPkntnoDqJqgBtjy8IATpnx
 KUDk0BUpdW/o+2tFE3fpK9DhqxnG62JbqT552xXeoYhC/gsc3ltHjLUVb5UH2WkvjN48pNzyFIK
 2HpkiO2BUe6nWKdEKda92dlRtDFifEecqKIJj4MPg4f8cIqSPOa+YITloGOMjPtFOv+OuqU+WFS
 is5wVpxvLlwqaXnaaBz5Kh403wx5G60IUKfH4XVFcwg6z7mLR+mAMhkeV44OePGC0K53Nk1j8/A
 ADNt1wqUlkV2pcHNMZeRcJeN/bjp+7qoPdxbXJtvtTTvmngxgcuaY4wsyMICz35vn3Tn/bExFoi
 lipsdC7P93EF0n/FPBgS4P6oSloEUv59+InlSKDNW991HqlUh2HhUk7qJVImkIkyeGpHw79poLH
 ChgmXiDwdj2Zbx7IlDtrtp222gIpovjv3V2odzKkWa9wZEf9/jb7WUjCJD/Ek0qc6BBMZWPVdrv
 yLLaA19tit3VQdsapwyd32QRy5uQGTZ87DSu+EBoI442M56gI0oHSIZpdBUuRIyhiWlhGcY5pWU
 Bdz7ZM1Hi/WSXcJXy3lyXGaPkKc8xsBGVq9JYjmFWml0IU7QruXdj3nD3bTp6OA=
X-Received: by 2002:a17:90b:4a46:b0:3ac:7556:8eed with SMTP id
 98e67ed59e1d1-3b8ea02d612mr3422315a91.44.1797236208077; 
 Mon, 14 Dec 2026 00:16:48 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:16:47 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Mon, 14 Dec 2026 16:16:30 +0800
Message-Id: <20261214081631.1543137-2-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
- CSOT MNE007DX1-3
- CSOT MNE007QB5-2
- TMA TM140ADXY03

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 166 +++++++++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |   8 ++
 2 files changed, 174 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..35cd2cde6dd5 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -196,6 +196,17 @@ static const struct edid_quirk {
 	/* BOE model on HP Pavilion 15-n233sl reports 8 bpc, but is a 6 bpc panel */
 	EDID_QUIRK('B', 'O', 'E', 0x78b, BIT(EDID_QUIRK_FORCE_6BPC)),
 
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

