Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83423606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7rldYoL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0E8910ED13;
	Mon, 28 Dec 2026 06:49:10 +0000 (UTC)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA2CC10ED0E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:44 +0000 (UTC)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3bb81a06d39so2282984a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440524; x=1799045324; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dNxzskBclck4hurqc3inR2Gz2+PkpECZ6hs873vSoO8=;
 b=x7rldYoLOGaQlxFVyEOKx2W5UGXAF6EiUQHVzUAZwcgSr+gFJ68ZKbCoK5WIu2POCU
 okZe+apxJSlB9fDn1/EuTg8JvCUi3S4QHs0/HhNOjWS6BJ/xXcz4JE4R8/TAVdXg7pxv
 Tcsg2wI+6/OenEgz2ZrlQp3To8+3CzbX5PY/PIHrXefW97bvpH54B5Kd8XaTkjoEMYXA
 BQafI0K8s8wPCyfabTWwbv0pkK7ckn0LxVyE4TDVFqJ01AB/cLM2dXAGcNDVAV8yTAbr
 cbRjORGFJyvMyCvNynr0CItFoYFLBZhdJ0bqHTvIaSdIvrvSpAOmo9EnebPgOOPQvt6U
 p0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440524; x=1799045324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dNxzskBclck4hurqc3inR2Gz2+PkpECZ6hs873vSoO8=;
 b=HR4w84fPZEVA0+C12gMBYklLeF9H3cJTlwyKNUrTSke4zp8Jkgwsmx9dnwqtwd4A6q
 nmEa3OXWySzL+zcMcTLZ+veDJKD1w0o40OFqhJo+tkzdAjkR9WQwI26IlxR38w17qneO
 b0An2Xth26sB37UhvwYCakyUWRhYKzkmbgiiOcKV0XIYYBTCT7XgzCVJBIRSIunUDeyG
 1GFHqB4HZlRasiZYIpvyXP8BS6gdXe4bhb/ZL1vKZQekkM8s9gHLjLw+Rr0YeReVXswT
 WPK8+KZr4guNAVCAGOin0NXa50LcOGnhDQ5L2yHHoYMHaVV5iEraNvahMNEUXww8ELpP
 hJ4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEVtfKapAoG9xIc6aOnacwD4NUcsdEb6r6HllkCXQ1s/ZpYCHCVlnV2zCEnIv1YBGYvXu8GXVGD6Jk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkW0vnXLlwvAfOtN3Ks6cmYlhh0yV0P0DtegQg62Ua73XskGQe
 H3JLB2BplBUkP19FUUWG+ZfX7szynZnB8Sg7x0b1jb924McMSAP4O/vh
X-Gm-Gg: AZFdTZdxOgeo7ZVYWe6GVvlEhs0ra2/T62nrM71wuVkzJ6X5SDaRZnw8xEl5pG0P+eU
 1aWEk7RBoTouuzGoOW67Evj89xBungoiHZZhlWPF4AfTxuCXY/cMiMZS1I9Y7G+xlgegLZobWgl
 AhY862KReFf3RYwwj6Ah+kX8S2uoSDT/qXFsQX/u636L3+XOBgh3JP1+GKAGjd1t/e5c+ZFNbRf
 aJ9T8ptLz2zAiq44laQCt63QV2xKU8cXawmw1Gl9v2ksQLIojeF3Rz7CiZ/S/fFf8TerDC+KLuR
 FqJ0rm/GzASkx8qaAy7WwJlIhR3rsZGFVNsXacTzxmp+d/C7lMAyWtKCZA9nkuzMK3Q62GX25A4
 f7M7JPGuynLL+2l3XB9Vvn+LjmSLdQcI2u3YQ0FAE0xf6Q6yp9rlAjQo9/t0llNyxFp9f+fScrw
 H+6k3MN2ntU6cCKWlJ9BEgNJF+87PpquFLTS++utnl1fO4/MoNhdvL/og6NeViSd0eBXKoiurJ0
 7S2eoobm+Z2xc5PWfUx6ab7/sepMhFG3qoN3mCtp3vTpX2aiKPj534H0HRwLe1VvNpEMU6rXMxu
 xoMUFNUQJnbKNJPux2KoOinySQNrm+wLFDv3ftgzmSC0JC/3hpf7rOG5PFfQKx61tZYCEHpw3rl
 f6UkSCaYZx2XsmrDRla/rxXAOWiYbPe45EOXa9Q==
X-Received: by 2002:a17:90b:448c:b0:3bb:f583:be05 with SMTP id
 98e67ed59e1d1-3bbf583ce0bmr10735418a91.40.1798440524031; 
 Sun, 27 Dec 2026 22:48:44 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:43 -0800 (PST)
From: Vasily Khoruzhick <anarsoul@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Albert Esteve <aesteve@redhat.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?=
 <u.kleine-koenig@baylibre.com>, Icenowy Zheng <icenowy@aosc.io>,
 Torsten Duwe <duwe@suse.de>, dri-devel@lists.freedesktop.org
Cc: Vasily Khoruzhick <anarsoul@gmail.com>
Subject: [PATCH 1/5] drm/bridge: analogix-anx6345: reset PLL and SERDES FIFO
 before training
Date: Sun, 27 Dec 2026 23:45:54 -0700
Message-ID: <20261228064814.2216800-2-anarsoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228064814.2216800-1-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Pinebook the display often stays black if it is disabled and then
enabled again right away, e.g. on exit from a compositor or with

  xrandr --output eDP-1 --off; xrandr --output eDP-1 --auto

When it happens, clock recovery is done but channel equalization fails on
both lanes. PLL is locked and the bridge doesn't report any error.
Repeating the training doesn't help until the bridge is reset or power
cycled.

Resetting either the PLL or the SERDES FIFO right before the training is
enough to fix it. It looks like the FIFO gets out of sync while the PLL is
starting up or changing its rate, but there is no public documentation for
these registers, so it is only a guess based on the test results.

Reset the PLL after the link rate is set, wait until it is locked and then
reset the FIFO.

With and without the reset interleaved in a single run of quick
disable/enable cycles, the link was trained in 30 out of 30 cycles with
the reset and in 0 out of 30 without it.

Fixes: 6aa192698089 ("drm/bridge: Add Analogix anx6345 support")
Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>
---
 .../drm/bridge/analogix/analogix-anx6345.c    | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index 407834a03b63..a6d45efaf2fe 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -34,6 +34,9 @@
 #define POLL_DELAY		50000 /* us */
 #define POLL_TIMEOUT		5000000 /* us */
 
+#define PLL_POLL_DELAY		500 /* us */
+#define PLL_POLL_TIMEOUT	20000 /* us */
+
 #define I2C_IDX_DPTX		0
 #define I2C_IDX_TXCOM		1
 
@@ -93,6 +96,55 @@ static ssize_t anx6345_aux_transfer(struct drm_dp_aux *aux,
 	return anx_dp_aux_transfer(anx6345->map[I2C_IDX_DPTX], msg);
 }
 
+/*
+ * SERDES FIFO may get out of sync while PLL is starting up or changing its
+ * rate. In this case the sink gets a valid clock but garbage instead of
+ * symbols, and channel equalization fails until the FIFO is reset. Restart
+ * the PLL and reset the FIFO once the PLL is locked.
+ */
+static int anx6345_reset_pll_and_fifo(struct anx6345 *anx6345)
+{
+	unsigned int value;
+	int err;
+
+	err = anx6345_set_bits(anx6345->map[I2C_IDX_DPTX], SP_DP_PLL_CTRL_REG,
+			       SP_PLL_RST);
+	if (err)
+		return err;
+
+	usleep_range(1000, 2000);
+
+	err = anx6345_clear_bits(anx6345->map[I2C_IDX_DPTX],
+				 SP_DP_PLL_CTRL_REG, SP_PLL_RST);
+	if (err)
+		return err;
+
+	err = regmap_read_poll_timeout(anx6345->map[I2C_IDX_DPTX],
+				       SP_DP_DEBUG1_REG, value,
+				       value & SP_DEBUG_PLL_LOCK,
+				       PLL_POLL_DELAY, PLL_POLL_TIMEOUT);
+	if (err) {
+		DRM_ERROR("Failed to wait for PLL lock: %d\n", err);
+		return err;
+	}
+
+	err = anx6345_set_bits(anx6345->map[I2C_IDX_TXCOM], SP_RESET_CTRL2_REG,
+			       SP_SERDES_FIFO_RST);
+	if (err)
+		return err;
+
+	usleep_range(1000, 2000);
+
+	err = anx6345_clear_bits(anx6345->map[I2C_IDX_TXCOM],
+				 SP_RESET_CTRL2_REG, SP_SERDES_FIFO_RST);
+	if (err)
+		return err;
+
+	usleep_range(1000, 2000);
+
+	return 0;
+}
+
 static int anx6345_dp_link_training(struct anx6345 *anx6345)
 {
 	unsigned int value;
@@ -205,6 +257,11 @@ static int anx6345_dp_link_training(struct anx6345 *anx6345)
 		return err;
 	}
 
+	/* This has to be done after the link rate is set */
+	err = anx6345_reset_pll_and_fifo(anx6345);
+	if (err)
+		return err;
+
 	/* Start training on the source */
 	err = regmap_write(anx6345->map[I2C_IDX_DPTX], SP_DP_LT_CTRL_REG,
 			   SP_LT_EN);
-- 
2.56.1

