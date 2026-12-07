Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BED606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbbP4xHS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BEED10E707;
	Mon,  7 Dec 2026 10:55:07 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 622C210E50C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:55:01 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so345630b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796640901; x=1797245701; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xY3jFcUc2+AAZOoEVWh6dMTjhTvrUATKqgb02PL9fM0=;
 b=gbbP4xHSdrMrWMV3ECR6DnpOt/9Y2+n2zPd/hOlwp6B50BLMDIQAmJJGOXfAjF6soM
 Wa7ZO7lCw8zjtX2egIR+VwImkdku5HJXwBVs/vOUC5AudC+Pzo2FgKAOcRDdNwd5D0fo
 cpRbjE6MDNBvag9kl7YLqPZ8DMUFdC6FhPAAec/jadOCF2rBZkCbO+5aNRdqJucKEXy/
 6clDmsaOaNRiLl5o3HTU6G2u0wRu0Pfjj5RYIF3a19DWUP4/+rvlclqtAK9b1kVrgTqw
 Ci/F8shsZW1mtPDa/7GPLTLoQG4N/Eq3TQl27dMNfb/ceKxOg/KEty+Kn2hnGDL3e+sQ
 62Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796640901; x=1797245701;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xY3jFcUc2+AAZOoEVWh6dMTjhTvrUATKqgb02PL9fM0=;
 b=vlSQx/WvptCORU1rlwK7KyoUfGUh3MBvCEcOXwfKcD/D5uD3rYL6As2IHArUkO4Gc+
 98MTMcMZ3E9I6uUzX1lPhzwrvmC5nwsaS1wYM6gLMwOBvz604FJ3ApUjwLvk8sVaX+Mi
 i4MIjXRXZ90YLrhBqOfZZSQADsT+LYY0MINZntrrXfCsVMfEQlfPxy3V5LGAe4Qvf6sj
 6jRGfjYBVCqXSJMPxpJTId5P4Mv6PX1HDslOc4JU2GWikbQ0gRMlT7i/r3iIKer9hXoN
 1XS84IlaG4jM4J0LQJyUODyTWGPCLo0Fva4JS4CfqpV8QUJs9VhewtqhfklgYMGCrvBY
 psbA==
X-Forwarded-Encrypted: i=1;
 AL+hErEBUoAJ5G2Is7OzyhOTQhU8AW/5Mn3MQ5Q7OTebicaC0BMDCvDvvzCuQyIgNIrjQrAePSRLK+wZHRQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8pXDDUAnELFpZN6aZpuQO0r1IvBrTFEJl31bgRvGo3USFpEBL
 TDdeqvfmNEM+/noNbkHKRPE5XNQe+P+FmU15JzEChzjaXEMLHMkKgUn+
X-Gm-Gg: AZFdTZevkF5oDTQsoA1A3KLeK0WyVGZXm7Nxa1+Z6HNqyPV4O/8YnHZj4MBeWoSNP2f
 ggoMR4tuokrO7VzMN5UiAE9HSN4Q+GvBfQkmMXUU2KFcnPdQFS8ERq42E4vlsxbV6Sp7Mjo2ixe
 cyo9GPcDQ9ol1swwxSwcbu5TSFGbTSxUbQDYL7qHiFAx9AL6zffa60R8YQ0q4jc+l95D5cdMnz3
 XHSaNWwilKPpgIi9EWu+2bvfDyIpMAmGrCgBxE1wbu3KNYX/59j4dc6gBJB2bYHCwL6xVP+g0tn
 BjnIYn38/nn/z9RzNuRNRwZ9u1Rg4P89MMtFwo8y5WL6Z5DQM7Qf/Dtu2uZAPSzeNpAhj2+7TRG
 hWg1pRZV6laS/AHX7C3YyfHOjQjuoLhyillQ0EJqL5UVKOnm/Y45OS4pBsrZL+TUE4qkiVKrpBm
 sYqMWH5KE5Km1we1cc1KE37B67zZwx4fo4u3pFF+AJ5K4iQ5kvzWkE0M2GeRnhL98S8nz5JadHk
 ujxpKl7uH3ls0NWGEFqCzContbarle9ApCjwUAPCHwcE7vMXW2Cy7r914zumDurTxyDWhPrrvUh
 MyCyZDmBDIJFXrzmFShA3ovgv2EbPJZwDL31TXWB3SZ2pMkviOq2VWNrx38d6rc9NFgfUP0hEAu
 yrc/92g0CC+SjfhOVKlYaMmgkIS/ZnJXDxErkB9/JsOp7rq0=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id
 98e67ed59e1d1-3b5e060703bmr8506693a91.31.1796640900793; 
 Mon, 07 Dec 2026 02:55:00 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm21823432a91.11.2026.12.07.02.54.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:55:00 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sam Ravnborg <sam@ravnborg.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/bridge: lt9611uxc: enable IRQ only after
 drm_bridge_add()
Date: Mon,  7 Dec 2026 18:54:52 +0800
Message-Id: <20261207105452.2827244-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lt9611uxc_probe() requests and auto-enables client->irq before calling
drm_bridge_add().  Since bridge->hpd_mutex is only initialized in
drm_bridge_add(), an early interrupt can schedule lt9611uxc_hpd_work()
and hit an uninitialized mutex in drm_bridge_hpd_notify().

Request the IRQ with IRQF_NO_AUTOEN, then enable it right after
drm_bridge_add() and before attaching the DSI host(s).  Enabling before
lt9611uxc_attach_dsi() is important because devm_mipi_dsi_attach() can
synchronously bind the DRM device (for example via Qualcomm MSM
component_add()) and call lt9611uxc_bridge_edid_read() ->
lt9611uxc_wait_for_edid() during probe.  If DSI attachment fails later,
err_remove_bridge already calls free_irq() and cancel_work_sync() before
drm_bridge_remove().

Because the IRQ is falling-edge triggered and some interrupt controllers
drop edges while masked, split the status read/clear logic into
lt9611uxc_process_irq() and call it once right after enable_irq().  This
drains any HPD or EDID event latched in 0xb022 before DSI attach runs
and updates cached edid_read/hdmi_connected; both paths serialize under
lt9611uxc_lock() and only clear 0xb022 when non-zero.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Move enable_irq() and lt9611uxc_process_irq() to right after
  drm_bridge_add() (before lt9611uxc_attach_dsi()), rather than at the
  end of lt9611uxc_probe().  Sashiko review noted that
  devm_mipi_dsi_attach() can synchronously bind the DRM device and call
  lt9611uxc_bridge_edid_read() -> lt9611uxc_wait_for_edid(), which would
  time out if the IRQ were still masked.
- Link to v1: https://lore.kernel.org/all/20261207071227.2606341-1-shunsheng1218@gmail.com/
- Link to Sashiko review: https://lore.kernel.org/all/sashiko-outbox-253490@kernel.org/

Compile-tested with W=1 on x86_64 and arm64; applies cleanly to
drm-misc-fixes and drm-misc-next.  No physical LT9611UXC hardware is
available; verified in x86_64 QEMU (KASAN + lockdep + DEBUG_MUTEXES)
against real drm_bridge and genirq with mocked ocm_lock and 0xb022/0xb023
state, including a synchronous DSI-attach EDID read (times out 500 ms on
v1; returns immediately on v2) and live-IRQ DSI0/DSI1 attach failure
unwind (0 warnings/panics).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index b3bb7f2cebb3b..b2d7d723ffd07 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -132,9 +132,8 @@ static void lt9611uxc_unlock(struct lt9611uxc *lt9611uxc)
 	mutex_unlock(&lt9611uxc->ocm_lock);
 }
 
-static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+static void lt9611uxc_process_irq(struct lt9611uxc *lt9611uxc)
 {
-	struct lt9611uxc *lt9611uxc = dev_id;
 	unsigned int irq_status = 0;
 	unsigned int hpd_status = 0;
 
@@ -156,6 +155,11 @@ static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
 	}
 
 	lt9611uxc_unlock(lt9611uxc);
+}
+
+static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+{
+	lt9611uxc_process_irq(dev_id);
 
 	return IRQ_HANDLED;
 }
@@ -827,7 +831,8 @@ static int lt9611uxc_probe(struct i2c_client *client)
 
 	ret = request_threaded_irq(client->irq, NULL,
 				   lt9611uxc_irq_thread_handler,
-				   IRQF_ONESHOT, "lt9611uxc", lt9611uxc);
+				   IRQF_ONESHOT | IRQF_NO_AUTOEN,
+				   "lt9611uxc", lt9611uxc);
 	if (ret) {
 		dev_err(dev, "failed to request irq\n");
 		goto err_disable_regulators;
@@ -849,6 +854,9 @@ static int lt9611uxc_probe(struct i2c_client *client)
 
 	drm_bridge_add(&lt9611uxc->bridge);
 
+	enable_irq(client->irq);
+	lt9611uxc_process_irq(lt9611uxc);
+
 	/* Attach primary DSI */
 	lt9611uxc->dsi0 = lt9611uxc_attach_dsi(lt9611uxc, lt9611uxc->dsi0_node);
 	if (IS_ERR(lt9611uxc->dsi0)) {
-- 
2.34.1

