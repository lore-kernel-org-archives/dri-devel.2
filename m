Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C849B606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo8ASQNJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36AE410E746;
	Wed, 30 Dec 2026 06:45:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D46610E746
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:45:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D36361369;
 Wed, 30 Dec 2026 06:44:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8338C1F000DC;
 Wed, 30 Dec 2026 06:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798613099;
 bh=IX4yhN72TMVOkxIRSuaQxt4hxIRfbKoqFRuJqT11j5Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fo8ASQNJV7qBdBOo3ZifceNx99+c2rtdsGU82E0Di93r8IKUGg4ldwMbcjguNz6GT
 YWTZRnXB99GZJGbl/FCdhOKnfeimBeouVkpmhEmzhPwjus/jTLWI/+BT5BAM5npp0E
 QipbWyrNWmTnWWTNG4ACwqWDYbF/Dqbtw9bEXvshS2FFkClG+JGo8Fx3FcGITGvRCp
 qSevQpCvNRiZVVTdz8J7LF5ZbSu8vUyeOmA+FOBEJsomO4RmH5OYxNzLhVpaKPxLUT
 ilv0IXu7osYZBHQsNHw6tK3yeZs9cCV8m3nBSp5IgXr1iUmiMWaeIQgnSh3u0grNks
 sL/V7rXMHPxgw==
Message-ID: <sashiko-outbox-292380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/25] drm/msm/dcp: Add DCP VirtIO driver
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-22-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-22-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:44:58 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [High] drm/msm/dcp: missing hfi_cb_lock sync on component
  unbind/rebind causes UAF
- [High] drm/msm/dcp: unconditional GPU component matching in
  dcp_component_register()
- [High] drm/msm/dcp: missing 64-bit DMA mask setup in
  dcp_subsystem_dev_init()
- [High] drm/msm/dcp: inherited dma-coherent skips msm_gem cache sync
- [High] drm/msm/dcp: duplicate msm_kms_init() in dcp_virtio_probe()
  leaks kthreads
- [High] drm/msm/dcp: devm-freed dcp_kms UAF in
  dcp_pipe_alloc_obj_fini()
- [High] drm/msm/dcp: detach power->resp_vq before
  dcp_hfi_quiesce_queues()
- [High] drm/msm/dcp: broad VIRTIO_ID_VENDOR match causes drvdata type
  confusion
- [Medium] drm/msm/dcp: dcp_dpu_kms_destroy() detaches IOMMU before
  unmapping DCS buffers
- [Medium] drm/msm/dcp: unchecked match pointer in
  dcp_component_register()
- [Medium] drm/msm/dcp: dangling dev->dma_parms after
  dcp_virtio_remove()
- [Medium] drm/msm/dcp: OF node refcount leak in dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: hfi_cb_enabled cleared before DRM shutdown in
  remove
- [Medium] drm/msm/dcp: hfi_cb_enabled set after DRM bringup in probe
- [Medium] drm/msm/dcp: missing HFI stop and VirtIO reset in
  dcp_virtio_shutdown()
- [Medium] drm/msm/dcp: early resp_vq publication in
  dcp_virtio_find_vqs()
- [Medium] drm/msm/dcp: unlocked virtqueue_kick() on resp_vq in probe
  and restore
- [Medium] drm/msm/dcp: premature shutdown_in_progress clear in
  dcp_virtio_restore()
- [Medium] drm/msm/dcp: VirtIO driver hard-coupled to host IPCC via
  dcp_power
- [Low] drm/msm/dcp: busid[32] truncates platform device name in
  dcp_subsystem_dev_init()
- [Low] drm/msm/dcp: use pm_sleep_ptr()/pm_ptr() for VirtIO PM ops
- [Low] drm/msm/dcp: duplicated HFI queue teardown in dcp_virtio.c
--

commit 7562feb766446c7890cd1d14596700a3edd877af
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP VirtIO driver

This commit adds the DCP VirtIO function driver that sets up the
display-subsystem platform device and IOMMU identity, initializes the
VirtIO queues and HFI transport, registers the MSM DRM component master,
and wires up suspend, resume, remove, and shutdown callbacks.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_dpu_kms.c
> index c589de1f9beb4..7c40066dfe646 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> @@ -766,7 +766,9 @@ int dcp_kms_init(struct drm_device *ddev)
> =20
>  	dcp_kms->dev =3D ddev;
>  	if (drv) {
> +		down_write(&drv->hfi_cb_lock);
>  		drv->kms =3D dcp_kms;
> +		up_write(&drv->hfi_cb_lock);
>  		dcp_kms->pm_dev =3D &drv->dcp_subsystem_dev->dev;
>  	}

[Severity: High]
Does tying drv->hfi_cb_enabled and drv->kms teardown to VirtIO probe/remove
instead of component bind/unbind leave a use-after-free when a sub-component
unbinds independently?

If a DSI panel detaches via dcp_dsi_host_detach() -> component_del(),
msm_drm_unbind() runs dcp_dpu_kms_destroy() and drm_dev_put(), freeing
drm_device and all drmm-allocated dcp_crtc objects.  dcp_dpu_kms_destroy()
never takes drv->hfi_cb_lock or clears drv->hfi_cb_enabled, drv->kms, or
dcp_kms->crtcs[], so active HFI callbacks can still reach freed memory:

CPU0                         CPU1
dcp_dsi_host_detach()
  component_del()
    msm_drm_unbind()
      dcp_dpu_kms_destroy()
      drm_dev_put()  /* frees dcp_crtc */
                             dcp_hfi_resp_work()
                               dcp_crtc_hfi_kms_lock()
                                 /* hfi_cb_enabled still true */
                               dcp_crtc_find_by_session_id()
                                 spin_lock_irqsave(&dcp_crtc->spin_lock)
                                   <-- use-after-free

On deferred bind or rebind while hfi_cb_enabled is already true,
dcp_kms_init() also updates dcp_kms->dev outside drv->hfi_cb_lock and
publishes drv->kms before dcp_dpu_setup_pipeline() resets and repopulates
dcp_kms->crtcs[] without locking.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.c b/drivers/gpu/drm/msm/dcp/=
dcp_drv.c
> new file mode 100644
> index 0000000000000..febc1cce73eb0
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_drv.c
> @@ -0,0 +1,216 @@

[ ... ]

> +	char busid[32];
> +	bool iommu_mapped;
> +	int ret;
> +
> +	dcp_subsystem_node =3D of_node_get(vdev->dev.of_node);
> +	if (!dcp_subsystem_node) {
> +		dev_err(&vdev->dev, "no DCP subsystem DT node\n");
> +		return -ENODEV;
> +	}
> +
> +	snprintf(busid, sizeof(busid), "display-subsystem.%s",
> +		 dev_name(vdev->dev.parent));

[Severity: Low]
Is busid[32] large enough for the formatted platform device name?  The
"display-subsystem." prefix takes 18 bytes, leaving only 13 characters plus
NUL, so a parent name like 9be8000.virtio (14 characters) is truncated to
display-subsystem.9be8000.virti and could collide across instances.  Using
kasprintf() or a larger buffer would avoid truncation.

[ ... ]

> +	dev->dma_parms =3D &drv->dcp_subsystem_dma_parms;
> +	dma_set_max_seg_size(dev, UINT_MAX);

[Severity: Medium]
Can pointing dev->dma_parms into devm-allocated struct dcp_drv leave a
dangling pointer after dcp_virtio_remove()?

When a userspace client still holds an open DRM fd or dma-buf during
dcp_virtio_remove(), drm_device keeps a get_device() reference on
&dcp_subsystem_dev->dev while devres_release_all(&vdev->dev) frees drv.
Subsequent DMA calls on drm_dev_dma_dev() then read freed
drv->dcp_subsystem_dma_parms.  of_platform_device_create() already sets
pdev->dev.dma_parms =3D &pdev->dma_parms with a matching device lifetime, so
using the embedded dma_parms avoids this.

> +	ret =3D of_dma_configure_id(dev, dcp_subsystem_node, true, NULL);
> +	if (ret) {
> +		dev_err(dev, "of_dma_configure_id failed: %d\n", ret);
> +		goto err_destroy;
> +	}

[Severity: High]
Should dcp_subsystem_dev_init() widen the DMA mask with
dma_set_mask_and_coherent(dev, ~0) like msm_drv_probe() does?

of_platform_device_create() initializes a 32-bit DMA mask and
of_dma_configure_id() does not widen it when no dma-ranges property is
present.  Once msm_kms_init_vm() attaches an unmanaged display IOMMU domain,
dma_map_sgtable() in msm_gem.c falls back to dma-direct and forces GEM
scanout buffers above 4 GiB through SWIOTLB or fails with -EIO.

[Severity: High]
Does calling of_dma_configure_id() on dcp_subsystem_node inherit dma-cohere=
nt
from the parent virtio-mmio node and break MSM_BO_WC cache maintenance?

of_dma_is_coherent() walks up to the parent virtio node, which sets
dma-coherent in the binding, so dev_is_dma_coherent(dev) becomes true.
msm_gem maps MSM_BO_WC scanout buffers without IOMMU_CACHE and relies on
dma_map_sgtable() to clean dirty CPU cache lines, which
iommu_dma_sync_sg_for_device() skips when the device is marked coherent,
leading to framebuffer corruption.

[ ... ]

> +int dcp_component_register(struct dcp_drv *drv)
> +{
> +	struct device *dev =3D &drv->dcp_subsystem_dev->dev;
> +	struct component_match *match =3D NULL;
> +	int ret;
> +
> +	ret =3D dcp_dpu_kms_init_dsi_bridges(drv->kms, &match);
> +	if (ret) {
> +		dev_err(dev, "DSI host initialization failed: %d\n", ret);
> +		dcp_dpu_kms_cleanup_bridges(drv->kms);
> +		return ret;
> +	}

[Severity: Medium]
Does dcp_dsi_bridge_init() leak its OF node reference on dsi_bridge->dcp_np
if initialization fails?

dcp_dsi_bridge_init() takes of_node_get(dcp_np), but its err_unwind_dma err=
or
path does not call of_node_put(dsi_bridge->dcp_np) when dma_alloc_coherent(=
),
device_add(), or mipi_dsi_host_register() fails, and the failed bridge is
never stored in dcp_kms->dsi_bridge[] for dcp_dpu_kms_cleanup_bridges() to
release.

> +	/* A GPU is optional for the DCP display-only DRM device. */
> +	ret =3D msm_add_gpu_components(dev, NULL, &match);
> +	if (ret)
> +		dev_err(dev, "failed to add GPU components: %d\n", ret);

[Severity: High]
Does unconditionally calling msm_add_gpu_components() here conflict with the
standalone Adreno GPU master when msm_separate_gpu_kms_components() is true?

msm_separate_gpu_kms_auto() only counts MDSS and MDP4 display subsystems, so
on a DCP platform with an Adreno GPU it returns true by default and
adreno_probe() registers its own GPU component master.  Because a component
can only bind to one aggregate device, whichever master binds second stays
permanently unbound, and if DCP claims the GPU first, msm_drm_bind() still
selects display-only msm_kms_driver.  Gating this on
!msm_separate_gpu_kms_components() like msm_drv_probe() avoids the conflict.

> +	ret =3D component_master_add_with_match(dev, &msm_drm_ops, match);

[Severity: Medium]
Can match be NULL or an ERR_PTR here, causing a dereference crash in
component_master_add_with_match()?

__component_match_add() stores ERR_PTR(-ENOMEM) in *matchptr on allocation
failure, and match stays NULL if the DT node has no valid graph endpoints a=
nd
no GPU is present.  component_master_add_with_match() dereferences match->n=
um
unconditionally, so IS_ERR_OR_NULL(match) needs to be checked (cleaning up
bridges on error) before calling it.

[ ... ]

> +void dcp_component_unregister(struct dcp_drv *drv)
> +{
> +	struct device *dev =3D &drv->dcp_subsystem_dev->dev;
> +
> +	component_master_del(dev, &msm_drm_ops);
> +	/* Host unregister calls component_del(); do it after master unbind. */
> +	dcp_dpu_kms_cleanup_bridges(drv->kms);
> +}

[Severity: Medium]
Does component_master_del() detach the display IOMMU domain before the DSI
DCS buffers are unmapped?

dcp_dpu_kms_destroy() detaches and drops kms->vm without calling
dcp_dsi_bridge_unmap_buffers(), leaving dsi_bridge->dcs_mapped set.  When
dcp_dpu_kms_cleanup_bridges() runs afterward, dcp_dsi_dual_unmap_buf() calls
iommu_unmap() with display-domain IOVAs against the restored default DMA
domain; on component unbind and rebind, dcp_dsi_bridge_map_buffers() sees
dcs_mapped still true and skips mapping the DCS buffers into the new domain.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.c b/drivers/gpu/drm/msm/d=
cp/dcp_virtio.c
> new file mode 100644
> index 0000000000000..2c36b8ab0bac7
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
> @@ -0,0 +1,339 @@

[ ... ]

> +	ret =3D dcp_power_set_resp_vq(&vdev->dev, vqs[DCP_VQ_RESP]);
> +	if (ret)
> +		vdev->config->del_vqs(vdev);

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], does calling
dcp_power_set_resp_vq() from dcp_virtio_find_vqs() and dcp_virtio_del_vqs()
still break the VirtIO transport abstraction by coupling the function driver
directly to the host IPCC power provider?  If DCP is exported to a VM or ru=
ns
over a standard VirtIO transport without a qcom,dcp-power grandparent, probe
and restore will fail here.

[Severity: Medium]
Does publishing vqs[DCP_VQ_RESP] to dcp_power here race with HFI queue
initialization and error unwind?

power->power_notify_irq is already active, so an IPCC interrupt can invoke
dcp_power_handle_rx() -> vring_interrupt() while dcp_hfi_init() or
dcp_hfi_restore_queues() is pre-posting response buffers without locking, or
detaching unused buffers on error unwind, and before virtio_device_ready()
sets DRIVER_OK.  Deferring dcp_power_set_resp_vq() until after HFI queue
pre-posting and virtio_device_ready() would close this window.

[ ... ]

> +	/* The VirtIO function node identifies DCP on the generic MMIO host. */
> +	if (!vdev->dev.of_node ||
> +	    !of_device_is_compatible(vdev->dev.of_node, "virtio,device34"))
> +		return -ENODEV;

[Severity: High]
Can this match any non-DCP Qualcomm VIRTIO_ID_VENDOR device and cause drvda=
ta
type confusion in dcp_power_get_from_vdev()?

dcp_virtio_id_table matches { VIRTIO_ID_VENDOR, PCI_VENDOR_ID_QCOM }, and
virtio_device_of_init() requires compatible "virtio,device34" on every
OF-backed device with ID 0x34.  Without verifying that
vdev->dev.parent->parent is actually a qcom,dcp-power device,
dcp_power_get_from_vdev() blindly casts an unrelated grandparent's drvdata =
to
struct dcp_power *, and dcp_power_set_resp_vq() then locks and writes
power->resp_vq into foreign memory.

[ ... ]

> +	virtio_device_ready(vdev);
> +	virtqueue_kick(drv->hfi->resp_vq);

[Severity: Medium]
Can this unlocked virtqueue_kick() on resp_vq (and the matching call in
dcp_virtio_restore()) race with dcp_hfi_resp_work()?

Once virtio_device_ready() runs, an interrupt can schedule
dcp_hfi_resp_work(), which serializes resp_vq access under
hfi->resp_drain_lock.  Calling virtqueue_kick() without that lock violates
virtqueue single-caller exclusivity and can corrupt vq->num_added in
virtqueue_kick_prepare_split().

[ ... ]

> +	dcp_kms =3D devm_kzalloc(&drv->dcp_subsystem_dev->dev, sizeof(*dcp_kms)=
, GFP_KERNEL);

[Severity: High]
Does allocating dcp_kms with devm_kzalloc() on dcp_subsystem_dev cause a
use-after-free in dcp_pipe_alloc_obj_fini() when a DRM fd outlives driver
removal?

dcp_pipe_alloc_obj_init() registers dcp_pipe_alloc_obj_fini() as a drmm
action on drm_device, which runs only when the last open DRM fd closes.
During dcp_virtio_remove(), dcp_subsystem_dev_deinit() calls
of_platform_device_destroy() -> device_del() -> devres_release_all(), freei=
ng
dcp_kms immediately even though drm_device still holds a get_device()
reference, so dcp_pipe_alloc_obj_fini() later tears down freed
dcp_kms->pipe_alloc_obj.

[ ... ]

> +	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
> +	if (ret) {
> +		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
> +		goto err_hfi_deinit;
> +	}

[Severity: High]
Does calling msm_kms_init() here leak a workqueue and MAX_CRTCS kthread
workers on every component bind?

dcp_kms_init() calls msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs) a
second time during component bind without destroying the first instance,
overwriting and leaking kms->wq and kms->pending_timers[] kthreads.  If pro=
be
fails after this point or dcp_virtio_remove() runs before component bind,
msm_kms_destroy() is also never called before devres frees dcp_kms.

[ ... ]

> +	/* Component binding now sees initialized HFI, capabilities, and IOMMU =
state. */
> +	ret =3D dcp_component_register(drv);
> +	if (ret) {
> +		dev_err_probe(&vdev->dev, ret, "component register failed\n");
> +		goto err_hfi_deinit;
> +	}
> +
> +	down_write(&drv->hfi_cb_lock);
> +	drv->hfi_cb_enabled =3D true;
> +	up_write(&drv->hfi_cb_lock);

[Severity: Medium]
Does setting drv->hfi_cb_enabled after dcp_component_register() drop HFI
events during synchronous DRM bringup?

When all sub-components are already present,
component_master_add_with_match() synchronously runs msm_drm_init() ->
drm_client_setup(), kicking off an initial modeset while drv->hfi_cb_enabled
is still false.  dcp_crtc_hfi_kms_lock() drops the resulting VSYNC and
FRAME_SCAN_START events, causing dcp_crtc_wait_for_commit_done() to hit its
500 ms timeout.

[ ... ]

> +	dcp_hfi_stop(drv->hfi);
> +	virtio_reset_device(vdev);
> +	virtio_synchronize_cbs(vdev);
> +	if (drv->vqs_allocated) {
> +		dcp_hfi_quiesce_queues(drv->hfi);
> +		dcp_virtio_del_vqs(vdev);
> +		drv->vqs_allocated =3D false;
> +	}

[Severity: High]
Does detaching power->resp_vq inside dcp_virtio_del_vqs() after
dcp_hfi_quiesce_queues() race with dcp_power_irq() and risk a use-after-free
of struct dcp_hfi?

virtio_synchronize_cbs() only synchronizes the virtio-mmio IRQ, not
dcp_power's separate IPCC IRQ, so dcp_power_handle_rx() can still call
vring_interrupt() on resp_vq during virtio_reset_device() and
dcp_hfi_quiesce_queues().  During dcp_virtio_remove(), it can also re-queue
hfi->resp_work after the final cancel_work_sync():

CPU0                              CPU1
dcp_virtio_remove()               dcp_power_handle_rx()
                                    vring_interrupt(..., power->resp_vq)
                                      dcp_hfi_resp_callback()
                                        /* shutdown_in_progress =3D=3D 0 */
  dcp_hfi_stop()
  virtio_reset_device()
  virtio_synchronize_cbs()
  dcp_hfi_quiesce_queues()
    cancel_work_sync(&resp_work)
  dcp_virtio_del_vqs()
    dcp_power_set_resp_vq(NULL)
      /* waits on power->irq_lock */
                                        schedule_work(&hfi->resp_work)
                                      /* unlocks power->irq_lock */
/* remove returns, devres frees hfi */
                                  dcp_hfi_resp_work()  <-- use-after-free

The same ordering issue is present in dcp_virtio_freeze() and the error path
of dcp_virtio_restore().  Detaching power->resp_vq before
dcp_hfi_quiesce_queues() avoids both the vring race and the workqueue UAF.

[ ... ]

> +#ifdef CONFIG_PM_SLEEP
> +static int dcp_virtio_freeze(struct virtio_device *vdev)
> +{
> +	struct dcp_drv *drv =3D vdev->priv;
> +
> +	dcp_hfi_stop(drv->hfi);
> +	virtio_reset_device(vdev);
> +	virtio_synchronize_cbs(vdev);
> +	if (drv->vqs_allocated) {
> +		dcp_hfi_quiesce_queues(drv->hfi);
> +		dcp_virtio_del_vqs(vdev);
> +		drv->vqs_allocated =3D false;
> +	}
> +	drv->hfi->cmd_vq =3D NULL;
> +	drv->hfi->resp_vq =3D NULL;
> +
> +	return 0;
> +}

[Severity: Low]
dcp_virtio_freeze() duplicates the 10-line HFI stop and VirtIO queue teardo=
wn
sequence from dcp_virtio_hfi_cleanup().  Extracting a shared helper would
keep the remove, probe-error, and freeze paths in sync.

> +	ret =3D dcp_hfi_restore_queues(drv->hfi, vqs[DCP_VQ_CMD],
> +				     vqs[DCP_VQ_RESP]);
> +	if (ret) {
> +		virtio_reset_device(vdev);
> +		virtio_synchronize_cbs(vdev);
> +		dcp_hfi_quiesce_queues(drv->hfi);
> +		drv->vqs_allocated =3D false;
> +		dcp_virtio_del_vqs(vdev);
> +		drv->hfi->cmd_vq =3D NULL;
> +		drv->hfi->resp_vq =3D NULL;
> +		return ret;
> +	}
> +
> +	virtio_device_ready(vdev);
> +	virtqueue_kick(vqs[DCP_VQ_RESP]);

[Severity: Medium]
Does dcp_hfi_restore_queues() clear hfi->shutdown_in_progress too early and
without locking?

Because dcp_hfi_restore_queues() runs before virtio_device_ready() and sets
cmd_vq, resp_vq, and shutdown_in_progress without holding cmd_lock or
resp_drain_lock, concurrent HFI senders can submit and kick virtqueues befo=
re
DRIVER_OK is set, or observe shutdown_in_progress =3D=3D 0 while still read=
ing a
stale NULL cmd_vq on weakly ordered ARM64.

[ ... ]

> +	/* Drain current callbacks and block HFI access before DRM teardown. */
> +	down_write(&drv->hfi_cb_lock);
> +	drv->hfi_cb_enabled =3D false;
> +	up_write(&drv->hfi_cb_lock);
> +
> +	dcp_component_unregister(drv);

[Severity: Medium]
Does clearing drv->hfi_cb_enabled before dcp_component_unregister() stall
in-flight atomic commits during DRM shutdown?

dcp_component_unregister() invokes drm_atomic_helper_shutdown(), and any
in-flight commit waiting in dcp_crtc_wait_for_commit_done() relies on
dcp_crtc_hfi_frame_scan_start_cb(), which dcp_crtc_hfi_kms_lock() drops once
hfi_cb_enabled is false, forcing a 500 ms timeout.

[ ... ]

> +/* KMS shutdown must complete while the firmware transport is available.=
 */
> +static void dcp_virtio_shutdown(struct virtio_device *vdev)
> +{
> +	struct dcp_drv *drv =3D vdev->priv;
> +
> +	pm_runtime_get_sync(&drv->dcp_subsystem_dev->dev);
> +	msm_kms_shutdown(drv->dcp_subsystem_dev);
> +	pm_runtime_put_noidle(&drv->dcp_subsystem_dev->dev);
> +}

[Severity: Medium]
Should dcp_virtio_shutdown() stop HFI, detach power->resp_vq, and call
virtio_device_shutdown(vdev) after msm_kms_shutdown()?

When a VirtIO driver provides a custom .shutdown callback,
virtio_dev_shutdown() skips the default virtio_device_shutdown().  Returning
without quiescing HFI and resetting the VirtIO device leaves workqueues, IP=
CC
IRQ forwarding, and pre-posted DMA rings active during IOMMU teardown on
shutdown or kexec.

[ ... ]

> +static const struct dev_pm_ops dcp_virtio_pm_ops =3D {
> +	.prepare =3D dcp_pm_prepare,
> +	.complete =3D dcp_pm_complete,
> +};
> +
> +static struct virtio_driver dcp_virtio_driver =3D {
> +	.driver =3D {
> +		.name  =3D "qcom-dcp-hfi",
> +		.owner =3D THIS_MODULE,
> +		.pm    =3D &dcp_virtio_pm_ops,
> +	},

[Severity: Low]
Should .prepare and .complete be wrapped with pm_sleep_ptr() and .driver.pm
with pm_ptr() (or pm_sleep_ptr(), as in dcp_power_driver) so the sleep
callbacks can be dropped when CONFIG_PM_SLEEP or CONFIG_PM is disabled?

[1] https://lore.kernel.org/r/ib5ts37i4f7qx4wqoscawrwnpeld3pcnarb4w7y3z4b3k=
olgkf@5avoy2fyp22l

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D22
