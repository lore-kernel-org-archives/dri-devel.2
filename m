Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4D9606A6A3
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3gBpshv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6901B10F201;
	Fri, 18 Dec 2026 13:48:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D2B510E18C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CEC9C45601;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601679;
 b=Jud/6t/y6sdf5PQpiI72EsJ8jl4MxrECPz4J4dajOyeDilpzUBpJsCbdHq9lNhOMvFox
 riMoEFkuvGDQJQz4ENiWq53WOKB43CGNiEY6son02X3gU4ZJf/Y2YS3pLAeuPCi6yEMbm
 /CZlDUPuIb1gJcuhM8q/xgWSCijGmmGMDgEiszX2fTjIL9DnV88VhZQvuObMcj/lGssnm
 gYi4TaSFl3/bhqCughjoHvmD0zxps5jrSVuoZRdFAMRLqzoIjeBLC1/EgGvdmLhI0gZIl
 kds51Z575KmOfML9e8606yLC2atePoYBnpAzWu0P2qHVob196dtL2Y9YqfoFSj7WOdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601679;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tM9rYYS7knTQabw87xmgWn+6eO7Zd6svMFUYS6Zj3zw=;
 b=oa6aoLhwTMluGB/kYsmOOdCkEzXWZAwJIz62uijmaT7FVu2zLajaMgw5lasJiht7lOgy
 TBAkpv7h7t7Wh/7FzMGdvXPgPAHYm2g3vtOOt7dIwbwKBcvFHbaALOYVPaLlivNPxSYf5
 3yswBxQ27R8i6NbH1/ZJR0XdIeh2QWKdzCqG5jRkVetuuTYR0vlNZe2lzdqlxyta+sm1x
 DeofB98iDHV612cPJOpXydbi3jTaUrKLciVbhEnREH/ATeffKUqzltTO3F0GCuPW8YLny
 bKGgdXvWuq3KAzGc3CGtFgh49KcwlXt0QITSKd3jPPfcQ8ImcArkZKgbR8TLJM/SP+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8BF241F008B5;
 Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601679;
 bh=tM9rYYS7knTQabw87xmgWn+6eO7Zd6svMFUYS6Zj3zw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=W3gBpshvvd57FGsEtfKhWlp/GOD7nbgdiwQ5rz5tlWaCpKLtQWVz36qWhvkO4zN8G
 CKKIuHlDgGBTgu7mn8NSI+9GR+I01NAdWbXkvKewybnU+SZFGTfS04t/CSpH7qStJr
 K74PCenxrPLPgqm+ZN2Y1x7jN5B420SsUh8XaQhk0j1Zl4zP2QNOXRb14v98FO1ZRO
 uOpujaOVph2xklW9E3cIJOxr7lLVeDwNvTUlSAadbGMFH2Byqh7t32/ZWSpgTrUPoX
 Oyts62pJN3KQ/2u3LCpiTgVe+RxbxkXlCy9bDQqx9cH8z7IWro+Z4ow8VtZSFuK1CA
 PE32D15S3RWXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 152E055313;
 Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:55 +0000
Subject: [PATCH 04/20] drm/meson: Add RDMA channel hardware configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-4-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=8129;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=oLD8LSScrPBL86rYetlxJ/KnTo7Ii10iy/FYEkJ3DYc=;
 b=JfZXyf3F7q+6t14x0lvVqGpdpxE0ZGMZSH+EAdGFqCI3R24KZ9HTxje2AHj6Siauv1F6T6i8w
 +ybJaApnJFuDSwNUCEDzmQ/KJk/U8ZB2yn7eXfE0fgSvOANvLTo47DC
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


