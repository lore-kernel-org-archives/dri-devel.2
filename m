Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B40E606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L3dXqT6t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FC9C10E708;
	Wed,  9 Dec 2026 20:40:20 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E103310EC83
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:40:13 +0000 (UTC)
Received: from smtpclient.apple (unknown
 [IPV6:240e:305:1b9d:c000:c46b:42a7:e360:499f])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7058b3d5f;
 Thu, 10 Dec 2026 04:40:09 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/meson: encoder_dsi: assign priv before drm_bridge_add()
Message-Id: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 04:39:59 +0800
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25c88f68703a1kunm3ed79bd95d2ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQhofVhpCQ0gfGUMeHRhNHlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0tBGE9NGUFPSRpMQR5ITUtBT0
 JCHVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=L3dXqT6tRIwxk0/LUrYf1Zr9171mTZm5rvM18GUXyT1NCalTOdr0De/zJYkCFU2UxdL33dd38RZMX4gth4ItOt11yo0DkTwXEGU9VBm1/K1GlbfEd2izNZqBaGrwdX89x0zufXNgnZ5p/cc/Y0hDIDrE2FwaCdhgrHxsGLG7SH0=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=xdH5lgU7uwrUIwyVHQ/KsSiaqbvjTvMnfWgOCt8sksc=;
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_encoder_dsi_probe() publishes the DSI bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_dsi.c:135 and the assignment
"meson_encoder_dsi->priv =3D priv" follows at :137.  The bridge comes
from devm_drm_bridge_alloc(), which zero-initializes the whole
container, so ->priv is NULL until the assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_dsi_atomic_disable() loads ->priv and then writes
priv->io_base + _REG(ENCL_VIDEO_EN) with no check in between; an
atomic_disable() that runs while ->priv is still NULL reads
NULL + 16 (offsetof(struct meson_drm, io_base)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling atomic_disable()
inside the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in =
meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
 Read of size 8 at addr 0000000000000010 by task repro/80
 CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
  b85_kicker_thread+0xfa/0x130 [b85_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller reaches this bridge inside the window: the
atomic_* callbacks only become reachable through drm_dev_register(),
which runs later in the same probe.  The window itself is two
statements of probe time; the report above was produced by an
out-of-tree, root-loadable test module that looks the bridge up and
calls atomic_disable() directly, with a kretprobe widening the window
for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: 42dcf15f901c ("drm/meson: add DSI encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the meson modules built from the unmodified v7.3 sources and bound to
stub platform devices (no Meson hardware in the guest): a test module
looked the bridge up with of_drm_find_and_get_bridge() from another CPU
and called .atomic_disable inside the window held open by a kretprobe
for 1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  checkpatch --strict is clean.
The probe order is the same on master b83b037f934e, where this patch
applies.

A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_encoder_dsi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_encoder_dsi.c =
b/drivers/gpu/drm/meson/meson_encoder_dsi.c
index 912cd676bbe2..6c6c6194bf03 100644
--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -132,10 +132,10 @@ int meson_encoder_dsi_probe(struct meson_drm =
*priv)
 	meson_encoder_dsi->bridge.of_node =3D priv->dev->of_node;
 	meson_encoder_dsi->bridge.type =3D DRM_MODE_CONNECTOR_DSI;
=20
-	drm_bridge_add(&meson_encoder_dsi->bridge);
-
 	meson_encoder_dsi->priv =3D priv;
=20
+	drm_bridge_add(&meson_encoder_dsi->bridge);
+
 	/* Encoder */
 	ret =3D drm_encoder_init(priv->drm, &meson_encoder_dsi->encoder,
 			       &meson_encoder_dsi_funcs, =
DRM_MODE_ENCODER_DSI,

