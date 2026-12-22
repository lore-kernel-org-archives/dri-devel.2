Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D44606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uFrEybRf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0906210EF37;
	Tue, 22 Dec 2026 01:33:48 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 990AC10EF59
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:33:41 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f59f770a06so2031435ad.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797903221; x=1798508021; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cs4TgReg8FmLReM6Q162tm2glu7NFomzD9igvI8D1jw=;
 b=uFrEybRf0dhaAf2XhKrNcRnoc9upaMjKAB8t+Shmm9PKeLr9sRr0uluCOzP7/DH5On
 osirqAy0r9PlhA9JJZqEbzA0nDlo0Qqcg3QqeJBhHhuBeZs0D27GuRX7MQ52b7UbjIDu
 nHm+JEyv6zCenNueXT+eucRPUNjYHdqG80fxC/o5r/7RVWXNbPOIC/VhAI3WOgQMgGCn
 gdg6RR0QOrjt+8hXSfKQDxef5qp5bRRfx8Oc7p/0qNvXkgfpMrB/Sriwt1hB6i0Xx19y
 pWPhvjBu3p4hRkRfZDLZG4vC6YpAqFyv9DppZzyo/XR/vejBkgHre5BzbjMNPuwnvTgW
 vmzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903221; x=1798508021;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cs4TgReg8FmLReM6Q162tm2glu7NFomzD9igvI8D1jw=;
 b=Hlw75Niwum6BAd4q9Ns5Inh2cw4x+fSXvszhjIDJMia/xVHtcRwbZwT6mmWPSpFRkM
 Sy69NwYfDEUPgsMM69+uCzkMHjEfHiIEeGzz4kTsLTKrCTDdLPwsxvjUUrU+snr0VKxd
 PllTX8CGG6PlQWoovJagngaBKP391W2Pg1XlcBQOpWbZTmPN0sgA0Pt5WJXaXtD3SC13
 ORrZTFhixFT9vFzo4BoJjcXYsfYC7rp0ybCWZsu8KWoyYgjqedUen68QBXVdqC64+PXC
 vUIHVE7iuuSpPfMBLWqVmRnZ7+0OokzVSOh7L9Jcir9ifgnZrR2EI6CC6kBs73I0ynML
 NDKg==
X-Gm-Message-State: AB4q+uEzr6ymDrP6sJcRNJ0QFx0SD+uY9t97SH1wDsnTnpLurf7Q7Avq
 StYYVYjB7ISDV/1o6sZs1jIgWdgniEG5snKbLV0PVmIdhXaJwesQf9ZDDDE6W+1OzBDo8iQUz1x
 M6TV7p1M=
X-Gm-Gg: AZFdTZdbr/S6Y9rjxfWwu5MxQAl7ryePGCGrxmmuuN7pc/immXO9frr7+7T6W6BIyAb
 z7LIsXn8dKcXs4fLMufrYgviF+pQ7H04yxyQ3p7PPzmS3nf+CquX+I2AJg8xV7Guc35lybu/XK0
 dfkischB5V1ty2aJWovVe70mtR5A5uZAE6CyQ2vhizEJLpawpo3gYgAIlkdn71Y8/La1yGGQHsM
 6sQp1Fg15SuOhz93jInMqq7rvWuDV9xw03Frp8pgSZxPPueJ6OH3zN5pf2td2Rovt+MYdjMaynS
 x5Poj8Lm6b0ByLn9nOHax/vPkQxMyDJRyhUFrB72jMm0H8r6WkM6niqMyvrcALSyXmDNJF9+0uy
 tagnV+oFqlDdc1naoTX30hdFKCYbvxokMgkR8+SDGjl7wYygNi2Gel7+kMBtMMkcdtaEWlkZGPO
 4lFKFVdiaqQKlY2HbCDaSbgxFD6D7XYB9kwX743SGWiMFyjbf3tYUh6zXY3dyJRTtH5uuneeID+
 OFUgEPu7jdE9hYnUcx4urIh3+QMZuHCBCTH/o83nAQ4wRzSXb02HaV+2/V3GbjEOl2IvA7U9RCY
 NEw6SoPMXsIMTNL5qiwmDFMGbX/sgDzJjBcXDvd9QK1aI1MP/jcSAYiF5iYMLp03RhybYFgRa52
 CLSPOysWcx4skqYuv7Chfqt2R3q/RBO8=
X-Received: by 2002:a17:902:d484:b0:2f5:63ca:fd98 with SMTP id
 d9443c01a7336-2f772266cd0mr3185635ad.65.1797903220880; 
 Mon, 21 Dec 2026 17:33:40 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a35a6sm57834395ad.6.2026.12.21.17.33.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:33:40 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: cengjianeng@huaqin.corp-partner.google.com, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v13 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Tue, 22 Dec 2026 09:33:14 +0800
Message-Id: <20261222013314.1727543-2-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222013314.1727543-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261222013314.1727543-1-cengjianeng@huaqin.corp-partner.google.com>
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
normal mode selection is used instead. The same limit also bounds a
fixed mode that is used without stretching.

The anchor must also pass the connector mode validation itself, so a fixed
mode that the link or the dotclock can not drive does not make even valid
lower refresh rate modesets fail. Every candidate is validated against
both the connector mode_valid() and the device wide intel_mode_valid()
(transcoder vtotal limits, WM_LINETIME and the other checks the connector
validation does not cover), and the highest refresh rate one that passes
is used: if the highest refresh rate mode can not be driven, the next
lower refresh rate mode which can still drives the pipe and keeps the
seamless switching within the remaining modes.

The anchor must additionally be drivable by a single pipe: a joined pipe
disables VRR and LRR (intel_vrr_compute_config() clears vrr.in_range for
joiner pipes), and the stateless mode_valid() checks can not know whether
the adjacent pipes are available for a joined modeset at commit time.
The connector validation of the candidate is done with the joiner
candidate loop forced to a single pipe, so a candidate which would only
pass the link validation with pipe joiner, be it due to resolution,
dotclock, DSC or bandwidth limits, is rejected instead of falling back
to a higher pipe count. Without such an anchor the commit falls back to
the normal fixed mode selection.

The anchor is gated on allow_modeset, LRR support (without it the seamless
refresh rate switches are rejected by the fastset checks anyway), the
EDID quirk marking a preferred timing that is not the highest refresh
rate one, and the panel providing at least two fixed modes of the same
resolution but different refresh rates inside the VRR range. A commit
without allow_modeset, and a state inherited from the BIOS on an enabled
pipe with an unchanged encoder assignment, are not anchored: the seamless
vrr_ref_mode based selection is
kept, falling back to the closest fixed mode when no reference mode is
available, and the initial fastset based commits keep the firmware clock
family. Readout marks the disabled CRTCs inherited as well, but there is
no firmware clock family to preserve on them, so the resume commits are
anchored. The vblank stretch bounds check in intel_panel_fixed_mode_vrr()
applies to all VRR panels, with or without the quirk: on a panel without
the quirk a fixed mode whose stretch to the requested refresh rate would
exceed the transcoder vtotal limit is skipped and the normal mode
selection is used instead.

The fixed mode is picked from connector->panel.fixed_modes rather than the
probed modes, so the EDID fixup of the same quirk only has to make sure the
high refresh rate mode exists, and the anchor is decided in one place for
all full modesets.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 222 ++++++++++++++++++++-
 1 file changed, 216 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..2ee441cc7dd0 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -29,9 +29,11 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/pwm.h>
 
 #include <drm/drm_edid.h>
+#include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_print.h>
 
 #include "intel_backlight.h"
@@ -39,6 +41,7 @@
 #include "intel_display_core.h"
 #include "intel_display_driver.h"
 #include "intel_display_types.h"
+#include "intel_dp.h"
 #include "intel_drrs.h"
 #include "intel_panel.h"
 #include "intel_quirks.h"
@@ -82,6 +85,163 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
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
+ * it on user provided modes only, the stretched timings bypass it). This
+ * check also bounds a fixed mode used without stretching, as its own
+ * vtotal must respect the same transcoder limit.
+ */
+#define VRR_STRETCH_VTOTAL_MAX	8192
+
+/*
+ * Stretching the vblank of @fixed_mode down to @vrefresh must stay within
+ * the transcoder vtotal limit, and the stretched vsync start must stay at
+ * or after the start of vertical blanking (>= @fixed_mode->vdisplay).
+ *
+ * An unstretched mode, where @vrefresh matches the fixed mode's own
+ * refresh rate, keeps the fixed mode's timings: check the mode itself
+ * instead of the timings recomputed from the integer vrefresh, which can
+ * differ from the programmed ones on a rounding error.
+ */
+static bool panel_vrr_stretch_ok(const struct drm_display_mode *fixed_mode,
+				 int vrefresh)
+{
+	u64 vtotal;
+
+	if (drm_mode_vrefresh(fixed_mode) == vrefresh)
+		return fixed_mode->vtotal <= VRR_STRETCH_VTOTAL_MAX &&
+		       fixed_mode->vsync_start >= fixed_mode->vdisplay;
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
+ *
+ * The anchor must also be drivable by a single pipe: a joined pipe
+ * disables VRR and LRR, and the stateless mode_valid() checks can not
+ * know whether the adjacent pipes are available for a joined modeset at
+ * commit time. Skip candidates which can only pass the link validation
+ * with pipe joiner; without such an anchor the commit falls back to the
+ * normal fixed mode selection below.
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
+		/*
+		 * The anchor must be drivable by a single pipe: a joined
+		 * pipe disables VRR and LRR, and mode_valid() can not know
+		 * whether the adjacent pipes are available for a joined
+		 * modeset at commit time. Restrict the connector validation
+		 * to a single pipe by forcing the joiner candidate loop to
+		 * one pipe around the mode_valid() call: a candidate which
+		 * would only pass the link validation with pipe joiner
+		 * (resolution, dotclock, DSC or bandwidth limits) is
+		 * rejected instead of falling back to a higher pipe count.
+		 */
+		if (connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort ||
+		    connector->base.connector_type == DRM_MODE_CONNECTOR_eDP) {
+			int saved_force_joined_pipes = connector->force_joined_pipes;
+
+			connector->force_joined_pipes = 1;
+			status = connector->base.helper_private->mode_valid ?
+				connector->base.helper_private->mode_valid(&connector->base,
+									   fixed_mode) :
+				MODE_OK;
+			connector->force_joined_pipes = saved_force_joined_pipes;
+		} else {
+			status = connector->base.helper_private->mode_valid ?
+				connector->base.helper_private->mode_valid(&connector->base,
+									   fixed_mode) :
+				MODE_OK;
+		}
+		if (status == MODE_OK &&
+		    connector->base.dev->mode_config.funcs->mode_valid)
+			status = connector->base.dev->mode_config.funcs->mode_valid(connector->base.dev,
+										    fixed_mode);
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
@@ -115,6 +275,9 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
+		if (!panel_vrr_stretch_ok(fixed_mode, vrefresh))
+			continue;
+
 		if (is_best_fixed_mode(connector, vrefresh,
 				       fixed_mode_vrefresh, best_mode))
 			best_mode = fixed_mode;
@@ -243,18 +406,65 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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
+	 * fastboot checks. A disabled inherited state, e.g. after
+	 * suspend/resume, is anchored: there is no firmware clock family to
+	 * preserve, and readout marks the disabled CRTCs inherited too. An
+	 * inherited state whose encoder assignment changed is anchored as
+	 * well: the encoder change makes the commit a full modeset anyway,
+	 * and there is no clock family to preserve for the new panel.
+	 */
+	if (state->base.allow_modeset &&
+	    !(old_crtc_state->inherited && old_crtc_state->hw.enable &&
+	      old_crtc_state->uapi.encoder_mask ==
+	      crtc_state->uapi.encoder_mask) &&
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
 	if (!state->base.allow_modeset) {
-		struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
-		const struct intel_crtc_state *old_crtc_state =
-			intel_atomic_get_old_crtc_state(state, crtc);
-
 		if (old_crtc_state->hw.enable &&
 		    old_crtc_state->uapi.encoder_mask == crtc_state->uapi.encoder_mask)
 			fixed_mode = intel_panel_fixed_mode_vrr(connector, adjusted_mode,
@@ -277,8 +487,8 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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

