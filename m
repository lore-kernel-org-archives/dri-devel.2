Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE5606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YESc0QdZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E3AF10F1F1;
	Fri, 18 Dec 2026 13:48:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 535BB10F1C2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BE7EF605FF;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601679;
 b=hag5P7fZlCP4QXV+XabLIp64p9AN9vqAwCSJuSUn5u+kUs92j7cwkWnlz1cdrZ5s692v
 vHMzgjrMT8rbYqA55VJgNuk1ThrUv+5jfJX9qbu/g8UyIoMLAtIGgUE6MXrnhAurGI41k
 doO7OgIhs+jGhqay5lhWuoS35r+MqM0uJ2shpP+L0JF7PYfVZQyuaikblUWbJMFZJjwVa
 z4//+0wUBCz0+PGZ0GNUZeO7E5tr6REQ9MhleQKjB0Oor3pzCQYvcl5CAReakoO0Dv/mI
 u0YJIMbX6EES8OLbxR9RYeWBBINVhNkRqDS0BVAcvtquXciEkVI2uC0VHTUEW0z8qxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601679;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4BQrZ3+xmNEf1CYCnjJprBnkRy0NlxXjJHIrr/fmP14=;
 b=aKlasdkklKEE26ePJRDe8oPWszJqZGGNHwhAx33eVGgNiwHVNkKOCUiysDKw5zn6Hqik
 j+pUNZ5ayNcEQN9/w+H5HD0p3WiuIVYHHF/6gM9XmQeud4X+pU4Pkm7EXNP/BchFAcBAQ
 StjQ6UfXYL3QPZVE60CPKPerndPOncFU0exwGqwuOgzqNBZTggguS/oB2DRnUbnNH3R3Z
 vHuC/RAw+/B4q0/qOlw8XQmJI6DZM1YJUOqF6D0SpeqfrnGbaJNj9mbWBiEK+zks99jEF
 DrLTcz1JCFykX+GWrwmFlNsbYepN3UvVJ9UJsYTfVatq1uWs3cO/3fh1H7uHzaWQOJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1AB161F000E4;
 Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601679;
 bh=4BQrZ3+xmNEf1CYCnjJprBnkRy0NlxXjJHIrr/fmP14=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YESc0QdZheaHtSDUvSS2rI9Xf+8JWI93ZKaD0D0TUs5DIIXtqTAsKGeyIWpJYcY9t
 qM0wqY9e9uULU2UjhTNYZMR7F/tG8ZzbTdU8cfsVA7HOiQ9m7mNwLCW4X53tTj24Zh
 j/wLptNB9eqEOx/hrD98iwz8La/x9dxM5V+wMescXPQ6/4xkQ9y87y1I0q79cIvPYw
 UwZmArfEfXtEx19XR1k+D8oDN/zPANgRzIGgjevjVH+I2Ezho+5bVkY6pZVPUVb+G4
 t/VDXJGmcaZynB/+9jJ1xXL5d7Y7HHEr4r+QZDRPc7rY8HBRK8WCGw4TV3tFjHVhkk
 2y9LxieWRgLCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 988D95530B;
 Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:53 +0000
Subject: [PATCH 02/20] drm/meson: Add RDMA channel management
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-2-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=9196;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=mSSexzjfiS0ff2UwV10wyHA/wMEBFdmDdfC2Pypm7KA=;
 b=ZT30TLE44mVtb3+ZeLYRSCb9Tx7oFmjwXAZP/HyuYXcnKmWvZaAaVTagp70yVpNgrEx2pM1Gm
 Na2h31qbs27CbaPP1haDNDQNbvf1gcuI7MxXuJt4h78bz8iXTvYRnLl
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

Introduce an RDMA channel management framework for the Meson VPU.

Add an RDMA device to manage multiple hardware channels, including
channel allocation, registration and unregistration.

Initialize the RDMA manager and request the RDMA interrupt.Also provide
a callback mechanism to notify clients when an RDMA channel completes
its execution.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_drv.h  |   2 +
 drivers/gpu/drm/meson/meson_rdma.c | 252 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h |  25 +++-
 3 files changed, 278 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index fcb5487b8950..5436d43d965b 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -16,6 +16,7 @@ struct drm_device;
 struct drm_plane;
 struct meson_drm;
 struct meson_afbcd_ops;
+struct meson_rdma_dev;
 
 enum vpu_compatible {
 	VPU_COMPATIBLE_GXBB = 0,
@@ -75,6 +76,7 @@ struct meson_drm {
 	struct regmap *hhi;
 	int vsync_irq;
 
+	struct meson_rdma_dev *rdma_dev;
 	struct meson_canvas *canvas;
 	u8 canvas_id_osd[2];
 	u8 canvas_id_vd1_0;
diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 130382178c63..853df0aea9f6 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -6,6 +6,8 @@
 
 #include <linux/bitfield.h>
 #include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
+#include <linux/platform_device.h>
 
 #include "meson_drv.h"
 #include "meson_registers.h"
@@ -20,6 +22,256 @@
  */
 
 #define RDMA_DESC_SIZE	(sizeof(uint32_t) * 2)
+#define MAX_RDMA_CHANNELS 8
+#define RDMA_BUFFER_SIZE (16 * SZ_4K)
+#define RDMA_BUFFER_NUM 2
+
+enum meson_rdma_state {
+	RDMA_IDLE = 0,
+	RDMA_PENDING,
+	RDMA_RUNNING,
+};
+
+struct rdma_entry {
+	u32 reg;
+	u32 val;
+};
+
+struct meson_rdma_buf {
+	struct rdma_entry *entry;
+	dma_addr_t dma_addr;
+	u32 write_ptr;
+	u32 max_entries;
+	struct xarray reg_map;
+};
+
+struct meson_rdma_channel {
+	struct meson_rdma_dev *rdma_dev;
+	int id;
+
+	struct meson_rdma_buf buf[RDMA_BUFFER_NUM];
+	int active;
+	int pending;
+
+	enum meson_rdma_state state;
+	spinlock_t lock;
+
+	/*
+	 * Completion callback is invoked from IRQ context.
+	 */
+	void (*done_cb)(void *data);
+	void *cb_data;
+};
+
+struct meson_rdma_dev {
+	struct device *dev;
+	void __iomem *base;
+	int irq;
+	/* Serializes RMW updates to shared RDMA control registers. */
+	spinlock_t reg_lock;
+
+	struct meson_rdma_channel *channels[MAX_RDMA_CHANNELS];
+	DECLARE_BITMAP(channel_bitmap, MAX_RDMA_CHANNELS);
+};
+/*
+ * Channel allocation only happens during driver
+ * initialization and is not expected to be called
+ * concurrently.
+ */
+struct meson_rdma_channel *meson_rdma_channel_register(struct meson_drm *priv)
+{
+	struct meson_rdma_channel *ch;
+	int i, id;
+	struct meson_rdma_dev *rdma_dev = priv->rdma_dev;
+
+	id = find_next_zero_bit(rdma_dev->channel_bitmap, MAX_RDMA_CHANNELS, 0);
+	if (id >= MAX_RDMA_CHANNELS)
+		return ERR_PTR(-ENOSPC);
+
+	ch = kzalloc_obj(*ch, GFP_KERNEL);
+	if (!ch)
+		return ERR_PTR(-ENOMEM);
+
+	set_bit(id, rdma_dev->channel_bitmap);
+	spin_lock_init(&ch->lock);
+
+	for (i = 0; i < RDMA_BUFFER_NUM; i++) {
+		xa_init(&ch->buf[i].reg_map);
+		ch->buf[i].entry = dma_alloc_coherent(rdma_dev->dev,
+						      RDMA_BUFFER_SIZE,
+						      &ch->buf[i].dma_addr,
+						      GFP_KERNEL);
+		if (!ch->buf[i].entry)
+			goto err;
+		ch->buf[i].max_entries = RDMA_BUFFER_SIZE / sizeof(struct rdma_entry);
+	}
+
+	ch->id = id;
+	ch->pending = 1;
+	ch->active = 0;
+	ch->rdma_dev = rdma_dev;
+
+	rdma_dev->channels[id] = ch;
+
+	return ch;
+
+err:
+	for (i = 0; i < RDMA_BUFFER_NUM; i++) {
+		if (ch->buf[i].entry)
+			dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
+					  ch->buf[i].entry,
+					  ch->buf[i].dma_addr);
+		xa_destroy(&ch->buf[i].reg_map);
+	}
+	clear_bit(id, rdma_dev->channel_bitmap);
+	kfree(ch);
+	return ERR_PTR(-ENOMEM);
+}
+
+void meson_rdma_channel_unregister(struct meson_rdma_channel *ch)
+{
+	int i;
+	struct meson_rdma_dev *rdma_dev;
+
+	if (!ch)
+		return;
+
+	rdma_dev = ch->rdma_dev;
+
+	meson_rdma_channel_stop(ch);
+	synchronize_irq(rdma_dev->irq);
+	rdma_dev->channels[ch->id] = NULL;
+
+	for (i = 0; i < RDMA_BUFFER_NUM; i++) {
+		xa_destroy(&ch->buf[i].reg_map);
+		dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
+				  ch->buf[i].entry, ch->buf[i].dma_addr);
+	}
+
+	clear_bit(ch->id, rdma_dev->channel_bitmap);
+	kfree(ch);
+}
+
+void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,
+		void (*cb)(void *),
+		void *data)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&ch->lock, flags);
+	ch->done_cb = cb;
+	ch->cb_data = data;
+	spin_unlock_irqrestore(&ch->lock, flags);
+}
+
+static irqreturn_t meson_rdma_irq(int irq, void *data)
+{
+	struct meson_rdma_dev *rdma = data;
+	struct meson_rdma_channel *ch;
+	void (*done_cb)(void *data);
+	void *cb_data;
+	unsigned long flags;
+	u32 status, ch_mask;
+	int id;
+
+	status = readl(rdma->base + _REG(RDMA_STATUS));
+	ch_mask = (status >> 24) & 0xff;
+	if (!ch_mask)
+		return IRQ_NONE;
+
+	while (ch_mask) {
+		id = __ffs(ch_mask);
+		ch_mask &= ch_mask - 1;
+
+		if (id >= MAX_RDMA_CHANNELS ||
+		    !test_bit(id, rdma->channel_bitmap))
+			continue;
+
+		ch = rdma->channels[id];
+		if (!ch)
+			continue;
+
+		spin_lock_irqsave(&ch->lock, flags);
+		/* Stop and acknowledge before publishing IDLE. */
+		meson_rdma_channel_stop_locked(ch);
+		if (ch->state == RDMA_RUNNING) {
+			ch->state = RDMA_IDLE;
+			done_cb = ch->done_cb;
+			cb_data = ch->cb_data;
+		} else {
+			done_cb = NULL;
+			cb_data = NULL;
+		}
+		spin_unlock_irqrestore(&ch->lock, flags);
+
+		if (done_cb)
+			done_cb(cb_data);
+	}
+
+	return IRQ_HANDLED;
+}
+
+int meson_rdma_manager_init(struct meson_drm *priv)
+{
+	int ret;
+	struct meson_rdma_dev *rdma_dev;
+	struct device *dev = priv->dev;
+	struct platform_device *pdev = to_platform_device(dev);
+
+	rdma_dev = devm_kzalloc(dev, sizeof(*rdma_dev), GFP_KERNEL);
+	if (!rdma_dev)
+		return -ENOMEM;
+
+	spin_lock_init(&rdma_dev->reg_lock);
+	bitmap_zero(rdma_dev->channel_bitmap, MAX_RDMA_CHANNELS);
+
+	/*
+	 * Hardware channel 0 is reserved by VPU RDMA controller.
+	 */
+	set_bit(0, rdma_dev->channel_bitmap);
+	rdma_dev->base = priv->io_base;
+	rdma_dev->dev = dev;
+
+	ret = platform_get_irq_byname(pdev, "rdma");
+	if (ret < 0)
+		return ret;
+	rdma_dev->irq = ret;
+
+	writel_relaxed(RDMA_CTRL_SW_RESET,
+		       priv->io_base + _REG(RDMA_CTRL));
+	writel_relaxed(RDMA_DEFAULT_CONFIG |
+		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
+		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
+		       priv->io_base + _REG(RDMA_CTRL));
+
+	ret = devm_request_irq(dev, rdma_dev->irq, meson_rdma_irq,
+					IRQF_SHARED, "meson-rdma", rdma_dev);
+	if (ret)
+		return ret;
+
+	priv->rdma_dev = rdma_dev;
+
+	return 0;
+}
+
+void meson_rdma_manager_remove(struct meson_drm *priv)
+{
+	int i;
+	struct meson_rdma_dev *rdma_dev = priv->rdma_dev;
+
+	if (!rdma_dev)
+		return;
+
+	for (i = 0; i < MAX_RDMA_CHANNELS; i++)
+		meson_rdma_channel_unregister(rdma_dev->channels[i]);
+
+	devm_free_irq(rdma_dev->dev, rdma_dev->irq, rdma_dev);
+	priv->rdma_dev = NULL;
+}
+
+void meson_rdma_channel_stop(struct meson_rdma_channel *ch)
+{
+}
 
 int meson_rdma_init(struct meson_drm *priv)
 {
diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/meson_rdma.h
index 3870bff7b47f..ffcf720ac718 100644
--- a/drivers/gpu/drm/meson/meson_rdma.h
+++ b/drivers/gpu/drm/meson/meson_rdma.h
@@ -7,7 +7,21 @@
 #ifndef __MESON_RDMA_H
 #define __MESON_RDMA_H
 
-#include "meson_drv.h"
+#include <linux/types.h>
+
+struct meson_drm;
+struct meson_rdma_channel;
+
+enum meson_rdma_trigger_type {
+	MESON_RDMA_TRIGGER_VIU1_VSYNC,
+	MESON_RDMA_TRIGGER_VDIN0_VSYNC,
+	MESON_RDMA_TRIGGER_VDIN1_VSYNC,
+	MESON_RDMA_TRIGGER_VD1_WR_IRQ,
+	MESON_RDMA_TRIGGER_DI_PRE_IRQ,
+	MESON_RDMA_TRIGGER_VIU1_LINE_N_IRQ,
+	MESON_RDMA_TRIGGER_DI_POST_IRQ,
+	MESON_RDMA_TRIGGER_VD0_WR_IRQ,
+};
 
 int meson_rdma_init(struct meson_drm *priv);
 void meson_rdma_free(struct meson_drm *priv);
@@ -18,4 +32,13 @@ void meson_rdma_stop(struct meson_drm *priv);
 void meson_rdma_writel_sync(struct meson_drm *priv, uint32_t val, uint32_t reg);
 void meson_rdma_flush(struct meson_drm *priv);
 
+void meson_rdma_channel_stop(struct meson_rdma_channel *ch);
+
+void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,
+				     void (*cb)(void *), void *data);
+struct meson_rdma_channel *meson_rdma_channel_register(struct meson_drm *priv);
+void meson_rdma_channel_unregister(struct meson_rdma_channel *ch);
+int meson_rdma_manager_init(struct meson_drm *priv);
+void meson_rdma_manager_remove(struct meson_drm *priv);
+
 #endif /* __MESON_RDMA_H */

-- 
2.53.0


