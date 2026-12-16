Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC912606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kK9ruSWd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A01D411274E;
	Wed, 16 Dec 2026 10:48:43 +0000 (UTC)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42E75112754;
 Wed, 16 Dec 2026 10:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797418112; bh=d+a1pHSne9FAgEp2rXYN5Qi9ZvfxxyPAmcmXaamtIFk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kK9ruSWdoej52be3+8E1fh2ecjHoNDgIV55TMgw6NByQL1OCjd7x04Ku75pAeVcgY
 oLKChfOfYpyeWEukQf3w3mjlysOv6uQSwUlvvGizchWsT/aMR8zjth/dtkEK/hFUju
 QMTWcTgyEPD8zlZglNFQo4SHP8tSZtEDULpXEXfI=
Received: from ThinkPad-T14 ([240e:428:9026:4875:3088:a20b:70cb:c5c6])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C1E06802; Wed, 16 Dec 2026 18:48:30 +0800
X-QQ-mid: xmsmtpt1797418111t6ekfas7n
Message-ID: <tencent_C9FAB9C95E04FFF3D39D98F79C6546924706@qq.com>
X-QQ-XMAILINFO: NZYNQwNkdR3OOtB93/mqXd4yTiEO2s7BZfoCUVtzXjJRZZaY6Gam2KNU+2I7w0
 AvtUaejdlSxzd/AHf08hLPxin+31G5zc1kGbgVMFfkB1NYeVPbJ6FcCqgb4wTX2hx9f2BLyFX7P5
 8rzO9apbgLxtqEC6ZfmJr/GQeNP6Xj5H+0wn7Wb5q3yownSwCGXZd13QeGFULE476/wcfJMQCpU7
 AF7YpRt6keYWMm38gKZ7riv+08RIA/CsE139Ly2k+7Yb8IdtF+Owca0e2JztYSZcGcoojl7ByIvZ
 PXyG/ZqaY6XDpb1yMZpuPrN00w/rVlSLk7RLmdiX9rMh6sy67kUYH3upiXPxOCWfVrpwsz6rAu1o
 kkYp0YU0whxLZX9oJQYbBJTYeN7iSBRysAUsXGrR7tv8o5Lf4eE/u5+W4gXyS6Txg3qetrBOYIYZ
 fkzCfiMcfOJtEioGdy0Lu3s+csLQCFyVGS8rdn+Skr6HNTPUUoPdMZwewBGjenUGRNFs/w9owZFH
 utfIZ7UuzuPC5DPOb3TNYqRbuy4ZDceB45rBMSM46ILCI+4dTHqLjnABGW4x2Vf/rzanlhZjXysv
 BMtK3nBXbLbZWBl7Pk9yBKslrT1oX0gFLm1sS0dR/oSUIWTvdCu+9/AZx3xYmVN7jLJvhM7qaEh0
 CB9Hulc3WZPvhmCvzf+G78kTNbSaxOE63Ed6LkJhttS9BKmpFavlkePDakIiT2oD4Ied5OimwU1G
 3LXVv0PvuxR7QQbp8rWH8p/I4/J41gGp+o+feWXQ0K8QEhKl8RJF1Lu+J/oX8VtHzl9aOcVfWMUy
 8/EW7g9qPLrRTrz1dfh2cWfTL2uxqUUNoUuX9MM2i5GyX83/NFbe/90j+HwpPgdWrsmVChJIj1Q2
 6MSxxPliq3zD9KPp1C8POQoO1/v2GRU6As4fohokIGp89NOuXOHwIAbVDxeDIs2dexTGTkjG+g4b
 hfx+drvsjrNinN/CbTdOkKZpZD5eLrzp4IaU9hKt2Db2rhlB2caS9DTpPNdPI7j1/sNaxhjVKLbc
 mkp7vUAQnG4t80AfkvJE4tZJJnHiK5zhRLdg3MuGp8G2lyvTvmTn1F/4RA5957So7LhvEWkA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v8 2/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with
 TCON HDR support
Date: Wed, 16 Dec 2026 18:48:26 +0800
X-OQ-MSGID: <20261216104830.68620-2-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_dp_add_properties() attaches HDR_OUTPUT_METADATA only when the
encoder can send a gamut metadata DIP, so pre-ICL eDP panels on port A
never expose it even when their EDID advertises HDR.

Those panels do not use a DIP at all: the metadata is programmed through
the Intel AUX HDR interface, and the TCON capability is already known
because intel_edp_backlight_setup() runs before intel_dp_add_properties().

Factor the whole decision into intel_dp_hdr_metadata_supported() and let
it accept eDP panels whose TCON advertises PQ (ST2084) decoding through
the Intel AUX HDR backlight interface. Also require the backlight to be
present in intel_dp_aux_is_hdr_backlight(): funcs is set even when
intel_backlight_setup() fails or returns early because VBT reports no
backlight, while intel_backlight_enable() bails out when backlight.present
is false, so the TCON would never be programmed.

Since no DIP is transmitted in that case, skip computing the infoframe
when the encoder has no gamut metadata DIP, so that the computed state
matches what is actually programmed.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c       | 31 +++++++++++++++++--
 .../drm/i915/display/intel_dp_aux_backlight.c |  6 ++++
 .../drm/i915/display/intel_dp_aux_backlight.h |  3 ++
 3 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index c58523a..a0a25e8 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -73,6 +73,7 @@
 #include "intel_display_wa.h"
 #include "intel_dp.h"
 #include "intel_dp_aux.h"
+#include "intel_dp_aux_backlight.h"
 #include "intel_dp_hdcp.h"
 #include "intel_dp_link_caps.h"
 #include "intel_dp_link_training.h"
@@ -3450,9 +3451,17 @@ intel_dp_compute_hdr_metadata_infoframe_sdp(struct intel_dp *intel_dp,
 					    const struct drm_connector_state *conn_state)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
 	int ret;
 	struct hdmi_drm_infoframe *drm_infoframe = &crtc_state->infoframes.drm.drm;
 
+	/*
+	 * Without a gamut metadata DIP there is nothing to program here; on
+	 * pre-ICL eDP the metadata goes through the AUX HDR interface instead.
+	 */
+	if (!intel_dp_has_gamut_metadata_dip(encoder))
+		return;
+
 	if (!conn_state->hdr_output_metadata)
 		return;
 
@@ -7218,6 +7227,24 @@ intel_dp_has_gamut_metadata_dip(struct intel_encoder *encoder)
 	return false;
 }
 
+static bool intel_dp_hdr_metadata_supported(struct intel_dp *intel_dp,
+					    struct intel_connector *connector)
+{
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+
+	/* LSPCON attaches the property itself in intel_dp_connector_register() */
+	if (intel_bios_encoder_is_lspcon(encoder->devdata))
+		return false;
+
+	if (intel_dp_has_gamut_metadata_dip(encoder))
+		return true;
+
+	/* Pre-ICL eDP programs the metadata via the AUX HDR interface */
+	return intel_dp_is_edp(intel_dp) &&
+	       intel_dp_aux_is_hdr_backlight(connector) &&
+	       connector->panel.backlight.edp.intel_cap.supports_2084_decode;
+}
+
 static void
 intel_dp_add_properties(struct intel_dp *intel_dp, struct drm_connector *_connector)
 {
@@ -7245,9 +7272,7 @@ intel_dp_add_properties(struct intel_dp *intel_dp, struct drm_connector *_connec
 		intel_attach_dp_colorspace_property(&connector->base);
 	}
 
-	/* LSPCON attaches the property itself in intel_dp_connector_register() */
-	if (!intel_bios_encoder_is_lspcon(dp_to_dig_port(intel_dp)->base.devdata) &&
-	    intel_dp_has_gamut_metadata_dip(&dp_to_dig_port(intel_dp)->base))
+	if (intel_dp_hdr_metadata_supported(intel_dp, connector))
 		drm_connector_attach_hdr_output_metadata_property(&connector->base);
 
 	if (HAS_VRR(display))
diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index 2dc30cc..bd21d2f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -698,6 +698,12 @@ static const struct intel_panel_bl_funcs intel_dp_hdr_bl_funcs = {
 	.get = intel_dp_aux_hdr_get_backlight,
 };
 
+bool intel_dp_aux_is_hdr_backlight(const struct intel_connector *connector)
+{
+	return connector->panel.backlight.present &&
+	       connector->panel.backlight.funcs == &intel_dp_hdr_bl_funcs;
+}
+
 static const struct intel_panel_bl_funcs intel_dp_vesa_bl_funcs = {
 	.setup = intel_dp_aux_vesa_setup_backlight,
 	.enable = intel_dp_aux_vesa_enable_backlight,
diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.h b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.h
index ed60c28..1fa1b93 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.h
@@ -6,8 +6,11 @@
 #ifndef __INTEL_DP_AUX_BACKLIGHT_H__
 #define __INTEL_DP_AUX_BACKLIGHT_H__
 
+#include <linux/types.h>
+
 struct intel_connector;
 
 int intel_dp_aux_init_backlight_funcs(struct intel_connector *intel_connector);
+bool intel_dp_aux_is_hdr_backlight(const struct intel_connector *connector);
 
 #endif /* __INTEL_DP_AUX_BACKLIGHT_H__ */
-- 
2.53.0

