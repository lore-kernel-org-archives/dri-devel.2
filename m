Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2539E606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SltfolPz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CAE210E8A7;
	Thu, 10 Dec 2026 12:50:02 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B74BF10E8A7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:54 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7076b9fd3;
 Thu, 10 Dec 2026 20:49:49 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Sam Ravnborg <sam@ravnborg.org>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/meson: encoder_hdmi: assign priv before drm_bridge_add()
Date: Thu, 10 Dec 2026 20:49:45 +0800
Message-ID: <20261210124946.975394-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26000b81d03a1kunmfdb77be9937b0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTx1PVhlNTh5LHkxNGRgfQlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
 ++
DKIM-Signature: a=rsa-sha256;
 b=SltfolPzQS6imWS6y75HN2ScNV36UueLcTlxqWs+6dkxD933eDqq+Yrn7RRT8rZ8j/G+zETKP/hOW3aqXQ1uzdn4QxeOzFARwhTmVMP9USVQu/YyUsrxU2+3p5W2uPNcvDDYXVxs1lg5IaywFIND1qI+I3yzxJBgRj1Z+ixWtv4=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=ofTXRZrUk25C9gi36q9TUChX4V0sID2sKUEZRSRX+r4=;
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

meson_encoder_hdmi_probe() publishes the HDMI bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_hdmi.c:407 and the assignment
"meson_encoder_hdmi->priv = priv" follows at :409 on master
b83b037f934e.  The bridge comes from devm_drm_bridge_alloc(), which
zero-initializes the whole container, so ->priv is NULL until the
assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_hdmi_atomic_disable() loads ->priv and then reads
priv->io_base + _REG(VPU_HDMI_SETTING) with no check in between; an
atomic_disable() that runs while ->priv is still NULL reads
NULL + 16 (offsetof(struct meson_drm, io_base)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling atomic_disable()
inside the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in meson_encoder_hdmi_atomic_disable+0x29/0x60 [meson_drm]
 Read of size 8 at addr 0000000000000010 by task repro/81
 CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_hdmi_atomic_disable+0x29/0x60 [meson_drm]
  b83_kicker_thread+0x101/0x130 [b83_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller looks this bridge up and reaches its callbacks inside
the window; in-tree, the atomic_* callbacks only become reachable after
drm_dev_register(), which runs later in the same probe.  The window
itself is one statement of probe time; the report above was produced by
an out-of-tree, root-loadable test module that looks the bridge up and
calls atomic_disable() directly, with a kretprobe widening the window
for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: e67f6037ae1b ("drm/meson: split out encoder from meson_dw_hdmi")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/meson/meson_encoder_hdmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
meson modules built from the unmodified v7.3 sources and bound to stub
platform devices (no Meson hardware in the guest): a test module looked
the bridge up with of_drm_find_and_get_bridge() from another CPU and
called .atomic_disable inside the window held open by a kretprobe for
1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  The probe order is the same
on master b83b037f934e, where this patch applies; checkpatch --strict
is clean once the submitter's Signed-off-by line is added.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/meson/meson_encoder_hdmi.c b/drivers/gpu/drm/meson/meson_encoder_hdmi.c
index 0f9cfc7235db..27730dfb5668 100644
--- a/drivers/gpu/drm/meson/meson_encoder_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_hdmi.c
@@ -404,10 +404,10 @@ int meson_encoder_hdmi_probe(struct meson_drm *priv)
 	meson_encoder_hdmi->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
 	meson_encoder_hdmi->bridge.interlace_allowed = true;
 
-	drm_bridge_add(&meson_encoder_hdmi->bridge);
-
 	meson_encoder_hdmi->priv = priv;
 
+	drm_bridge_add(&meson_encoder_hdmi->bridge);
+
 	/* Encoder */
 	ret = drm_encoder_init(priv->drm, &meson_encoder_hdmi->encoder,
 			       &meson_encoder_hdmi_funcs,
-- 
2.43.0

