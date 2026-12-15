Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8A2606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVEsHcPA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63AB610E1B3;
	Tue, 15 Dec 2026 09:10:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA2210E1B3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:10:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A51A3432E6;
 Tue, 15 Dec 2026 09:10:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797325852;
 b=YQ8j6AFLJN8Q7Ndyoy3aiBdK2c1H7Gusrmc42jZ+VhMD1qjFoLWwcnXuoLQn6tUC/vWn
 wNcS8VACezSlgvwL/sN2bA4eUBEAEjHrk+Uq3QS9UsseK7l/FhuLEijw6vBuU5n2Iqi3r
 SJVzODd+kWS5Mt+XbIkaL+E24bysDTSHP2wDleGUq+4XMCSHlwnCQVlZ9AB8BGAtR62n8
 1GoI5iQdW3H/qSiskr8scCT+2Km5TDNbPiaXMEAt4AxmPmThNJ3ZETTtM/vqt0D1d9iHW
 nSmxGIt9aAWDVu4fjxUE7aYSE2hTmBhhbmx9a4LmphbBHTkSf5yslsF5itysOtVLObA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797325852;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iG+DOdFTPBaaS5hp7QOYAcdNp9ngu6IuJ5z+vMLO5xk=;
 b=wn+pxBGOCj+qryUCSAmFgzhrE+J0mS85tJFtKEUimcwLwBHMKeQIxkjgSt6XHBjCAZA9
 8JVgZiujry9bQInYsL8pP2jPW7m5txlCteHH6nTavWgh7cStDmRt+Hj9CMWAiQrBfPgOy
 HzndkNGuDbRYtg2JPnbpBIBCloMRpzVEb1qsw3X+63jlmax+TWbbtuEh6zOjYoFu9/CGc
 L24uywpbRrHowbhTPL9Ue6DulvbwyPIpMBPcIBYR7UYyBk39uq7+RcoSxsRujTv0NQrxB
 eXaIL76BHB/WaRkHh/bLwm/WYfTfsE2NIc3mvP3+asvA1/0LYLp4TSHaqmuaWNWXi1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0366F1F01566;
 Tue, 15 Dec 2026 09:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797325852;
 bh=iG+DOdFTPBaaS5hp7QOYAcdNp9ngu6IuJ5z+vMLO5xk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GVEsHcPAQvN7Vxu9ONgfa/ay2GBikq3FJqQ/nCFH6FPmq3aO9FykgIWw1LWm+Gk9S
 HV644hDLbbysUs3mUSDHs4e7/IQ7rTC6OKUHrIXGwx1EIYzGCrThC59+cQVphfflZX
 CyjtlLtvUnyewZxv0wRDfaylseDGGuX+NWHraFjVu7iUGe8oD2nbwKcb9hW5q6fxI+
 ligYXjGSvV8SzxzvjMfxOUlFSP4BMmF0ReztC0luu2zikiSLHR4V6HSCXXZGH8KhEJ
 NhpbTLNg6IHwC54rImsmuUD3mZsRMDRnqKdNLxARzoQkmSo28ssO5GRo2WBDyY2qPv
 XeySsRQVYhTFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 817785405A;
 Tue, 15 Dec 2026 09:10:51 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 12:10:48 +0300
Subject: [PATCH 1/2] drm/mediatek: ovl: Disable the interrupt at probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mtk-drm-probe-order-v1-1-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
In-Reply-To: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797325850; l=1936;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=3LS+vOkmZg0bRQ6qKfdLa5CRjSrcCITN4J2SQ8vyTKg=;
 b=D6oVpjBmhgK+jVvYvaDOIw4nHfI0hz/t1sTQpB3EPuvLRiVCTIqRoRmnbGburTm89eNZqqf2v
 Po5Nra/+BG+AB4IEq8WU5DUmDlsri1gqd//uJhY4hAUwxB2fGJbDyey
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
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
Reply-To: karpacho8@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Karp Arabachyan <karpacho8@gmail.com>

mtk_crtc_create() registers mtk_crtc_ddp_irq() as the vblank callback
of its components before it initializes the crtc, and the crtc gets
its state only later, at the mode config reset. From then on the OVL
interrupt handler calls the callback whenever the frame done interrupt
fires, but the OVL driver leaves the interrupt as it found it until
vblank is first enabled.

A bootloader that keeps a splash screen up may leave the interrupt
enabled, as the one of the Samsung Galaxy A13 (MT6768) does. A frame
done interrupt during the bind then reaches mtk_crtc_ddp_irq() before
the crtc is initialized, which dereferences crtc->dev while it is
still NULL.

Disable and clear the interrupt at probe, as the RDMA driver does.
mtk_ovl_enable_vblank() enables it when DRM turns vblank on.

Fixes: b74d921b900b ("drm/mediatek: Add vblank register/unregister callback functions")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
 drivers/gpu/drm/mediatek/mtk_disp_ovl.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
index efa19d02c..eab5013b2 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
@@ -637,6 +637,14 @@ static int mtk_disp_ovl_probe(struct platform_device *pdev)
 	priv->data = of_device_get_match_data(dev);
 	platform_set_drvdata(pdev, priv);
 
+	/*
+	 * Disable and clear pending interrupts: the vblank callback is
+	 * registered when the crtc is created, before it has a state, and a
+	 * bootloader showing a splash screen may have left the interrupt on.
+	 */
+	writel(0x0, priv->regs + DISP_REG_OVL_INTEN);
+	writel(0x0, priv->regs + DISP_REG_OVL_INTSTA);
+
 	ret = devm_request_irq(dev, irq, mtk_disp_ovl_irq_handler,
 			       IRQF_TRIGGER_NONE, dev_name(dev), priv);
 	if (ret < 0)

-- 
2.53.0


