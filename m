Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339F0606B2AE
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUHkSGvv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A166710E09F;
	Sun, 13 Dec 2026 08:34:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC18910E13B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69F5245068;
 Sun, 13 Dec 2026 08:34:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150885;
 b=o9YbStVvU7cKGsHtQINTW1+7grXojJFNLeusr3wYki/OU7hM+XZD/NhkNmf8okSWtpOA
 u2eIRBHpknE2p9dq8j+0azYVh7HzfRh3fO28xD9ohWs2YYR1m6wqy6QTJ/VLnIJvku15i
 j76roL+10iap7eqxFiUsE8y/FcOwoqKU9z/MbjS5HFGVnvKDu+4cpb1Z6l7LwccVhb5ZT
 tdKELWtZqO+BDKLtl/xo3haJFJceVFxmsY+8VEuCp3WNgcre4x9DetZsj8rpG6FbkJi04
 xNFAmT2bU8FRsECHmFGJUmmINhMGa8CR89KgAiHiKzbsF/QlBrdCpuY2ifEeoh9SqDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150885;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dVkeCLb90VGzppKpLMGOkjdwYnr0Fl5DnuYfHw+TC+4=;
 b=LtCpRXKEbMt5/vNXKBO6mXqyF3xrPa2LxEZKh0RNP6Nyl5kbCns25fPCyTZDuBT7/xXN
 244qZx1ohe5ffiB7M6nCB8zvUx2FZj7HL1uVsoSADrWGEE30fgrUF7EDL/kCO106X3i/V
 uqbGLNJYgNVy41hkPr+s6ZYykog393xSdf0f1v7D1+Ut9AqaN2BHy6TvMl2Fj2krkCojT
 xny5Lp/zfR7l82KmlmftVhbGgdtUN8OJbxsxKzeZwZFm2C1/vlGrJBmpc6C92mzUxX9z1
 9eINoSea8XkK2xS9oidYEHQ+blTJ+oV3FA3WCq83dDF97qFVfDc5Qq3s1fUrT1gYguA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E986D1F0156B;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150885;
 bh=dVkeCLb90VGzppKpLMGOkjdwYnr0Fl5DnuYfHw+TC+4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=HUHkSGvvBnCYPzXTZQut8YLDuXiyDuHMt53MH7gHYkA3NfEZNgxhhLQvCCukv7Jt8
 7txr5n3JVcC4Eaj+ttNNR1VM4IH34EYyWXDdMmKPDxplVmh3k+72rveJmepaFbLyYa
 mqZZWnkwflFdw3X4hWWKuqzmP28lRGot33SLXurgcJJhQzenMW1R+FiICfcc9ZRnZ1
 cUb5TKCPI77YbUchTGuRYHdjL68VQq7r7+ImhSqOsD/fqw72enoIhLUNezl9BPwkPN
 +MdvYZ0zWBAJRPHBb6oWXM9Y7SXy56q7Wrt5nodcpHAoPpSTDRtNs3iJv6YUDY+PnL
 b5WNiBJUUm5uQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6523053392;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:41 +0530
Subject: [PATCH 4/6] mailbox: mtk-gpueb: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-gpu-v1-4-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=3168;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=iDmisQeiXWLifq/jrq6m39QoUlzNlyvPAJjbTthlDho=;
 b=MJcxmqJXduKTk0nYkMEr5MSZDTtSBBHLuVOdUjln3q23WVG3Il1ZT8jH9UmaHVqtuUHXjNmc+
 L8O/K1UXtVbB/eI3muzRzWA3aynB8gIxL16/SrCOYKDl0UM7unuI7qD
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the GPUEB mailbox of the MT6983 (Dimensity 9000), with the channel
layout of its firmware. Its clock isn't controlled by the kernel, so make
the clock optional.

The GPU power domain waits for GPUEB replies in the noirq suspend and
resume phases: keep the interrupt enabled during suspend on MT6983.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-gpueb-mailbox.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
index cb5d830f760a..34d229ef5746 100644
--- a/drivers/mailbox/mtk-gpueb-mailbox.c
+++ b/drivers/mailbox/mtk-gpueb-mailbox.c
@@ -75,6 +75,7 @@ struct mtk_gpueb_mbox_chan_desc {
 };
 
 struct mtk_gpueb_mbox_variant {
+	bool irq_no_suspend;
 	const u8 num_channels;
 	const struct mtk_gpueb_mbox_chan_desc channels[] __counted_by(num_channels);
 };
@@ -150,6 +151,7 @@ static int mtk_gpueb_mbox_send_data(struct mbox_chan *chan, void *data)
 static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
 {
 	struct mtk_gpueb_mbox_chan *ch = chan->con_priv;
+	unsigned long irq_flags = IRQF_SHARED | IRQF_ONESHOT;
 	int ret;
 
 	atomic_set(&ch->rx_status, 0);
@@ -163,8 +165,12 @@ static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
 
 	writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
 
+	/* The GPU power domain waits for GPUEB replies in the noirq phases. */
+	if (ch->ebm->v->irq_no_suspend)
+		irq_flags |= IRQF_NO_SUSPEND;
+
 	ret = devm_request_threaded_irq(ch->ebm->dev, ch->ebm->irq, mtk_gpueb_mbox_isr,
-					mtk_gpueb_mbox_thread, IRQF_SHARED | IRQF_ONESHOT,
+					mtk_gpueb_mbox_thread, irq_flags,
 					ch->full_name, ch);
 	if (ret) {
 		dev_err(ch->ebm->dev, "Failed to request IRQ: %pe\n",
@@ -224,7 +230,7 @@ static int mtk_gpueb_mbox_probe(struct platform_device *pdev)
 	if (ebm->irq < 0)
 		return ebm->irq;
 
-	ebm->clk = devm_clk_get_prepared(ebm->dev, NULL);
+	ebm->clk = devm_clk_get_optional_prepared(ebm->dev, NULL);
 	if (IS_ERR(ebm->clk))
 		return dev_err_probe(ebm->dev, PTR_ERR(ebm->clk),
 				     "Failed to get 'eb' clock\n");
@@ -298,7 +304,23 @@ static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt8196 = {
 	},
 };
 
+static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt6983 = {
+	.irq_no_suspend = true,
+	.num_channels = 8,
+	.channels = {
+		{ "fast-dvfs-event", 0, 0x0000, 16, 0x00ac, 16 },
+		{ "gpufreq",         1, 0x0010, 32, 0x00bc, 32 },
+		{ "sleep",           2, 0x0030, 12, 0x00dc,  4 },
+		{ "timer",           3, 0x003c, 12, 0x00e0,  4 },
+		{ "fhctl",           4, 0x0048, 36, 0x00e4,  4 },
+		{ "ccf",             5, 0x006c, 16, 0x00e8, 16 },
+		{ "gpumpu",          6, 0x007c, 24, 0x00f8,  4 },
+		{ "fast-dvfs",       7, 0x0094, 24, 0x00fc, 24 },
+	},
+};
+
 static const struct of_device_id mtk_gpueb_mbox_of_ids[] = {
+	{ .compatible = "mediatek,mt6983-gpueb-mbox", .data = &mtk_gpueb_mbox_mt6983 },
 	{ .compatible = "mediatek,mt8196-gpueb-mbox", .data = &mtk_gpueb_mbox_mt8196 },
 	{ /* Sentinel */ }
 };

-- 
2.56.1


