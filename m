Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABB1606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TsKN/Ag3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6A9710E4D2;
	Sat, 12 Dec 2026 05:25:23 +0000 (UTC)
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com
 [203.205.221.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11FE810E49B;
 Sat, 12 Dec 2026 05:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797053115; bh=ixA9hRJGdQEc9MqM5t8REbrkdbK0RiZc+GBJjbJy6K4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TsKN/Ag3uygs334eiFkJ3HvzOWxhzcKmHs4xtikPTQ/NdyAhivK5OKo5n2iJHACWw
 xpcBQFMsOireQX5VnPTgDkAz3ewQ6Ko1wbh9AiXCV9RnpgkGXWD1kQ251NjczJ/Gsy
 j+X3rpclSWy5GLTqdiUygHhie+GBdrTee/Yg3cdM=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052841tsy24y50y
Message-ID: <tencent_D8BA978941C4DF73FBDDB2F7B1A544126606@qq.com>
X-QQ-XMAILINFO: ObQrVgrIW6qRGupJ0uYNOEo78xao83IAdQnrYubTz70Xp75H+gM6jNvh5zUbol
 35OgVgkfBav5FDbpbkf/K7q1b3eej6TsTrxUxqyUxmwf2YLDWhI0/EPnbfte4So8QlTjnso8EslG
 fxGA3yxiue3CxgT2bFDhtTMGPOGBku4KGmyz4c0nZE+NvxTibzwhXNJNmQrJ8meRKGcGNYE4hDej
 92M0BA66iBHDwvKtFZUtoTZUGdl6KJ90F7+Vo4fk1nXWF1cQTEvPsrDYOnCz8EftE1/q4BW4CLGM
 6AirO4ohiEANOyADd4mzHf/QiOXX2Ho/yczxVePfAq/4dXxDeyW0c3U6bC/cguO4caprnoppPnyk
 Q5skJhQwHQzo+1hjvCXu2d0C1bq11Y6DA5aYTtkO6y1Q6/ihHCKIlAF6RTmTuIDksP4sYx1wJ6ht
 CVBzcOB+8dHWYNQ4KiPZLQey//Fg6d67CxT5i951sUyPfv975ru2psnZYZBo6NG0iBIWLocdqSBp
 uVHhW/geqBxUzXYLc2wP5+WNSxSROaF9kJpsMQ3hEaxcemk+DL3KJfZgzYjVFW3qU2vp1W/YG7gc
 maGaLN5hU0bxN+YMxUgggmMmEv1rP5w9pDh/wZIw5noTJTa2iZdMvKJ5+hEUneVrjNEPLtPvY0Sr
 yZ4f6JHEqMJMivAw8hDEdKiZuChU3Fj41hkjsQCrsUGpFZWePzrYP9ESbwHFd9lkxlwIVfs4tnij
 wpJMurDAqJvkOkB/E39PgSxMSb8ytMivyY/k47DGgf9nwyV6GMcI65MPMIleU7vAcOj6JP3nKqII
 EWSvzruIYXA6L7R5n0pTowkqy+nlRk7hUNFgEUMd3PxrfYHrSx1lYbUCPvCvwXswDeI1EddUSYBj
 EM7joS2Ld8werpWnd4BZ/lfQDsr4B6TfWe+N2U4z85sC2Fps1uz+ABOqfFGrcNiwHkxvI7zJ/W4z
 QzmLImTbfiLtxFf2vjCcz9HKD5U/vOAAk1j0sJl7av737e5pImG0nksrTwlH17
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 2/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with
 TCON HDR support
Date: Sat, 12 Dec 2026 13:20:36 +0800
X-OQ-MSGID: <20261212052039.217059-3-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052039.217059-1-fighters390@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
the Intel AUX HDR backlight interface.

Since no DIP is transmitted in that case, skip computing the infoframe
when the encoder has no gamut metadata DIP, so that the computed state
matches what is actually programmed.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c       | 31 +++++++++++++++++--
 .../drm/i915/display/intel_dp_aux_backlight.c |  5 +++
 .../drm/i915/display/intel_dp_aux_backlight.h |  3 ++
 3 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index c58523a..123c69e 100644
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
+					     struct intel_connector *connector)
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
index 2dc30cc..1d113e7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -698,6 +698,11 @@ static const struct intel_panel_bl_funcs intel_dp_hdr_bl_funcs = {
 	.get = intel_dp_aux_hdr_get_backlight,
 };
 
+bool intel_dp_aux_is_hdr_backlight(const struct intel_connector *connector)
+{
+	return connector->panel.backlight.funcs == &intel_dp_hdr_bl_funcs;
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

