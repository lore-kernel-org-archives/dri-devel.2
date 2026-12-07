Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1984D606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFjZZBAE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B08D10E4D1;
	Mon,  7 Dec 2026 06:53:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE16710E4D1
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:53:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A98B61D2E;
 Mon,  7 Dec 2026 06:53:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796626402;
 b=0SgNCUYFcghuf+nCKBWrLcsVXTu3bIE8wc+X4aR+ppxnPpaxZxnVlJUv8IFQ8V37s+4p
 owAKjYhQ2DUaLpIYcp3RGyryBheQuR38x1TPaJ0y5HH/j2vIkA7JDR8t6O6QUxAWaCavo
 SSzIOUr7kt7LWvcL+ZBesIMcEktspH0ALkoOLTU2G5QAm9OZbkXRMeW4/poJMhXYsqcxi
 AkaTgI+zEnqFD/9gLhJbuSLqV2uOEaWisrJj+Vnb+enJYq0pZmzrdP9r29fkj/zOtMKb+
 EZSSPlrmhN9PQiq88z+bfCIiLIdLJOsHQpG9zSpk12If9LOJK9palSJhLYjbVhb45CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796626402;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received:X-Original-From:Reply-To;
 bh=jTXh7LE7cqARKT+0au80BJgSOb+KqRxzFmJMa3C3ZOo=;
 b=yh2iwMjpwezkwfbvWs/oDzSBX894uX7fjTkpiFcnxipzKINRmCVYB9CJQ/yHUNOumV8m
 9EA39/LW6pLCbcpd7zYwXQ4Z93CDBAAyf6hbZWbySnlgw7jsVx877ypkzy+cFosfDdvbf
 yqRdiPsSEXicZGWVJgSPI1Aubv4R7AbdxsXqgU6V61dn4Tqh8hhbnQMMci3tsAkunvVI8
 YQdGOlY8XvqpI8dVdC0/BYaDmsuSBj3YxQawKrHZuNym36jrgAwKfOlnAyevQ28xfMyJA
 EmDcgokN1E66L5xJDIqCjtIWdILi9KPB1yEjIoEsckzo+YcVvExFUlKrQUaP/mS90Lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4B6A51F00A07;
 Mon,  7 Dec 2026 06:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796626402;
 bh=jTXh7LE7cqARKT+0au80BJgSOb+KqRxzFmJMa3C3ZOo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=PFjZZBAEcKpGYrpO4+Zr1qcbsvnVUVyIto3LaGIPeqX307v5F73uQJEPPAU7lxdii
 iW0kvBU/LEU57gedv4f7lX0yCJkXdmUm+ePXEAUre92EA60IOuOyN2ZJHogeAjXSai
 ljFt4jF3UyuhVsDQwEh18gIdedxqUsF1kIQ95HWhDofS8DN/6noSWqobKzEnfn9boc
 rWY7pHbvtE4YtslFU+uyS6JfSLy39ec8win7pAKEkegUwO/swYY/vfLg8EitzmPZLt
 77HRZrAeC+Fe5vFrqcIHp0313Uw7DRwqIHSxhACSQzVYT0+idHM9Wiw9nkJ/eIAP6S
 sR1jZnv67arNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D18D450B48;
 Mon,  7 Dec 2026 06:53:21 +0000 (UTC)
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
Subject: [PATCH 2/2] drm/virtio: release vbuf->objs on control queue
 submission failure
Date: Mon, 07 Dec 2026 14:53:20 +0800
Message-ID: <20261207065318.514-3-luob87709@gmail.com>
In-Reply-To: <20261207065318.514-1-luob87709@gmail.com>
References: <20261207065318.514-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626398; l=3441;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=5WE4QIcKr0NEFeX0g9qEep+fF043qyAvCHZkqAjlLbI=;
 b=s0eCyIELcWCcgAxXUYRlr3U9T/7sAiIJYQLnVsV19B5ILRLRp7HTbg7r2eCMRZUGyp14qkT+b
 zGFGUd/X/ZsAMajY0jiOWN6L4c6on7JyX5kvWtoMH2dDShficiOdj3D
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

When virtio_gpu_queue_ctrl_sgs() aborts because drm_dev_enter() fails or
vgdev->vqs_released is set during device unplug, it unlocks the
reservation objects (if fenced) and calls free_vbuf(), but never calls
virtio_gpu_array_put_free(vbuf->objs).  Similarly, when vmalloc_to_sgt()
fails in virtio_gpu_queue_fenced_ctrl_buffer(), both vbuf and vbuf->objs
are leaked.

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

Found and reproduced on v7.4-rc4 in QEMU KVM under concurrent
DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST traffic and PCI driver unbind/bind
(46/46 cycles triggered drm_mm_takedown() before the fix; 0/119 cycles
after).

Fixes: b1df3a2b24a9 ("drm/virtio: add drm_driver.release callback.")
Fixes: e1218b8c0cc1 ("drm/virtio: Use vmalloc for command buffer allocations.")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_vq.c |   22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 0a4b0d8..2923125 100644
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


