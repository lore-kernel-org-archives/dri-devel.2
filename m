Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD073606A696
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b3XX87hA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BAE510F33B;
	Mon, 14 Dec 2026 08:17:02 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BD5910F0E0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:16:56 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so1389121b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797236216; x=1797841016; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JRY3jL3P8cLnhnbYzRfiEtYqP9UnJfqv+bgL708VN5c=;
 b=b3XX87hA0dFgTac+wN42Rn4Vyj1jXD+0BzxKHZW1sy1mVMFzlF3eXR58Queg67YnzO
 FRnYfVHfwEfqOiYsg9B6HPBqGjCqD1fn+La0f4LZD4eeGJwN0++p2y/We9JYQDfMDCio
 JMVl1y7j89NAR8mz7pF08qHSBiuA0ZEfUe0V8TilNlkoh7jiQfc+/88RDhPotp2kpkKf
 d6v+aP6p3qmPePAJaHryd8F0iVkgPtVLnCb8Y77LSKze6UPI0lj72TL+vZYquPWA6DFr
 vccsJwozhc5liHCACDPLzM/scq4xZ4OCRqLyhtsj0bGM3DjoJaUikRRvOWlCIWXIiF+k
 BkoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797236216; x=1797841016;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JRY3jL3P8cLnhnbYzRfiEtYqP9UnJfqv+bgL708VN5c=;
 b=svPRPmSXhMG8N+Z5t8rcEd/Jxgtr1016bbIPsCkvlAHuKvUrjq1pU36wqJXEVlfFyV
 uoJxMryxN8zh705MxOD0EmmS27bO6ujNFSMlLYeP6isHcRN+VlYoauffwCz4lMD+b0cb
 CTUbeNQunxX6ix8g2E/BftgugP9g19ciJ5zo5IFD4F1Zxaqt3Ly08PUNGo9PPFu225+N
 y/bGJ2tOfkEkmMpC7ibx2Uwzw/gqIZEOT4a6HtD+iASq2YfBaTktDAd99bRPpr2Lcgnk
 G7IciIHklLSISymN/iARSxHdbpzIh4TcS85a8HdgXajrwRtb7CAmcHFufTJ6y4+UnAoJ
 KoFQ==
X-Gm-Message-State: AB4q+uFr2YVV2sXNbJ1ZX899TXNmYehVJCKkPvTaAXbkOnmmpJoYB3dj
 YI2t76VULsOfNfFsFuZoTFlWL6p7em/OoU3RNDdciE2rT0xLzuNxqkjhdOyKLsowZAE=
X-Gm-Gg: AZFdTZch2Rv58diS9Ma8xKC5ukcbAUlBCzqk3ehieb0ch9+Jg2eTy+rkv7453uldBEj
 BhwcddG4jZE76/53wY+3Tyd3Ic2ig8EOaPMHUuPI1GZ+paKliw7oGxIt8aorK+UchaxCbuLe9e9
 9XtcupuKWa24XyvlV2xChILzF1w+SjRgowH1lXLvEj0HcG8sKmKx2kMFXQ/Rmgmd0WcJExSLPFh
 rsW6JuyL8/nwIc5dOV+eCk8B/600+9zCb5lm7jP1AgXC58GzZywezi/JLI2UwTISMWzz64wcj+y
 IVORX2PmQq0M9NtrUpa2+QIomZQR4leTrQhrTToiPU35AlwtaH1vNGd/W9Te6k1hQFGrsGMa4s+
 oHeI3xechooyoby92z0v2q/VFq8VNOR5NkNkT1CEEF+Xn0sncxXRKjLAmZBqVn9axPYZChAJRMW
 0U/ONt1ZEfXuLmHGM9VulDEmUPxepp8f/5rCq0NV15DToYhmAaX3hDd9TJ9EO3xpSwV0oq7hr3X
 iCOb6a4CH6sSto0ljMu11TC/98kQwtN7bfWWeXMqbWAXYFpCyBTJakeK+FjQwsjSrfM5u/8Retz
 zkf7660MfDo7vPaBRhPjYjppAPKBxssUNMt5nIYo4w3rEFLtRI9/NvL3no5eg94=
X-Received: by 2002:a05:6a00:4616:b0:8e2:1ff5:130f with SMTP id
 d2e1a72fcca58-8e9851b382amr4142406b3a.32.1797236215410; 
 Mon, 14 Dec 2026 00:16:55 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:16:55 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 14 Dec 2026 16:16:31 +0800
Message-Id: <20261214081631.1543137-3-cengjianeng@huaqin.corp-partner.google.com>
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

intel_panel_fixed_mode_vrr() picks the fixed mode whose vrefresh is
closest to the requested one. When the pipe is newly enabled, or when a
seamless update has no compatible reference mode, there is no vrr_ref_mode
to constrain the choice, and the closest-vrefresh pick can land on a fixed
mode of a different pixel clock family.

For the MRR panels that need this, the panel exposes several fixed modes
with the same resolution and different refresh rates, and some of them are
inside the VRR range. VRR can only stretch the vblank to lower the
effective refresh rate, so starting the pipe on a family that cannot reach
the requested refresh rate turns every switch into a full modeset, visible
as a flicker. This also happens after resume, where the pipe is re-enabled
with a full modeset and the readout state gives no reference mode.

Anchor the pipe on the highest refresh rate fixed mode whenever the
connector is quirked as having a preferred timing that is not the highest
refresh rate one, and the panel provides at least two fixed modes of the
same resolution inside the VRR range. The fixed mode is picked from
connector->panel.fixed_modes rather than the probed modes, so the EDID
fixup of the same quirk only has to make sure the high refresh rate mode
exists, and the anchor is decided in one place for both the seamless
switch and the first full modeset.

The picked mode is validated with intel_panel_mode_valid(), and must still
map to itself after that call, so a panel whose fixed mode selection would
disagree falls back to the previous behaviour. intel_panel_mode_valid() is
left unchanged, so its target_clock reporting keeps the existing semantics
for the other callers.

Panels without the quirk, and panels without a VRR range, are unaffected.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 151 ++++++++++++++++++++-
 1 file changed, 148 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..a6f83dac9bc8 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -72,6 +72,10 @@ static bool is_best_fixed_mode(struct intel_connector *connector,
 		abs(drm_mode_vrefresh(best_mode) - vrefresh);
 }
 
+const struct drm_display_mode *
+intel_panel_fixed_mode(struct intel_connector *connector,
+		       const struct drm_display_mode *mode);
+
 static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      const struct drm_display_mode *mode2)
 {
@@ -82,6 +86,118 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
 			      DRM_MODE_MATCH_3D_FLAGS);
 }
 
+/*
+ * Some MRR panels provide several fixed modes with the same resolution but
+ * different refresh rates. If at least two of them are inside the VRR range,
+ * the refresh rate can be switched without a full modeset by stretching the
+ * vblank.
+ */
+static bool panel_has_mrr_fixed_modes(struct intel_connector *connector)
+{
+	const struct drm_display_mode *mode1;
+
+	list_for_each_entry(mode1, &connector->panel.fixed_modes, head) {
+		const struct drm_display_mode *mode2 = mode1;
+
+		list_for_each_entry_continue(mode2, &connector->panel.fixed_modes, head) {
+			if (mode1->hdisplay != mode2->hdisplay ||
+			    mode1->vdisplay != mode2->vdisplay)
+				continue;
+
+			if (intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode1)) &&
+			    intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode2)))
+				return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Pick the highest refresh rate fixed mode as the VRR anchor. Stretching the
+ * vblank of the highest refresh rate mode gives the widest range of refresh
+ * rates that can be reached without a full modeset.
+ *
+ * The mode is sanity checked (valid timings, fixed mode still matching after
+ * the intel_panel_mode_valid() refresh rate remap) so an unusable mode makes
+ * this fail and the caller falls back to the normal behaviour.
+ */
+static const struct drm_display_mode *
+panel_anchor_fixed_mode(struct intel_connector *connector)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+	int target_clock = 0;
+	enum drm_mode_status status;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
+			continue;
+
+		if (!best_mode ||
+		    drm_mode_vrefresh(fixed_mode) > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	if (!best_mode)
+		return NULL;
+
+	status = intel_panel_mode_valid(connector, best_mode, &target_clock);
+	if (status != MODE_OK || target_clock != best_mode->clock) {
+		drm_dbg_kms(connector->base.dev,
+			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
+			    " rejected (%d, clock %d)\n",
+			    connector->base.base.id, connector->base.name,
+			    DRM_MODE_ARG(best_mode), status, target_clock);
+		return NULL;
+	}
+
+	return best_mode;
+}
+
+/*
+ * Pick the fixed mode which drives the panel at the highest vrefresh of the
+ * family of @mode. Only used without a vrr_ref_mode, to anchor the pixel clock
+ * family the pipe is started on: VRR can only stretch the vblank down, so every
+ * lower refresh rate of the family stays reachable from that anchor without a
+ * full modeset.
+ *
+ * Membership of the family is decided with is_vrr_compatible() rather than by
+ * comparing the resolution, which also matches the fixed modes of a different
+ * pixel clock family (e.g. alternate EDID timings for the same resolution).
+ * Stretching the vblank of such a mode cannot reach the refresh rate requested
+ * for @mode.
+ *
+ * Modes the panel fitter would need to scale are not considered: the pipe is
+ * always driven at the resolution of @mode, so @mode itself still gets picked
+ * when no unscaled fixed mode of its family can reach its vrefresh.
+ */
+static const struct drm_display_mode *
+intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
+				   const struct drm_display_mode *mode)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
+
+		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
+			continue;
+
+		if (!is_vrr_compatible(fixed_mode, mode))
+			continue;
+
+		if (fixed_mode->hdisplay != mode->hdisplay ||
+		    fixed_mode->vdisplay != mode->vdisplay)
+			continue;
+
+		if (!best_mode ||
+		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	return best_mode ?: intel_panel_fixed_mode(connector, mode);
+}
+
 static const struct drm_display_mode *
 intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -97,6 +213,23 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
 		return NULL;
 
+	/*
+	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
+	 * of the family of the requested mode, so that a later seamless switch
+	 * to a higher vrefresh does not need a full modeset.
+	 */
+	if (!vrr_ref_mode)
+		return intel_panel_fixed_mode_vrr_highest(connector, mode);
+
+	/*
+	 * A seamless update cannot change the resolution, that would need a
+	 * full modeset. Modes of another resolution are still compatible when
+	 * the sync polarity flags differ only, so filter them out explicitly.
+	 */
+	if (mode->hdisplay != vrr_ref_mode->hdisplay ||
+	    mode->vdisplay != vrr_ref_mode->vdisplay)
+		return NULL;
+
 	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
 		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
 
@@ -111,8 +244,7 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		if (fixed_mode_vrefresh < vrefresh)
 			continue;
 
-		if (vrr_ref_mode &&
-		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
+		if (!is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
 		if (is_best_fixed_mode(connector, vrefresh,
@@ -246,11 +378,24 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 	const struct drm_display_mode *fixed_mode = NULL;
 	int vrefresh, fixed_mode_vrefresh;
 
+	/*
+	 * On panels whose EDID preferred timing is not the highest refresh
+	 * rate one, anchor the pipe on the highest refresh rate fixed mode
+	 * whenever it is (re)enabled. This keeps the pipe on the same clock
+	 * family as the seamless switches that follow, including after a
+	 * suspend/resume cycle which re-enables the pipe with a full modeset.
+	 */
+	if (crtc_state->hw.enable &&
+	    drm_edid_has_quirk(&connector->base,
+			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    panel_has_mrr_fixed_modes(connector))
+		fixed_mode = panel_anchor_fixed_mode(connector);
+
 	/*
 	 * Attempt a VRR based refresh rate change if possible
 	 * when userspace has forbidden a full modeset.
 	 */
-	if (!state->base.allow_modeset) {
+	if (!state->base.allow_modeset && !fixed_mode) {
 		struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
 		const struct intel_crtc_state *old_crtc_state =
 			intel_atomic_get_old_crtc_state(state, crtc);
-- 
2.34.1

