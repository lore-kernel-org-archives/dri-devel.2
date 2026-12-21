Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F9D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IH23NCsj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A9A710EC26;
	Mon, 21 Dec 2026 07:01:37 +0000 (UTC)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3601210EC77
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:01:31 +0000 (UTC)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8eeedbd7ae3so1629261b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797836491; x=1798441291; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KW40z+OUubQfpxFDSlReHcbYwFonfOxB8UtJ9f+KcUc=;
 b=IH23NCsjUS65KxNdgPB7Gj2+20NytGl1HGjh65LDDuqdIiN6u8aIPKL4XB49k3kuV4
 vKvFGMYNaxRP2aVj9FxhY7GUPpe40B6BUG9GM/F43g6Fnpuv18OcrBMDoaGfY4w8wgSy
 eHe8o4AddxLWiIAx4z7XgYaAe7JXOy+YVg9DM4Evv46jutUdrupdQxQ5UDkNxO8GYo1Y
 mjsMQwHoK8QINRgg5NFRVzh0q8vjGsgT3/X7IJJr6IM50Qco17lBxousAxWlWRXP0LSL
 ARXbOCR3BoN3by/XsXcKo/1pRLJBy1n5w7PDaHdcALI5UGptoeEEJlU1VLLRfbgi0jUj
 SJOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797836491; x=1798441291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KW40z+OUubQfpxFDSlReHcbYwFonfOxB8UtJ9f+KcUc=;
 b=ODOBq63/Car+hYQHi77KYjnfbB1W7bbwQOq628AmaydmQY4sBTGWvQ3twbJ64Zfc/M
 KpvTEQ7oA3QOnvOoswyP24bgTPRM25BUJ6ihI6LcNc1lsHDfo8+FpvbNkejUHqrXXEUh
 nK42GGcnIJ3F/VA2IfTngMuoHUtxR8VWQd0y0jnnqAl500aA3bh++W+nXPgS3s9G7BI6
 FmqQxmIlVlnLvwzDed8Mqbrt0Ym8VY+W49AoLrfFAfnb1QVbMLgI/vcvhlQ4SK9mAsQB
 Oq4H48T/o9fWYUPl/6ZI0KXpDAmh2+bJDkM/mnZt6zuEWJ7KnlahBfE3KM2MsHBgvJtV
 YhVg==
X-Forwarded-Encrypted: i=1;
 AL+hErGibZwy34weNXpRnO3uGge6yXpei6Y1KIjxMZ/xJQbmZn2nQ4m1bTummYd/P4cl3r8MmoGXRy4aSWo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEabIWpVcvjQD9FOgbU5MoPTICPSJHjpO3NNkjKFT81ms5rCxZq
 SUT+PlSvE2sFbOYDxpVRT37/3ErShaSc85LhmH9edPnwWfGvRwiUaeZQQiaUdHmTbzU=
X-Gm-Gg: AZFdTZd0qtx2DueTwrxtJ2gywLLAgPH8y1Te16p0yQqeSIN2ZK2P+N7IK89gihD8sr6
 M3gU4zF8nXTbiOKsH3hOvWcTVFqCdqv86vI+quQDOYHFLrKUR3aGC5WTbRlXvx+qGee8BPAokr+
 HfPMmOV7NMq6G3sczTaIKlt2t9vCfMI8KqDCoAsR09/9wI0E3VOA6oRZ/10oGb7C0vR+cRodgk+
 j7wsj70C+MS74N9ySflCeV1Bh8gJEGsO8ecRpWep0hQ0J1fWQNyACoSyfAzm6tm+6alEFM649uh
 pMu0Qg37yPWAUD7E//gDZTPckwO2NKs/49rNKp6VVH3JadsxsxPDlJqj4EvBQojoP+rKfoXZu8Q
 lpByazf2dMk93+RooFh1OVPNeUbNTFWeRpUk0YsJeFYQLRxDTS4lJTvuTU3/H0rkfenDj+JCpey
 nKDP/5FYxRVrtsGQT3NoxHiKLgxdXty/YLJ3HNtm/QTPm/A7Ynwmbb8vhN6WO3Bq99saBZ7wnpG
 B96AULpKgQDp6CjVTk/CI9kk0KDzhLzbeUhmgLPSaaUboEV/3MJsCaDbwOOMf5TUimNDQf8KkCr
 yXZwKjs/rH++xL/8Y0oFbmAZuSxjEHvzPCql2pAgSInTCnPzya1fYrG4//rQcOWoTMIHNftb9UG
 IvBnkBqlb
X-Received: by 2002:a05:6a00:32cb:b0:8b1:d612:e945 with SMTP id
 d2e1a72fcca58-8f24611943cmr4506529b3a.52.1797836490536; 
 Sun, 20 Dec 2026 23:01:30 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fd41sm4517005b3a.50.2026.12.20.23.01.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:01:30 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v8 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 15:01:18 +0800
Message-Id: <58a3072b3ff53123ea2553db8b4df236075c8f92.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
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

On a quirked panel, a full modeset with allow_modeset anchors the pipe on
the highest refresh rate fixed mode that passes the connector mode
validation, picked across all of connector->panel.fixed_modes regardless
of the requested mode. The anchor is only used for a requested refresh
rate inside the VRR range and not above the anchor's one, as VRR can only
stretch the vblank down. The vblank stretch to the requested refresh rate
must also stay within the transcoder vtotal limit, as the stretched
timings bypass intel_mode_valid(); if the limit would be exceeded, the
normal mode selection is used instead.

The anchor must also pass the connector mode validation itself, so a fixed
mode that the link or the dotclock can not drive does not make even valid
lower refresh rate modesets fail. Every candidate is validated and the
highest refresh rate one that passes is used: if the highest refresh rate
mode can not be driven, the next lower refresh rate mode which can still
drives the pipe and keeps the seamless switching within the remaining
modes.

The anchor is gated on allow_modeset, LRR support (without it the seamless
refresh rate switches are rejected by the fastset checks anyway), the
EDID quirk marking a preferred timing that is not the highest refresh
rate one, and the panel providing at least two fixed modes of the same
resolution but different refresh rates inside the VRR range. A commit
without allow_modeset, and a state inherited from the BIOS, are not
anchored: the seamless vrr_ref_mode based selection is kept, falling back
to the closest fixed mode when no reference mode is available, and the
initial fastset based commits keep the firmware clock family. Panels
without the quirk keep the closest fixed mode selection and are otherwise
unaffected.

The fixed mode is picked from connector->panel.fixed_modes rather than the
probed modes, so the EDID fixup of the same quirk only has to make sure the
high refresh rate mode exists, and the anchor is decided in one place for
all full modesets.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 170 ++++++++++++++++++++-
 1 file changed, 167 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..1df7d8924333 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -29,9 +29,11 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/overflow.h>
 #include <linux/pwm.h>
 
 #include <drm/drm_edid.h>
+#include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_print.h>
 
 #include "intel_backlight.h"
@@ -82,6 +84,121 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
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
+ * The vtotal limit of the transcoder timings (intel_mode_valid() enforces
+ * it on user provided modes only, the stretched timings bypass it).
+ */
+#define VRR_STRETCH_VTOTAL_MAX	8192
+
+/*
+ * Stretching the vblank of @fixed_mode down to @vrefresh must stay within
+ * the transcoder vtotal limit, and the stretched vsync start must stay at
+ * or after the start of vertical blanking (>= @fixed_mode->vdisplay).
+ */
+static bool panel_vrr_stretch_ok(const struct drm_display_mode *fixed_mode,
+				 int vrefresh)
+{
+	u64 vtotal;
+
+	if (drm_mode_vrefresh(fixed_mode) == vrefresh)
+		return true;
+
+	vtotal = DIV_ROUND_CLOSEST_ULL(mul_u32_u32(fixed_mode->clock, 1000),
+				       fixed_mode->htotal * vrefresh);
+
+	return vtotal <= VRR_STRETCH_VTOTAL_MAX &&
+	       vtotal >= fixed_mode->vtotal - fixed_mode->vsync_start +
+			 fixed_mode->vdisplay;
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
+ * modesets fail. If the highest refresh rate mode can not be driven, fall
+ * back to the next lower refresh rate mode which can.
+ */
+static const struct drm_display_mode *
+panel_anchor_fixed_mode(struct intel_connector *connector)
+{
+	const struct drm_display_mode *fixed_mode, *best_mode = NULL;
+
+	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
+		enum drm_mode_status status;
+
+		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
+			continue;
+
+		if (best_mode &&
+		    drm_mode_vrefresh(fixed_mode) <= drm_mode_vrefresh(best_mode))
+			continue;
+
+		/*
+		 * The connector mode_valid() resolves the mode to the closest
+		 * fixed mode by integer vrefresh; if that is not this mode,
+		 * the validation would be for a different timing. Skip the
+		 * candidate instead of trusting the verdict.
+		 */
+		if (intel_panel_fixed_mode(connector, fixed_mode) != fixed_mode)
+			continue;
+
+		status = connector->base.helper_private->mode_valid ?
+			connector->base.helper_private->mode_valid(&connector->base,
+								   fixed_mode) :
+			MODE_OK;
+		if (status != MODE_OK) {
+			drm_dbg_kms(connector->base.dev,
+				    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
+				    " rejected (%d)\n",
+				    connector->base.base.id, connector->base.name,
+				    DRM_MODE_ARG(fixed_mode), status);
+			continue;
+		}
+
+		best_mode = fixed_mode;
+	}
+
+	return best_mode;
+}
+
 static const struct drm_display_mode *
 intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -115,6 +232,9 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
+		if (!panel_vrr_stretch_ok(fixed_mode, vrefresh))
+			continue;
+
 		if (is_best_fixed_mode(connector, vrefresh,
 				       fixed_mode_vrefresh, best_mode))
 			best_mode = fixed_mode;
@@ -243,14 +363,58 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 					  struct intel_connector *connector)
 {
 	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	const struct intel_crtc_state *old_crtc_state =
+		intel_atomic_get_old_crtc_state(state,
+						to_intel_crtc(crtc_state->uapi.crtc));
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
+	 *
+	 * Seamless refresh rate switching needs LRR, without it the anchor
+	 * would only add link and pixel clock power for no benefit.
+	 *
+	 * A state inherited from the BIOS is not anchored either: keeping the
+	 * clock family the firmware set up lets the initial fastset based
+	 * commits keep the pipe running without a full modeset. The inherited
+	 * flag is cleared on the new state for non-internal commits before
+	 * this point, so the check is done on the old state, like the other
+	 * fastboot checks.
+	 */
+	if (state->base.allow_modeset &&
+	    !old_crtc_state->inherited &&
+	    HAS_LRR(to_intel_display(connector)) &&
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
+		    drm_mode_vrefresh(fixed_mode) < vrefresh ||
+		    !panel_vrr_stretch_ok(fixed_mode, vrefresh))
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
@@ -277,8 +441,8 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
 		int vsync_end_offset = adjusted_mode->vtotal - adjusted_mode->vsync_end;
 
 		adjusted_mode->vtotal =
-			DIV_ROUND_CLOSEST(adjusted_mode->clock * 1000,
-					  adjusted_mode->htotal * vrefresh);
+			DIV_ROUND_CLOSEST_ULL(mul_u32_u32(adjusted_mode->clock, 1000),
+					      adjusted_mode->htotal * vrefresh);
 
 		adjusted_mode->vsync_start = adjusted_mode->vtotal - vsync_start_offset;
 		adjusted_mode->vsync_end = adjusted_mode->vtotal - vsync_end_offset;
-- 
2.34.1

