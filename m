Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B83C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VblnPzFH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EFEE10E8FB;
	Thu, 10 Dec 2026 17:02:54 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0D0D10E8FB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796922167;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=PqURHcOvXkC8AfhKDc9wW31CKvr/dVhMWoY9gvsBJZU=;
 b=VblnPzFHC+p5xEiG06cI9bmob7Ym2xUpIr/+A2ZMAdxrSwtxA8NhWFpKkYkJjejmC4kLfS
 8QEze+9LqjceQ2xjjtzuOIEwjBjAB6BvhHBo+DrcUmDN/up3Gxi3ljNIE4oy+jZgoKXFJZ
 Zsb5PagRzcZhmWgddJ7HYbSeRlxFh4M=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-533-oPE0YubfMragzr_4FfZtRQ-1; Thu, 10 Dec 2026 17:02:45 +0000
X-MC-Unique: oPE0YubfMragzr_4FfZtRQ-1
X-Mimecast-MFC-AGG-ID: oPE0YubfMragzr_4FfZtRQ_1796922164
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bb66fc3aa6so247865e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 09:02:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922164; x=1797526964;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PqURHcOvXkC8AfhKDc9wW31CKvr/dVhMWoY9gvsBJZU=;
 b=r1WX5/RvSaaDSUjKA6KIz231DqAgKQp+2bm6OUyhw5HJSfuJUj1rSRIJQnMQp4slqL
 zKEuDjOvBQd4WZ5cqHrnNOn+/plLfwchEVxIHVvi9ZFlQa9gODzl/2lF8inTk1tGp91k
 vxEZlhKfj7iu0TzKZijKrebyf7DfVpPIBVm89NOYWimj2wIv4xfRnatiO1T96lJVclaE
 /FfGASPg8AHlOr9nRHDDYwAdK5MKJu3Rq7PBjgZ3Oopa6hMqAcn1Lih06YHPzHXX8Q0f
 iAlheI6AOfDWUEZhSZc3/PjBoKRXm8IUBaU5ySCDdx5XjL+5fwJGf7+eivqd8T+TlMKG
 9uyQ==
X-Gm-Message-State: APuU4Z9/wRJcZF1Wou3vfr3IpkRhxlbyTfZvj+KucB3pgEs724GhLutZ
 VIDUbmzPYqIh/4EcQKEQLzISyqunOWGdc8FduvIDq2vsM+vIIKI/PhcLyHPCX8psDeVjQ+dBWrp
 ju6kDS1FRBCog70a/Kmb2Fmtm1j6VXZBz/m+j3aJsvJYBrvxyWk6y9MvJqgpQUpAdT4xO1My/lY
 CupqYukLqPZNuUxiOR9wqcEQeB4hpwyyF87NF+SmvuUdY9yxJn/l5Z3Oo=
X-Gm-Gg: AZFdTZdtlE2VmavptiLeNSDze/LFwdCVpS1/EzVl+eKRylgXoDlARZ51RwohxcZnsto
 UhSr6U+IH/ZEbM4BSksk1cbroBc+t7zYVcjsYcJNDBuftHS8AK+TPqs6u8J2LU6Gd5328HTDBKW
 fGMj71FQUvTPzvJFV9NU1uUxxaxw5ac3UH6VGAbRH5aFTNxVYXJJrTMj0RS65dIgPtO7yeZO68I
 zk7MCHMZBy1WaXsST2I6aDYZKGeiD8rzKGiH9KMlVBzz0/niGupIEXwcHnWEyNGobp4wzO10Qr9
 YgQ+FGzLbRWi2agZ2Vnxsanv4+HMQVOjdRGzq01oF1icUrfvIDiG/Z/rKjMvaRtamzpF15Mb0Uq
 j9y5cJqKYFmmba1rz0t6LTNyjohHCLYXRop1CGtRYoeyarejEhd23rqcdSCQeTlXRxc8QGCeHSP
 FM1Q7oKfW8Na5a8WhF3io9Zo90xNOOC9jtSKTZmXL4tFS5PPuVlls0p3z3DtBZ780jzdMJuEiVN
 dSTWn401/rgf7Je4tvDLjU=
X-Received: by 2002:a05:600c:a107:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc277f0442mr440515e9.0.1796922164026; 
 Thu, 10 Dec 2026 09:02:44 -0800 (PST)
X-Received: by 2002:a05:600c:a107:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc277f0442mr440015e9.0.1796922163515; 
 Thu, 10 Dec 2026 09:02:43 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb
 (185-219-167-200-static.vivo.cz. [185.219.167.200])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27319405sm1779715e9.13.2026.12.10.09.02.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:02:42 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org, slp@redhat.com,
 mripard@kernel.org, Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH] drm/virtio: Add DMEM cgroup support
Date: Thu, 10 Dec 2026 18:00:02 +0100
Message-ID: <20261210170002.2046098-1-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: A5GJtWH-VfIFrc2mrrQVjFOlOzORz6RrFMKwiS1A-OE_1796922164
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DMEM cgroup integration to virtio-gpu to enable per-cgroup VRAM
accounting and limits.

Register the host_visible region with drmm_cgroup_register_region()
and add charge/uncharge calls in the allocation and free paths. When
allocations would exceed a cgroup's dmem.max limit, the reclaim
callback uses drm_gem_lru_scan() to evict idle buffers, following
the pattern used by msm and panthor drivers.

If sufficient VRAM cannot be freed through eviction, allocations
fail with -ENOSPC.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.h  |  6 +++
 drivers/gpu/drm/virtio/virtgpu_kms.c  | 14 ++++++
 drivers/gpu/drm/virtio/virtgpu_vram.c | 68 ++++++++++++++++++++++++++-
 3 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468bf..cfd9bf6e1059 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -138,6 +138,7 @@ struct virtio_gpu_object_vram {
 	uint32_t map_state;
 	uint32_t map_info;
 	struct drm_mm_node vram_node;
+	struct dmem_cgroup_pool_state *cgroup_pool;
 };
 
 #define to_virtio_gpu_shmem(virtio_gpu_object) \
@@ -309,6 +310,9 @@ struct virtio_gpu_device {
 
 	struct notifier_block pm_nb;
 
+	struct dmem_cgroup_region *cg_region;
+	struct drm_gem_lru vram_lru;
+
 	/* protects uuid state when exporting */
 	spinlock_t resource_export_lock;
 	/* protects map state and host_visible_mm */
@@ -551,6 +555,8 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 void virtio_gpu_debugfs_init(struct drm_minor *minor);
 
 /* virtgpu_vram.c */
+extern const struct dmem_cgroup_ops virtio_gpu_dmem_ops;
+
 bool virtio_gpu_is_vram(struct virtio_gpu_object *bo);
 int virtio_gpu_vram_create(struct virtio_gpu_device *vgdev,
 			   struct virtio_gpu_object_params *params,
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a20..03b58906af9c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -27,6 +27,7 @@
 #include <linux/virtio.h>
 #include <linux/virtio_config.h>
 #include <linux/virtio_ring.h>
+#include <linux/cgroup_dmem.h>
 
 #include <drm/drm_file.h>
 #include <drm/drm_managed.h>
@@ -237,6 +238,19 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 		drm_mm_init(&vgdev->host_visible_mm,
 			    (unsigned long)vgdev->host_visible_region.addr,
 			    (unsigned long)vgdev->host_visible_region.len);
+		drm_gem_lru_init(&vgdev->vram_lru);
+
+		vgdev->cg_region = drmm_cgroup_register_region(dev, "vram",
+					 &(struct dmem_cgroup_init){
+						.size = vgdev->host_visible_region.len,
+						.ops = &virtio_gpu_dmem_ops,
+						.reclaim_priv = vgdev,
+					 });
+		if (IS_ERR(vgdev->cg_region)) {
+			DRM_WARN("Failed to register dmem cgroup region: %ld\n",
+				 PTR_ERR(vgdev->cg_region));
+			vgdev->cg_region = NULL;
+		}
 	}
 
 	if (virtio_has_feature(vgdev->vdev, VIRTIO_GPU_F_CONTEXT_INIT))
diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..67b33b98dc06 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include "virtgpu_drv.h"
 
+#include <linux/cgroup_dmem.h>
 #include <linux/dma-mapping.h>
 
 static DEFINE_MUTEX(map_lock);
@@ -20,6 +21,11 @@ static void virtio_gpu_vram_free(struct drm_gem_object *obj)
 		if (unmap)
 			virtio_gpu_cmd_unmap(vgdev, bo);
 
+		if (vram->cgroup_pool) {
+			dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
+			vram->cgroup_pool = NULL;
+		}
+
 		virtio_gpu_remove_from_restore_list(bo);
 		virtio_gpu_cmd_unref_resource(vgdev, bo, false);
 		virtio_gpu_notify(vgdev);
@@ -149,6 +155,51 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
 	return bo->base.base.funcs == &virtio_gpu_vram_funcs;
 }
 
+static bool virtio_gpu_vram_evict(struct drm_gem_object *obj)
+{
+	struct virtio_gpu_object *bo = gem_to_virtio_gpu_obj(obj);
+	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct virtio_gpu_device *vgdev = obj->dev->dev_private;
+
+	if (dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP,
+				   false, 10) <= 0)
+		return false;
+
+	virtio_gpu_cmd_unmap(vgdev, bo);
+
+	spin_lock(&vgdev->host_visible_lock);
+	drm_mm_remove_node(&vram->vram_node);
+	spin_unlock(&vgdev->host_visible_lock);
+
+	if (vram->cgroup_pool) {
+		dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
+		vram->cgroup_pool = NULL;
+	}
+
+	drm_gem_lru_remove(obj);
+
+	return true;
+}
+
+static int virtio_gpu_dmem_reclaim(struct dmem_cgroup_pool_state *pool,
+				   u64 target_bytes, void *priv)
+{
+	struct virtio_gpu_device *vgdev = priv;
+	unsigned long nr_pages = target_bytes >> PAGE_SHIFT;
+	unsigned long remaining = 0;
+	unsigned long freed;
+
+	freed = drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
+				 nr_pages, &remaining,
+				 virtio_gpu_vram_evict);
+
+	return (freed >= nr_pages) ? 0 : -ENOSPC;
+}
+
+const struct dmem_cgroup_ops virtio_gpu_dmem_ops = {
+	.reclaim = virtio_gpu_dmem_reclaim,
+};
+
 static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 {
 	int ret;
@@ -156,17 +207,27 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 	struct virtio_gpu_object_array *objs;
 	struct virtio_gpu_device *vgdev = bo->base.base.dev->dev_private;
 	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct dmem_cgroup_pool_state *pool = NULL;
 
 	if (!vgdev->has_host_visible)
 		return -EINVAL;
 
+	if (vgdev->cg_region) {
+		ret = dmem_cgroup_try_charge(vgdev->cg_region,
+					     bo->base.base.size,
+					     &pool, NULL);
+		if (ret)
+			return ret;
+		vram->cgroup_pool = pool;
+	}
+
 	spin_lock(&vgdev->host_visible_lock);
 	ret = drm_mm_insert_node(&vgdev->host_visible_mm, &vram->vram_node,
 				 bo->base.base.size);
 	spin_unlock(&vgdev->host_visible_lock);
 
 	if (ret)
-		return ret;
+		goto err_uncharge;
 
 	objs = virtio_gpu_array_alloc(1);
 	if (!objs) {
@@ -184,12 +245,17 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 		goto err_remove_node;
 	}
 
+	drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);
+
 	return 0;
 
 err_remove_node:
 	spin_lock(&vgdev->host_visible_lock);
 	drm_mm_remove_node(&vram->vram_node);
 	spin_unlock(&vgdev->host_visible_lock);
+err_uncharge:
+	if (pool)
+		dmem_cgroup_uncharge(pool, bo->base.base.size);
 	return ret;
 }
 
-- 
2.55.0

