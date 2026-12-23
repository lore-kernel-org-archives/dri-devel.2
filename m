Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F539606A69C
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JWEkcYiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6E2310E38B;
	Wed, 23 Dec 2026 12:39:07 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A57A010EA59
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029534;
 bh=LCvZNPtKeq5apVDJ4YOHVboEAsJh6C8m9z3/Wr6wdDY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=JWEkcYiKwnrh+4mbzUCuud4plm3UT1cxH5VYe9K8Rkms2weX+thvvCURZq6ZqVVXK
 D/BejPJouPskjY5cmh4KpX1EOWPg57aX41nZymIgjIT15z1rONY0hh+nJhYxoLMO+C
 qQjhDmpFjfEvE6Z1/l7y0oQDQ1QLHagq5rr5HcHZ3gPzadOHHW6OWk+mG+IDI9CpwQ
 LZ5NcGVVdRDHaAQy65dMA0Nkoro1nC7CU/e5vV313bFojXUTWX47EteXyX/TTqHKdZ
 e95AlmD97RGMxGHwE6h7urRu+lqUaijmZNmNJLiXekYhGoc3z6SzeHhpGboCoekOFd
 wiYQNv3dDk+PA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id AC70317E3CBD;
 Wed, 23 Dec 2026 13:38:54 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:45 +0200
Subject: [PATCH 17/27] drm/bridge: dw-hdmi-qp: Advertise HDMI 2.1 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-17-ec4c74878c2e@collabora.com>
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

Now that FRL support has been wired up in the Rockchip platform driver,
advertise HDMI 2.1 and propagate the FRL limits provided by the
platform, so that FRL can be used for modes exceeding the TMDS limits.

Only do so when the PHY supports FRL rate configuration, i.e. provides
.set_frl_rate(), and keep advertising HDMI 2.0 otherwise.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index b5fadb2b3679..a45f8f067ab6 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -1347,8 +1347,15 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
 	if (hdmi->no_hpd) {
 		hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_1_4;
 	} else {
-		hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_0;
 		hdmi->bridge.ops |= DRM_BRIDGE_OP_HPD;
+
+		if (!plat_data->phy_ops->set_frl_rate) {
+			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_0;
+		} else {
+			hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_2_1;
+			hdmi->bridge.max_frl_rate_per_lane = plat_data->max_frl_rate_per_lane;
+			hdmi->bridge.max_frl_lanes = plat_data->max_frl_lanes;
+		}
 	}
 
 	if (plat_data->supported_formats)

-- 
2.56.0

