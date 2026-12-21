Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8577606A336
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KRKXD0bL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C89D10F5AD;
	Mon, 21 Dec 2026 12:08:12 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FE1510F5B8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:08:01 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f56acfa9beso17937835ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797854881; x=1798459681; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=02bnddjjhXxHTory/lBnRl2N2X4qlr7zxp3EKO50Eo8=;
 b=KRKXD0bLm9WD7btdtJwqtW9LvapV/iuosUEtB+ZDFQoCMwhqUXFK2wB+Iefg9yEkq+
 w5+n0LL5WYyyLyBi/f7SzFEFzOKZPCsRkL0RG2+Suam0p8SdV+Bnz/1m7zvT07PeCuI9
 g8WCrCe/h7mFhju4FwUbmVMXO92kexwQ+VtZI2+JTpIU4bcDqDhcyX8qY2E+dWiYvIUL
 vhCeHekJGgOMNrm5DTrFd21yy9cQCNJeVw/za/CsenM72abXGzDgZTQ0ALY7SXl4YhAA
 LkKfkiZuskf51z3E3Q9hjCPD+9MNZcOOc109uWf+o2RzAhr9+zZ+xEneolrQX3W3riCn
 gQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854881; x=1798459681;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=02bnddjjhXxHTory/lBnRl2N2X4qlr7zxp3EKO50Eo8=;
 b=xZk5BFwtZjWRSn0Dmk+qGUj8dJG4l/BVqRuKdtLJ7vxbzmKXpSdPgw//TLBo/6QPu4
 qI9uRAM7/Y2C/byZmGPoSKV3mPm15VGDTqyhYiQon8B2ZjvzehZymsmhdSjiXU9chR2Q
 I9ZS3jjS9wV3AziLQKNh4TjV6e7eix8N/aboRxZ9yKtX1rbum4sSi8VyFB/sVzkQVSLh
 v2dSkhltJdt9FJt1zy63FjA7/LnWDtXxpzMGaMkXE6QC57WdMhWRabibkk6MqJNf8By9
 2+D7W4T2vW8UJjPMZPCQHk+wpoPHS9IhSxfFB0AfGYXWNQlYRUh8SKtu7q+fVL4EZ15w
 4MpA==
X-Gm-Message-State: AB4q+uFhmvAcZ3b+BTuMOAAjxH1EgvWtBkuI8uEf1KqgR8F/7DlLiCTQ
 +9PyiV1C1i+qwQa406Uh4VLwfXvkN8sRMyYdDu7riPYOi4UlGd6tkg4TAqjHKKwXx+w=
X-Gm-Gg: AZFdTZflCb23vAleG9e8XZmxhLe3ZMWg2f80uQZfpRNXNemWQfMUt9z/I8GSMzYqGad
 BfBBtfDSbdB8xUHgJrN/VkUQsMJ3OlrlSBhT/+LsBjtpwCLQqOLvZ35XqJrkMDjQ8J04flh6fM2
 cYCtsAf855xuHrHgYErbf3/7d9Ok3ezPHUWO5vIkhVPmHYUY7EIgV1KhW5OrkteTm63zRCIVWCx
 oN6mIpLnmq9DxhacN2XduRwejOMhPZSbTfvdLk37kRrY+fx6sIJvzXcgsLg/hmgj1fzftZXhOGk
 gnUgek7s5DVWqog2UW6V+3o7aKloSFEQ4f+dpuSTpyG6I5384cf4e2HUM4StmRVtMT95kzZaqlz
 Qf2ApI7DI+aWXd8msGOzhTfKqcaYx2LDbqsZtKzyI8cL4thnynuUdp19gISfOh7k93BP/q02SG9
 aJwx7IgZMDoel0ni0koK6dpgsCtWB/kmyH7+sHFoLihIJEcfNzVacYMDYpuTn9VA7y5qUgUUG+1
 6EaZyh/1eHTwEEtrPVWEDz2iUMi4PZq/9hxAj7G9w3L1+eIlW8/jffiLFMpN5ebvPoYku+mqn++
 uxz2WtESFi5lWCy57kR5TaYoTzzKHmuWNLswsmQD6jdknckJRXcWQD2yxCPfOvVHwzNfWZue8zV
 lg6S4Hblq
X-Received: by 2002:a17:903:4b47:b0:2f7:41d6:23ad with SMTP id
 d9443c01a7336-2f741d62648mr15210095ad.65.1797854880550; 
 Mon, 21 Dec 2026 04:08:00 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f72cf31eaesm20540655ad.17.2026.12.21.04.07.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:08:00 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 sashiko-bot@kernel.org
Subject: [PATCH v12 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 20:07:50 +0800
Message-Id: <20261221120750.3224261-2-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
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
Candidates which can only pass the link validation with pipe joiner are
skipped, and the commit falls back to the normal fixed mode selection.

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
 drivers/gpu/drm/i915/display/intel_panel.c | 214 ++++++++++++++++++++-
 1 file changed, 208 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..0df14e2a04ef 100644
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
@@ -82,6 +85,155 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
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
+		 * modeset at commit time. Skip candidates which would only
+		 * pass the link validation with pipe joiner.
+		 */
+		if (connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort ||
+		    connector->base.connector_type == DRM_MODE_CONNECTOR_eDP) {
+			if (!intel_dp_joiner_candidate_valid(connector,
+							     fixed_mode->hdisplay,
+							     1))
+				continue;
+		}
+
+		status = connector->base.helper_private->mode_valid ?
+			connector->base.helper_private->mode_valid(&connector->base,
+								   fixed_mode) :
+			MODE_OK;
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
@@ -115,6 +267,9 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
+		if (!panel_vrr_stretch_ok(fixed_mode, vrefresh))
+			continue;
+
 		if (is_best_fixed_mode(connector, vrefresh,
 				       fixed_mode_vrefresh, best_mode))
 			best_mode = fixed_mode;
@@ -243,18 +398,65 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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
@@ -277,8 +479,8 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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

