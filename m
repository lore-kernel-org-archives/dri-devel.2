Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF00E606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LGeHpMrC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2670010F70A;
	Mon, 21 Dec 2026 15:18:16 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2779C10F70A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797866289;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XBP64QBChOxSrkq+2IJQoOr61Dyi8Jb5yJGOEcYJja8=;
 b=LGeHpMrCBRinCtYvWRpDjKNzrbq54WBUuLx6XDqCwr3P8DNQhn2sMg152vsX1kivqe1G/L
 p5My0k7vk63y09/jPnYpo7APS3CdYZFaqc/27HBmLqnI2R8OCXtQR7/9VJEvneW/oBjl/7
 zs53lyy+LM136RbJ1IfGljs14GB3nIw=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-294-l4LHMihGNUmfa4-7q3zNPw-1; Mon, 21 Dec 2026 15:18:07 +0000
X-MC-Unique: l4LHMihGNUmfa4-7q3zNPw-1
X-Mimecast-MFC-AGG-ID: l4LHMihGNUmfa4-7q3zNPw_1797866286
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9247ec54d55so31438246d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:18:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797866286; x=1798471086;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XBP64QBChOxSrkq+2IJQoOr61Dyi8Jb5yJGOEcYJja8=;
 b=u/+hbZ90fnc3H6tZteAcDCV2G4pz68vrrCD6kT1hRX+zMTpPKHfrztt0Hd0so/L+em
 JFbb7XaR1M+JrlsCsDKeclfF1PCQLA3sdTZUQTFsPP3tldnYd5O7ez1CViDeSIbiv/8v
 uWg8hroG5XeD+U67RS6w4y4+PwcxuVMmuO3wF7KzaRc20f9V4+JmU0YC2yyzm/MGZvsr
 nKDGAN7SS78Lzbhth4cpJAOuwcI1j3lObEBl7OvrcuWg03FsmQTuW+SA0MySMqJcDrxD
 7Gp/Pxk3VEEHSQnHzxzp7FqMCIKEuvd4S08sOZFMOJQ9r641eDKXe6rpQpYb00Xsuu+g
 4OXw==
X-Gm-Message-State: AB4q+uG5Col/iTIOBcL4RRRaivUkYUexn8QMN10IoVA/klE/JRilCQHE
 4argwjUxozlzM1KVoY/TWng+UVsTAFXE3XyDITrswsquktC0M81AJHhT9zLgN5XfU/Xp4sEwy8X
 WTs85TwrWWLt4dmM0/kbRcmvh1fI2AsZfTqGDspVUymWJ2BzIJBhiI2ro1F0VF4SajfDtfvbFmi
 LfAy2Bq/4ZS4HSpfg201VyoZ1tS2+OAufZraWZf6UG622S0JZWLH2Msqc=
X-Gm-Gg: AZFdTZfobMiDPR57FTQmjidPo1oCJaaVTtPs3yCGEVeyrab5pQDN31t9b1pLzoelo6W
 7nZyK+VTjUsyPiMvSOwBDc8w6HdboSmGnvGuKBzfDTvRlRn7DtH60+Kmmn3QfhIduA/DwRpFYgy
 Ef5bA278T9nogSdZQeKwrn5KNWsT/Egf6KVbbb+HwD+l/8/VhUMqSHp7MeY+uq4scdAdZ8VDjWb
 t/ibU0WQXPfkmz4iOo5iYZbO34r30Nb86fXwxnxoNEEoxwfVkFjyzMLXQ==
X-Received: by 2002:a05:6214:2d45:b0:924:435e:e2bc with SMTP id
 6a1803df08f44-92471d1d4a7mr142941346d6.36.1797866286044; 
 Mon, 21 Dec 2026 07:18:06 -0800 (PST)
X-Received: by 2002:a05:6214:2d45:b0:924:435e:e2bc with SMTP id
 6a1803df08f44-92471d1d4a7mr142940396d6.36.1797866285430; Mon, 21 Dec 2026
 07:18:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221150245.3362462-1-dbassey@redhat.com>
 <20261221150245.3362462-2-dbassey@redhat.com>
In-Reply-To: <20261221150245.3362462-2-dbassey@redhat.com>
From: Dorinda Bassey <dbassey@redhat.com>
Date: Mon, 21 Dec 2026 16:17:54 +0100
X-Gm-Features: Aa3M54r2iopNSU0_R1lKXSSqHX1sHTGwpO9j5lYdBlnq5PPWFxr1PTRvSA3r2k8
Message-ID: <CACzuRyxbc8sKnwZ6LFg_6PJtRtCMT3SdSfmcK8ZAYFD7NJMeCg@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/virtio: Add DMEM cgroup support
To: dri-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nPu8gDGGwMO_6uGjh9PgdfHeoDIXzlpDz0s4K91kWTs_1797866286
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add DMEM cgroup integration to virtio-gpu to enable per-cgroup VRAM
> accounting and limits.
> Register the host_visible region with drmm_cgroup_register_region()
> and add charge/uncharge calls in the allocation and free paths. When
> allocations would exceed a cgroup's dmem.max limit, the reclaim
> callback uses drm_gem_lru_scan() to evict idle buffers, following
> the pattern used by msm and panthor drivers.
> If sufficient VRAM cannot be freed through eviction, allocations
> fail with -ENOSPC.

This is v2 of the DMEM virtio-gpu cgroup series, now split into two
patches with fixes from sashiko's review feedback.


On Mon, Dec 21, 2026 at 4:03=E2=80=AFPM Dorinda Bassey <dbassey@redhat.com>=
 wrote:
>
> Add DMEM cgroup integration to virtio-gpu to enable per-cgroup VRAM
> accounting and limits.
>
> Register the host_visible region with drmm_cgroup_register_region()
> and add charge/uncharge calls in the allocation and free paths. When
> allocations would exceed a cgroup's dmem.max limit, the reclaim
> callback uses drm_gem_lru_scan() to evict idle buffers, following
> the pattern used by msm and panthor drivers.
>
> If sufficient VRAM cannot be freed through eviction, allocations
> fail with -ENOSPC.
>
> Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
> ---
> Changes since v1:
> - Add retry loop to handle -EAGAIN from dmem_cgroup_try_charge()
> - Use DIV_ROUND_UP() to avoid zero-page truncation
> - Cap nr_to_scan with min_t() to prevent unsigned int truncation
> - Fix reclaim return value to match contract
> - Guard reclaim with drm_dev_enter()/drm_dev_exit()
> - Add drm_mm_node_allocated() check in evict
> - Reset map_state to STATE_INITIALIZING after eviction
> - Clear vram->cgroup_pool in error path to prevent double uncharge
> ---
>  drivers/gpu/drm/virtio/virtgpu_drv.h  |   6 ++
>  drivers/gpu/drm/virtio/virtgpu_kms.c  |  14 ++++
>  drivers/gpu/drm/virtio/virtgpu_vram.c | 101 +++++++++++++++++++++++++-
>  3 files changed, 120 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virti=
o/virtgpu_drv.h
> index f3bbbe4468bf..cfd9bf6e1059 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.h
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
> @@ -138,6 +138,7 @@ struct virtio_gpu_object_vram {
>         uint32_t map_state;
>         uint32_t map_info;
>         struct drm_mm_node vram_node;
> +       struct dmem_cgroup_pool_state *cgroup_pool;
>  };
>
>  #define to_virtio_gpu_shmem(virtio_gpu_object) \
> @@ -309,6 +310,9 @@ struct virtio_gpu_device {
>
>         struct notifier_block pm_nb;
>
> +       struct dmem_cgroup_region *cg_region;
> +       struct drm_gem_lru vram_lru;
> +
>         /* protects uuid state when exporting */
>         spinlock_t resource_export_lock;
>         /* protects map state and host_visible_mm */
> @@ -551,6 +555,8 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_de=
vice *vgdev,
>  void virtio_gpu_debugfs_init(struct drm_minor *minor);
>
>  /* virtgpu_vram.c */
> +extern const struct dmem_cgroup_ops virtio_gpu_dmem_ops;
> +
>  bool virtio_gpu_is_vram(struct virtio_gpu_object *bo);
>  int virtio_gpu_vram_create(struct virtio_gpu_device *vgdev,
>                            struct virtio_gpu_object_params *params,
> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 1d4d3bf46a20..03b58906af9c 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
> @@ -27,6 +27,7 @@
>  #include <linux/virtio.h>
>  #include <linux/virtio_config.h>
>  #include <linux/virtio_ring.h>
> +#include <linux/cgroup_dmem.h>
>
>  #include <drm/drm_file.h>
>  #include <drm/drm_managed.h>
> @@ -237,6 +238,19 @@ int virtio_gpu_init(struct virtio_device *vdev, stru=
ct drm_device *dev)
>                 drm_mm_init(&vgdev->host_visible_mm,
>                             (unsigned long)vgdev->host_visible_region.add=
r,
>                             (unsigned long)vgdev->host_visible_region.len=
);
> +               drm_gem_lru_init(&vgdev->vram_lru);
> +
> +               vgdev->cg_region =3D drmm_cgroup_register_region(dev, "vr=
am",
> +                                        &(struct dmem_cgroup_init){
> +                                               .size =3D vgdev->host_vis=
ible_region.len,
> +                                               .ops =3D &virtio_gpu_dmem=
_ops,
> +                                               .reclaim_priv =3D vgdev,
> +                                        });
> +               if (IS_ERR(vgdev->cg_region)) {
> +                       DRM_WARN("Failed to register dmem cgroup region: =
%ld\n",
> +                                PTR_ERR(vgdev->cg_region));
> +                       vgdev->cg_region =3D NULL;
> +               }
>         }
>
>         if (virtio_has_feature(vgdev->vdev, VIRTIO_GPU_F_CONTEXT_INIT))
> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 3067c7ea5b68..14c9dd503daa 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include "virtgpu_drv.h"
>
> +#include <linux/cgroup_dmem.h>
>  #include <linux/dma-mapping.h>
>
>  static DEFINE_MUTEX(map_lock);
> @@ -20,6 +21,11 @@ static void virtio_gpu_vram_free(struct drm_gem_object=
 *obj)
>                 if (unmap)
>                         virtio_gpu_cmd_unmap(vgdev, bo);
>
> +               if (vram->cgroup_pool) {
> +                       dmem_cgroup_uncharge(vram->cgroup_pool, obj->size=
);
> +                       vram->cgroup_pool =3D NULL;
> +               }
> +
>                 virtio_gpu_remove_from_restore_list(bo);
>                 virtio_gpu_cmd_unref_resource(vgdev, bo, false);
>                 virtio_gpu_notify(vgdev);
> @@ -161,6 +167,66 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo=
)
>         return bo->base.base.funcs =3D=3D &virtio_gpu_vram_funcs;
>  }
>
> +static bool virtio_gpu_vram_evict(struct drm_gem_object *obj)
> +{
> +       struct virtio_gpu_object *bo =3D gem_to_virtio_gpu_obj(obj);
> +       struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> +       struct virtio_gpu_device *vgdev =3D obj->dev->dev_private;
> +
> +       if (dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP,
> +                                  false, 10) <=3D 0)
> +               return false;
> +
> +       spin_lock(&vgdev->host_visible_lock);
> +       if (!drm_mm_node_allocated(&vram->vram_node)) {
> +               spin_unlock(&vgdev->host_visible_lock);
> +               return false;
> +       }
> +       spin_unlock(&vgdev->host_visible_lock);
> +
> +       virtio_gpu_cmd_unmap(vgdev, bo);
> +
> +       spin_lock(&vgdev->host_visible_lock);
> +       drm_mm_remove_node(&vram->vram_node);
> +       vram->map_state =3D STATE_INITIALIZING;
> +       spin_unlock(&vgdev->host_visible_lock);
> +
> +       if (vram->cgroup_pool) {
> +               dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
> +               vram->cgroup_pool =3D NULL;
> +       }
> +
> +       drm_gem_lru_remove(obj);
> +
> +       return true;
> +}
> +
> +static int virtio_gpu_dmem_reclaim(struct dmem_cgroup_pool_state *pool,
> +                                  u64 target_bytes, void *priv)
> +{
> +       struct virtio_gpu_device *vgdev =3D priv;
> +       unsigned long nr_pages =3D DIV_ROUND_UP(target_bytes, PAGE_SIZE);
> +       unsigned int nr_to_scan =3D min_t(unsigned long, nr_pages, UINT_M=
AX);
> +       unsigned long remaining =3D 0;
> +       unsigned long freed;
> +       int idx;
> +
> +       if (!drm_dev_enter(vgdev->ddev, &idx))
> +               return -ENODEV;
> +
> +       freed =3D drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
> +                                nr_to_scan, &remaining,
> +                                virtio_gpu_vram_evict);
> +
> +       drm_dev_exit(idx);
> +
> +       return freed ? 0 : -ENOSPC;
> +}
> +
> +const struct dmem_cgroup_ops virtio_gpu_dmem_ops =3D {
> +       .reclaim =3D virtio_gpu_dmem_reclaim,
> +};
> +
>  static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
>  {
>         int ret;
> @@ -168,17 +234,43 @@ static int virtio_gpu_vram_map(struct virtio_gpu_ob=
ject *bo)
>         struct virtio_gpu_object_array *objs;
>         struct virtio_gpu_device *vgdev =3D bo->base.base.dev->dev_privat=
e;
>         struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> +       struct dmem_cgroup_pool_state *pool =3D NULL;
>
>         if (!vgdev->has_host_visible)
>                 return -EINVAL;
>
> +       if (vgdev->cg_region) {
> +               struct dmem_cgroup_pool_state *limit =3D NULL;
> +               unsigned int retries =3D 16;
> +
> +               do {
> +                       ret =3D dmem_cgroup_try_charge(vgdev->cg_region,
> +                                                    bo->base.base.size,
> +                                                    &pool, &limit);
> +                       if (ret !=3D -EAGAIN || !retries--)
> +                               break;
> +
> +                       ret =3D virtio_gpu_dmem_reclaim(limit,
> +                                                    bo->base.base.size,
> +                                                    vgdev);
> +                       dmem_cgroup_pool_state_put(limit);
> +                       limit =3D NULL;
> +               } while (!ret);
> +
> +               if (limit)
> +                       dmem_cgroup_pool_state_put(limit);
> +               if (ret)
> +                       return ret;
> +               vram->cgroup_pool =3D pool;
> +       }
> +
>         spin_lock(&vgdev->host_visible_lock);
>         ret =3D drm_mm_insert_node(&vgdev->host_visible_mm, &vram->vram_n=
ode,
>                                  bo->base.base.size);
>         spin_unlock(&vgdev->host_visible_lock);
>
>         if (ret)
> -               return ret;
> +               goto err_uncharge;
>
>         objs =3D virtio_gpu_array_alloc(1);
>         if (!objs) {
> @@ -196,12 +288,19 @@ static int virtio_gpu_vram_map(struct virtio_gpu_ob=
ject *bo)
>                 goto err_remove_node;
>         }
>
> +       drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);
> +
>         return 0;
>
>  err_remove_node:
>         spin_lock(&vgdev->host_visible_lock);
>         drm_mm_remove_node(&vram->vram_node);
>         spin_unlock(&vgdev->host_visible_lock);
> +err_uncharge:
> +       if (pool) {
> +               dmem_cgroup_uncharge(pool, bo->base.base.size);
> +               vram->cgroup_pool =3D NULL;
> +       }
>         return ret;
>  }
>
> --
> 2.55.0
>
