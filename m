Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876A9606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k8GmkKpM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D39E010F037;
	Sat, 12 Dec 2026 18:29:39 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1474710F03A
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797100171;
 bh=eLMjULf/uqh9unQd90UJCBuZr7Nhjzwilsso0cd/NHM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=k8GmkKpMxuW5h3vqetJdUwYMvY5sfiqUBm4PNvlG783cl3na81IJy9UzIsE6Ckaif
 8CL1aCOYToW3br3eVF5eK47oDje8JMcWttEuSRB6zYPCaC3buO1xunRIrLx+AR4Rnh
 zCCCpnEzKL8eawkCm9AmXm5pHguSKaHZfgmGXWq9ZfLYjyWEG6NDP2MwHwBJOBOGDO
 c9m0veqkMeNsBj6wkxVlfdoPh+XKuHFqDBnQQz/TOLrpmdu3AxDQC9s9QTbA+Yz04K
 OtkmoN2OiVco8UrbcIVNpw8s+M+KJz5jFa27peQB924GPNLNaGWjE4JRLVzlL5H8Ol
 x7QMBkY+glE8g==
Received: from jupiter.universe (unknown [100.64.1.62])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: sre)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 9686417E3CB9;
 Sat, 12 Dec 2026 19:29:31 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
 id 385E2480067; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:05 +0100
Subject: [PATCH v13 18/23] drm/bridge: synopsys: dw-dp: Drop useless
 reservation of first slot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-18-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1447;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=eLMjULf/uqh9unQd90UJCBuZr7Nhjzwilsso0cd/NHM=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcC0mlt0is6TmuHdyvPUVPp0p1hnf0ceQ
 9FEfZLsBgJdEokCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaqMAP/2RPtr+UYUCMKBoWGU8SFJUAqFXVBiXxYJR9X1KSx946PvHtVAT/cN1JQZbWZPff/Gq
 K3DKvKKcCehtSStonbZ6p2oaVO8uq6r4WgB51StqOHina9B4BKbl/VERxgb6fc/VLHj0Ob8ibJZ
 7MiSg5DpUza04Fc4y/yj98VpLzmN9j9vLRthWh4y8LGpv7wTvWs/fhZz63W2buoyP2aJe8bizw8
 MD/TB8snKIdO4T2usyEV71XbhTLt2ErmqVE6oVXtIvZK4neOlYwFmQxBZMKmdFdDFVrN6iePJdC
 a14/8WoRfvvGFpT+R4zfZNbfca7N3Ev9/S26nOlqa2c6gW1UuecXIi59wbnHc9QyzG57qDurBd6
 W0zlN0vMEmtSaFF/muTPrCuRbUnhD68MJV5jIBU+IF7NmgZiO89Y7L1+pvvsdb2NAxathOq6a/w
 3A16HdQOa+p8BnbVG1yZH5aqKIdLAAL+cPI0FgOv4sO7/Rpnxvvq5X1H0VP6XNf5H17r7C5dIl/
 95I8Y+shV0Os5XZRleh5v6Wa1GyLzV65FzMbWvu35Dd/bhgDlNPb0lS4Bqm4mAJ6PwqD9LhVfeu
 IfAtnlLMdRy2TPGZw0nS/WeGZ1MxirVKDW2TvT+sRDwwv7HxatFSLg4xQxvXydahICGHSBwH5U1
 vUS5DToWk/MRYvgkixSM0+w==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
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

The origin of this reservation is unclear, but it is a problem in the
atomic_enable code since it potentially races with the audio SDP
reservation once that feature is added. I suppose it was either meant to
be bitmap_zero(), but that is obviously not needed (and would also be a
problem for audio support) or some left-over development code before the
VSC SDP slot was allocated automatically.

From my tests SDP slot 0 works fine and can be used. If SDP slot 0
really needs to be reserved for some reason, the bit should be set in
the probe function to ensure there are no race conditions.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 0d1c0b616323..31fc8d000e93 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1710,9 +1710,6 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
 		return;
 	}
 
-	scoped_guard(mutex, &dp->sdp_lock)
-		set_bit(0, dp->sdp_reg_bank);
-
 	ret = dw_dp_link_enable(dp);
 	if (ret < 0) {
 		dev_err(dp->dev, "failed to enable link: %d\n", ret);

-- 
2.53.0

