Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E10606A68C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSXtZ2Iz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 896D8112B7B;
	Wed, 16 Dec 2026 18:04:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F13810E2FC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:04:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BCA09406F9;
 Wed, 16 Dec 2026 18:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C261F00936;
 Wed, 16 Dec 2026 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797444268;
 bh=oNSiy6TFlhdWTvHK/JBMXYCUej95jaisc5/kkTcPRv8=;
 h=From:To:Cc:Subject:Date;
 b=BSXtZ2IzvhxrvWmlzODSG5s9O3Neh0jrE5Z8XETQRTeOtJjJR8rpuTQGK4bKNrZ2d
 HeKOeWE5ac7y8lotSKM2gMpUGb49z6uc0IF9VXhrEKaUwXQ7FJ4/7lYolyadQEQSgx
 3L877ImBA4F8V+9D1XUciRd9Y+qs5P291tyntYudMXlaOqHVrj/4DaVLX63NQQUELn
 DwPkG1IxVZF68WGq5yGOKN4VD/X2ZTiJK1ZC+Gk2fr8cY/wCW3XmYX/VR+PFFYf5od
 5VxnOnsmzcZYS0D0na245/UN87yRd4fxUacJ/c8CXHsTcpPK6U9r/tOS1uiEGGtJrR
 F5ga47kcbZ/Kw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Andi Shyti <andi.shyti@kernel.org>, Sumit Semwal <sumits@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Carlos Munoz <carlos@kenati.com>,
 =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3] i2c: sh_mobile: Terminate DMA before freeing bounce buffer
 in sh_mobile_xfer()
Date: Wed, 16 Dec 2026 18:04:13 +0000
Message-ID: <20261216180423.2798689-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sh_mobile_xfer() calls i2c_put_dma_safe_msg_buf() before checking
time_left and calling sh_mobile_i2c_cleanup_dma(pd, true).  On timeout
or early NACK (ICSR_TACK), the DMA bounce buffer is freed while the DMA
channel is still active or its callback is running, causing a
use-after-free.  In addition, calling sh_mobile_i2c_cleanup_dma() from
both sh_mobile_i2c_dma_callback() and sh_mobile_xfer() races on
pd->dma_direction.

Move both DMA cleanup and i2c_put_dma_safe_msg_buf() to a single point
in sh_mobile_xfer() after poll_busy()/poll_dte() completes (keeping
pd->dma_direction owned exclusively by the transfer thread), protect
pd->stop_after_dma updates under pd->lock in
sh_mobile_i2c_dma_callback(), and invoke dmaengine_terminate_sync() in
sh_mobile_i2c_cleanup_dma() only when !pd->stop_after_dma so normal
transfers incur no termination overhead.

Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
Closes: https://sashiko.dev/#/bug/linux-af86edab-c752-40c1-9d09-2abb42f140f3
Cc: stable@vger.kernel.org
Suggested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Suggested-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Drop sh_mobile_i2c_cleanup_dma(pd, false) from sh_mobile_i2c_dma_callback()
   and move both DMA cleanup and i2c_put_dma_safe_msg_buf() after
   poll_busy()/poll_dte() as suggested by Wolfram Sang and Gianfranco
   Mariotti
 - Protect pd->stop_after_dma updates under pd->lock in the callback and
   call dmaengine_terminate_sync() only when !pd->stop_after_dma
 - Pass pd->stop_after_dma && !err to i2c_put_dma_safe_msg_buf()

v1 => v2:
 - Call sh_mobile_i2c_cleanup_dma(pd, true) only on timeout or NACK so
   normal DMA completions avoid dmaengine_terminate_sync() overhead
 - Preserve original sh_mobile_i2c_dma_callback() ordering so DMA unmap
   finishes before SW_DONE can wake sh_mobile_xfer()

 drivers/i2c/busses/i2c-sh_mobile.c | 42 ++++++++++++++++++------------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index a2ade884b31e..b19e5507d878 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -449,8 +449,17 @@ static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, bool termin
 				? pd->dma_rx : pd->dma_tx;
 
 	/* only allowed from thread context! */
-	if (terminate)
-		dmaengine_terminate_sync(chan);
+	if (terminate) {
+		unsigned long flags;
+		bool stop_after_dma;
+
+		spin_lock_irqsave(&pd->lock, flags);
+		stop_after_dma = pd->stop_after_dma;
+		spin_unlock_irqrestore(&pd->lock, flags);
+
+		if (!stop_after_dma)
+			dmaengine_terminate_sync(chan);
+	}
 
 	dma_unmap_single(chan->device->dev, sg_dma_address(&pd->sg),
 			 pd->msg->len, pd->dma_direction);
@@ -461,12 +470,13 @@ static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, bool termin
 static void sh_mobile_i2c_dma_callback(void *data)
 {
 	struct sh_mobile_i2c_data *pd = data;
+	unsigned long flags;
 
-	sh_mobile_i2c_cleanup_dma(pd, false);
+	spin_lock_irqsave(&pd->lock, flags);
 	pd->pos = pd->msg->len;
 	pd->stop_after_dma = true;
-
 	iic_set_clr(pd, ICIC, 0, ICIC_TDMAE | ICIC_RDMAE);
+	spin_unlock_irqrestore(&pd->lock, flags);
 }
 
 static struct dma_chan *sh_mobile_i2c_request_dma_chan(struct device *dev,
@@ -681,24 +691,24 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
 			time_left = wait_event_timeout(pd->wait,
 					pd->sr & (ICSR_TACK | SW_DONE),
 					pd->adap.timeout);
-
-			/* 'stop_after_dma' tells if DMA xfer was complete */
-			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
-						 pd->stop_after_dma);
 		}
 
-		if (!time_left) {
-			if (pd->dma_direction != DMA_NONE)
-				sh_mobile_i2c_cleanup_dma(pd, true);
-
+		if (!time_left)
 			err = -ETIMEDOUT;
-			break;
-		}
-
-		if (pd->send_stop)
+		else if (pd->send_stop)
 			err = poll_busy(pd);
 		else
 			err = poll_dte(pd);
+
+		if (!pd->atomic_xfer) {
+			if (pd->dma_direction != DMA_NONE)
+				sh_mobile_i2c_cleanup_dma(pd, true);
+
+			/* 'stop_after_dma' tells if DMA xfer was complete */
+			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
+						 pd->stop_after_dma && !err);
+		}
+
 		if (err < 0)
 			break;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

