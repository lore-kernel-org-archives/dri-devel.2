Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F3A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oT9U4elS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9589F10E0FA;
	Mon, 21 Dec 2026 06:04:52 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 084EB10E1C9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:38 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce3ecf37de5so2989812a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797833077; x=1798437877; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AbRXAhqBVAXs7lHdSTupnxJJLCpv8i1C1ziVENA47YQ=;
 b=oT9U4elSk14T1x5DV4r67ajxBXiYX5ojrmFbYL6LxEzjsd9V8iW5EIP9QenoneUWJg
 stFWAEiFsog58Egt2zWfjl0M+tjGLNLhEn+eEt2WHyv5Wm17ceAJWji4N9hv5UCIzfv9
 GoAckYWZ7tE/CvLTR6uScZWi53WNTKJHzUMzwoKtwwiDs7sELSU5e9raWY5aodRHEzok
 XU9QR8IjFu1+llRkfykpJqOk7JWqmMk6cSjTiWyVfA45dXlcvHEUDDOjd62EC8DjBQ76
 YYGPBLZjTzORKSSYguQGbjI1xo4OA03w2bSmpQ0MOw3ZjDZrqP7AnrBmPnuDhxMs/YTD
 EVnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797833077; x=1798437877;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AbRXAhqBVAXs7lHdSTupnxJJLCpv8i1C1ziVENA47YQ=;
 b=KZuY6G/+IaYPmHMjLnlR+gZnpO6AI56vscYSKO6qP4oNfZGPZjFQxiWy7+5g7pA6gd
 v7Q6BEDTFnRQB205QbPnWtJbFF+C0WxLxbmJ/ALJxqp0cIPdPsw9Jb1zDdATS+JfDTHT
 +GAna15jFz8t8xgXJq801ttqNCT6V4eZtHHGP6V8VxF09Bxgnnef8eNeWkQXCD5fJVEF
 IX2VO32YImg92nnaJhxNaS93URSik8EHMZnyuk+e4ElpZURuOjPt+3YtMZIBvzu0du0N
 ZSVo++sngoOHCeu9nN1KVp6BFBMEH6FsokAGyMPCPyLCjCafnTuTbz/5sEsuM+1ETbLO
 6w6g==
X-Forwarded-Encrypted: i=1;
 AL+hErFeVwk0ay7I0S+Q3NyN03eS0NlqiRb0B7LC/eme0npurE6uqOOKCuimZKJlGWneAl7h2oC/jg+uhEQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDYuYYp+whaW9Qve9M6ASYqWeWcnwyNYceZIeOjMhZT5xOPprt
 a8sGQ/KTZ3cA3IbJt3NronBGeSVXIFnExe9kfCtvSxkRgfruZOzXnOMRJWfLsAbQO9g=
X-Gm-Gg: AZFdTZe1SJgKezTGGT/zZf3F5lSdmLs+iAhRxPJu+OmW4cpzheZBJt1Dsi02q5fMWZa
 F/7oG+aXyuukM7WaL38qMsQj2BGX2WuJa2ziw2n76NZrU+nss8b3tTc84v36tBqTKgBNlbCl3Gu
 y6mmseAP48c4fRk82sBUMGzHp/+pde41rx+CTkZelzATJcDT9jIPoTvaTVdX5PKiV4KqeMUL9si
 XNxyhZHLIbUVIniwlQjSeVVLFn28gKo0satB8lO+f+G1lrrNSMuEoKuOM9vU0QUK6USNg/4tCXi
 nWm2G5pQZDLXFHh3x0PXsHau7jLWcFIS3AOMsh2GBo+ZlWwOBXR9TRUeZyhwVgpNIQgcQqPBx7T
 Rl16m+5/MdHduBQknF4BM+JJGA1N6xRlptgq9OZ8VPG/vYJjLQAM+EfnpiwC792xqTJYj6WCfx9
 mNNAuJ/vzrRRo6hnACpLGbpKPxiy+fwnxqQ41xMadOoBwYaCnYiD58EDd5UvZMexhxKlamO+5hW
 hHDF3hM9t7ncWPmgKOHt5y0EnhNg3+Z608Cm11B/OJL9HH7eqTTBg4Q87vFr9nv6nH/p7z+ux5M
 iOFAYDXfrXktNZF9FenlSV/Pq0imzBEtZhQQlqIBZQCOc9KtSEehKR4UBCubvTMlem9PhB34nrB
 3zC7fF60q
X-Received: by 2002:a05:6a21:4eb8:b0:41a:c775:b20 with SMTP id
 adf61e73a8af0-42cd2085505mr5025891637.44.1797833077493; 
 Sun, 20 Dec 2026 22:04:37 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a258sm4753327a12.8.2026.12.20.22.04.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:04:37 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: [PATCH v6 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Date: Mon, 21 Dec 2026 14:04:27 +0800
Message-Id: <246787c22d95c32078e52030470a42b6bb826939.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
References: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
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
 drivers/gpu/drm/i915/display/intel_panel.c | 232 ++++++++++++++++++++-
 1 file changed, 231 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..dfc58e8d6eca 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -32,6 +32,7 @@
 #include <linux/pwm.h>
 
 #include <drm/drm_edid.h>
+#include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_print.h>
 
 #include "intel_backlight.h"
@@ -82,6 +83,169 @@ static bool is_vrr_compatible(const struct drm_display_mode *mode1,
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
+ * it on user provided modes only, the stretched anchor timings bypass it).
+ */
+#define VRR_ANCHOR_VTOTAL_MAX	8192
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
@@ -97,6 +261,19 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
 		return NULL;
 
+	/*
+	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
+	 * of the family of the requested mode, so that a later seamless switch
+	 * to a higher vrefresh does not need a full modeset. This is only done
+	 * for the quirked MRR panels, keep the closest fixed mode selection
+	 * otherwise.
+	 */
+	if (!vrr_ref_mode &&
+	    drm_edid_has_quirk(&connector->base,
+			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
+	    panel_has_mrr_fixed_modes(connector))
+		return intel_panel_fixed_mode_vrr_highest(connector, mode);
+
 	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
 		int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
 
@@ -246,11 +423,64 @@ static int intel_panel_compute_config_vrr(struct intel_atomic_state *state,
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
+	 */
+	if (state->base.allow_modeset &&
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
+		    drm_mode_vrefresh(fixed_mode) < vrefresh)
+			fixed_mode = NULL;
+	}
+
+	/*
+	 * Stretching the vblank of the anchor to the requested refresh rate
+	 * must stay within the transcoder vtotal limit, the stretched timings
+	 * bypass intel_mode_valid(). Otherwise fall back to the normal mode
+	 * selection.
+	 */
+	if (fixed_mode && drm_mode_vrefresh(fixed_mode) != drm_mode_vrefresh(adjusted_mode)) {
+		int vtotal = DIV_ROUND_CLOSEST(fixed_mode->clock * 1000,
+					       fixed_mode->htotal *
+					       drm_mode_vrefresh(adjusted_mode));
+
+		if (vtotal > VRR_ANCHOR_VTOTAL_MAX ||
+		    vtotal - (fixed_mode->vtotal - fixed_mode->vsync_start) < 1) {
+			drm_dbg_kms(connector->base.dev,
+				    "[CONNECTOR:%d:%s] stretched VRR anchor vtotal %d over limit\n",
+				    connector->base.base.id, connector->base.name,
+				    vtotal);
+			fixed_mode = NULL;
+		}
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

