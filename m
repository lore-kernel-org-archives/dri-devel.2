Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD20606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=a51OB12j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50D6E10E58A;
	Sat, 12 Dec 2026 13:53:58 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C03010E528
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:53:47 +0000 (UTC)
Received: from [127.0.1.1] (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70afe3835;
 Sat, 12 Dec 2026 21:53:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:44 +0800
Subject: [PATCH v2] drm/meson: dw-hdmi: fix NULL deref in HPD thread
 handler during bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b149-v2-v2-1-e64335963b8e@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAOdRHWsC/z3MQQqDMBCF4avIrJvgTLSarnqP4kLjWEMhSmJEE
 e/e1EWX/+PxHRDYWw7wyA7wvNpgJ5eCbhmYsXVvFrZPDZTTHQlJdFhosZKoyq7Dth60MRrSe/Y
 82O2SXk3q0YZl8vsFr/hb/0ZeqRoLqVAVpSaBYo+tG+Jm+RmWKOdPlNxHaRw053l+AQl9BoyjA
 AAA
In-Reply-To: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
To: neil.armstrong@linaro.org
Cc: airlied@gmail.com, khilman@baylibre.com, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, tzimmermann@suse.de, 
 maarten.lankhorst@linux.intel.com, simona@ffwll.ch, jonas@kwiboo.se, 
 martin.blumenstingl@googlemail.com, mripard@kernel.org, 
 jbrunet@baylibre.com, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87f27b03a1kunmfb6ed20b11e126
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSExJVh9PGkJDQ0lCHUlIGVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=a51OB12jLnuZ388a2JzxWMYNeLyh5TTKasPwjfJVk/UFeyeFO+/HVt7BEBFqx3iO8/wDzMl4II3aCmMlx/Jv3w0vS8ZQin3sXzB3UZDlzNJ4FhFpqZOTKiQxlRpDF3EKgHdkiDRZebRSoNhXtvyDMeClVzhjyczQjx59VikzrF4=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=sqhkXgeGEt784NnbkJWTxchog4b/knS1E0nwhX0wzwc=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_hdmi_top_thread_irq() consumes meson_dw_hdmi->hdmi and
meson_dw_hdmi->bridge without checking them, but the handler is
runnable long before either is assigned: devm_request_threaded_irq()
in meson_dw_hdmi_bind() publishes it, while ->hdmi is only set by
dw_hdmi_probe() and ->bridge by of_drm_find_and_get_bridge() at the
end of bind(). bridge->dev is set later still, by drm_bridge_attach()
when the encoder attaches, so it is NULL even after ->bridge itself
is valid.

An HPD event latched inside that window wakes the thread and it
dereferences NULL. HPD interrupts are unmasked inside dw_hdmi_probe(),
and the line is requested IRQF_SHARED, so any other device on the line
can also raise it. dw_hdmi_setup_rx_sense() then takes a mutex at
NULL + offsetof(struct dw_hdmi, mutex), and drm_helper_hpd_irq_event()
reads dev->mode_config.poll_enabled at NULL + 0x870; both are oopses.

Seen on Linux 7.4-rc6 (KASAN + LOCKDEP) under QEMU, driver unmodified,
after an interrupt raised inside the window:

  BUG: KASAN: user-memory-access in __mutex_lock+0x104/0x1510
  Read of size 8 at addr 00000000000012a0 by task irq/4-dw_hdmi_t/84

  Call Trace:
   <TASK>
   __mutex_lock+0x104/0x1510
   dw_hdmi_setup_rx_sense+0x37/0x130 [meson_b149]
   dw_hdmi_top_thread_irq+0xba/0xf0 [meson_b149]
   irq_thread_fn+0x45/0xb0
   irq_thread+0x28f/0x4b0
   kthread+0x1dc/0x220
   ret_from_fork+0x3ca/0x530
   </TASK>

Return early from dw_hdmi_top_thread_irq() until ->hdmi, ->bridge and
->bridge->dev are all in place. HPD edges arriving before bind
completes are dropped, the same way the Synopsys driver keeps its own
HPD handler out until hdmi->bridge.dev is set. A separately posted
guard on ->bridge alone does not cover the bridge->dev == NULL crash.

The three pointers are loaded once into locals with READ_ONCE() and
the handler works on those snapshots only. dw_hdmi_setup_rx_sense()
sleeps, so re-reading ->bridge->dev afterwards could observe the NULL
that drm_bridge_attach() stores when the attach callback returns
-EPROBE_DEFER, and drm_helper_hpd_irq_event() would oops on it. The
READ_ONCE() also marks the load side of the fields that
meson_dw_hdmi_bind(), drm_bridge_attach() and drm_bridge_detach()
update with plain stores.

Fixes: c32048d9e93a ("drm/bridge/synopsys: dw-hdmi: fix dw_hdmi_setup_rx_sense")
Fixes: e67f6037ae1b ("drm/meson: split out encoder from meson_dw_hdmi")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Read dw_hdmi->hdmi and dw_hdmi->bridge once with READ_ONCE(), sample
  bridge->dev before dw_hdmi_setup_rx_sense() and use only those snapshots
  afterwards, so an attach rollback that clears bridge->dev cannot reach
  drm_helper_hpd_irq_event().
- Add the Fixes: tag for e67f6037ae1b, which introduced the bridge->dev
  dereference in the handler.

Link to v1: https://lore.kernel.org/r/20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn

Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP) with the driver built
out-of-tree from unmodified sources and the window held open by a 3000 ms
kretprobe right after devm_request_threaded_irq() in the bind path: the
unmodified driver crashed in 3/3 widened runs, and two further runs crashed
at drm_helper_hpd_irq_event() when ->bridge->dev was still NULL, one of
them without widening; with only the v1 change applied the same procedure
completed bind() with no report. v2 compile-tested with default and W=1;
v2 runtime negative control was not rerun.

A reproducer is available privately on request.
---
 drivers/gpu/drm/meson/meson_dw_hdmi.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
index eb33c70f29c3..795d19f43613 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -515,6 +515,9 @@ static irqreturn_t dw_hdmi_top_irq(int irq, void *dev_id)
 static irqreturn_t dw_hdmi_top_thread_irq(int irq, void *dev_id)
 {
 	struct meson_dw_hdmi *dw_hdmi = dev_id;
+	struct drm_bridge *bridge;
+	struct drm_device *drm;
+	struct dw_hdmi *hdmi;
 	u32 stat = dw_hdmi->irq_stat;
 
 	/* HPD Events */
@@ -524,11 +527,19 @@ static irqreturn_t dw_hdmi_top_thread_irq(int irq, void *dev_id)
 		if (stat & HDMITX_TOP_INTR_HPD_RISE)
 			hpd_connected = true;
 
-		dw_hdmi_setup_rx_sense(dw_hdmi->hdmi, hpd_connected,
-				       hpd_connected);
+		hdmi = READ_ONCE(dw_hdmi->hdmi);
+		bridge = READ_ONCE(dw_hdmi->bridge);
+		if (!hdmi || !bridge)
+			return IRQ_HANDLED;
+
+		drm = READ_ONCE(bridge->dev);
+		if (!drm)
+			return IRQ_HANDLED;
+
+		dw_hdmi_setup_rx_sense(hdmi, hpd_connected, hpd_connected);
 
-		drm_helper_hpd_irq_event(dw_hdmi->bridge->dev);
-		drm_bridge_hpd_notify(dw_hdmi->bridge,
+		drm_helper_hpd_irq_event(drm);
+		drm_bridge_hpd_notify(bridge,
 				      hpd_connected ? connector_status_connected
 						    : connector_status_disconnected);
 	}

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b149-v2-75bb1a8f9cc9

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

