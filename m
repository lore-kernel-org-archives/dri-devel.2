Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90BA606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0m7BBeh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B44AA10ED19;
	Mon, 28 Dec 2026 06:49:10 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0338310ED10
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:45 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3bc3322c126so732692a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440525; x=1799045325; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ptAV/o1U7oM1Do/yuIjn15xgEsUL53ulaimKVstrwAY=;
 b=J0m7BBeh0sSW7Ky65q4iemDSU6DdGnBXnYL6XILn03UjyISXkz1/4L07fJ4+5sPRx4
 E/fFgYkd3In9NZJ2/zKh9QNNN+ntXSFbJLrEa62whnqNAd8sCyn9Y+NYWiLqyiDX9KgM
 X3OsrUMdIBK0nhWKgxrV4RrTY++stl9v3XpUOWDBimGnl0GgC6PAuweZvIYzMnIXnNZn
 KeItLSNCRvSZ4ViBJwisRFDEpi+nhRPD1+pt38LJrrR8Zb+cKCfGdOFIe1eLwEho+EAP
 gmrhIzRkmKZfJu4JfEaKqAK+bx7YazJAd5iDlfxMMvRvWxf/Qf/tJ6kBzcF436fFDnVW
 ro1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440525; x=1799045325;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ptAV/o1U7oM1Do/yuIjn15xgEsUL53ulaimKVstrwAY=;
 b=GOtsQpIxZfllxGccD2EUs6OSaNZ19mlLswpXEnOH3T7uoDc5P1i4Dh9vkJ4OiY1LWQ
 swy/nDrBYRIpUIiMb/b6G3yJbkfZMyv4pt4LPk4POYEyqT9LtvlSy3waQB/kTv0XHASr
 xLbaFj0NgHMmMvj4D3wH/4CNWAadC5hcKcOOOBm26Wd55eN3R62Ekbks4v2rluwD+0KU
 nIT0NVgFFZahtRDGXsBHnpY2+aj3VqrfPM6jHItKHrsygAGWZ6gcHOJc2KO2lWdxoBlg
 nLt5HEV6rNG0n4GA7zeL5aqQDz0p2xlUYJiQexavXPoB+xEBVQv4cWkMaS1mZJN7OSWo
 LvdA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7Rlh5OnxRIPjMJIfZRalUkAQQwMlU+an42pKOi5KlQp5phpU92NcFCKn9DLeqrSYycOUIHarDZ3o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGdYFKvzczz1fAaH1Ox4MjqiVkSINOBd2VrZH4ay47HIsvbj2T3
 DrBMVsgK/mRk6w52M9fm+dbWkE8fyP3oWVDr+Q6bUCqEUTvyGMkg8ilh
X-Gm-Gg: AZFdTZcIOnRedD4+tLfv06EJ+YVnUB4PeRVn/ddUlTCjDtvFnoh798dSUnCk1ifdZRL
 Biz1eplpsKY5B1tLLvClvdmAPI4/5takq03VcUZ5cW5jnz4IFtq+L2wkUHF+v1FUDLCeE6SZB6G
 fHJg5eY5kogUkPTnlafvXzAzlO95zgLgQSXLNtAJlohQefo4a+Brok33p/UPAB020PMV4l/armo
 Xetfv1qyVjGq5y812aDK+xVKvm3DH0DrjG3v385iDcOGsc2AbfFAadN/yDw7aLEciA/fSQE7aUE
 A5R6XLazWv4cYrZFe+BU4pevMHw6jbfCo0HaT2cfCOCSf4V4AtJGrNoUC+UJDI2cBmhFYMOYdx6
 GI/JtwT3yQXbSbijLbxQ9C7seAJtdZlK8WFwsIHtG7T83ZdvN64lSMYqcrCvMyRU9wxsMLcSXOK
 3BbrbuFknoBoHLWMNHokiQlLH3BXC1r8OQ6AGQcn8YAL0pLqeLrA2RwArvxCCAPwSCxQPn77667
 pb5IQRfcPDvjuCq8WRBIlo2hqSqCqpS5UixEu0CB2NSAzVEWnDVOD43wb45aaxNtNCNN/sVIP84
 MjMmS8bJDTmPDQpjcf7DNTdwqJJ9SUkPXOlO3k++OnlzJP53Gqd4a2wuQToh8jKMLDA5UOaWWIv
 pPM1xyrHGpRxC+vAvAw==
X-Received: by 2002:a17:90b:4a0d:b0:3bc:a3ae:c1ff with SMTP id
 98e67ed59e1d1-3bca3aec447mr151501a91.24.1798440525416; 
 Sun, 27 Dec 2026 22:48:45 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:44 -0800 (PST)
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
Subject: [PATCH 2/5] drm/bridge: analogix-anx6345: check link status and retry
 on failure
Date: Sun, 27 Dec 2026 23:45:55 -0700
Message-ID: <20261228064814.2216800-3-anarsoul@gmail.com>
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

If channel equalization fails, the bridge doesn't report any error in
SP_DP_LT_CTRL_REG. The driver enables video output on a link that is not
trained, and the display stays black without any message in the log.

Check link status on the sink after training, and power cycle the bridge
and the panel and try again if the link is not trained. Check the lanes
that the bridge reports in SP_DP_LANE_COUNT_SET_REG after training, not
the maximum that the sink supports, in case the lane count was reduced.

While at it, fix waiting for the end of training. SP_DP_LT_INPROGRESS is
not set when the register is read for the first time, so the driver
doesn't wait at all. SP_LT_EN is cleared by the chip once training is
done, which takes about 3 ms, so wait for it as well and poll more often.
Lower the timeout to 500 ms, since the driver now retries and waiting for
5 seconds on every attempt would stall the modeset for too long.

Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>
---
 .../drm/bridge/analogix/analogix-anx6345.c    | 70 +++++++++++++++++--
 1 file changed, 63 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index a6d45efaf2fe..c52d709c5d1a 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -31,12 +31,14 @@
 #include "analogix-i2c-dptx.h"
 #include "analogix-i2c-txcommon.h"
 
-#define POLL_DELAY		50000 /* us */
-#define POLL_TIMEOUT		5000000 /* us */
+#define POLL_DELAY		1000 /* us */
+#define POLL_TIMEOUT		500000 /* us */
 
 #define PLL_POLL_DELAY		500 /* us */
 #define PLL_POLL_TIMEOUT	20000 /* us */
 
+#define MAX_START_TRIES		3
+
 #define I2C_IDX_DPTX		0
 #define I2C_IDX_TXCOM		1
 
@@ -147,7 +149,8 @@ static int anx6345_reset_pll_and_fifo(struct anx6345 *anx6345)
 
 static int anx6345_dp_link_training(struct anx6345 *anx6345)
 {
-	unsigned int value;
+	u8 link_status[DP_LINK_STATUS_SIZE];
+	unsigned int value, lane_count;
 	u8 dp_bw, dpcd[2];
 	int err;
 
@@ -268,10 +271,42 @@ static int anx6345_dp_link_training(struct anx6345 *anx6345)
 	if (err)
 		return err;
 
-	return regmap_read_poll_timeout(anx6345->map[I2C_IDX_DPTX],
-				       SP_DP_LT_CTRL_REG,
-				       value, !(value & SP_DP_LT_INPROGRESS),
+	/*
+	 * SP_LT_EN is cleared by the chip once training is finished, while
+	 * SP_DP_LT_INPROGRESS may be not set yet, so wait for both of them.
+	 */
+	err = regmap_read_poll_timeout(anx6345->map[I2C_IDX_DPTX],
+				       SP_DP_LT_CTRL_REG, value,
+				       !(value & (SP_DP_LT_INPROGRESS | SP_LT_EN)),
 				       POLL_DELAY, POLL_TIMEOUT);
+	if (err)
+		return err;
+
+	/*
+	 * The chip may report no error even if channel equalization failed, so
+	 * check the link status on the sink as well.
+	 */
+	err = drm_dp_dpcd_read_link_status(&anx6345->aux, link_status);
+	if (err < 0)
+		return err;
+
+	/* The chip may have reduced the lane count during training */
+	err = regmap_read(anx6345->map[I2C_IDX_DPTX], SP_DP_LANE_COUNT_SET_REG,
+			  &lane_count);
+	if (err)
+		return err;
+
+	lane_count &= DP_LANE_COUNT_MASK;
+
+	if ((value & SP_LT_ERROR_TYPE_MASK) || !lane_count ||
+	    !drm_dp_channel_eq_ok(link_status, lane_count)) {
+		dev_warn(&anx6345->client->dev,
+			 "Link is not trained: LT_CTRL %#04x, link status %*ph\n",
+			 value, DP_LINK_STATUS_SIZE, link_status);
+		return -EIO;
+	}
+
+	return 0;
 }
 
 static int anx6345_tx_initialization(struct anx6345 *anx6345)
@@ -404,7 +439,7 @@ static void anx6345_poweroff(struct anx6345 *anx6345)
 	anx6345->powered = false;
 }
 
-static int anx6345_start(struct anx6345 *anx6345)
+static int anx6345_start_once(struct anx6345 *anx6345)
 {
 	int err;
 
@@ -439,6 +474,27 @@ static int anx6345_start(struct anx6345 *anx6345)
 	return 0;
 }
 
+static int anx6345_start(struct anx6345 *anx6345)
+{
+	int err, try;
+
+	/*
+	 * Link training fails occasionally. anx6345_start_once() powers off the
+	 * bridge and the panel on failure, so every retry is a full power cycle.
+	 */
+	for (try = 1; try <= MAX_START_TRIES; try++) {
+		err = anx6345_start_once(anx6345);
+		if (!err)
+			break;
+
+		dev_warn(&anx6345->client->dev,
+			 "Failed to start, attempt %d of %d: %d\n",
+			 try, MAX_START_TRIES, err);
+	}
+
+	return err;
+}
+
 static int anx6345_config_dp_output(struct anx6345 *anx6345)
 {
 	int err;
-- 
2.56.1

