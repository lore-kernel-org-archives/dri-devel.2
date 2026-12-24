Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92220606A33D
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e5AmWxVg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEC4110F2AF;
	Thu, 24 Dec 2026 01:35:56 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1406610E54A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798076147;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i5pwuKJXAeCjLsU9OBtVhAXwUC0gntR0jrj/kCXSnRc=;
 b=e5AmWxVg4hRTxq9W1HbOmz/YqrPrbY9lKScE9HxtbfZAHNwJzY0JolgNGO/BRvAeTO3t6W
 bfBX4aIXn567N7p5FdzpFrkex+1N3Es6W+vNcRJ+Nhko9iFSx2iAnyjsLIYg6Nx5gfFf3G
 qlstMGzJ3RPcks9y92Nn3mtf8iegmLY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-Z4mfWv6VOxeOL9QAq5tBFg-1; Thu, 24 Dec 2026 01:35:45 +0000
X-MC-Unique: Z4mfWv6VOxeOL9QAq5tBFg-1
X-Mimecast-MFC-AGG-ID: Z4mfWv6VOxeOL9QAq5tBFg_1798076144
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4efa6a4bd2dso1316623f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:35:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076144; x=1798680944;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i5pwuKJXAeCjLsU9OBtVhAXwUC0gntR0jrj/kCXSnRc=;
 b=0wKRAXOKCdCS0HmSLFGin+Stdr8vNCuc2XYOK+GEhzNUi2FkVowZkI8wLTsDp2x6tl
 Odrfba9D0GQTcbnebXl/QaNXaso6xkyWoXP9mxUZDgloEHSNfIEQkENEpvC5NR/zT0EE
 21PkkW5E9wh24aSiODvcS/m9x7uVOM3djgGTew8Q/cCt4J11xmWTzyKB4Mqnz9a8hQtI
 l6rGacl2v/dklK0LtEsBpMMD8cc92WMnL2kF5UT3LgMvK3INiKsXFSXvsF3WFWMKevQl
 iz4Zigyus2ulF6HrIbtQoX5c4dSnoaAVAg4MBIwwXyuog53bv2wwWV9AIkGNOMWar6UB
 3IRA==
X-Gm-Message-State: AB4q+uHb6azFsLWtcbxkvKkUrQ0Bhv3uVWTWvJXioiPMC0Vk4dyvBrbb
 MqAck4jMu3YPlVZBnL0J3QfvzV3PONjhnzH99tD41EmRqYf1HY2PozkHlux6d8QCC06dLLnekJe
 1eDw9YdaRavcnlcZ3Mwkk0A5BVYZdIBjbVsvDTJDQF2IMBnqcY35LyXCnbxkovsAwne+UXfWCcc
 hPEstWmjfgGI4OQF4JixWlup7aNm53rxP0E7CYw3qww3JbkKpXmHodVAw=
X-Gm-Gg: AZFdTZdZcmpXvYdbbpgEY7fLy1n3XPRk102cMN2Kxq6yYQYJWNKfp1V3/DkVlqXzQTj
 ls0esheQHr7gGVrNdsWQ2kaT5v63kzSSsyfOqrGguq196tDLxz/mOZikQnQgtyPdETj18NtxAY+
 kFOhmLX10htBOIS1EA9sF1abpHnHkRJjtsmsgV7iKRVqpN2VcAe/h4ls81abJKqPwfMYoN4eFn9
 U5SlrFH/hjDMz0Eh7oCz/dXb3CTDdzTqlrOfNxIzmtr4SEfDXULlzcovQXKOscKz5FanmwkVQeE
 wtBa15uA/69EMVDkZ2aGHjk4igWaOrq5t90F+Wwf3eDg1elyW8rl1Ma23i9onqxNjumB+t2PdOU
 dXx/s33dykrToeLyRRpADUNmIQKDDjJ11YebHpBewXybvL2R058pgzqiFvV+i45C4CvAyXIBEYa
 OdqE5UXSbauPV15U6DltBsKISwSMNu9gn/9Gu424qQ38hiu7s8QPmGCfa29YVBHJ05/GO16ldBU
 hdU
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id
 5b1f17b1804b1-4bdcf8cf3admr142832475e9.18.1798076144316; 
 Wed, 23 Dec 2026 17:35:44 -0800 (PST)
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id
 5b1f17b1804b1-4bdcf8cf3admr142832135e9.18.1798076143875; 
 Wed, 23 Dec 2026 17:35:43 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb
 ([2a02:830a:b201:7a00:f3a2:3756:f33a:f586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm277797315e9.0.2026.12.23.17.35.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:35:43 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org, slp@redhat.com,
 mripard@kernel.org, echanude@redhat.com, aesteve@redhat.com,
 Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH v3 3/3] drm/virtio: Add DMEM cgroup support
Date: Thu, 24 Dec 2026 02:31:54 +0100
Message-ID: <20261224013529.3536069-3-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224013529.3536069-1-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gjxdMe2tawFHCbC5je4NwU4X4MLNxiQckMBXQWcJfcM_1798076144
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes since v2:
- Invalidate userspace PTEs via drm_vma_node_unmap() on eviction
- Convert -EAGAIN to -ENOSPC when charge retries are exhausted
---
 drivers/gpu/drm/virtio/virtgpu_drv.h  |   6 ++
 drivers/gpu/drm/virtio/virtgpu_kms.c  |  14 ++++
 drivers/gpu/drm/virtio/virtgpu_vram.c | 102 +++++++++++++++++++++++++-
 3 files changed, 121 insertions(+), 1 deletion(-)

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
index 8b9674eac027..94e5a62d3ff7 100644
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
@@ -161,6 +167,67 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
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
+	spin_lock(&vgdev->host_visible_lock);
+	if (!drm_mm_node_allocated(&vram->vram_node)) {
+		spin_unlock(&vgdev->host_visible_lock);
+		return false;
+	}
+	spin_unlock(&vgdev->host_visible_lock);
+
+	drm_vma_node_unmap(&obj->vma_node, obj->dev->anon_inode->i_mapping);
+	virtio_gpu_cmd_unmap(vgdev, bo);
+
+	spin_lock(&vgdev->host_visible_lock);
+	drm_mm_remove_node(&vram->vram_node);
+	vram->map_state = STATE_INITIALIZING;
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
+	unsigned long nr_pages = DIV_ROUND_UP(target_bytes, PAGE_SIZE);
+	unsigned int nr_to_scan = min_t(unsigned long, nr_pages, UINT_MAX);
+	unsigned long remaining = 0;
+	unsigned long freed;
+	int idx;
+
+	if (!drm_dev_enter(vgdev->ddev, &idx))
+		return -ENODEV;
+
+	freed = drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
+				 nr_to_scan, &remaining,
+				 virtio_gpu_vram_evict);
+
+	drm_dev_exit(idx);
+
+	return freed ? 0 : -ENOSPC;
+}
+
+const struct dmem_cgroup_ops virtio_gpu_dmem_ops = {
+	.reclaim = virtio_gpu_dmem_reclaim,
+};
+
 static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 {
 	int ret;
@@ -168,17 +235,43 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 	struct virtio_gpu_object_array *objs;
 	struct virtio_gpu_device *vgdev = bo->base.base.dev->dev_private;
 	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct dmem_cgroup_pool_state *pool = NULL;
 
 	if (!vgdev->has_host_visible)
 		return -EINVAL;
 
+	if (vgdev->cg_region) {
+		struct dmem_cgroup_pool_state *limit = NULL;
+		unsigned int retries = 16;
+
+		do {
+			ret = dmem_cgroup_try_charge(vgdev->cg_region,
+						     bo->base.base.size,
+						     &pool, &limit);
+			if (ret != -EAGAIN || !retries--)
+				break;
+
+			ret = virtio_gpu_dmem_reclaim(limit,
+						     bo->base.base.size,
+						     vgdev);
+			dmem_cgroup_pool_state_put(limit);
+			limit = NULL;
+		} while (!ret);
+
+		if (limit)
+			dmem_cgroup_pool_state_put(limit);
+		if (ret)
+			return ret == -EAGAIN ? -ENOSPC : ret;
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
@@ -196,12 +289,19 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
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
+	if (pool) {
+		dmem_cgroup_uncharge(pool, bo->base.base.size);
+		vram->cgroup_pool = NULL;
+	}
 	return ret;
 }
 
-- 
2.55.0

