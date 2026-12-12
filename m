Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD399606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZWtHv2Fi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FF1E10F02F;
	Sat, 12 Dec 2026 18:27:06 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CC4710E28E
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797099969;
 bh=5SF9PaslDyxiucEPjuiVSDoci+f53ipPYYA6lGZMcSs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=ZWtHv2FiY/g6MIql517B9LozqTnH74LHFmkH7xE/sP0UUZEwws+mvkxATwLZC520I
 WiWljTioIBFhkELJeCQSi02npl0GlbVSagoMuQxvJFWkBH1h4nKT4KKJ1juoSrwgky
 DuTPNiM6PKIJyd4lEpUIY5HPg8liF5cdD6kfnfIbhUAv5OpHUn1+wWbrarLQNCv6V2
 N91OeMpMjjFKmRDhdbx2W8AP+cDM89b7L1o3x3Nxgb0si4+7wi935YFZflL0BgUyeO
 kl5uqQbmmvQEi88NDnfTYk/uB+DhTL2TjqZcHD7uXtEp5k43mdIf/hZsemeuUC/9kP
 tUPZ2sT/Q8Wsg==
Received: from jupiter.universe (unknown [100.64.1.62])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: sre)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C6F7217E3C98;
 Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
 id 280EC480048; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:55 +0100
Subject: [PATCH v13 08/23] drm/bridge: synopsys: dw-dp: Free output_fmts
 when none are valid
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-8-0570a9844237@collabora.com>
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
 Ricardo Pardini <ricardo@pardini.net>, Andy Yan <andyshrk@163.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1253;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=5SF9PaslDyxiucEPjuiVSDoci+f53ipPYYA6lGZMcSs=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcArVhbRwms0v768MfPeDlwRGg9t3tStS
 yiIjBqznXCDEIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaf5gP/jUNL3QXR9y9wYEggFgzrq6GaBcp6lJCZ2anWqpTmLjyE6ItK5Hld2cj+Gj9+6LL03G
 JITMG3q7hHfyyTdGvVzYok5N2Hym/IkxAUCeZvYhHe/75WpLveP5+F522F0hqFUPZPl97e2vSur
 DVKxj0MLxKJWdKK2jOuiibFpqIYLLd0Y8xmM0MwpTWP6glzwtaWFcn7YJ1I+AcXlfMGgPn9A1X0
 wLdP4rlZdJLgTbo77KtbNwEBSXQCa4BGA0ensOMpnlCf1OnlkA3HNUvnwRFsiXbSjj3ImlE94kC
 AkQObNCOTPM8HFBsWQ4kyutkry8kQCwsBEfNNxPcyhM8pER4NelhPSdkTkCAixenZrI6pE4DmlN
 YyBJ1gPvC99bhGJxXbLq71gqaih8htuGj9In9EWnmBLMaTGHpqxxKSEP3bulHCTQCokg5s/GH5l
 cZrgwyXjlL0yGEFASSPXEITJnTJnKKglACrUKQ0TOWp4RkVqVR/izbSC+DZSAJ35nUQWYcbsUl5
 5DFxBM8f9p9N92yTbKOB/Q5HUCRurXWRR9VA2eWFD2ryZaEgTcBiWaS4sWlO2KdFeSfJIROYDZf
 4YBYKX8bXaBPBLSy8x+KhV+L0fyXLW9LwHCDpNzNkmeNyDqG86/iK/0Gbw3aWmcg7zHdXAlAeEb
 O1wmuOKuO6DpVyzZZMY0aPw==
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

If dw_dp_bandwidth_ok() returns false for all formats, *num_output_fmts
might end up becoming 0. In this case functions calling it assume that
nothing needs to be free'd, so free output_fmts within the function to
avoid leaking memory.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 00eb9ad4f468..59c472407d24 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1819,6 +1819,11 @@ static u32 *dw_dp_bridge_atomic_get_output_bus_fmts(struct drm_bridge *bridge,
 		output_fmts[j++] = fmt->bus_format;
 	}
 
+	if (j == 0) {
+		kfree(output_fmts);
+		output_fmts = NULL;
+	}
+
 	*num_output_fmts = j;
 
 	return output_fmts;

-- 
2.53.0

