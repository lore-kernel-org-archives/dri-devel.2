Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF4B606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0P5atp6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C89D10EDF8;
	Fri, 11 Dec 2026 02:13:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD5BC10EDF8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:13:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E7C4B61103;
 Fri, 11 Dec 2026 02:13:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796955219;
 b=e9OnHlB/bCutsstnxxeeqYDUuNNZR5H1yMZLsLdPtPtw67iwhKhPvBYsdloHktYVBmpk
 LxlYn5pHIZiXbzmcQXQufwgpahpbd4ynt0d6nfhKVWhZEtic6NpY6dlsRZ/TwaLtXWHFS
 NuCTJgh63gQzP0mniSdK3cuk0uSxKa7gsj+P2ftcwnCdc4xFZn2WaQwbUQFgwyC2I0N4B
 RWW1DQySNbj2oP+PrbPv2TCWRLhYrND6RXDjCnktPVi6/MpE5SZe44adb7OIJ3zXctnZ9
 iiuEwHk1r+/RB/8F/Fu3JWPJK3tgkkovPwoKf09ZBPe3E/F1454t2z5vxTSAnwH0iKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796955219;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=WBBOD6sFSY1MF82R4lj4JAeImskF6BMDnLdM019M3h8=;
 b=GnuM9QsG0Pw4+EtUnre0X+4Bw2bbvYPXuex8IS1CWp/qPnqHD9gXwm9t4KZx2M3xdvaG
 NRj4LfTwVs852KNNd5u8ZrsVzOyqKwyJMWtC6TFkN2EjXmmPk9wJUSFoaq5CXy5owr1pg
 thOCm8yi9G4yZxteIfbtxdNd1G+GRRi1t65aARLS3VezTREE+m8GXC3FdUY3iCKpDwhSz
 /0daRQuDZKAJoO0xWoi1gdjfoCU1gwVufNvOB12PoCKQH7breK5P/Fh66SeVoSfY5jY2V
 CZxLYDXX134oOwiSJGrYGz1X0Ey2pUOS6skl4lPSBNiklaYHH+XBxoueQldCoQ8CHrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 188841F0092B;
 Fri, 11 Dec 2026 02:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955219;
 bh=WBBOD6sFSY1MF82R4lj4JAeImskF6BMDnLdM019M3h8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=F0P5atp64NbP2x+csv69DvwjxMPGAVW80afm7bKhosA0bDP2SYsItevIMrq2ygcHY
 3iHAW67u3jsr/7aUC8CBJ/4EwF7YbrbA4uRbpiA4JWAsRF+KQZIJixqlnbYBFn1eV3
 WPbdgVEH/+PPQtRkyQfS07Ul3JWFDdcdxBepxZXUtzZkannf20KIcoU33lxdq7/SFS
 f+zKA+7thP40/KiHXBabsxj4yx2vOGN4kijrm7bE4mlqyFhfxDIW8dkjifdShzZap4
 QpzwrFZWDU/kbKSvmuyQWBwnL4yRoU9W+v/I6O/Tg1LLyNLLAA8I54aIkSiBR20Chi
 wNlq1VCJiQL7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A067252431;
 Fri, 11 Dec 2026 02:13:38 +0000 (UTC)
From: Hank Liou via B4 Relay <devnull+hank.liou.mediatek.com@kernel.org>
Date: Fri, 11 Dec 2026 10:13:38 +0800
Subject: [PATCH v2] drm/mediatek: dp: Order bridge detach before remove
 with a device link
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mtk-dp-hpd-irq-v2-1-5c5ea04bd70c@mediatek.com>
X-B4-Tracking: v=1; b=H4sIAFFcG2sC/3XMQQ6CMBCF4auQWTumLbFUV97DsAA6tRNSwJY0G
 sLdrexd/i953waJIlOCW7VBpMyJ56mEOlUw+G56ErItDUooLaXSGNYR7YJ+scjxhRc3mF67RpE
 mKKclkuP3AT7a0p7TOsfP4Wf5W/9SWaJE0Rut66sRTa3ugSx3K43nYQ7Q7vv+BZQr7havAAAA
X-Change-ID: 20261126-mtk-dp-hpd-irq-5fc8b6f72e6e
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 CK Hu <ck.hu@mediatek.com>, Jitao Shi <jitao.shi@mediatek.com>, 
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Hank Liou <hank.liou@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796955217; l=2684;
 i=hank.liou@mediatek.com; s=20261126; h=from:subject:message-id;
 bh=VGRPbb0OLS0d/Psg8Uw6zSxehT+3JVjT3RiyQHtyzM8=;
 b=Ym0yIYb3QaRQ32vrQG73RpfubaSm+eL4p5YTBg8F/UxwPOvuA73+X9aoFBNiO/YJoOkU9xPiT
 3jh9R4dyk+0CEEhBOc2UZoHHbdYUixGet/o8AnLUw70szBwX+VrtGA3
X-Developer-Key: i=hank.liou@mediatek.com; a=ed25519;
 pk=oQN2zU+HMrJQgqX4bhL5CVRrBmac4amZ/53yK20L/6M=
X-Endpoint-Received: by B4 Relay for hank.liou@mediatek.com/20261126 with
 auth_id=1646
X-Original-From: Hank Liou <hank.liou@mediatek.com>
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
Reply-To: hank.liou@mediatek.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hank Liou <hank.liou@mediatek.com>

mtk_dp_remove() cancels debounce_timer while the HPD IRQ that re-arms
it stays enabled until devres frees it, so an HPD edge after the
cancellation can re-arm the timer and let it fire after struct mtk_dp
is freed.

.detach already disables the HPD IRQ. Add a device link in .attach so
the DRM device is unbound first and .detach runs before .remove, and
cancel the timer in .detach once the IRQ is disabled.

Fixes: 4652e95e7ea6 ("drm/mediatek: dp: Add hpd debounce")
Signed-off-by: Hank Liou <hank.liou@mediatek.com>
---
Make .detach run before .remove with a device link, and cancel the debounce timer in .detach.

Tested on an MT8188 Chromebook (Ciri) with a ChromeOS 6.1 backport:
- unbinding the DP device runs .detach before .remove (checked with ftrace)
- after .detach, replugging the monitor leaves the HPD interrupt count unchanged
- suspend/resume (5 cycles) and monitor hotplug work as before
---
Changes in v2:
- Add a device link between the DRM device and mtk_dp in .attach so .detach runs before .remove.
- Cancel the debounce timer in .detach after the HPD IRQ is disabled.
- Drop the v1 change in mtk_dp_remove(), now covered by .detach.
- Take the device link before the HPD IRQ is enabled in .attach, which keeps the error path simple.
- Link to v1: https://lore.kernel.org/r/20261126-mtk-dp-hpd-irq-v1-1-0b8663980732@mediatek.com
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 974c4fff6f..7730d91869 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2329,6 +2329,17 @@ static int mtk_dp_bridge_attach(struct drm_bridge *bridge,
 		return ret;
 	}
 
+	/*
+	 * The DRM device uses this bridge until drm_encoder_cleanup() calls
+	 * .detach. Make it a consumer so it is always unbound before us and
+	 * .detach runs before .remove.
+	 */
+	if (!device_link_add(bridge->dev->dev, mtk_dp->dev,
+			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		ret = -EINVAL;
+		goto err_aux_register;
+	}
+
 	ret = mtk_dp_poweron(mtk_dp);
 	if (ret)
 		goto err_aux_register;
@@ -2367,6 +2378,7 @@ static void mtk_dp_bridge_detach(struct drm_bridge *bridge)
 	if (mtk_dp->bridge.type != DRM_MODE_CONNECTOR_eDP) {
 		mtk_dp_hwirq_enable(mtk_dp, false);
 		disable_irq(mtk_dp->irq);
+		timer_delete_sync(&mtk_dp->debounce_timer);
 	}
 	mtk_dp->drm_dev = NULL;
 	mtk_dp_poweroff(mtk_dp);

---
base-commit: ebb7a8dc1e74c705daffe11c2faf38ec2628f838
change-id: 20261126-mtk-dp-hpd-irq-5fc8b6f72e6e

Best regards,
-- 
Hank Liou <hank.liou@mediatek.com>


