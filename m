Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B6C60A2612
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DQDH20oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1342C10F727;
	Wed, 23 Dec 2026 12:39:09 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2354210F160
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029526;
 bh=io3+XCtLppldf3iaoYRiZbxVlKWYtaKqzxLxLZnMWA0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=DQDH20oeTe83Ao7Kq92anKG1Y+WfimuB+KigEB4QzmSpk5unV+kzsVhRG0IkZVzL8
 524cOIsONJtqnzFM2tLJT7aVufm2IlyXOsGzVQsRdv04udS7O1R9fWam0wddehZg1w
 mDLgNtENbZrTCwnJNcEe1MchxXD95mYCpGNTCAuV+aLBEs4z1Pl8F3bTuq2MXiT0/e
 7ovH+SZiY58ga8Bo3HYuIVEbuWXr5DnB7dbokMm0y9gFBZgCSrcvzyzeMoRCmx08Jr
 GjQiQHTEoScKwPQDtq85CfLPbDpazKR2gwMROx4EKdy7trxWT9m3Lb33c3FfLpAv5S
 Wbt8JRq26Zlqw==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 7D0D217E1294;
 Wed, 23 Dec 2026 13:38:46 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:34 +0200
Subject: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1 FRL
 mode validation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_clock_valid() rejects any mode whose TMDS character rate exceeds
the source or sink TMDS limits, although it could still be carried over
FRL when both ends support HDMI 2.1.

Make hdmi_clock_valid() switch to FRL validation when the rate exceeds
the HDMI 2.0 TMDS maximum or any of the source and sink TMDS limits. The
mode is accepted if both source and sink support FRL and the bandwidth
required by the mode fits within their common capabilities.  Note the
driver specific .tmds_char_rate_valid() hook is not consulted in this
case, as it only applies to TMDS.

Additionally, report the highest FRL bandwidth allowed by both source
and sink back to hdmi_compute_clock(), since the computed minimum is
only an estimate, and use it to set the frl_{rate_per_lane,lanes} fields
of the connector state, to be consumed by the upcoming FRL
enable/disable helpers.  Since scrambling does not apply to FRL, keep
scrambler_needed cleared in this case.

Note that modes exceeding 600 MHz are now rejected even when neither the
source nor the sink TMDS limits are known, as TMDS cannot carry them
anyway.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 63 ++++++++++++++++++++-----
 1 file changed, 51 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 40f5b76a1cf4..19b174fd4b5a 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -553,17 +553,42 @@ sink_supports_format_bpc(const struct drm_connector *connector,
 static enum drm_mode_status
 hdmi_clock_valid(const struct drm_connector *connector,
 		 const struct drm_display_mode *mode,
-		 unsigned long long clock)
+		 unsigned long long clock,
+		 unsigned int *frl_gbps_out)
 {
-	const struct drm_connector_hdmi_funcs *funcs = connector->hdmi.funcs;
 	const struct drm_display_info *info = &connector->display_info;
+	const struct drm_connector_hdmi *hdmi = &connector->hdmi;
+	const struct drm_connector_hdmi_funcs *funcs = hdmi->funcs;
+	int ret;
 
-	if (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)
-		return MODE_CLOCK_HIGH;
+	if (clock > HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ ||
+	    (hdmi->max_tmds_char_rate && clock > hdmi->max_tmds_char_rate) ||
+	    (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)) {
+		unsigned int src_gbps = hdmi->max_frl_rate_per_lane * hdmi->max_frl_lanes;
+		unsigned int sink_gbps = info->hdmi.max_frl_rate_per_lane * info->hdmi.max_lanes;
+		unsigned int min_frl_gbps, max_frl_gbps;
 
-	if (connector->hdmi.max_tmds_char_rate &&
-	    clock > connector->hdmi.max_tmds_char_rate)
-		return MODE_CLOCK_HIGH;
+		if (!drm_connector_hdmi_frl_supported(connector) ||
+		    !hdmi_is_valid_frl_config(info->hdmi.max_frl_rate_per_lane,
+					      info->hdmi.max_lanes))
+			return MODE_CLOCK_HIGH;
+
+		ret = hdmi_frl_bandwidth_range_from_clock(clock, src_gbps, sink_gbps,
+							  &min_frl_gbps, &max_frl_gbps);
+		if (ret)
+			return MODE_CLOCK_HIGH;
+
+		/*
+		 * Use the highest FRL bandwidth allowed by both source and sink,
+		 * as the minimum one above is only an estimate that doesn't
+		 * account for the FRL link layer overhead beyond the 16b/18b
+		 * encoding.
+		 */
+		if (frl_gbps_out)
+			*frl_gbps_out = max_frl_gbps;
+
+		return MODE_OK;
+	}
 
 	if (funcs && funcs->tmds_char_rate_valid) {
 		enum drm_mode_status status;
@@ -573,6 +598,9 @@ hdmi_clock_valid(const struct drm_connector *connector,
 			return status;
 	}
 
+	if (frl_gbps_out)
+		*frl_gbps_out = 0;
+
 	return MODE_OK;
 }
 
@@ -584,21 +612,32 @@ hdmi_compute_clock(const struct drm_connector *connector,
 {
 	enum drm_mode_status status;
 	unsigned long long clock;
+	unsigned int frl_gbps;
 
 	clock = drm_hdmi_compute_mode_clock(mode, bpc, fmt);
 	if (!clock)
 		return -EINVAL;
 
-	status = hdmi_clock_valid(connector, mode, clock);
+	status = hdmi_clock_valid(connector, mode, clock, &frl_gbps);
 	if (status != MODE_OK)
 		return -EINVAL;
 
 	conn_state->hdmi.tmds_char_rate = clock;
 
-	/* TODO: also check drm_display_info.hdmi.scdc.scrambling.low_rates */
-	conn_state->hdmi.scrambler_needed = (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+	if (!frl_gbps) {
+		/* TODO: also check drm_display_info.hdmi.scdc.scrambling.low_rates */
+		conn_state->hdmi.scrambler_needed = (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
 
-	return 0;
+		conn_state->hdmi.frl_rate_per_lane = 0;
+		conn_state->hdmi.frl_lanes = 0;
+		return 0;
+	}
+
+	conn_state->hdmi.scrambler_needed = false;
+
+	return hdmi_frl_config_from_bandwidth(frl_gbps,
+					      &conn_state->hdmi.frl_rate_per_lane,
+					      &conn_state->hdmi.frl_lanes);
 }
 
 static bool
@@ -969,7 +1008,7 @@ drm_hdmi_connector_mode_valid(struct drm_connector *connector,
 	if (!clock)
 		return MODE_ERROR;
 
-	return hdmi_clock_valid(connector, mode, clock);
+	return hdmi_clock_valid(connector, mode, clock, NULL);
 }
 EXPORT_SYMBOL(drm_hdmi_connector_mode_valid);
 

-- 
2.56.0

