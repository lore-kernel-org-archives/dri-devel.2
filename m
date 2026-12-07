Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8A9606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jdO9Qr/y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA17F10FC05;
	Tue,  8 Dec 2026 15:44:07 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F128410E812
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796643154; bh=iin8X0f9RtHXh7jWWu3+SsnmlhC8hLNCSvmMztpYLvE=;
 h=From:To:Cc:Subject:Date;
 b=jdO9Qr/yf/7d0YjsZ62+q3OMR7y5SHmjY06slBH57v84c66bKxHRgmb1Sz7g5f2xX
 V0RWj5vcqaDZWYiW1ifrDJ63RMMfRmvLebKA0c7O5Faqxux+UcE3baUxBFQr8Od3dI
 dseiG3yEA51zUMWSOaBKHWAggBhB4tYDsft6W6vY=
Received: from server36.. ([2001:da8:b000:6213:1c03:1aed:73fd:be80])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id 82015CD7; Mon, 07 Dec 2026 19:32:32 +0800
X-QQ-mid: xmsmtpt1796643152tb1gsm8yl
Message-ID: <tencent_FADC9C4AD2E448C6FF5D2D17F4FBA13EF509@qq.com>
X-QQ-XMAILINFO: Mu/Y/wNdJF3zRKlBrfoflmRIYfJL+TvOvzTFFr08P98uRFI/LZyACMWUZ/R8Uj
 iKyO+s1fso5J9ouO3e8tJTE62EXQ/v4K3t0z2M7UhlYoIOjXorr2MapJeujGlKpkhAOTODmIf8TT
 WkgsTIIa/hJ33J64g75yUIYkQaZENkSuHUkQ7iHQuqOHa319uvMk83npqq5SDbcXUmMOcZiSngcg
 IGuzEFqOtA0IT/A2ZNjspN+8tdksnMX66vZ/MNK8G3+wvVzU5ljTgQOmHtdedpIs9kd8Pl+PckQ5
 2/RveLSJKAFd10JHTWG39bmnazLvLq/zizCb8ZcIvJMZsiCn3vUU/m+GDzzQn7K+abS77yDWCy50
 ZZmMqkzrYaAQnAj9W0vNjPIqYmKhouCvAjh1i0fl6g9QykPIuBmx8aNwWbv3MNFKNcOp6+zzjCOA
 R2dnXUfm13ggvSulA5QlT7OPHhrczuz6U/J6CBriJssMvNPFICxFVBqL0xRDFe2OQwjFGcWXPplw
 al0fE2aPBULgvYHBofuA9OhvB2565rOSJ6O+j2DAX7dLf0C6BpnQLvhxoVF2XkoxfiDlQXPNEibd
 idlv3Rn4aTLcc5BDSXAkeZQwgrWwFrel5X+gJjU0WkFCJRMfFQ44Iga0JsKb6V7swAGey19AkfNz
 muKF1oijhQsO14guGWLDPjhR4YjmGEfh1l+clp3QQmh58Eh7uS2Kqa+KXz9hyXVTxZQQMvyfyxCz
 1NADN0U1no9H2cM7vZnfrLS6g7nVxV5yrqpjDVtmTKue1m7aW1379TQN8UKyHQQKiloFC3uonurk
 XTb+FGrrD2NZkKZBHDeMF3zoNZKz+AN6PdNnl9310JqsRp0nvKg1ua1ptWLbmRkYnuRNC3ZpnK23
 CaOp8+wmDOCaWcDznYWGey/Zvu3OMdLG+3htyB3cLatDIx0nwf4sr0CEFlxfR3CU0r2UKwyMZSWK
 RKOgw59yna0V40ORtfxZxW4m/0fnYWYo4fML3/gteRxU9766x4UhLN1xWwZkSeHfaxY87AOZhSWE
 hNozL4iNL3rrekhGw20pYrKwrFZ6KFTyCnIlNM3tvvDqQCK/uHZYmycdqVyL+pfBQlkfVg92045k
 XcgdwG
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Syh-Xiong <1850029304@qq.com>
To: tomi.valkeinen@ideasonboard.com,
	maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] drm/omapdrm: Handle NULL dereference in omap_irq_wait_init()
Date: Mon,  7 Dec 2026 19:32:29 +0800
X-OQ-MSGID: <20261207113229.795367-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kzalloc_obj() may return a NULL pointer to wait, causing NULL pointer
dereferences of wait->irqmask and wait->count. The only caller,
omap_crtc_set_enabled(), then passes the pointer to omap_irq_wait(),
which dereferences wait->wq again.

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/gpu/drm/omapdrm/omap_crtc.c | 12 ++++++++----
 drivers/gpu/drm/omapdrm/omap_irq.c  |  2 ++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/omapdrm/omap_crtc.c b/drivers/gpu/drm/omapdrm/omap_crtc.c
index a9f6a76ebb5e..8691acdbbed9 100644
--- a/drivers/gpu/drm/omapdrm/omap_crtc.c
+++ b/drivers/gpu/drm/omapdrm/omap_crtc.c
@@ -166,10 +166,14 @@ void omap_crtc_set_enabled(struct drm_crtc *crtc, bool enable)
 	dispc_mgr_enable(priv->dispc, channel, enable);
 	omap_crtc->enabled = enable;
 
-	ret = omap_irq_wait(dev, wait, msecs_to_jiffies(100));
-	if (ret) {
-		dev_err(dev->dev, "%s: timeout waiting for %s\n",
-				omap_crtc->name, enable ? "enable" : "disable");
+	if (!wait)
+		dev_warn(dev->dev, "failed to allocate wait object.\n");
+	else {
+		ret = omap_irq_wait(dev, wait, msecs_to_jiffies(100));
+		if (ret) {
+			dev_err(dev->dev, "%s: timeout waiting for %s\n",
+					omap_crtc->name, enable ? "enable" : "disable");
+		}
 	}
 
 	if (omap_crtc->channel == OMAP_DSS_CHANNEL_DIGIT) {
diff --git a/drivers/gpu/drm/omapdrm/omap_irq.c b/drivers/gpu/drm/omapdrm/omap_irq.c
index d0f895c43ee4..1dfef2733647 100644
--- a/drivers/gpu/drm/omapdrm/omap_irq.c
+++ b/drivers/gpu/drm/omapdrm/omap_irq.c
@@ -45,6 +45,8 @@ struct omap_irq_wait * omap_irq_wait_init(struct drm_device *dev,
 	struct omap_drm_private *priv = dev->dev_private;
 	struct omap_irq_wait *wait = kzalloc_obj(*wait);
 	unsigned long flags;
+	if (!wait)
+		return NULL;
 
 	init_waitqueue_head(&wait->wq);
 	wait->irqmask = irqmask;
-- 
2.34.1

