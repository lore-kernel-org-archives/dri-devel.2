Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F6660A3802
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GecHe1Dr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E84310F8C2;
	Wed, 23 Dec 2026 12:39:03 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 882E010F697
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029529;
 bh=AeCmfC7cGW4tHsL428CgiCfFXSorckwXnYLlljMgeQU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=GecHe1Drj92W1woKlLpe6sXooTrcrnUWk6/sfXiJK2Lk8tte685p9W+7lH78+vMg4
 v97p4vSYsstQ3i8fNiERgspcpuI+6rGqeF1yr0g7SxNDrNfK8KprJmROxVVdTB2OTn
 HxD7CBB8xnaX4lDEvrwWHZjkR7aBE0VY/rvDMssKdhB4Crti5A+gnELGiQrzTRQTsH
 DhLANcw2MMesNHU0QOXxtc9CYAeejYlx++mn2FcrPnTWM9JqFTTW5EjoCacoYQiLHA
 3ul5I3o4HRvZNfQwFCRz7W6UNK04Ok9cQskLgHPQ58GdM6KQFIE/V20KMUYAudwXPa
 qkyb/cm+JiqjA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 7E09F17E3C8C;
 Wed, 23 Dec 2026 13:38:49 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:38 +0200
Subject: [PATCH 10/27] drm/bridge: Add bridge ops for source-side HDMI 2.1 FRL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-10-ec4c74878c2e@collabora.com>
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

Allow HDMI bridges advertising HDMI 2.1 to support Fixed Rate Link (FRL)
by introducing the max_frl_{rate_per_lane,lanes} capability fields and
the following callbacks, covering the source-side programming only, as
the sink-side SCDC handshake is handled by the HDMI connector helpers:

- hdmi_frl_configure() to switch the PHY to a given FRL rate and lane
  count, when starting the link training and on each rate fallback
- hdmi_frl_set_ltp() to apply the per-lane Link Training Patterns
  requested by the sink
- hdmi_frl_tx_{start,stop}() to resume and quiesce the video
  transmission around the link training
- hdmi_frl_fallback_tmds() to switch the link to TMDS mode when FRL is
  not required or the link training failed

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/drm_bridge.h | 108 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index a22a0bdf3251..4cd4d61843a7 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -596,6 +596,98 @@ struct drm_bridge_funcs {
 	 */
 	int (*hdmi_scrambler_disable)(struct drm_bridge *bridge);
 
+	/**
+	 * @hdmi_frl_configure:
+	 *
+	 * Configure the bridge / source PHY for the given HDMI 2.1 Fixed
+	 * Rate Link (FRL) operating point, i.e. the per-lane rate in Gbps
+	 * and the number of lanes (3 or 4).
+	 *
+	 * Called by the FRL helpers when starting the link training and on
+	 * every rate fallback requested by the sink.
+	 *
+	 * Note that all the FRL callbacks are invoked from the FRL link
+	 * training work item, asynchronously to the atomic enable/disable
+	 * paths, hence implementations must serialize against those.
+	 *
+	 * Mandatory for bridges that set the DRM_BRIDGE_OP_HDMI flag in their
+	 * &drm_bridge->ops and advertise HDMI_VERSION_2_1 or later via
+	 * &drm_bridge->supported_hdmi_ver; unused otherwise.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_configure)(struct drm_bridge *bridge,
+				  u8 rate_per_lane, u8 lanes);
+
+	/**
+	 * @hdmi_frl_set_ltp:
+	 *
+	 * Apply the per-lane Link Training Pattern (LTP) requested by the sink.
+	 *
+	 * The four arguments are the raw request values read from SCDC, with
+	 * @ln3 only being meaningful in 4-lane mode. The bridge is expected to
+	 * translate them into the IP-specific lane training register format
+	 * and write them to hardware.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_set_ltp)(struct drm_bridge *bridge,
+				u8 ln0, u8 ln1, u8 ln2, u8 ln3);
+
+	/**
+	 * @hdmi_frl_tx_start:
+	 *
+	 * Resume the video pipeline once the sink signals FRL_START, i.e.
+	 * when FRL link training completes in LTS:P.
+	 *
+	 * Implementations are expected to unmute AV and start the control
+	 * packets transmission.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_tx_start)(struct drm_bridge *bridge);
+
+	/**
+	 * @hdmi_frl_tx_stop:
+	 *
+	 * Quiesce the bridge video pipeline during FRL link training.
+	 *
+	 * Implementations are expected to mute AV and stop the control
+	 * packets transmission.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_tx_stop)(struct drm_bridge *bridge);
+
+	/**
+	 * @hdmi_frl_fallback_tmds:
+	 *
+	 * Fall back the link operation mode to TMDS when FRL is not supported
+	 * by the sink, not required for the current mode, or when FRL link
+	 * training has failed.
+	 *
+	 * Implementations are expected to program the PHY for the TMDS
+	 * character rate of the current mode and leave the link ready to
+	 * transmit video. This callback may be invoked when TMDS operation
+	 * is already active and must be idempotent.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_fallback_tmds)(struct drm_bridge *bridge);
+
 	/**
 	 * @hdmi_clear_avi_infoframe:
 	 *
@@ -1139,6 +1231,22 @@ struct drm_bridge {
 	 */
 	unsigned long long max_tmds_char_rate;
 
+	/**
+	 * @max_frl_rate_per_lane: Maximum FRL rate per lane, in Gbps, the
+	 * HDMI bridge supports. A value of 0 means the core should use the
+	 * default limit implied by @supported_hdmi_ver. This is only relevant
+	 * if @DRM_BRIDGE_OP_HDMI is set.
+	 */
+	u8 max_frl_rate_per_lane;
+
+	/**
+	 * @max_frl_lanes: Maximum FRL lane count the HDMI bridge supports.
+	 * A value of 0 means the core should use the default limit implied
+	 * by @supported_hdmi_ver. This is only relevant if @DRM_BRIDGE_OP_HDMI
+	 * is set.
+	 */
+	u8 max_frl_lanes;
+
 	/**
 	 * @max_bpc: Maximum bits per char the HDMI bridge supports. Allowed
 	 * values are 8, 10 and 12. This is only relevant if

-- 
2.56.0

