Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28281606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs5H3MgD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BB1310F168;
	Mon, 30 Nov 2026 15:13:08 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00BBE10EBDD
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:00:34 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso8490747f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795957233; x=1796562033; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vXO5VkOY77zEhHC8kbd02XDdjt6uzROjV2GI9MXc7Z0=;
 b=fs5H3MgDs87VkcNRjnCjeG98vukNLYSFwgMSGG1PYKcHkcOFjNo57E/HTlpNWBc7E3
 Zpww8ip/DDDlXixi5hRqblSvkbYLkJsc5OuK25NaYzlsNU+swn6SLpb719YMJTx5KJ9t
 8/0bbqhmkj4MAF4K6rloFirPBf36QgRRgo3uZzi6t1h3or0GGL8ri3wGuc+0lI5axfQV
 Gr4+SOIaLM7wRwznvs+RH3NxIn/IBWcp7izENPhTZOfLFR2c5nl67G7WTWS713hdGarw
 BvmFqYaAtXd3TGvay5fU/dwOL8I2EugV3gZpr1fdcqBOpf2KAkWGH7GSD8qq7cKKf0Km
 QU9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795957233; x=1796562033;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vXO5VkOY77zEhHC8kbd02XDdjt6uzROjV2GI9MXc7Z0=;
 b=ZPAkRteAVO9JtomlzkZ2kVkKXT0bERMNPdJuu1NG7fLmF2sExkNrkOtu5wa9UKfdkc
 ExMAsTkoIpSOWIJMU5PaQGlO873ATM7M6aX2m3SvcIFknaET6+vkuxDWKqrMlayKyNpU
 L9E9K0BNTNZUn5IWW5GmpOybgMeP8w/7PTRwNIlN0TNOYjAnQ4EYyvvS/Qeh+6jIkK/9
 rjQBZt6FKcYAa5mkFp2rjlNtp2sGH70uP6hX6u4jR5v6Oi1PaVyzTQPLVUn4RzC3pOvs
 VlhyOW2wJ1pJFJPWT4YLOj97GA81uvkScX6nQm6/I0Deyx4ln/ZSYsx0Be1tcWKOZSTy
 UuEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEhx+EX+zmgsiFE1V6DX1+rpolSd+f1bBfYKZtjTWwg5B87Tv8x+LgfBK1F5OKElWhJe2KUc1n829M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9qZFA98fdfOkFOywtVcOlX4pAyLF+3KEd72pWCvMhlMO6O+F0X
 7TgNn/yKc2v4RusYSlNx06G6xmEDS+3UnUhBa7R4GI4XxvyDFV5MiKW5
X-Gm-Gg: AZFdTZfW/+ITiWQPqNVjQ8GE45ys7ANXaE+SXDhTkRYcu6vnMUCtmKIwK0bK4SGcVo6
 Ho3Ucp4UF8vBFpmmGK04rZoOW1wgUdXirKSIWCsjLgiQ/YUprNBVcuo1vBro7ho4UwDmxEvA5Kf
 CvyT1qkZM975inV0xMPLPUCXSSYoVEzaBS2y1Z8SS7K7VkjveFZWONkVq03BHQM/PxE+MydQL3O
 kpYD0dvpjuvZvpmEvtuuMrnAQT/LPysZa8Qf5sozndlDEa5dm9RrUb51mgd4G5afUAyg7X7jDr4
 z7O/BZ5TaDWbxtIHxkdzIa9e84tZzVGcYVBLw+EEwYuN54kH7LqG6/d7022iqaT/Ihv5hTf8g0/
 gDF85MXjK69Gd4N6hn2WbivocvFfoGBYeowAqUf8vZbNzUJSoFOlr/+QFknn61Mfz1gA8NbWKx/
 bjB+yW4PHRfsoFQrtAowoiDl8NH7RM+wihKe2Nc2JiNk0uvfathPmM/R2rEXubIhmtD7fM70/+J
 L5A78cXqkolA12/jR0LgbbrFmSz0xIK5xCtG0bO0mDYcDoTtxtfSoq/EiIYv3Brzp98bJGCZKLW
 MpV/as0aRdq7MKVMp78Upv/9fCscCQNNyLpXZEXsOcPBdsggR71uY0MpV/6p2VGTlphvLD9hJ+k
 =
X-Received: by 2002:a05:6000:2b92:b0:493:8847:841b with SMTP id
 ffacd0b85a97d-4abb400bc12mr36629158f8f.19.1795957233149; 
 Sun, 29 Nov 2026 05:00:33 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 05:00:32 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/5] drm/mipi-dsi: add multi-message batch transfer support
Date: Sun, 29 Nov 2026 16:00:22 +0300
Message-ID: <20261129130026.581466-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an optional .transfer_batch() callback to struct mipi_dsi_host_ops
and a mipi_dsi_dcs_write_batch() helper (analogous to i2c_transfer() and
spi_sync_transfer()) so panel drivers can submit a sequence of DCS
commands together.

When a DSI host implements .transfer_batch(), its hardware can pack
multiple command packets into a single DMA transfer and transmit them
atomically within one blanking interval.  Hosts that do not implement
.transfer_batch() fall back transparently to sequential .transfer()
calls.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dsi.c | 98 ++++++++++++++++++++++++++++++++++
 include/drm/drm_mipi_dsi.h     | 21 ++++++++
 2 files changed, 119 insertions(+)

diff --git a/drivers/gpu/drm/drm_mipi_dsi.c b/drivers/gpu/drm/drm_mipi_dsi.c
index 3ac1dd5ad..03c077764 100644
--- a/drivers/gpu/drm/drm_mipi_dsi.c
+++ b/drivers/gpu/drm/drm_mipi_dsi.c
@@ -459,6 +459,37 @@ static ssize_t mipi_dsi_device_transfer(struct mipi_dsi_device *dsi,
 	return ops->transfer(dsi->host, msg);
 }
 
+static int mipi_dsi_device_transfer_batch(struct mipi_dsi_device *dsi,
+					  struct mipi_dsi_msg *msgs,
+					  size_t count)
+{
+	const struct mipi_dsi_host_ops *ops = dsi->host->ops;
+	size_t i;
+
+	if (!count)
+		return 0;
+
+	if (!ops || (!ops->transfer_batch && !ops->transfer))
+		return -ENOSYS;
+
+	if (dsi->mode_flags & MIPI_DSI_MODE_LPM) {
+		for (i = 0; i < count; i++)
+			msgs[i].flags |= MIPI_DSI_MSG_USE_LPM;
+	}
+
+	if (ops->transfer_batch)
+		return ops->transfer_batch(dsi->host, msgs, count);
+
+	for (i = 0; i < count; i++) {
+		ssize_t ret = ops->transfer(dsi->host, &msgs[i]);
+
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 /**
  * mipi_dsi_packet_format_is_short - check if a packet is of the short format
  * @type: MIPI DSI data type of the packet
@@ -950,6 +981,73 @@ ssize_t mipi_dsi_dcs_write_buffer(struct mipi_dsi_device *dsi,
 }
 EXPORT_SYMBOL(mipi_dsi_dcs_write_buffer);
 
+/**
+ * mipi_dsi_dcs_write_batch() - transmit a batch of DCS commands
+ * @dsi: DSI peripheral device
+ * @cmds: array of DCS command buffers to transmit in order
+ * @count: number of entries in @cmds
+ *
+ * Builds a DSI message for each DCS command in @cmds and submits them via
+ * the host's .transfer_batch() callback when supported, falling back to
+ * sequential .transfer() calls otherwise.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int mipi_dsi_dcs_write_batch(struct mipi_dsi_device *dsi,
+			     const struct mipi_dsi_dcs_cmd *cmds, size_t count)
+{
+	struct mipi_dsi_msg stack_msgs[8];
+	struct mipi_dsi_msg *msgs = stack_msgs;
+	size_t i;
+	int ret;
+
+	if (!count)
+		return 0;
+
+	if (!cmds)
+		return -EINVAL;
+
+	if (count > ARRAY_SIZE(stack_msgs)) {
+		msgs = kcalloc(count, sizeof(*msgs), GFP_KERNEL);
+		if (!msgs)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < count; i++) {
+		if (!cmds[i].data || !cmds[i].len) {
+			ret = -EINVAL;
+			goto out;
+		}
+
+		msgs[i] = (struct mipi_dsi_msg) {
+			.channel = dsi->channel,
+			.tx_buf = cmds[i].data,
+			.tx_len = cmds[i].len,
+		};
+
+		switch (cmds[i].len) {
+		case 1:
+			msgs[i].type = MIPI_DSI_DCS_SHORT_WRITE;
+			break;
+		case 2:
+			msgs[i].type = MIPI_DSI_DCS_SHORT_WRITE_PARAM;
+			break;
+		default:
+			msgs[i].type = MIPI_DSI_DCS_LONG_WRITE;
+			break;
+		}
+	}
+
+	ret = mipi_dsi_device_transfer_batch(dsi, msgs, count);
+
+out:
+	if (msgs != stack_msgs)
+		kfree(msgs);
+
+	return ret;
+}
+EXPORT_SYMBOL(mipi_dsi_dcs_write_batch);
+
 /**
  * mipi_dsi_dcs_write_buffer_chatty - mipi_dsi_dcs_write_buffer() w/ an error log
  * @dsi: DSI peripheral device
diff --git a/include/drm/drm_mipi_dsi.h b/include/drm/drm_mipi_dsi.h
index 7ff439672..e728f6c1c 100644
--- a/include/drm/drm_mipi_dsi.h
+++ b/include/drm/drm_mipi_dsi.h
@@ -64,11 +64,22 @@ struct mipi_dsi_packet {
 int mipi_dsi_create_packet(struct mipi_dsi_packet *packet,
 			   const struct mipi_dsi_msg *msg);
 
+/**
+ * struct mipi_dsi_dcs_cmd - DCS command buffer for batch transfers
+ * @data: buffer containing the DCS command and parameters
+ * @len: size of @data in bytes
+ */
+struct mipi_dsi_dcs_cmd {
+	const void *data;
+	size_t len;
+};
+
 /**
  * struct mipi_dsi_host_ops - DSI bus operations
  * @attach: attach DSI device to DSI host
  * @detach: detach DSI device from DSI host
  * @transfer: transmit a DSI packet
+ * @transfer_batch: optionally transmit a batch of DSI packets in one operation
  *
  * DSI packets transmitted by .transfer() are passed in as mipi_dsi_msg
  * structures. This structure contains information about the type of packet
@@ -78,6 +89,11 @@ int mipi_dsi_create_packet(struct mipi_dsi_packet *packet,
  * transmitted for write packets or the number of bytes received for read
  * packets.
  *
+ * When implemented, .transfer_batch() transmits @count packets in order and
+ * returns 0 on success or a negative error code on failure. Host drivers whose
+ * hardware supports packing multiple command packets into a single DMA transfer
+ * can use it to send a sequence of commands within a single blanking period.
+ *
  * Note that typically DSI packet transmission is atomic, so the .transfer()
  * function will seldomly return anything other than the number of bytes
  * contained in the transmit buffer on success.
@@ -94,6 +110,9 @@ struct mipi_dsi_host_ops {
 		      struct mipi_dsi_device *dsi);
 	ssize_t (*transfer)(struct mipi_dsi_host *host,
 			    const struct mipi_dsi_msg *msg);
+	int (*transfer_batch)(struct mipi_dsi_host *host,
+			      const struct mipi_dsi_msg *msgs,
+			      size_t count);
 };
 
 /**
@@ -336,6 +355,8 @@ enum mipi_dsi_dcs_tear_mode {
 
 ssize_t mipi_dsi_dcs_write_buffer(struct mipi_dsi_device *dsi,
 				  const void *data, size_t len);
+int mipi_dsi_dcs_write_batch(struct mipi_dsi_device *dsi,
+			     const struct mipi_dsi_dcs_cmd *cmds, size_t count);
 int mipi_dsi_dcs_write_buffer_chatty(struct mipi_dsi_device *dsi,
 				     const void *data, size_t len);
 void mipi_dsi_dcs_write_buffer_multi(struct mipi_dsi_multi_context *ctx,
-- 
2.43.0

