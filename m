Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3498606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rRBPgGrR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4193910ED4F;
	Tue, 22 Dec 2026 01:33:39 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71D9E10EF37
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:33:33 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f721f49a7eso1908925ad.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797903213; x=1798508013; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Alw1YvoURF1lE10/gs+E0RBKoYaqRqoDTd7w1pjCCUE=;
 b=rRBPgGrRNhIiisjXGRDAU9+OF+a71EpcquqGVePF0xuuVBJa6hMkIZezPjddE8eP+R
 N2OC7YUcDm1UgYCFcVjf+xOWQgyZKF/2rLY4QxN02K1HJuOWlFeXl6cX6F6xZg4qikl9
 WGPuu1KMKn4lS/0l1RCATUmsOu7O2esfoyO8qFpd6E2pOz+dUPU30dRFEJvnTSJPs1d3
 d1heMTL8/WzCxPpB6qNTS8i9z5IWEF3SuZJYwwwxQMQMvHN3gyRq4NL5iFSKweevAbYI
 yrKgnCM9kEnnTl4VEdI3bLgG4l/teujn1yBAcGC9LK4lolcPqvqEcy9uOD5OsT4CYBjo
 ITRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903213; x=1798508013;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Alw1YvoURF1lE10/gs+E0RBKoYaqRqoDTd7w1pjCCUE=;
 b=l25ZxgprN9SN1ybWE8k5IAR+wkGl2IhXu8cDyD2BZHyXhNFTwnOY80qJrRzx2YoZoU
 H0OcTw2z9RWbijOscglGL7oRxJgRvXFYyW38G1f71yK6UUmwc1R7/LX3jls/Ssr4O4uV
 MVOYqoE+CkmOBo782jmFwX37V0SGoCMoPt6A/5rcTxiXhm7GdKouerVxC3A65K6SL1T+
 jD40lGm+HOGMUujUjCSlYYHwn/xIei139N8vKiEdPV1NiCnIlAPPO7DGxGcnDtk/uGTU
 gu1Nwlmc94awfHzuP1KIB9ad+VTJfSG07Co3xI2AxBM1zP/ldAYXkRSurgf0fkBJfcBu
 aS2A==
X-Gm-Message-State: AB4q+uFnmf7me4y3vEw/jMNuelTIzEVPdhSSht6XZAMz+Nl0OItsjg7D
 tIqV4EzV0WR3RfrPk/k/8YERSkv5O9FHkKClgDKRGAOKjQkyybOuseIHGaANk3dQZaI=
X-Gm-Gg: AZFdTZcFt7dTt01odgXsxsRq5XtoPFAj7SphDXJQhKdojCs//WygUCgVv0wOGstS4xY
 jfkfrD3v+THMOtA6iek0FyZdYH7hf8xUVApdLgZ0ZVGwxCOJXmKuPnAllza7PyL3DPlcH0F2gWZ
 rWxahcSHUgrLRnHCsk02hqn4VyaJ1xHkIq3BD3xQLQLwyyhx/EGHc5qOQm/WQYIR25abI0EsroI
 wZyuRV0HBywPA/X1xLmZYFVMTzrtZXj2dMeeZVEM6COrpipNnEP5nsSkjlklJVnPl+k4uh17iIb
 oHueT7XWaLkcPltci98klVMi9fTmz+pEWCJ+EWlwgUfC6E8h2c3UxVm+Bk97bKmAMM9xYXinwTI
 7+ia2HPIdazPrjlF5ZSH8NynUBsQfk+HUwXxikFBWsdVw0heABXeiq4+kC6PTU8538n5pdndgKU
 jzDgu6LZkdZ+FrwBPMU5jZv+3rjE7lnZEQl20a8SlMNaWEeBY8MJz5C1SLUfvkAflkUBrNvSwzI
 Z1r99pgYD7khZKzr1dfcSGPEWIhuxfK4icWCdW3URWLW+UepcWpnrU6V/E8cFQs7+VPKqBTDf3d
 8xKCI5wr0uN60+V1TdV7fyle0KOIiXXFA7A0Qq574Q3VSEVpmpYGj0JA3aD+u8L51yEtM/2rvzg
 JDHlazW95
X-Received: by 2002:a17:902:f70f:b0:2f5:3d8a:63ea with SMTP id
 d9443c01a7336-2f77237b4b9mr2775575ad.11.1797903212904; 
 Mon, 21 Dec 2026 17:33:32 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a35a6sm57834395ad.6.2026.12.21.17.33.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:33:32 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: cengjianeng@huaqin.corp-partner.google.com, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v13 1/2] drm/edid: prefer the highest vrefresh native mode for
 adaptive sync panels
Date: Tue, 22 Dec 2026 09:33:13 +0800
Message-Id: <20261222013314.1727543-1-cengjianeng@huaqin.corp-partner.google.com>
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
after the base EDID block has been parsed. Handle them as well: the
DisplayID detailed timings are scanned against their own preferred mode
if the EDID parsing marked one, so a DisplayID native timing at a larger
resolution is not ignored in favour of the base block preferred mode;
otherwise they are scanned against the base block preferred mode, and a
DisplayID mode only becomes the preferred mode when it matches that
resolution and has a higher refresh rate. If the base EDID block had no
preferred mode at all, its detailed timings are scanned against the
DisplayID preferred mode instead. Following commit 2bd0db4b3f0b
("drm/i915: Allow panel fixed modes to have differing sync polarities"),
the resolution and flag matching ignores the sync polarity, as detailed
timings and drm_cvt_mode() output can legitimately differ in polarity.

The refresh rate comparison is done with cross multiplication to avoid
truncation from drm_mode_vrefresh(), and the timings are sanity checked
before being used, so an unusable descriptor leaves the preferred mode
alone.

The preferred flag is moved, not copied: it is cleared from the replaced
mode, from the other descriptor modes in the scanned ranges and from a
demoted preferred mode of another descriptor range, keeping the single
preferred mode contract. The fixup runs before the mode validation and
pruning in the mode probing helpers, so if the promoted mode can not be
driven (for example on a degraded DP link) and gets pruned, the connector
has no preferred mode in its mode list; drivers fall back to the first
probed mode in that case, which is the panel's first detailed timing, so
the fallback is the original preferred timing.

Quirked panels:

- BOE NE140QD0-ML1
- BOE NS140WU1-M62
- CSOT MNE007DX1-3
- CSOT MNE007QB5-2
- TMA TM140ADXY03

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 73 +++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 3c01cbab7508..8831cdf7f384 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -3162,14 +3162,18 @@ static bool mode_is_valid_timing(const struct drm_display_mode *mode)
  * established or CEA modes.
  *
  * @preferred_hint can carry a preferred mode found in a previously scanned
- * descriptor range, so that all descriptor ranges are scanned against the
- * same preferred mode.
+ * descriptor range. A preferred mode marked by the EDID parsing in the
+ * scanned range takes precedence as the resolution anchor, as it reflects
+ * the panel's native timing; the hint is only used when the scanned range
+ * has no preferred mode of its own.
  *
  * Returns the preferred mode, or NULL if no preferred mode was found or it
- * was not a valid timing. The PREFERRED flag is added to the promoted mode
- * without being cleared from the original preferred mode: if the promoted
- * mode is later pruned by mode_valid() checks (for example on a degraded
- * link), the connector still has the original preferred timing.
+ * was not a valid timing. The PREFERRED flag is moved: it is cleared from
+ * the replaced mode, from the other descriptor modes in the scanned range
+ * and from the hint, keeping the single preferred mode contract. If the
+ * promoted mode is later pruned by mode_valid() checks (for example on a
+ * degraded link), drivers fall back to the first probed mode, which is the
+ * panel's first detailed timing.
  */
 static struct drm_display_mode *
 edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
@@ -3182,21 +3186,18 @@ edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
 	if (!first)
 		return NULL;
 
-	preferred_mode = preferred_hint;
-
-	if (!preferred_mode) {
-		for (cur_mode = first; &cur_mode->head != end;
-		     cur_mode = list_next_entry(cur_mode, head)) {
-			if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
-				preferred_mode = cur_mode;
-				break;
-			}
+	preferred_mode = NULL;
+	for (cur_mode = first; &cur_mode->head != end;
+	     cur_mode = list_next_entry(cur_mode, head)) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
 		}
 	}
 
-	/* No preferred mode was marked by the EDID parsing, do not fabricate
-	 * one here.
-	 */
+	if (!preferred_mode)
+		preferred_mode = preferred_hint;
+
 	if (!preferred_mode)
 		return NULL;
 
@@ -3233,9 +3234,25 @@ edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
 			    connector->base.id, connector->name,
 			    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
 
+		preferred_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
 		preferred_mode = candidate;
 	}
 
+	/*
+	 * Enforce a single preferred mode: clear the flag from the other
+	 * descriptor modes in the scanned range, e.g. a DisplayID native
+	 * preferred timing that lost the promotion, and from the hint when
+	 * a preferred mode from another descriptor range won.
+	 */
+	for (cur_mode = first; &cur_mode->head != end;
+	     cur_mode = list_next_entry(cur_mode, head)) {
+		if (cur_mode != preferred_mode)
+			cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+	}
+
+	if (preferred_hint && preferred_hint != preferred_mode)
+		preferred_hint->type &= ~DRM_MODE_TYPE_PREFERRED;
+
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 
 	return preferred_mode;
@@ -7430,10 +7447,16 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	 * timing descriptors. Scan the two descriptor ranges, the base block
 	 * and extension detailed timings and the DisplayID detailed timings,
 	 * separately so that a non-descriptor mode can not be promoted to the
-	 * preferred mode. If the base EDID block had no preferred mode at
-	 * all, the base block detailed timings were never scanned either, so
-	 * scan them against the DisplayID preferred mode instead of leaving a
-	 * valid higher refresh rate detailed timing unpromoted.
+	 * preferred mode. A preferred mode marked by the EDID parsing in the
+	 * DisplayID timings is the resolution anchor of that scan, so a
+	 * DisplayID native timing at a larger resolution is not ignored in
+	 * favour of the base block preferred mode; the base block preferred
+	 * mode is only the anchor when the DisplayID timings have none, and
+	 * is demoted if the DisplayID scan ends up with a different one. If
+	 * the base EDID block had no preferred mode at all, the base block
+	 * detailed timings were never scanned either, so scan them against
+	 * the DisplayID preferred mode instead of leaving a valid higher
+	 * refresh rate detailed timing unpromoted.
 	 */
 	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
 	    !list_empty(&connector->probed_modes) &&
@@ -7442,9 +7465,9 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 		bool base_preferred = preferred_mode;
 
 		/*
-		 * Scan the DisplayID detailed timings, keeping a preferred
-		 * mode found in the base block scan, or finding one among
-		 * the DisplayID timings.
+		 * Scan the DisplayID detailed timings against their own
+		 * preferred mode if the EDID parsing marked one, or against
+		 * the base block preferred mode otherwise.
 		 */
 		preferred_mode =
 			edid_fixup_preferred_max_vrefresh(connector,
-- 
2.34.1

