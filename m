Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81578606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X/EwyyQK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 038DE10E605;
	Sat, 12 Dec 2026 18:26:42 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A422D10E3C3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797099969;
 bh=kZZMeL2rdRlWdNaX0vINnIw4MXBmwYF8zcpCRQEhNfo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=X/EwyyQK1+Ma6QgtRM4Gzlt+VxCk1Xh7KWMyIQEmuMYUtLF28v2+TKoXdQDjPILFu
 d8nJt97AdCh1A6eAYyjgvWscV3nEjZy69ZjmpGBTW+zNd2CcPrC3XOhs2RWGsLwR9t
 garANwLQIo3+dmb9gLK5PaQYuQKxiV1zjvdzcwm02qfafGAutGF8jNylnvNpy57ZIQ
 fZqw8hwCMpZEnR91DH0eGfL6UCjax7C0SE9TpK3RKidE9Aexq45sHgaMPHQoV8XPF5
 G/429XiBr42nNYnYhnE3Jlr6so0wz3KBvfvDUdFvGSgNA5bHLYOBX3allTzkT26if5
 RLhZEXzfOpTlg==
Received: from jupiter.universe (unknown [100.64.1.62])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: sre)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C082717E3C8B;
 Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
 id 248EA480041; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:53 +0100
Subject: [PATCH v13 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-6-0570a9844237@collabora.com>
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
 Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2362;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=kZZMeL2rdRlWdNaX0vINnIw4MXBmwYF8zcpCRQEhNfo=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcD5sRm1Y07utF/Trp5INAU4TtXeCkUdq
 FXtfhJmal2DX4kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qa1acP/icSzRkBKO9aRUul6/PJJF6ncU6JNCieDdkuE/C6wMDl8f/Ebg76roc28GgVvAIquoU
 IVIeVt9c6ZgGqGG0CNvJzs1x6BZAz2RIQoB/WRLGXY1d1OQPMCeZTjFU0hlpFMsgzNsWgSnTNKR
 ZMbgdZc71YqvJhpAnbjTEIVi3pstW8+8DdYky35iu0pjw2vPIgeowSZezgNjHZl5QmWD2/hPPuF
 hKRvYqVrZSFZAdNrkanoddOXcVpUPLY/XZ0kqDJOl5wTvEo1Rk/wXG78z77RgFahJxpmGR+10i2
 oGxLaPhj+qKY5pCPMQyARJIYLc5pOZ3CoUBfMe3RK1lJ6cD4DQY/H/ONQXLFoDoIjKXLX4MthQN
 PKXjyZZdFGK3T/7BUiB33yNvPh+Uqf5EDst4UjZY1ob3uktR//r9IDLSJRWBnRwGiJXQZ2zOnab
 JPt9p0dNfxIQBubCLz8tKxS68TKVj3fqCdIKTac/CT3SXdtrNJwVlET8N4/YloRMzUUJhT1kgcO
 9wtiNVUtXOxhBNiavyryWBt612COzS3TRnFg7usDyQOAM6anRe+NM1hiVWqqVlzJTvvzhV1SXbM
 jOdoPgyb7kZKaCwV3D2H6uOAIcxH4mzv9xm5MStgNuYATvuDA8UEStSOvjmm5Tjgq8iP8Tt2p/I
 KJtZ+LSlODmUciDEP2MkpvA==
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

The DP AUX transfer method uses a completion triggered by an interrupt,
which can timeout. If the function runs into the timeout and the
interrupt fires afterwards, the following DP aux transfer completion
would trigger immediately without waiting for the interrupt. This in
turn means the next one would also be broken and so on.

Fix this potential issue by re-initializing the completion directly
before sending the AUX command.

As this is racy (the interrupt might arrive between the completion
re-init and the new command being programmed), also reset the AUX
controller on timeouts and synchronize pending interrupts to guarantee
that there are no pending AUX transfers when the dw_dp_aux_transfer()
returns. The AUX reset is held for 10us, which is the same value used
for the controller reset in dw_dp_reset() since the driver was
introduced.

Due to lack of a sink, which generates AUX timeouts, this change is
effectively untested.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 10777ac5d000..5a1138d7fc52 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1465,6 +1465,8 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
 	if (WARN_ON(msg->size > 16))
 		return -E2BIG;
 
+	reinit_completion(&dp->complete);
+
 	switch (msg->request & ~DP_AUX_I2C_MOT) {
 	case DP_AUX_NATIVE_WRITE:
 	case DP_AUX_I2C_WRITE:
@@ -1491,6 +1493,10 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
 	status = wait_for_completion_timeout(&dp->complete, timeout);
 	if (!status) {
 		dev_err(dp->dev, "timeout waiting for AUX reply\n");
+		regmap_set_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
+		fsleep(10);
+		regmap_clear_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
+		synchronize_irq(dp->irq);
 		return -ETIMEDOUT;
 	}
 

-- 
2.53.0

