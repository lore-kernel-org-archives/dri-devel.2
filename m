Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA6606A33E
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI6irsGw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5291110F325;
	Mon,  7 Dec 2026 12:35:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23D3510F31F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:35:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 969F36206B;
 Mon,  7 Dec 2026 12:35:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796646928;
 b=MKMFrd7fs1w9yzC3ltJCdrp45sN97GH5uoAo+AZIHiRq/7GJleHSFa76KkTvo2eJOTXS
 SfiCE8mg/gruzbgBU3br4UQh6KoiMQ2q6juqTxl/3HkMJFwcpscnCcgGzx6QhvRl61kAb
 OdK09+Hy6C2T+WoYNLwZAOwTRtbKwLZUjPldRZK/WfabQqXXDoGCxm6cQYH6goJFpTiOg
 Uvi8K5hrsEp2kfSfFccw5TMMeiJO7kUuRLzk2aesTmLuUWAkHpvOryHr2xBH9Wy5K3g2v
 9VixJ2Aqdor9A4dtleD+5SuzF5H02BLXcxufKbTz6hBs47WqU5NinwJKhUzUGfBgOiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796646928;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received:X-Original-From:Reply-To;
 bh=2Y3UC8C0weV8RR8MlRmZ4DtvmlrDjT2WkL0XwGKlzR0=;
 b=zI2Qk3mBrHXS8wdQ15gRSTTW8w6ROuFlElAwnA1r7CGzs9w+SK7MpVrLcPJCckSvQCMH
 SJkMx6bjV5N9XRxalxxJIZHhOm4miNE3drWmzfbOtY+Py1fG8hkT+ntpmxmczrsg1YdtC
 jkEajUIqosNRHC+Zmxhx66ydDImBZsQv9YfJ8COStR/JwlQ7jQXk94YqUElYHJ7Bol0xd
 iB1QG7U8tVFBMtSs3wvyK7jFw6ExzJUvJ00OHGLiYc/tSBdDOJ/8M1ouShgYXfub5rY38
 +NgV7Lq+XvS+x0+R4Z5tpqVmwCfG0sksQIIL1n0Z5BZBLpYFuA8SnqRKHO/ZGpLuF9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CAC491F00AD1;
 Mon,  7 Dec 2026 12:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796646928;
 bh=2Y3UC8C0weV8RR8MlRmZ4DtvmlrDjT2WkL0XwGKlzR0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=EI6irsGwKWfPyHrg4QyWlAByCK+0UNAEVRGz8oqwzGKFRgJHpL6PYexBl0jTkafI/
 HeEJx6FlyVlgLHDAkX90m1ClFE+ZTy/rWhpg8KHqa3Uzpri/jHG6UuDFry+utqav5a
 JwFg78QIwMTfGq4SI9PFDEaDTe4K2bTIRSa/muAPgyuLFVHm2/h3So5ZY9Ph9830XW
 yqEBfyyUiaqakkulj/CScVBgqXXgrC0Pftd+DhlDvKqork51X8ArZsTdXss8p9kaJn
 SakDCtxAHmnqbgJBWrE5BrP1LmM81VFpMECuEJX7Uy8DCcl9/oa+7QX4Il8OFoQCjx
 vc8ZtiDwQMuOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5BB9C50CEB;
 Mon,  7 Dec 2026 12:35:21 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/virtio: release vbuf->objs on control queue
 submission failure
Date: Mon, 07 Dec 2026 20:35:21 +0800
Message-ID: <20261207123519.523-3-luob87709@gmail.com>
In-Reply-To: <20261207123519.523-1-luob87709@gmail.com>
References: <20261207123519.523-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646919; l=3586;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=0XT1t/sJARMBnjP1takPGT/Nki4ljsZ3+SQxx9gKcw0=;
 b=KTSI9NOBJBUlEIGdqGcT91teZM/dCNzK5ZydJp5fzZQgXUuSqqzkrQALi/JVMea5oGRk/4fdE
 2Z14yhhgWD+DV+wxD3MTHTcSK/Ssem9GC0ubfK4tHlbnAOsvzawXcRR
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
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
Reply-To: luob87709@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

Callers of virtio_gpu_queue_ctrl_buffer() and
virtio_gpu_queue_fenced_ctrl_buffer() that attach a GEM object array to
vbuf->objs transfer ownership of that reference array to the submission
path and do not free vbuf->objs on error.

When virtio_gpu_queue_ctrl_sgs() aborts because drm_dev_enter() fails
or vgdev->vqs_released is set during device unplug, it unlocks the
reservation objects (if fenced) and calls free_vbuf(), but never calls
virtio_gpu_array_put_free(vbuf->objs).  Similarly, when
vmalloc_to_sgt() fails in virtio_gpu_queue_fenced_ctrl_buffer(), both
vbuf and vbuf->objs are leaked.

Under concurrent userspace submissions (such as
DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST) during PCI unbind, leaking
vbuf->objs pins the GEM objects past device removal and triggers:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x40/0x60
  Call Trace:
   drm_managed_release+0x155/0x450
   drm_dev_put.part.0+0x94/0xe0
   virtio_dev_remove+0xbf/0x1f0

Fix this by saving vbuf->objs before freeing vbuf and releasing it with
virtio_gpu_array_put_free() (after drm_dev_exit() where applicable) on
all three error paths, and freeing vbuf in the !sgt error path.

Reproduced on v7.4-rc4 in QEMU KVM under concurrent
DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST traffic and PCI driver unbind/bind
(46/46 cycles triggered drm_mm_takedown() before the fix; 0/55 cycles
after).

Fixes: b1df3a2b24a9 ("drm/virtio: add drm_driver.release callback.")
Fixes: e1218b8c0cc1 ("drm/virtio: Use vmalloc for command buffer allocations.")
Fixes: a46991b334f6 ("drm/virtio: abort virtqueue wait on device removal to avoid hung task")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Add Fixes tag for a46991b334f6.

 drivers/gpu/drm/virtio/virtgpu_vq.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 0a4b0d86e91d..292312589d65 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -437,9 +437,12 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	int ret, idx;
 
 	if (!drm_dev_enter(vgdev->ddev, &idx)) {
-		if (fence && vbuf->objs)
-			virtio_gpu_array_unlock_resv(vbuf->objs);
+		struct virtio_gpu_object_array *objs = vbuf->objs;
+
+		if (fence && objs)
+			virtio_gpu_array_unlock_resv(objs);
 		free_vbuf(vgdev, vbuf);
+		virtio_gpu_array_put_free(objs);
 		return -ENODEV;
 	}
 
@@ -459,10 +462,13 @@ again:
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
+			struct virtio_gpu_object_array *objs = vbuf->objs;
+
+			if (fence && objs)
+				virtio_gpu_array_unlock_resv(objs);
 			free_vbuf(vgdev, vbuf);
 			drm_dev_exit(idx);
+			virtio_gpu_array_put_free(objs);
 			return -ENODEV;
 		}
 		goto again;
@@ -542,8 +548,12 @@ static int virtio_gpu_queue_fenced_ctrl_buffer(struct virtio_gpu_device *vgdev,
 			sgt = vmalloc_to_sgt(vbuf->data_buf, vbuf->data_size,
 					     &sg_ents);
 			if (!sgt) {
-				if (fence && vbuf->objs)
-					virtio_gpu_array_unlock_resv(vbuf->objs);
+				struct virtio_gpu_object_array *objs = vbuf->objs;
+
+				if (fence && objs)
+					virtio_gpu_array_unlock_resv(objs);
+				free_vbuf(vgdev, vbuf);
+				virtio_gpu_array_put_free(objs);
 				return -ENOMEM;
 			}
 
-- 
2.43.0



