Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741AB606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RnLmUjOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C716810E202;
	Mon, 21 Dec 2026 06:38:54 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ED9810E4CC
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:38:48 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so2850204b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797835128; x=1798439928; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8iSl/dNIx2kivG2AlVTIMlyXQVgoGuUEIeymJ1vmoKI=;
 b=RnLmUjOPEAMSk1MbUG4/au6I2Qxp7ckIxYImLx48x2ys93vi82djCRpLXRLHs/kQrM
 ODrMJk55suuFNLMewPds1r/R7pu1StdRMmeA8c+3tLKLX1jxqOtu5+lq61skFYTvNFfu
 8UI+MCJWMVfOgD/evsimzfSn6wgyvfPO2SyzKsrn65fythSNWwhQz5kXP2EtDbQf2kse
 On2HHys0MEFaplNNVW6uViikEE+Ej4F12H7d4cDfmz/9vgMjWCZkhGWQOV6DBZmAaYrX
 DpQhXSAmB5xL8RX9cH3swVh3sgnIjm+XxejIMM4ql3LjxtmWCGvjoiaAjwnSC61yU2ex
 LmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797835128; x=1798439928;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8iSl/dNIx2kivG2AlVTIMlyXQVgoGuUEIeymJ1vmoKI=;
 b=GCEXJ5OaY8xpZk6L4cjK1mc8Lp8X8yS7FtpINIYu1iaZVpM+EK2nEmnyLtiUm1yj51
 KZR65LbWvQR5OO/1y58/PocKtASbfptIT1Zshlj9LPNohp6CNQS9d1xUMVt7bdmxuCm9
 79KdYfpt7JPLpwQCQrGMYSj5LgyBOIHS90wKqiVF/3kZsaNnd6cHIz8e8sPBqxJicZCm
 Uf5Qm2YpE2VVJ5mSAK2vjYyLDFHIbsS+QMCxCDL9DLNpYLCrrPXc30klG0r4+B9s/pnC
 yrdc4Llj6yV/mEfVrx2sbhAzujMUd86kcOwZ8mh4BNwj/3WBwaZee6/Cuwu7LD6NEJcN
 twZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHcNU0yevVDuYj5Loe/fcAiREQmYdvcpmDVIaz4GDmo2oncGY3mQ4Mme5AtxwHvMt444+cP7k7+844=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEu7+b+nAUCe/v8qknpIVRJThVsjp0bmlwx8lS0b+tcJk+zA451
 wrYLa2dRl7qLzgV2wcUew7l9WZ/x/adi5qKc//z4xVqVQxZD1fIl/eGycWPQstlwceI=
X-Gm-Gg: AZFdTZcJ8j01Hqya4LtI4tnY61BCeVqzgP2m2F1i5KgRAegM78pYWC/kR0PGnkM4Bti
 o7LSOl+IN2EVOuNTPxg5T2Y9B0jhGwtnXR0s+tgeQIFnt6FtKVvyc4ow4Qh28rIq4XpcW5jujCG
 D9i3hjA124U0dtCE5S8b/HDwMmHnXgJuybfLreJjF9l5VbtlmZAq0PxZBP3uxKxrOJQ+avyOEdN
 XaOH5jeRG1mv0QKLVav80VAJJ/WoVEP4NNlmwhQLiZT5ZEJ7L32e1FMSu5msf2OAq8xg9yFTSfT
 XI+YDp0ZmgbdHSTPyJvAEPoEbwJirzygsuZWIgpuL1bbuJ58xBxOCgZ1W/SOOqAcRr3OWYt3p1O
 wXKNsHdyWEtQXJHs/NAA30G19K4o9/CxkrsBMi6hzBP4w2kRdWXuJXVtv2K6lBdIve92cn15GSE
 fbNPlxdCvQEVqCpUTR9Xv6L2KqPgSUk0K6dMZkS988hm8+FNmdyzplYTwwfMknDwYYpe13IftzV
 cRImkGVxU9Onz00OQm0G4U2tw9zfgKrG6XvRf877sOlrP3qtlKhlchoC1BmC7qVIcc5Sm2Ldv+K
 ILWPGNYsxT25MYuHWAm2esX4jm2r9Qz+DiM+VQiVSAASDWrx1slBhMZszLHCkQNLWdKiZEkGG0k
 HfotvGF5l
X-Received: by 2002:a05:6a00:2e99:b0:8f1:5d08:7776 with SMTP id
 d2e1a72fcca58-8f246111b3bmr4367846b3a.33.1797835127529; 
 Sun, 20 Dec 2026 22:38:47 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24629fba4sm4581989b3a.55.2026.12.20.22.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:38:47 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v7 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 14:38:36 +0800
Message-Id: <e3e7d6a3164f0c616ad42e983927eda923cde4f1.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
References: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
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
the highest refresh rate one, the platform supports LRR (without it the
seamless refresh rate switches are rejected by the fastset checks anyway),
and the panel provides at least two fixed modes of the same resolution but
different refresh rates inside the VRR range. The anchor is only used for
a requested refresh rate inside the VRR range and not above the anchor's
one, VRR can only stretch the vblank down.

The anchor must also pass the connector mode validation itself, so a fixed
mode that the link or the dotclock can not drive does not make even valid
lower refresh rate modesets fail. Each candidate is validated, starting
from the highest vrefresh one: if the highest refresh rate mode can not be
driven, the next lower refresh rate mode which can still drives the pipe
and keeps the seamless switching within the remaining modes. The vblank
stretch to the requested refresh rate must also stay within the
transcoder vtotal limit, as the stretched timings bypass intel_mode_valid();
if the limit would be exceeded, the normal mode selection is used instead.

The fixed mode is picked from connector->panel.fixed_modes rather than the
probed modes, so the EDID fixup of the same quirk only has to make sure the
high refresh rate mode exists, and the anchor is decided in one place for
both the seamless switch and the first full modeset. Without a
vrr_ref_mode, the fixed mode picked is the highest vrefresh one of the
family of the requested mode, so that a later seamless switch to a higher
vrefresh stays in the same clock family. The highest-vrefresh pick without
a vrr_ref_mode is limited to the quirked MRR panels, panels without the
quirk keep the closest fixed mode selection and are otherwise unaffected.

Tested on BOE NE140QD0-ML1, BOE NS140WU1-M62, CSOT MNE007DX1-3,
CSOT MNE007QB5-2 and TMA TM140ADXY03: the 60Hz <-> 120Hz switch stays
seamless in both directions, including after resume.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 164 ++++++++++++++++++++-
 1 file changed, 161 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..2ea44fc1874f 100644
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
+ * the transcoder vtotal limit, and the vsync start must stay inside the
+ * active area.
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
@@ -246,11 +366,49 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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
+	 * commits keep the pipe running without a full modeset.
+	 */
+	if (state->base.allow_modeset &&
+	    !crtc_state->inherited &&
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
@@ -277,8 +435,8 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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

