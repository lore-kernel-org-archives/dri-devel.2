Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67030606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYNaxdRs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A598610FDE8;
	Fri, 18 Dec 2026 08:10:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D933010F09C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:10:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B734C44F63;
 Fri, 18 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797581400;
 b=bA5nh449w3G4FeHgXqJqG9l957hHSaOPlbQwB95JQ3SVkp3NtBncN6k5BHZkGUPEPIR9
 az+bpwvIHL6hOmGmMVtbplTD6Rdx5gOnFyPHMxFKQ1tdMeCJE/Eakdk6SCIKinqDi4KIG
 QskHH0RaFX15kVIjnC4jpIQF0+twH73zVEcXEzHTBYm2s3ILI3+nNxMUi+ohhsNKQfvj+
 nh0YR3mdcLiqO3ZvaijMoyNAopjKWQNW7z/A/tiDEyIy5tXvAErbxDykAZgNXU0dVweZR
 w+quqBdK8xMVi03lAZMB/Fq4BMBKrvJxZXXBN2v5pg5TCXL4NAr6664UVM+Nznhv9oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797581400;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tTzaQ7fL/47ImtSIvCtSvA9IqhsRbFxo9Pe8U8Um1Nc=;
 b=3JcJGifTQDZNPKGqxB7GmK6FRoqdT1/G5DYv1qUARVPe6XwdJI9ayx+GSq3O1lffB8Bm
 EV9nFKGw3lWGwlS4A7nVYXpecTcAmVU283YODgWY1yzMc8LMDBuGuesVuWCCNprHu6Wxe
 AhHVvw7dpJSCgYf5YcXFtEatZEsAZ9v7A1C8TF3QEAIN8MKrIy+vdYF74qhdKWb92oZPx
 pEhEVvBLX64XDJKNjBERPHJeYkDDRT6wkWmGhr7XH52KnXEU76BecKYyOmfkgjkbOk66E
 n8A03j0MEOoQkAvDxzZF04xfMzV/WZ5gc+IaupgWFi+5ctfac1sqQWcGKYvnJTTdM5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1B4891F000D9;
 Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797581400;
 bh=tTzaQ7fL/47ImtSIvCtSvA9IqhsRbFxo9Pe8U8Um1Nc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MYNaxdRsI6o2Rk9VqwTvmKlDneEUSnjY6ORxa3KfcZ0LMc0u+9/Y+YD8ybNxAfSct
 S7ftDU5rhUbb2VJe33T3NXfALxwt3NP9IpldO7u5MZh+DAu8+/p5WLCfX4+v1T9aad
 4LvdOj3X2cWmiJpQeMnk3iCz8WrHikgNLVJrqY9wh/mov8mqrI6rr/agzHStBZJCn6
 Pyyba/46JFeMgD53dlXFY9phQLJOY7jXUNeATtNpTBFgv59VMC7K47wtzwGx/wLkMG
 LN02LNGhL9ZWGRhSLzlOBKVQFC9afKxl+Aa2MxopBQQXmXdW6HbLfayIJEvv9WY+dj
 Jr8LJVPHkcjKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A1998496A6;
 Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 08:09:56 +0000
Subject: [PATCH 3/5] drm/meson: Add RDMA register buffer management
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-rdma-v1-3-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=4900;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=d7573jUN2a0L73IkSRT+As6WWT1gCCvVcfxoLYbhtdE=;
 b=o1opwODYxn733PfPJdWmc1w+BeVsjPbV94EIjQV86vMS8Xxs6iKBh7W9apQbx10L+Caq69/j4
 vKpSRkRj2JqC/7PIItQTgyth0nYiedJPPZxkuyrcwJcpT/OGp0Fk9QL
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: ao.xu@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

Add double-buffered DMA memory management for RDMA channels.

Each channel maintains two DMA coherent buffers to prepare register
write commands while the other buffer is being consumed by the hardware.

Use an xarray to maintain a register-to-buffer-entry mapping, allowing
existing register values to be updated without appending duplicate
entries.

Provide APIs for appending, updating and reading cached register values,
as well as updating individual register bits.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 110 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h |   6 ++
 2 files changed, 116 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 853df0aea9f6..1227ea4dc7ef 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -73,6 +73,116 @@ struct meson_rdma_dev {
 	struct meson_rdma_channel *channels[MAX_RDMA_CHANNELS];
 	DECLARE_BITMAP(channel_bitmap, MAX_RDMA_CHANNELS);
 };
+
+static void meson_rdma_buf_reset(struct meson_rdma_buf *buf)
+{
+	buf->write_ptr = 0;
+	xa_destroy(&buf->reg_map);
+	xa_init(&buf->reg_map);
+}
+
+static struct meson_rdma_buf *meson_rdma_pending(struct meson_rdma_channel *chan)
+{
+	return &chan->buf[chan->pending];
+}
+
+int meson_rdma_start(struct meson_rdma_channel *ch)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&ch->lock, flags);
+	if (ch->state != RDMA_IDLE) {
+		spin_unlock_irqrestore(&ch->lock, flags);
+		return -EBUSY;
+	}
+
+	meson_rdma_buf_reset(&ch->buf[ch->pending]);
+	ch->state = RDMA_PENDING;
+	spin_unlock_irqrestore(&ch->lock, flags);
+
+	return 0;
+}
+
+int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u32 val)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+
+	buf = meson_rdma_pending(ch);
+	if (buf->write_ptr >= buf->max_entries)
+		return -ENOMEM;
+	index = buf->write_ptr++;
+
+	entry = &buf->entry[index];
+	entry->reg = reg;
+	entry->val = val;
+
+	xa_entry = xa_store(&buf->reg_map, reg, xa_mk_value(index), GFP_ATOMIC);
+	if (xa_is_err(xa_entry)) {
+		memset(entry, 0, sizeof(*entry));
+		buf->write_ptr--;
+		return xa_err(xa_entry);
+	}
+
+	return 0;
+}
+
+int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u32 val)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+
+	buf = meson_rdma_pending(ch);
+	xa_entry = xa_load(&buf->reg_map, reg);
+	if (xa_entry) {
+		index = xa_to_value(xa_entry);
+		entry = &buf->entry[index];
+		entry->val = val;
+		return 0;
+	}
+
+	return meson_rdma_append_register(ch, reg, val);
+}
+
+u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg)
+{
+	struct meson_rdma_buf *buf;
+	struct rdma_entry *entry;
+	unsigned long index;
+	void *xa_entry;
+	struct meson_rdma_dev *rdma_dev;
+
+	buf = meson_rdma_pending(ch);
+	rdma_dev = ch->rdma_dev;
+
+	xa_entry = xa_load(&buf->reg_map, reg);
+	if (xa_entry) {
+		index = xa_to_value(xa_entry);
+		entry = &buf->entry[index];
+		return entry->val;
+	}
+
+	return readl(rdma_dev->base + _REG(reg));
+}
+
+int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 mask, u32 val, u32 reg)
+{
+	u32 old;
+	u32 new;
+
+	old = meson_rdma_cached_read(ch, reg);
+	new = (old & ~mask) | (val & mask);
+
+	if (new == old)
+		return 0;
+
+	return meson_rdma_write_register(ch, reg, new);
+}
+
 /*
  * Channel allocation only happens during driver
  * initialization and is not expected to be called
diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/meson_rdma.h
index ffcf720ac718..29ae089bde5c 100644
--- a/drivers/gpu/drm/meson/meson_rdma.h
+++ b/drivers/gpu/drm/meson/meson_rdma.h
@@ -32,6 +32,7 @@ void meson_rdma_stop(struct meson_drm *priv);
 void meson_rdma_writel_sync(struct meson_drm *priv, uint32_t val, uint32_t reg);
 void meson_rdma_flush(struct meson_drm *priv);
 
+int meson_rdma_start(struct meson_rdma_channel *ch);
 void meson_rdma_channel_stop(struct meson_rdma_channel *ch);
 
 void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,
@@ -41,4 +42,9 @@ void meson_rdma_channel_unregister(struct meson_rdma_channel *ch);
 int meson_rdma_manager_init(struct meson_drm *priv);
 void meson_rdma_manager_remove(struct meson_drm *priv);
 
+int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u32 val);
+int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u32 val);
+u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg);
+int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 mask, u32 val, u32 reg);
+
 #endif /* __MESON_RDMA_H */

-- 
2.53.0


