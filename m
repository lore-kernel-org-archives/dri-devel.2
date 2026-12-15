Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A5E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lEwz056G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E493F10FF8C;
	Tue, 15 Dec 2026 14:28:55 +0000 (UTC)
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com
 [203.205.221.155])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D88B110FFA7;
 Tue, 15 Dec 2026 14:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344920; bh=vrj288ZU9kX41w6pv9m1gxQUW+95yJxvP4tGYI7rVLM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=lEwz056GbPFmfj4TUaNPLHCFTAT+BO3FzYm/xgeNHfSXnzglyDvvDcXgUfj/n6iRo
 ynbhVYhELhitXmmf7EWlPqp8pEs3rPdQU7fZD1oZS/MdAhoVnlC3gCP/L2mwKrfNu4
 MAIH8DHulashq7munL1GwOf+gWPCUWABN+I7mKOc=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 725B1C43; Tue, 15 Dec 2026 22:28:37 +0800
X-QQ-mid: xmsmtpt1797344919ti3ayukdr
Message-ID: <tencent_93E72C379270D30F4C5222289EB9EF50BC09@qq.com>
X-QQ-XMAILINFO: Oe8iJ2SlZYdbEobFe84n8q+z0UlWGQBKhzL9ewnzJeiFhM3f24TgzVciUCX5jc
 QVqOb0pcGJ5r/suvQyo++k3BeCDU//wPhN75py33n3fmFYKpcNtd+DvXMB6X8siPmRCzVxXjP5lI
 ErlU6kFA/9dWUcqMou9HLAadT6dt0V9/KlmKiUTj2YvS9YLKgkQ24hradtH53YXJbjLhOL27rwTP
 wqZ21ly1QLdHHur7UwDIUuFdl0Cx9YZ8LHOzpnfMLyEKswNx3xbhOS9/yakiacaLXUXuMzZsWAQB
 nO/SLQ3ZFm05v3GZZ2HpSJI7J49/yJu2hlniuT/Y1rPrfmXRMA0ig7fuQl8q20rrpzf9A7lsf6Uv
 zMfJi52DR2aPOSque0y1zJwnHcCjkNw4yDxtBijCV1yykJJTWo2ITGI0atYP4HZIVARpFDEGoaQr
 WZmEhBND7zwzCLBHD83ReidnNln5lnyQA0YWimauGeEJaIuDuqfzNS2pYsBUMh0do8TDTlj6yFxB
 AoiX/Q3WNtPowfFkFYAilUABXYH4Kt9IPMmTh6ANEMcevVkf1lwVxU5yrxsM5NzDUsH1onAPouaD
 ExXVLPHMYhE4sXU/dOFBMnvAUuukws1cEbxessIegdcwRUN0rmWRYtW9rCtXikUNjTpT5jxZIYx+
 83TjSB4vfx+eCHVDlykEyQlHoiac9EDLBrTBKVpz984UsGg8jMMlvVwoZ+7g6mPwsdafDho4haaL
 ac4cCx6qeqhqZpeUWHI9Q7nvFzXyUeb37z1IOZ8WF90piSDB70h8z4alhVIj76t5fOjeiZNsQijB
 aDALRBMa4scEzUBwbdklvMXbwIBoKctEWS88Y1tLzFyAd74RQTaMEa+ZaJAyf5qTOXum3Hbemrfs
 dRWGi/7aIMnjdYTVnEsOeYgtI/enwB6hdE1O25TVE2yQSU+C0yuOCA62ex1VTV/ReW1FVPWMjgWm
 akPrpZpFP9UanWtL+ofp7ZlPPXU3BkiLdvllF5VE1RKYhEH+P2DybK2AN2D9IV/l+8cTE0kEXx/e
 r5HaaU3AHxbzEPFUAd
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 2/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with
 TCON HDR support
Date: Tue, 15 Dec 2026 22:28:34 +0800
X-OQ-MSGID: <20261215142837.193378-2-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
References: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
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

