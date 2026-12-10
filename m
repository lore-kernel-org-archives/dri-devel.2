Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8D6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i3dKh4Rd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ECEB10E1B0;
	Thu, 10 Dec 2026 05:49:09 +0000 (UTC)
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04B7810E1B0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:49:03 +0000 (UTC)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-451d80641efso1704992fac.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 21:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796881743; x=1797486543;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CcvPggA2PC2hr56DH4YnamhtFnCAn5lu7/mAQLchaxI=;
 b=i3dKh4RdIxdB/Jw3tyrhCPhIIVlkQDRGvJXuAxoTlrH+pXFZYqDCbjIHYOnvg8Hngy
 GgOrNgEdAWIQFLyK2y7wpWqklGrtvi/3M4PyjLXZAGxeKD8jrviF3Ws0nuDdZosxTvLW
 2CqacyAsvnCpSOsHnIwyZe+37oBcziV6nTGG2U7zOFPjsZGBdtg6d/6xyZfYfACzbTaa
 4F4MUzvgIlpZ9UmugS7DMg8flsTujvu9A/MVOa6AED5eSQTtisPCcSfEm3Y7hPfbFIz3
 jV/ZSkzDfIrdbSLxur9YZ38NbqMC+/iYZ5fQw/+6LaL5k6nIVEHmTRSDpti2w5ZFbDbe
 kflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796881743; x=1797486543;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CcvPggA2PC2hr56DH4YnamhtFnCAn5lu7/mAQLchaxI=;
 b=gScSF9TsXcTw0L169A0jJhAfcHFO/3WgPXpEiKOarGHBC2Ijz/v3GWdSD4De5np7a8
 rVW2c2POhL0zsh319YDQeoFXUmv4ARqJKoonDXUICqRU3XrYjP1ABHA6W9QvYkPT6lP0
 KbcAW2VnInPBwJ6A0qu2BLTWfCmSL2tIdmyonfuNUSecSBerRSRWLS9pRvJ8ABwqHsPc
 D1UDSZxAONLOSIJMW+HuR3WYdRsr23MjMFX4mc+I4Th0iVAW+tyjQeQWqpkRz9QrqOUP
 4dJweZQ2sewLeygp0OGPp0GJgK4KFj3CZyYCYeMkMg50c6yw5Qo19rPcRkbXAANBkayG
 7LNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHHc0VV/tMEXzvGofr9KpSaOfovf3CPCPhqkuxAVZf02Jz9nKwyJ1jcGVFLchCfKMGreZesaiG3W/s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHInUMznHojlo/fijBu2oaGNMTT1xHJ5BFhJ7AxQgrmHckci5NC
 OHD53jbef28+7A5HusbtA5zgIOV3gypJTN6BVtOCvLd2fmsuNDI80IMTKhj6muZL/yOAZrWgzbi
 ra+arKWKJcg==
X-Received: from oaqu2-n1.prod.google.com
 ([2002:a05:6870:b042:10b0:49e:2cc3:427])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:384e:b0:4b6:6128:a387
 with SMTP id 586e51a60fabf-4f50ca83863mr3917231fac.2.1796881742549; Wed, 09
 Dec 2026 21:49:02 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:45 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-3-yidilin@google.com>
Subject: [PATCH v2 2/2] drm/mediatek: dp: Wait for the complete AUX reply
 before reading it
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Fei Shao <fshao@chromium.org>, 
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_dp_aux_wait_for_completion() returns for a read as soon as the RX
FIFO write pointer is non-zero, i.e. when the first byte of the reply
has arrived. The rest of the reply is still on the AUX line, so
mtk_dp_aux_read_rx_fifo() sleeps 500-1000 us before reading each byte
of an I2C-over-AUX reply and 100-200 us before each byte of a native
reply. The FIFO is drained this way even for DEFER replies, which carry
no data.

A 16-byte EDID read therefore takes about 16 ms, although the reply is
complete within about 300 us of the request.

Wait for the AUX receive-complete interrupt status instead, which the
write path already relies on, and drain the RX FIFO without delays.
Poll every 20 us instead of every 100-500 us.

The 400 us timeout status does not mean that no reply came. The
controller's timeout counter starts when the request has been sent and
is only stopped by receive-complete, whereas the DP AUX Reply Timeout
is reset when the reply starts (DP v1.4a, section 2.8.2). A CSOT
MNB601LS1-6 eDP panel starts replying about 275 us after the request,
within the 300 us the DP spec allows the sink. A 16-byte reply then ends
about 440 us after the request, past the ~429 us the default threshold
allows, so the timeout status is raised while the reply is still being
received and receive-complete follows. Only treat the timeout as a
failure if neither the reply command nor any reply data has been
received.

Reading the 256-byte EDID through the DP AUX DDC adapter drops from 266
to 6.5 ms on an MT8189 Chromebook, and from 547 to 23 ms on an MT8196
Chromebook whose panel defers every 16-byte read once. A 16-byte DPCD
read drops from about 4.7 to 0.5 ms.

Signed-off-by: Yidi Lin <yidilin@google.com>
---
Changes in v2:
- Only treat the 400 us timeout status as a failure if neither the reply
  command nor any reply data has been received. v1 failed all 15/16-byte
  reads on an eDP panel that starts its reply late, but within the DP
  spec.
- Complete on the AUX, EDID or MCCS receive-complete status (from
  patch 1).
- Dropped the Reviewed-by tags from v1, since the timeout handling
  changed.
- Link to v1: https://lore.kernel.org/r/20261112061736.4014993-1-yidilin@google.com

 drivers/gpu/drm/mediatek/mtk_dp.c | 94 +++++++++++++++++--------------
 1 file changed, 53 insertions(+), 41 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index bb1c323a6ad3c..5b24a2de7c3ae 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -45,7 +45,8 @@
 #define MTK_DP_4P1T 4
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
-#define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_POLL_US 20
+#define MTK_DP_AUX_TIMEOUT_US 10000
 #define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
 			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
 			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
@@ -828,20 +829,18 @@ static void mtk_dp_aux_fill_write_fifo(struct mtk_dp *mtk_dp, u8 *buf,
 }
 
 static void mtk_dp_aux_read_rx_fifo(struct mtk_dp *mtk_dp, u8 *buf,
-				    size_t length, int read_delay)
+				    size_t length)
 {
 	int read_pos;
 
 	mtk_dp_update_bits(mtk_dp, MTK_DP_AUX_P0_3620,
 			   0, AUX_RD_MODE_AUX_TX_P0_MASK);
 
+	/* The complete reply is in the RX FIFO, so read it without delays. */
 	for (read_pos = 0; read_pos < length; read_pos++) {
 		mtk_dp_update_bits(mtk_dp, MTK_DP_AUX_P0_3620,
 				   AUX_RX_FIFO_READ_PULSE_TX_P0,
 				   AUX_RX_FIFO_READ_PULSE_TX_P0);
-
-		/* Hardware needs time to update the data */
-		usleep_range(read_delay, read_delay * 2);
 		buf[read_pos] = (u8)(mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3620) &
 				     AUX_RX_FIFO_READ_DATA_AUX_TX_P0_MASK);
 	}
@@ -867,39 +866,60 @@ static void mtk_dp_aux_set_length(struct mtk_dp *mtk_dp, size_t length)
 	}
 }
 
-static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
+static bool mtk_dp_aux_reply_done(struct mtk_dp *mtk_dp, u32 aux_irq_status)
 {
-	int wait_reply = MTK_DP_AUX_WAIT_REPLY_COUNT;
+	u32 fifo_status;
 
-	while (--wait_reply) {
-		u32 aux_irq_status;
+	/*
+	 * Which receive-complete status is raised depends on the reply code:
+	 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+	 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+	 * Accept any of them.
+	 */
+	if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
+		return true;
 
-		if (is_read) {
-			u32 fifo_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3618);
+	if (!(aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0))
+		return false;
 
-			if (fifo_status &
-			    (AUX_RX_FIFO_WRITE_POINTER_AUX_TX_P0_MASK |
-			     AUX_RX_FIFO_FULL_AUX_TX_P0_MASK)) {
-				return 0;
-			}
-		}
+	/*
+	 * The 400 us timeout counter starts when the request has been sent
+	 * and is only stopped by receive-complete, not when the reply starts.
+	 * A sink that starts its reply late, but within the DP reply timeout,
+	 * can still be sending data when it expires, and receive-complete
+	 * follows at the end of the reply. Only treat the timeout as a failure
+	 * if no reply has started, i.e. neither the reply command nor any
+	 * reply data has been received.
+	 */
+	if (aux_irq_status & AUX_RX_CMD_RECV_IRQ_AUX_TX_P0)
+		return false;
 
-		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		/*
-		 * Which receive-complete status is raised depends on the reply code:
-		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
-		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
-		 * Accept any of them.
-		 */
-		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
-			return 0;
+	fifo_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3618);
 
-		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-			return -ETIMEDOUT;
+	return !(fifo_status & (AUX_RX_FIFO_WRITE_POINTER_AUX_TX_P0_MASK |
+				AUX_RX_FIFO_FULL_AUX_TX_P0_MASK));
+}
 
-		/* Give the hardware a chance to reach completion before retrying */
-		usleep_range(100, 500);
-	}
+static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp)
+{
+	u32 aux_irq_status;
+	int ret;
+
+	/*
+	 * Wait until the whole reply has been received. The RX FIFO write
+	 * pointer becomes non-zero as soon as the first byte of the reply
+	 * arrives, while the rest of the reply is still on the AUX line, so
+	 * it cannot be used to tell that the reply is complete.
+	 */
+	ret = regmap_read_poll_timeout(mtk_dp->regs, MTK_DP_AUX_P0_3640,
+				       aux_irq_status,
+				       mtk_dp_aux_reply_done(mtk_dp, aux_irq_status),
+				       MTK_DP_AUX_POLL_US, MTK_DP_AUX_TIMEOUT_US);
+	if (ret)
+		return ret;
+
+	if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
+		return 0;
 
 	return -ETIMEDOUT;
 }
@@ -937,7 +957,7 @@ static int mtk_dp_aux_do_transfer(struct mtk_dp *mtk_dp, bool is_read, u8 cmd,
 	mtk_dp_aux_request_ready(mtk_dp);
 
 	/* Wait for feedback from sink device. */
-	ret = mtk_dp_aux_wait_for_completion(mtk_dp, is_read);
+	ret = mtk_dp_aux_wait_for_completion(mtk_dp);
 
 	*reply_cmd = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3624) &
 		     AUX_RX_REPLY_COMMAND_AUX_TX_P0_MASK;
@@ -961,15 +981,7 @@ static int mtk_dp_aux_do_transfer(struct mtk_dp *mtk_dp, bool is_read, u8 cmd,
 				   AUX_TX_AUXTX_OV_EN_AUX_TX_P0_MASK |
 				   AUX_RESERVED_RW_0_AUX_TX_P0_MASK);
 	} else if (is_read) {
-		int read_delay;
-
-		if (cmd == (DP_AUX_I2C_READ | DP_AUX_I2C_MOT) ||
-		    cmd == DP_AUX_I2C_READ)
-			read_delay = 500;
-		else
-			read_delay = 100;
-
-		mtk_dp_aux_read_rx_fifo(mtk_dp, buf, length, read_delay);
+		mtk_dp_aux_read_rx_fifo(mtk_dp, buf, length);
 	}
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

