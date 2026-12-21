Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD7C606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SyjF7W8M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 518B110E4C7;
	Mon, 21 Dec 2026 05:31:26 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11D4D10E533
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:31:13 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so1785535b3a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797831072; x=1798435872; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=500JnV1QPITnTVYzIv4gGUSFcKkOhoYo0Nj3rq6NzhQ=;
 b=SyjF7W8MGPr0PQg6+dmrsTfs86gGqI63WY/Xfu80pMT2y5AE5lQw0scTOdXZwRqFRq
 hjm5XUuhwR+z9UOpZUnE89HkJA9NUI5USzPNNusEN1pQPZ8bRWAZANC86vGfNt6ShBaq
 miQ02H0heN3AktL5B4K27DMTvxh7bHP+n0HWFqjYmH+G7Wb8rkk79sLg4EX+GtJMnZY8
 xm56OZx8qOTJqtBhyqfCzGuC5nOXx9I4U+ikUZeJ5z9rloMxjPbBl7KDhg8qkLAtUKVH
 RQJapdF437LA+d7oItwA28VYxc5CXP76YNe+H9DnhvLEiqpLyCkLMdabu5LDibI4H5am
 5ZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797831072; x=1798435872;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=500JnV1QPITnTVYzIv4gGUSFcKkOhoYo0Nj3rq6NzhQ=;
 b=oabUoIMj9WHbUQDhMZ2C6o2RMMOmzqIlERwSziKZu93QqrekZTuEg8IGEPoDQBQyHq
 Uol8OFfQCl8/ul69WLqF7VGgcjwqXwSx2A0nhOLQmszxxF9gAdx4Kp8gI6Xq7AS5dpJ+
 XFg1fHLiXFHRm6bK8rE+CAyZB5K9PhBcZSRZ97kWf36CkeB5tszHaRbya76cirrkGYJU
 lNsP9JXi3tz4Mix+P3hwNKc/JyzvMHv4NNKgav8tuC7KXW7iWHHWNH1F3AAtychG2ER0
 Za8aNKAmqCBR+18M/Rg2XgbIH338gxQLUJGur1/xNyScTR64EJ16yG0y5heAEGdL+Prm
 tQ/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHJGdIQc8/Zs78XLUWAFmVvk96T1jDPFFGO6iFCOFugpKJ75ZZQUHk5Z6FRWLGxWiiZAieCfOjGA+Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEFJE3NfsPS+n3TscL1BdekChDmiJUD1Zgx0k9E/uWND9A+GV4w
 aIR7QIaVpSvdWKuOPjkSZJXujviiumKVpaGiQE+waPA1KcNH1nNOJnkKkul6n3BgttbfeymC7ME
 dEChjZpA=
X-Gm-Gg: AZFdTZeTp7/ZhQfUOAunG2wBrrBfb0eQBrgOq7XFgmd1PZ9pgTZ/Mu59vBbw3QuNe3g
 Ui9Ff9CM7IfyEhTZUS2PScDNKPTcHzv18amD7tHixg4+uwS17MUvF5ENnEkQ59ciKH932kG8y/F
 pAe/mmrweGgOafJMzrpqv1y8Bhr9n7hDp7BOCfuExDU0kZT3+Jf/oY11gQQm79oKsbtSOg6b38b
 TmnExiF+25m54cOmEMhj0zlZNgbjnGxEL0hj9SaFZM3aKKywyi2l/ZjOT21Pt97UDj2C3ejJ3Kt
 yguWcVUiWZBbhfMk1wrvnyX/XQvAEggGPIVxhLDpATD632m/LC+JQMaNVqrmnis5EIsJUTYrf49
 tb38h4KM2WNxuf1q65Ft3lRN7xL/5idT4hglpEPWVwynOsCYDlSr8aZ0eJpQiuayQA6VPJ0Sx5h
 0/vsYUY0ovc1XgonZsq1VY9DkzxHhexXWwfjXFpUuDVo7L6PYzqEcp3RN+3d0TzyElXNNxoOjmg
 zJ/nd7Ix5hDe+Nmlj7dRQ3qDJe/tv/MldmPnGIfR9tUu6dT1vF++C6oRIjfG2bSEu2bNEpFLKJD
 6sNIL7QmsMbl4RD5+Fblk+rlb/pXdTRRERaD71j8mNn20yIb9xaHZjrPs+kIzq8ycbHfakkEjJ/
 K8BMeHCKf
X-Received: by 2002:a05:6a00:409b:b0:8a3:df84:4c14 with SMTP id
 d2e1a72fcca58-8f2462612e9mr4283241b3a.57.1797831072488; 
 Sun, 20 Dec 2026 21:31:12 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm4263407b3a.48.2026.12.20.21.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:31:12 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org,
 cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v5 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 13:31:01 +0800
Message-Id: <7dbe79d710b1abb9229a8df48a32a4e9d5dfef18.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-268116@kernel.org>
References: <sashiko-outbox-268116@kernel.org>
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

Anchor the pipe on the highest refresh rate fixed mode on a full modeset,
whenever the connector is quirked as having a preferred timing that is not
the highest refresh rate one, and the panel provides at least two fixed
modes of the same resolution but different refresh rates inside the VRR
range. The anchor is only used for a requested refresh rate inside the VRR
range and not above the anchor's one, VRR can only stretch the vblank
down. The anchor must also pass the connector mode validation itself, so
a fixed mode that the link or the dotclock can not drive falls back to
the previous behaviour instead of making even valid lower refresh rate
modesets fail.

The fixed mode is picked from connector->panel.fixed_modes rather than the
probed modes, so the EDID fixup of the same quirk only has to make sure the
high refresh rate mode exists, and the anchor is decided in one place for
both the seamless switch and the first full modeset. Without a
vrr_ref_mode, the fixed mode picked is the highest vrefresh one of the
family of the requested mode, so that a later seamless switch to a higher
vrefresh stays in the same clock family.

Panels without the quirk, and panels without a VRR range, are otherwise
unaffected.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 202 ++++++++++++++++++++-
 1 file changed, 199 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..a7587e70e4af 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -32,6 +32,7 @@
 #include <linux/pwm.h>
 
 #include <drm/drm_edid.h>
+#include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_print.h>
 
 #include "intel_backlight.h"
@@ -82,6 +83,166 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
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
+			if (drm_mode_vrefresh(mode1) == drm_mode_vrefresh(mode2))
+				continue;
+
+			if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode1)))
+				continue;
+
+			if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode2)))
+				continue;
+
+			return true;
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
+ * The mode must pass the connector mode validation itself: the anchor
+ * replaces the requested mode on a full modeset, so a fixed mode the link
+ * or the dotclock can not drive would make even valid lower refresh rate
+ * modesets fail.
+ */
+static const struct drm_display_mode *
+panel_anchor_fixed_mode(struct intel_connector *connector)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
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
+	enum drm_mode_status status;
+
+	status = connector->base.helper_private->mode_valid ?
+		connector->base.helper_private->mode_valid(&connector->base, best_mode) :
+		MODE_OK;
+	if (status != MODE_OK) {
+		drm_dbg_kms(connector->base.dev,
+			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
+			    " rejected (%d)\n",
+			    connector->base.base.id, connector->base.name,
+			    DRM_MODE_ARG(best_mode), status);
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
+	int vrefresh = drm_mode_vrefresh(mode);
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
+
+		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
+			continue;
+
+		/*
+		 * VRR can only stretch the vblank down, a fixed mode slower
+		 * than the requested vrefresh can not reach it.
+		 */
+		if (fixed_mode_vrefresh < vrefresh)
+			continue;
+
+		if (!is_vrr_compatible(fixed_mode, mode))
+			continue;
+
+		if (fixed_mode->hdisplay != mode->hdisplay ||
+		    fixed_mode->vdisplay != mode->vdisplay)
+			continue;
+
+		/*
+		 * An exact vrefresh match matches the requested mode, keep
+		 * its exact timings instead of re-rounding them via the
+		 * highest vrefresh mode of the family.
+		 */
+		if (fixed_mode_vrefresh == vrefresh)
+			return fixed_mode;
+
+		if (!best_mode ||
+		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
+			best_mode = fixed_mode;
+	}
+
+	/*
+	 * Modes the panel fitter would need to scale do not match any fixed
+	 * mode family above, pick the closest fixed mode that can reach the
+	 * requested vrefresh for them.
+	 */
+	if (best_mode)
+		return best_mode;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
+
+		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
+			continue;
+
+		if (fixed_mode_vrefresh < vrefresh)
+			continue;
+
+		if (is_best_fixed_mode(connector, vrefresh,
+				       fixed_mode_vrefresh, best_mode))
+			best_mode = fixed_mode;
+	}
+
+	return best_mode;
+}
+
 static const struct drm_display_mode *
 intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -97,6 +258,14 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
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
 	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
 		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
 
@@ -111,8 +280,7 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		if (fixed_mode_vrefresh < vrefresh)
 			continue;
 
-		if (vrr_ref_mode &&
-		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
+		if (!is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
 		if (is_best_fixed_mode(connector, vrefresh,
@@ -246,11 +414,39 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 	const struct drm_display_mode *fixed_mode = NULL;
 	int vrefresh, fixed_mode_vrefresh;
 
+	/*
+	 * On panels whose EDID preferred timing is not the highest refresh
+	 * rate one, anchor the pipe on the highest refresh rate fixed mode
+	 * on a full modeset. This keeps the pipe on the same clock family as
+	 * the seamless switches that follow, including after a suspend/resume
+	 * cycle which re-enables the pipe with a full modeset. Seamless
+	 * updates keep the previous behaviour, an anchor switch there would
+	 * not pass the !allow_modeset fastset checks anyway.
+	 */
+	if (state->base.allow_modeset &&
+	    drm_edid_has_quirk(&connector->base,
+			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    panel_has_mrr_fixed_modes(connector))
+		fixed_mode = panel_anchor_fixed_mode(connector);
+
+	/*
+	 * The anchor is only usable for a requested refresh rate inside the
+	 * VRR range and not above the anchor's one, VRR can only stretch the
+	 * vblank down. Otherwise fall back to the normal mode selection.
+	 */
+	if (fixed_mode) {
+		vrefresh = drm_mode_vrefresh(adjusted_mode);
+
+		if (!intel_vrr_is_in_range(connector, vrefresh) ||
+		    drm_mode_vrefresh(fixed_mode) < vrefresh)
+			fixed_mode = NULL;
+	}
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

