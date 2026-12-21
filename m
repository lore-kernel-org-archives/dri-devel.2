Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948CE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JriQQjeW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 825DF10E65E;
	Mon, 21 Dec 2026 07:42:16 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 607A910EBF9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:42:09 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b877050391so1437141a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797838929; x=1798443729; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fzCDNQpufDqcyAbGNzlw3C5X883tFVPOcpOYY1E8ay8=;
 b=JriQQjeWS+QOu+hGJAJGkgWq528jJYevngEXonCtjL79yHjYTrUh6P3vCC92kqBW1l
 JyJjPOwlBrAKoGH2xFnXponHrMcsTcQzedOd82kd4auyVCKY3cBfrkZI9TSQKeSVlDok
 L47q75OdlN71k4uE+Ucn9PQ6RFSej0SvAYl7e//SCagxikXu2NG4KIuvr+F1qp3+Nzen
 aBk7BFIutXMHlAphEinbOMM80CEIqtPTO/e0i3OUwcMa3BNOQB+on5InwKYYn0bqwPoG
 UfAd0rYMxjxJS8GLaiDqwPex1t7SGyLxef7FXTerH+jQYgHQ94A7T8gP2WKdK7F84np9
 ox9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797838929; x=1798443729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fzCDNQpufDqcyAbGNzlw3C5X883tFVPOcpOYY1E8ay8=;
 b=WVkLlkilcVrdM1OOe0u2MY6Q8Qm22odXZHVO2v7Xh0Y5rTKbTdE9Rg1jJPwvRcI2gb
 J+bEn4p1Y9OOn3I2KGTjaqQfIjdLyTrNqJ3GpYYu+KQpKLXIjcImetMPR2OdxSL1mFv2
 J+DTusYKuGGJSmO1yRJfmeyNENw/DJ1U7P0sJXLDNVGfeXgQgAUxIRVcfeVnM6POEaoo
 xKz0UuVOnIQ/HufqdkfEOPWr9NXMcE7Lks/tVgs0cK72UQwmqZaUulMLFlKE2S96fSRW
 wBK7yXVyKxjcKApiKaoELLwmOOTYZznFcyR/uFRob1y11xv7iUgNmP8BdYd3NA0xC7ii
 F/aQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEGMnyKfy3QDSwkmpKlEVOo+KN00+8MUfgLmAmBXrR+NDdstKp4l8aaPvveeWZUXw+WUr8AjeWTJSQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHQRaQ9xQZu9ovehz5bM1P+dDn0ozbqpNwgue/7uU4jL3zywV9j
 sFk779x3zikyICEikt91JvSyDONxYkjDdiAmQexY6invZvukArNkTTGHdtW2qnifFAA=
X-Gm-Gg: AZFdTZfSn6sDkuC8xmelslp+wNUSE8QggUeqUfn3RBuSOyjJdJNYzF4mTLPU/UbMcc0
 Npu7KHflGo/j8FPvkGK9WUKvLi+PPnV1oL1myCnveqR6rg+VV0Do+9jTLB/UqV5VLGrxi/UA39E
 GOoum1PbKcRcqfoNIwEiNA2oyqSKL2GbIXfpvitne1mVP40xyfJpWw+pxPX6QR/KqkalceSX58m
 cJCDmu9gpPcwBrGHRwhXQrq+uoahj/eJtvZGNGqzH5yOL4kAlxugFVoTUk8Lgj4GOWvy3bxl7kE
 OC9gsaUVFf3d+us04/SWaKZo8xVCmaNH+NcaPafxgLBpUCDZn9Af1HJ8rPyTCfMpbvlFCQiYqWI
 RfQZT33jior8A6IBd/FDcIMoNp1hzjFRcb1fl/q/v0XONvOQ9IkGgWVycj24WSV27InevMhZ0Ox
 9j7tXag51LPD5gjfnhq0JMpVvzRRrPpJJIYA2llyylNONXVFUabJWTppqflkTLBeNFzZ5eGLEdb
 lWy5j0QrYL6qPdX+ZR58eQRcp6n8qnuPH7xUqTYiQP2hIyDS/2IgdD1fjO33r8CJXJoRSjRzkVO
 3IrGguWCsA9tQ1tJg6zgE7B9jf1dyrF3n37D6yZwVWjAWVsm6Ppztyd/jLFS+ic65ylVsjAAKVm
 9JFE3/+ki
X-Received: by 2002:a17:90b:1350:b0:3b8:adaf:3cbd with SMTP id
 98e67ed59e1d1-3b9b4225be0mr3391380a91.37.1797838928654; 
 Sun, 20 Dec 2026 23:42:08 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6f38fab0sm5776816a91.1.2026.12.20.23.42.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 23:42:08 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v9 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 15:41:59 +0800
Message-Id: <2f7aea45e22177abe6cbc809f4f5df6265c442d2.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
References: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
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
without allow_modeset, and a state inherited from the BIOS on an enabled
pipe, are not anchored: the seamless vrr_ref_mode based selection is
kept, falling back to the closest fixed mode when no reference mode is
available, and the initial fastset based commits keep the firmware clock
family. Readout marks the disabled CRTCs inherited as well, but there is
no firmware clock family to preserve on them, so the resume commits are
anchored. Panels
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
 drivers/gpu/drm/i915/display/intel_panel.c | 174 ++++++++++++++++++++-
 1 file changed, 168 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..2a36609806de 100644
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
@@ -243,18 +363,60 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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
+	 * preserve, and readout marks the disabled CRTCs inherited too.
+	 */
+	if (state->base.allow_modeset &&
+	    !(old_crtc_state->inherited && old_crtc_state->hw.enable) &&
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
@@ -277,8 +439,8 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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

