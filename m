Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C883606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3gtNjLG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9793410F074;
	Fri, 18 Dec 2026 08:10:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8133F10F074
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:10:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 678CF440DD;
 Fri, 18 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797581400;
 b=cHJo+aMk/3AdbxJKeqSTswLQBvHkK0/Vxi2RaEsDIfw2C3f7cV/PBn+dG+HdHyPrrIv5
 TErW5sGTZMpWCWu5J77Ej5TPjDFhGRXMQ+1uV8bjaCbOQ1f4l41F+naQYzIEJ4bcSGXgd
 4oHGeHVG+tkadimiZ2HIg4xD8NuBMovK4XZ3+cZplT0i7Q7ZfwbmiOMhhQDS8+7mxVwCT
 recHfcGIaMrirHCjK+R/q8PNxybwa5CkwN10ZOPphKFKMU3cmpnwH4GAM3vUEYYZKXDWW
 rBuOSEetq0YSBy3uY46NxvBERJCBqOi3j0NjvFMylbowul6MoUvD2/0EEpHy+5lRGXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797581400;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tM9rYYS7knTQabw87xmgWn+6eO7Zd6svMFUYS6Zj3zw=;
 b=eQpeqsLq7mF9gDOfhc5reMeodZ8jcOCbM2tLF72SJLzgm/1IY7r53xAb2jzd1J6sMKIy
 jLA3OFBsCXeKlEpzuk3Q2O644QYwwumq7EqUI4U98KQp9FWHWm++CzmOqXJanXZWjvdkM
 JDhml8vIjgNi0i2rfnVenpSNkgmo/ntMm5uYW2D+iOFVpDgSLS/o2843IENwDJ1w7Xkne
 pYqmBsrsFEtX4gJiW5sZLtwEWcaEiDUK1s8DBUaYVcCW3D6pEcjtzptogcTp3cOG468GT
 MaIFbzpIXoXb/RybmlkyU/qnZwgp2QpExkyX+uHi7pCXqm68jVhUMysQRJjKQmB4BfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4D7611F000E8;
 Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797581400;
 bh=tM9rYYS7knTQabw87xmgWn+6eO7Zd6svMFUYS6Zj3zw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=P3gtNjLGh9HW085UwaVPrVdQF2fQoctREWeYF+uecjMQjpQGI2UC/FvGJFfKJYdWa
 D48no4RXmcI4EaK/OKjfYoSvuUhcpWMzfQA4qes0kWDybK56O5MT/AT/LTFGzWUIxk
 ZbqJEJs2hhYk/ctd3ytBMRvIVkWvpMcHlwXOdKeMjDI7Jp6hwqHBywtz2HjTWBHmbA
 n5wzI5mVGqY8rs2dkLMecciLHD1ArGcOTf+gtFj88ADC5MzFgbEQo4d77Due+XjOTw
 q4PhJF2QDjym+PcrQmtRi8oJuBy+r8yFZnFdIvUko4WPnBV1dNC69VaYYbVt0hfOVs
 13rItXCr/6ggw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D1087496A9;
 Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 08:09:57 +0000
Subject: [PATCH 4/5] drm/meson: Add RDMA channel hardware configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-rdma-v1-4-274311e2dcf7@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=8129;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=oLD8LSScrPBL86rYetlxJ/KnTo7Ii10iy/FYEkJ3DYc=;
 b=bj+0LaaIo/DpcOgikkXh2MPgT3u36swrG3VMUuovDt5Vf8LAi0747ng+2ZsiM65/lZFUANQMz
 WVH48QA9ukVDQK5O8rPrFTlFzEdUhjFbSmQPLd6Tu8dJP9tk+bIrMxn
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

Add hardware configuration support for individual RDMA channels.

Describe the hardware register layout using channel group configurations
to handle different trigger, read/write and address type register layouts.

Configure the trigger source, transfer direction and address type for
each channel. Program the DMA buffer address registers and provide APIs
to configure and stop RDMA channel execution.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 239 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h |   3 +
 2 files changed, 242 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 1227ea4dc7ef..915971659333 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -72,8 +72,72 @@ struct meson_rdma_dev {
 
 	struct meson_rdma_channel *channels[MAX_RDMA_CHANNELS];
 	DECLARE_BITMAP(channel_bitmap, MAX_RDMA_CHANNELS);
+
+	const struct meson_rdma_channel_group *groups;
+	u32 num_groups;
 };
 
+struct meson_rdma_channel_group {
+	u32 reg;
+
+	u8 first_chan;
+	u8 num_chan;
+	u8 trig_shift;
+	u8 trig_width;
+	u8 trig_stride;
+
+	u8 rw_shift;
+	u8 rw_stride;
+
+	u8 addr_shift;
+	u8 addr_stride;
+};
+
+static const struct meson_rdma_channel_group rdma_groups[] = {
+	/* channel 1-3 */
+	{
+		.reg = RDMA_ACCESS_AUTO,
+		.first_chan = 1,
+		.num_chan = 3,
+
+		.trig_shift = 8,
+		.trig_width = 8,
+		.trig_stride = 8,
+
+		.rw_shift = 5,
+		.rw_stride = 1,
+
+		.addr_shift = 1,
+		.addr_stride = 1,
+	},
+
+	/* channel 4-7 */
+	{
+		.reg = RDMA_ACCESS_AUTO2,
+		.first_chan = 4,
+		.num_chan = 4,
+
+		.rw_shift = 4,
+		.rw_stride = 1,
+
+		.addr_shift = 0,
+		.addr_stride = 1,
+	},
+
+	/* channel 4-7 */
+	{
+		.reg = RDMA_ACCESS_AUTO3,
+		.first_chan = 4,
+		.num_chan = 4,
+
+		.trig_shift = 0,
+		.trig_width = 8,
+		.trig_stride = 8,
+	},
+};
+
+static void meson_rdma_channel_stop_locked(struct meson_rdma_channel *ch);
+
 static void meson_rdma_buf_reset(struct meson_rdma_buf *buf)
 {
 	buf->write_ptr = 0;
@@ -347,6 +411,9 @@ int meson_rdma_manager_init(struct meson_drm *priv)
 		return ret;
 	rdma_dev->irq = ret;
 
+	rdma_dev->groups = rdma_groups;
+	rdma_dev->num_groups = ARRAY_SIZE(rdma_groups);
+
 	writel_relaxed(RDMA_CTRL_SW_RESET,
 		       priv->io_base + _REG(RDMA_CTRL));
 	writel_relaxed(RDMA_DEFAULT_CONFIG |
@@ -379,8 +446,180 @@ void meson_rdma_manager_remove(struct meson_drm *priv)
 	priv->rdma_dev = NULL;
 }
 
+static const struct meson_rdma_channel_group *
+meson_rdma_find_group(struct meson_rdma_dev *rdma, struct meson_rdma_channel *ch,
+		bool need_trig, bool need_rw, bool need_addr)
+{
+	int i;
+
+	for (i = 0; i < rdma->num_groups; i++) {
+		const struct meson_rdma_channel_group *g = &rdma->groups[i];
+
+		if (ch->id < g->first_chan ||
+		    ch->id >= g->first_chan + g->num_chan)
+			continue;
+
+		if (need_trig && !g->trig_width)
+			continue;
+
+		if (need_rw && !g->rw_stride)
+			continue;
+
+		if (need_addr && !g->addr_stride)
+			continue;
+
+		return g;
+	}
+
+	return NULL;
+}
+
+static void meson_rdma_set_trigger(struct meson_rdma_dev *rdma,
+			     struct meson_rdma_channel *ch, u32 trig)
+{
+	const struct meson_rdma_channel_group *g;
+	u32 idx, shift, mask, val;
+
+	g = meson_rdma_find_group(rdma, ch, true, false, false);
+	if (!g)
+		return;
+
+	idx = ch->id - g->first_chan;
+
+	shift = g->trig_shift + idx * g->trig_stride;
+	mask = GENMASK(shift + g->trig_width - 1, shift);
+
+	val = readl(rdma->base + _REG(g->reg));
+	val &= ~mask;
+	val |= (trig << shift) & mask;
+
+	writel(val, rdma->base + _REG(g->reg));
+}
+
+static void meson_rdma_set_rw(struct meson_rdma_dev *rdma,
+			struct meson_rdma_channel *ch, bool write)
+{
+	const struct meson_rdma_channel_group *g;
+	u32 idx, shift, mask, val;
+
+	g = meson_rdma_find_group(rdma, ch, false, true, false);
+	if (!g)
+		return;
+
+	idx = ch->id - g->first_chan;
+
+	shift = g->rw_shift + idx * g->rw_stride;
+	mask = BIT(shift);
+
+	val = readl(rdma->base + _REG(g->reg));
+	val &= ~mask;
+
+	if (write)
+		val |= mask;
+
+	writel_relaxed(val, rdma->base + _REG(g->reg));
+}
+
+static void meson_rdma_set_addr_type(struct meson_rdma_dev *rdma,
+			       struct meson_rdma_channel *ch, bool type)
+{
+	const struct meson_rdma_channel_group *g;
+	u32 idx, shift, mask, val;
+
+	g = meson_rdma_find_group(rdma, ch, false, false, true);
+	if (!g)
+		return;
+
+	idx = ch->id - g->first_chan;
+
+	shift = g->addr_shift + idx * g->addr_stride;
+	mask = BIT(shift);
+
+	val = readl(rdma->base + _REG(g->reg));
+	val &= ~mask;
+	val |= (type ? mask : 0);
+
+	writel_relaxed(val, rdma->base + _REG(g->reg));
+}
+
+static void meson_rdma_set_addr_reg(struct meson_rdma_dev *rdma,
+			       struct meson_rdma_channel *ch, struct meson_rdma_buf *buf)
+{
+	dma_addr_t start_addr, end_addr;
+
+	start_addr = buf->dma_addr;
+	end_addr = buf->dma_addr + buf->write_ptr * RDMA_DESC_SIZE - 1;
+
+	WARN_ON_ONCE(upper_32_bits(start_addr));
+	WARN_ON_ONCE(upper_32_bits(end_addr));
+
+	writel_relaxed(lower_32_bits(start_addr), rdma->base +
+		       _REG(RDMA_AHB_START_ADDR_MAN + ch->id * 2));
+	writel_relaxed(lower_32_bits(end_addr), rdma->base +
+		       _REG(RDMA_AHB_END_ADDR_MAN + ch->id * 2));
+}
+
+int meson_rdma_channel_config(struct meson_rdma_channel *ch,
+			      enum meson_rdma_trigger_type trig,
+			      bool write, bool addr_type)
+{
+	struct meson_rdma_dev *rdma_dev = ch->rdma_dev;
+	struct meson_rdma_buf *buf;
+	unsigned long flags, reg_flags;
+	int ret = 0;
+
+	spin_lock_irqsave(&ch->lock, flags);
+	if (ch->state != RDMA_PENDING) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
+	buf = &ch->buf[ch->pending];
+	if (!buf->write_ptr) {
+		ret = -EINVAL;
+		goto unlock;
+	}
+
+	/* Make coherent DMA descriptor stores visible before arming RDMA. */
+	dma_wmb();
+
+	spin_lock_irqsave(&rdma_dev->reg_lock, reg_flags);
+	meson_rdma_set_trigger(rdma_dev, ch, RDMA_ACCESS_TRIGGER_STOP);
+	meson_rdma_set_rw(rdma_dev, ch, write);
+	meson_rdma_set_addr_type(rdma_dev, ch, addr_type);
+	meson_rdma_set_addr_reg(rdma_dev, ch, buf);
+
+	/* Publish buffer ownership and state before hardware can complete. */
+	swap(ch->active, ch->pending);
+	ch->state = RDMA_RUNNING;
+	meson_rdma_set_trigger(rdma_dev, ch, trig);
+	spin_unlock_irqrestore(&rdma_dev->reg_lock, reg_flags);
+
+unlock:
+	spin_unlock_irqrestore(&ch->lock, flags);
+	return ret;
+}
+
+static void meson_rdma_channel_stop_locked(struct meson_rdma_channel *ch)
+{
+	struct meson_rdma_dev *rdma_dev = ch->rdma_dev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&rdma_dev->reg_lock, flags);
+	meson_rdma_set_trigger(rdma_dev, ch, RDMA_ACCESS_TRIGGER_STOP);
+	writel_bits_relaxed(BIT(24 + ch->id), BIT(24 + ch->id),
+			    rdma_dev->base + _REG(RDMA_CTRL));
+	spin_unlock_irqrestore(&rdma_dev->reg_lock, flags);
+}
+
 void meson_rdma_channel_stop(struct meson_rdma_channel *ch)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&ch->lock, flags);
+	meson_rdma_channel_stop_locked(ch);
+	ch->state = RDMA_IDLE;
+	spin_unlock_irqrestore(&ch->lock, flags);
 }
 
 int meson_rdma_init(struct meson_drm *priv)
diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/meson_rdma.h
index 29ae089bde5c..6e181baf6d91 100644
--- a/drivers/gpu/drm/meson/meson_rdma.h
+++ b/drivers/gpu/drm/meson/meson_rdma.h
@@ -33,6 +33,9 @@ void meson_rdma_writel_sync(struct meson_drm *priv, uint32_t val, uint32_t reg);
 void meson_rdma_flush(struct meson_drm *priv);
 
 int meson_rdma_start(struct meson_rdma_channel *ch);
+int meson_rdma_channel_config(struct meson_rdma_channel *ch,
+			      enum meson_rdma_trigger_type trig,
+			      bool write, bool addr_type);
 void meson_rdma_channel_stop(struct meson_rdma_channel *ch);
 
 void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,

-- 
2.53.0


