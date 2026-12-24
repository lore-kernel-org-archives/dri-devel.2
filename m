Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3097F606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcSEDzt8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 942E910E0B8;
	Thu, 24 Dec 2026 06:32:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF4C210E0B8
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:32:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF7D76017D;
 Thu, 24 Dec 2026 06:32:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CBF41F000DA;
 Thu, 24 Dec 2026 06:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093941;
 bh=yryFMp3gsLuxtHYAinV9CwrVqbRCJblwIgGLUGY7v+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZcSEDzt8btyDZcEdSYHq/JWJEePz0r+p12SxSPsAuPho1QRbdt6CDlP/+LN5Spy9L
 ofYL4m0KSE/r54g5BwMDD+ZMBiFQdD8UZRsD1v+g5Fnn4YaRb7b31X+L+3YIP8Z4la
 85GfpYVWdxy8YGaJKZvSmVZIkKfCBQIKHTYAN92xej79CofraeF8xlzjDZn8E7/OwF
 3w62r2306aQJHQx5KhHdi3DZiYQxqISqIvU0XQZLP4MZGI8V7+j8QQhZNUet8EBHCz
 llrxZyli/xPhQ0ZrT562H9vjCFk/NHhtGQ7PblTFurmsr128BF8SuVfQ0z+mc8W9Yy
 KGxtiFckNDoUg==
Message-ID: <sashiko-outbox-286938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/25] drm/msm/dcp: Add DCP VirtIO driver
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-22-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-22-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:32:18 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 23 potential
issues to consider:
- [High] drm/msm/dcp: unconditional GPU component matching in
  dcp_component_register()
- [High] drm/msm/dcp: missing 64-bit DMA mask setup in
  dcp_subsystem_dev_init()
- [High] drm/msm/dcp: component_mutex self-deadlock on bridge cleanup
  during unbind
- [High] drm/msm/dcp: dcp_hfi_stop() cancels resource_vote_work before
  resp_work
- [High] drm/msm/dcp: dcp_power resp_vq cleared after HFI queue quiesce
  causing UAF
- [High] drm/msm/dcp: stack completion UAF on timeout in
  dcp_hfi_send_sync_on_vq()
- [High] drm/msm/dcp: overly broad virtio match causes drvdata type
  confusion
- [High] drm/msm/dcp: duplicate msm_kms_init() in dcp_virtio_probe()
  leaks kthreads
- [High] drm/msm/dcp: UAF of dcp_crtc and drm_device during
  dcp_virtio_remove()
- [High] drm/msm/dcp: detach power->resp_vq before
  dcp_hfi_quiesce_queues()
- [High] drm/msm/dcp: unlocked virtqueue_kick() on resp_vq in probe and
  restore
- [Medium] drm/msm/dcp: unchecked match pointer in
  dcp_component_register()
- [Medium] drm/msm/dcp: unbalanced pm_runtime_enable()/disable() on
  dcp_subsystem_dev
- [Medium] drm/msm/dcp: bridge cleanup on deferred bind or unbind breaks
  rebind
- [Medium] drm/msm/dcp: dangling dev->dma_parms pointer after
  dcp_virtio_remove()
- [Medium] drm/msm/dcp: OF node refcount leak on dcp_dsi_bridge_init()
  error path
- [Medium] drm/msm/dcp: VirtIO driver hard-coupled to host IPCC via
  dcp_power
- [Medium] drm/msm/dcp: missing HFI stop and device reset in
  dcp_virtio_shutdown()
- [Medium] drm/msm/dcp: missing virtio_synchronize_cbs() before
  del_vqs() on probe error
- [Medium] drm/msm/dcp: early resp_vq publication in
  dcp_virtio_find_vqs()
- [Medium] drm/msm/dcp: premature shutdown_in_progress clear in
  dcp_virtio_restore()
- [Low] drm/msm/dcp: busid buffer truncation in dcp_subsystem_dev_init()
- [Low] drm/msm/dcp: wrap PM sleep callbacks and ops with
  pm_sleep_ptr()/pm_ptr()
--

commit 8940dae20ec6754746d0c91f1a1b282be0533793
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP VirtIO driver

This commit adds the DCP VirtIO function driver, setting up the display
subsystem platform device, HFI transport, MSM DRM component registration,
and PM/shutdown hooks.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.c b/drivers/gpu/drm/msm/dcp/=
dcp_drv.c
> new file mode 100644
> index 0000000000000..11ef1255e83c3
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_drv.c
> @@ -0,0 +1,215 @@

[ ... ]

> +int dcp_subsystem_dev_init(struct dcp_drv *drv)
> +{
> +	struct virtio_device *vdev =3D drv->vdev;
> +	struct device_node *dcp_subsystem_node;
> +	struct platform_device *pdev;
> +	struct device *dev;
> +	char busid[32];

[ ... ]

> +	snprintf(busid, sizeof(busid), "display-subsystem.%s",
> +		 dev_name(vdev->dev.parent));

[Severity: Low]
Can busid[32] truncate the platform device name?

The "display-subsystem." prefix takes 18 bytes, leaving 13 characters plus
the NUL terminator.  A parent OF name like "9be8000.virtio" (14 characters)
gets truncated to "display-subsystem.9be8000.virti", which also risks sysfs
name collisions if multiple DCP instances share the same prefix.  Using
kasprintf() or a larger buffer would avoid this.

[ ... ]

> +	dev->dma_parms =3D &drv->dcp_subsystem_dma_parms;
> +	dma_set_max_seg_size(dev, UINT_MAX);

[Severity: Medium]
Can overwriting dev->dma_parms leave a dangling pointer after
dcp_virtio_remove()?

drv is allocated with devm_kzalloc() on vdev->dev, so it is freed as soon
as dcp_virtio_remove() returns.  Meanwhile, drm_dev_init() holds a
reference on &pdev->dev, keeping pdev->dev alive if userspace still holds
an open DRM fd or exported dma-buf.  Any subsequent DMA parameter query on
pdev->dev would then read freed memory.

of_platform_device_create() already sets pdev->dev.dma_parms to the
embedded &pdev->dma_parms whose lifetime matches pdev->dev, so keeping that
pointer avoids the mismatch.

> +
> +	ret =3D of_dma_configure_id(dev, dcp_subsystem_node, true, NULL);

[Severity: High]
Does dcp_subsystem_dev_init() leave dcp_subsystem_dev restricted to a
32-bit DMA mask?

of_platform_device_create() initializes dev->coherent_dma_mask to 32 bits,
and of_dma_configure_id() only narrows the mask via bitwise AND.  Unlike
msm_drv_probe(), which calls dma_set_mask_and_coherent(master_dev, ~0),
this path never widens the mask.

Once msm_kms_init_vm() attaches an unmanaged IOMMU domain,
dma_map_sgtable() in msm_gem.c routes through dma-direct and enforces that
32-bit mask, forcing GEM buffers above 4 GiB into SWIOTLB bounce buffering
or failing with -EIO.

[ ... ]

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +	pm_runtime_set_autosuspend_delay(dev, DCP_DPU_AUTOSUSPEND_DELAY_MS);
> +	pm_runtime_use_autosuspend(dev);

[ ... ]

> +void dcp_subsystem_dev_deinit(struct dcp_drv *drv)
> +{
> +	if (!drv->dcp_subsystem_dev)
> +		return;
> +
> +	pm_runtime_disable(&drv->dcp_subsystem_dev->dev);
> +	of_platform_device_destroy(&drv->dcp_subsystem_dev->dev, NULL);
> +	of_node_put(drv->dcp_subsystem_node);
> +	drv->dcp_subsystem_dev =3D NULL;
> +}

[Severity: Medium]
Are pm_runtime_enable() and pm_runtime_disable() unbalanced on
dcp_subsystem_dev?

dcp_subsystem_dev_init() enables runtime PM on dcp_subsystem_dev, reducing
disable_depth to 0.  When the component master binds, dcp_kms_init() calls
pm_runtime_enable(dcp_kms->pm_dev) a second time on the same device,
triggering the "Unbalanced pm_runtime_enable!" warning.  On remove, both
dcp_dpu_kms_destroy() and dcp_subsystem_dev_deinit() call
pm_runtime_disable().  Ownership of runtime PM enable/disable should live
in a single layer.

[ ... ]

> +int dcp_component_register(struct dcp_drv *drv)
> +{
> +	struct device *dev =3D &drv->dcp_subsystem_dev->dev;
> +	struct component_match *match =3D NULL;
> +	int ret;
> +
> +	ret =3D dcp_dpu_kms_init_dsi_bridges(drv->kms, &match);

[Severity: Medium]
Does cleaning up DSI bridges during bind failure or unbind permanently
break component rebind?

dcp_dpu_kms_init_dsi_bridges() is only called once here during VirtIO
probe.  If drm_bridge_attach() returns -EPROBE_DEFER in
dcp_dpu_kms_setup_bridges(), or if a sub-component unbinds and runs
dcp_dpu_kms_destroy(), dcp_dpu_kms_cleanup_bridges() destroys every bridge
and sets dcp_kms->dsi_bridge[] to NULL.  Every subsequent bind retry then
fails permanently with -ENODEV in dcp_dpu_kms_find_dsi_bridge().

[Severity: Medium]
Does dcp_dsi_bridge_init() leak the dsi_bridge->dcp_np OF node reference
on error?

dcp_dpu_kms_init_dsi_bridges() calls dcp_dsi_bridge_init(), which takes a
reference via of_node_get(dcp_np).  If dma_alloc_coherent(), device_add(),
or mipi_dsi_host_register() fails, err_unwind_dma frees the DMA buffers and
destroys the mutexes without calling of_node_put(dsi_bridge->dcp_np), and
the bridge is never stored in dcp_kms->dsi_bridge[] for later cleanup.

[ ... ]

> +	/* A GPU is optional for the DCP display-only DRM device. */
> +	ret =3D msm_add_gpu_components(dev, NULL, &match);
> +	if (ret)
> +		dev_err(dev, "failed to add GPU components: %d\n", ret);

[Severity: High]
Can calling msm_add_gpu_components() unconditionally here break component
binding on platforms with an Adreno GPU?

msm_separate_gpu_kms_auto() only counts MDSS and MDP4 display subsystems,
not DCP, so msm_separate_gpu_kms_components() returns true by default on a
single-GPU DCP platform.  adreno_probe() then registers its own standalone
GPU component master via msm_gpu_probe() matching the same GPU and GMU
nodes.

Because a component can only belong to one aggregate device, both masters
compete for those components: if Adreno binds first, DCP never binds and
display fails to come up; if DCP binds first, GPU DRM bringup breaks.
msm_drv_probe() guards this call with !msm_separate_gpu_kms_components().

> +
> +	ret =3D component_master_add_with_match(dev, &msm_drm_ops, match);

[Severity: Medium]
Can match be NULL or an ERR_PTR when passed to
component_master_add_with_match()?

__component_match_add() stores ERR_PTR(-ENOMEM) into *matchptr on
allocation failure and returns void, and neither
dcp_dpu_kms_init_dsi_bridges() nor msm_add_gpu_components() checks
IS_ERR(*matchptr).  Similarly, an empty ports node in DT (as in the
qcom,dcp-power binding example) with no GPU leaves match NULL.

component_master_add_with_match() immediately dereferences match->num in
component_match_realloc(), which will oops if IS_ERR_OR_NULL(match) is not
checked first.

[ ... ]

> +void dcp_component_unregister(struct dcp_drv *drv)
> +{
> +	struct device *dev =3D &drv->dcp_subsystem_dev->dev;
> +
> +	component_master_del(dev, &msm_drm_ops);
> +	dcp_dpu_kms_cleanup_bridges(drv->kms);
> +}

[Severity: High]
Does tearing down DSI bridges inside component unbind cause a recursive
self-deadlock on component_mutex?

When a MIPI DSI panel is attached, dcp_dsi_host_attach() registers
dsi_host_dev as a component.  On driver removal, component_master_del()
takes the global component_mutex and tears down the aggregate device:

component_master_del()
  mutex_lock(&component_mutex)
  take_down_aggregate_device()
    msm_drm_unbind()
      msm_drm_uninit()
        msm_drm_kms_uninit()
          dcp_dpu_kms_destroy()
            dcp_dpu_kms_cleanup_bridges()
              dcp_dsi_bridge_cleanup()
                mipi_dsi_host_unregister()
                  dcp_dsi_host_detach()
                    component_del()
                      mutex_lock(&component_mutex)  <-- self-deadlock

The same deadlock also triggers under component_mutex during
component_master_add_with_match() if bind fails.  In addition,
msm_drm_kms_uninit() runs before component_unbind_all(), so
dcp_dsi_bridge_cleanup() deletes and puts dsi_host_dev while the component
is still bound.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.c b/drivers/gpu/drm/msm/d=
cp/dcp_virtio.c
> new file mode 100644
> index 0000000000000..880445e8369c1
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
> @@ -0,0 +1,325 @@

[ ... ]

> +static int dcp_virtio_find_vqs(struct virtio_device *vdev,
> +			       struct virtqueue *vqs[DCP_NUM_VQS])
> +{
> +	struct virtqueue_info vqs_info[DCP_NUM_VQS] =3D {
> +		[DCP_VQ_CMD]  =3D { .name =3D "cmd",  .callback =3D dcp_hfi_cmd_callba=
ck },
> +		[DCP_VQ_RESP] =3D { .name =3D "resp", .callback =3D dcp_hfi_resp_callb=
ack },
> +	};
> +	int ret;
> +
> +	ret =3D virtio_find_vqs(vdev, DCP_NUM_VQS, vqs, vqs_info, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D dcp_power_set_resp_vq(&vdev->dev, vqs[DCP_VQ_RESP]);
> +	if (ret)
> +		vdev->config->del_vqs(vdev);
> +
> +	return ret;
> +}

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], does calling
dcp_power_set_resp_vq() here hard-couple the VirtIO function driver to the
host IPCC mechanism?

Treating dcp_power_set_resp_vq() as mandatory and driving response
virtqueue interrupts from dcp_power_handle_rx() breaks the VirtIO transport
abstraction: if DCP is exported to a VM without a qcom,dcp-power
grandparent, probe and restore fail instead of using standard VirtIO
notifications.

[Severity: Medium]
Is it safe to publish resp_vq to dcp_power here before HFI buffers are
pre-posted and before virtio_device_ready() is called?

power->power_notify_irq is already active from dcp_power_probe(), so
dcp_power_handle_rx() can invoke vring_interrupt() on resp_vq while
dcp_hfi_init() or dcp_hfi_restore_queues() is pre-posting (or, on error,
detaching) buffers without locking.  When CONFIG_VIRTIO_HARDEN_NOTIFICATION
is disabled, an IPCC interrupt can also fire dcp_hfi_resp_callback() before
DRIVER_OK.  Publishing resp_vq should wait until queue setup succeeds and
the device is ready.

[Severity: Medium]
Does the error path here (and err_del_vqs in dcp_virtio_probe()) need
virtio_reset_device() and virtio_synchronize_cbs() before del_vqs()?

vm_find_vqs() registers vm_interrupt() with IRQF_SHARED, and vm_del_vqs()
frees every virtqueue before calling free_irq().  Deleting the virtqueues
without resetting the device and synchronizing callbacks first lets an
in-flight vm_interrupt() traverse and dereference freed virtqueues.

[ ... ]

> +static int dcp_virtio_probe(struct virtio_device *vdev)
> +{

[ ... ]

> +	/* The VirtIO function node identifies DCP on the generic MMIO host. */
> +	if (!vdev->dev.of_node ||
> +	    !of_device_is_compatible(vdev->dev.of_node, "virtio,device34"))
> +		return -ENODEV;

[Severity: High]
Can this broad VirtIO match bind to non-DCP Qualcomm vendor devices and
corrupt unrelated driver data?

dcp_virtio_id_table matches { VIRTIO_ID_VENDOR, PCI_VENDOR_ID_QCOM }, and
virtio_device_of_init() requires "virtio,device34" on every OF-backed
VIRTIO_ID_VENDOR (0x34) device, so this compatible check does not
distinguish DCP from other Qualcomm vendor VirtIO devices.

dcp_virtio_find_vqs() then calls dcp_power_set_resp_vq() ->
dcp_power_get_from_vdev(), which casts dev_get_drvdata(dev->parent->parent)
to struct dcp_power * without verifying the grandparent's driver or DT
compatible.  On any non-DCP Qualcomm vendor VirtIO device,
dcp_power_set_resp_vq() will lock and write power->resp_vq into foreign
driver memory.

[ ... ]

> +	virtio_device_ready(vdev);
> +	virtqueue_kick(drv->hfi->resp_vq);

[Severity: High]
Can calling virtqueue_kick() on resp_vq without hfi->resp_drain_lock race
with dcp_hfi_resp_work()?

Once virtio_device_ready() runs, an interrupt can immediately schedule
dcp_hfi_resp_work(), which operates on resp_vq under hfi->resp_drain_lock:

CPU0                              CPU1
virtio_device_ready(vdev)
                                  dcp_hfi_resp_callback()
                                    schedule_work(&hfi->resp_work)
virtqueue_kick(resp_vq)           dcp_hfi_resp_work()
  virtqueue_kick_prepare_split()    spin_lock_irqsave(&resp_drain_lock)
    START_USE(vq)                   virtqueue_disable_cb(vq)
    vq->num_added =3D 0  <-- concurrent vq access

The same unlocked virtqueue_kick() occurs in dcp_virtio_restore().
Concurrent access violates the VirtIO ring exclusivity contract, corrupting
vq->num_added and triggering panic() in START_USE(vq) with DEBUG enabled.

> +
> +	ret =3D dcp_hfi_send_device_init(drv->hfi);

[Severity: High]
Can a timeout in dcp_hfi_send_sync_on_vq() cause a stack use-after-free of
struct dcp_hfi_completion?

dcp_hfi_send_sync_on_vq() (reached via dcp_hfi_send_device_init() and
runtime HFI commands) inserts stack-allocated comp into hfi->pending_xa.
In dcp_hfi_resp_work(), resp_drain_lock is dropped before calling
dcp_hfi_complete_pending(), which removes comp under pending_lock and then
writes to comp with no locks held:

CPU0                              CPU1
wait_for_completion_timeout()     dcp_hfi_complete_pending()
                                    comp =3D dcp_hfi_pending_find()
  (times out)
  spin_lock(&resp_drain_lock)
  dcp_hfi_pending_find() -> NULL
  spin_unlock(&resp_drain_lock)
  return -ETIMEDOUT
  (stack frame unwound)
                                    comp->status =3D status  <-- stack UAF
                                    complete(&comp->done)

Because CPU0 ignores the NULL return from dcp_hfi_pending_find(), it
returns while CPU1 still holds a pointer to the stack variable.  If
dcp_hfi_pending_find() returns NULL on timeout, CPU0 needs to wait for
comp.done before returning (or completion must happen under pending_lock).

[ ... ]

> +	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
> +	if (ret) {
> +		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
> +		goto err_hfi_deinit;
> +	}
> +
> +	priv =3D msm_drm_alloc_priv(&drv->dcp_subsystem_dev->dev);
> +	if (!priv) {
> +		ret =3D -ENOMEM;
> +		goto err_hfi_deinit;
> +	}

[Severity: High]
Does calling msm_kms_init() here leak a workqueue and per-CRTC kthreads?

When the component master binds, dcp_kms_init() calls
msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs) a second time on the same
struct msm_kms, overwriting and permanently leaking the kms->wq workqueue
and all MAX_CRTCS atomic-worker kthreads allocated here.

In addition, neither err_hfi_deinit nor an unbound dcp_virtio_remove()
calls msm_kms_destroy(), so dcp_subsystem_dev_deinit() frees dcp_kms while
those leaked kthreads still reference dcp_kms->base.  Since dcp_kms_init()
owns msm_kms_init() paired with dcp_dpu_kms_destroy(), this call in
dcp_virtio_probe() should be removed.

[ ... ]

> +static void dcp_virtio_hfi_cleanup(struct dcp_drv *drv)
> +{
> +	struct virtio_device *vdev =3D drv->vdev;
> +
> +	if (!drv->hfi)
> +		return;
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
> +	dcp_hfi_deinit(drv->hfi);
> +}

[Severity: High]
Can dcp_hfi_stop() leave hfi->resource_vote_work still queued after
returning, leading to a use-after-free of struct dcp_hfi?

dcp_hfi_stop() cancels resource_vote_work before resp_work, but
dcp_hfi_resp_work() checks shutdown_in_progress only at entry and
dcp_hfi_dispatch_event() schedules resource_vote_work unconditionally:

CPU0                              CPU1
                                  dcp_hfi_resp_work()
                                    (past shutdown_in_progress check)
dcp_hfi_stop()
  shutdown_in_progress =3D 1
  cancel_work_sync(resource_vote)
  cancel_work_sync(resp_work)       dcp_hfi_dispatch_event()
                                      schedule_work(resource_vote_work)
dcp_virtio_remove() returns
devres frees hfi
                                  dcp_hfi_resource_vote_work()
                                    spin_lock(&hfi->resource_vote_lock)
                                      <-- use-after-free

Cancelling resp_work before resource_vote_work avoids re-scheduling it
during teardown and freeze.

[Severity: High]
Can detaching power->resp_vq inside dcp_virtio_del_vqs() after
dcp_hfi_quiesce_queues() cause a use-after-free of struct dcp_hfi?

virtio_synchronize_cbs() only synchronizes the virtio-mmio IRQ, not
dcp_power's separate IPCC IRQ or mailbox callback.  Because power->resp_vq
is still non-NULL until dcp_virtio_del_vqs(), an in-flight
dcp_power_handle_rx() can schedule resp_work after the final
cancel_work_sync():

CPU0                              CPU1
                                  dcp_power_handle_rx()
                                    vring_interrupt(0, power->resp_vq)
                                      dcp_hfi_resp_callback()
                                        (sees shutdown_in_progress =3D=3D 0)
dcp_hfi_stop()
virtio_synchronize_cbs()
dcp_hfi_quiesce_queues()
  cancel_work_sync(&hfi->resp_work)
dcp_virtio_del_vqs()
  dcp_power_set_resp_vq(NULL)
    (waits on power->irq_lock)
                                        schedule_work(&hfi->resp_work)
                                    spin_unlock(&power->irq_lock)
dcp_virtio_remove() returns
devres frees hfi
                                  dcp_hfi_resp_work()  <-- use-after-free

The same teardown ordering is duplicated in dcp_virtio_freeze().

> +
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
> +
> +static int dcp_virtio_restore(struct virtio_device *vdev)
> +{
> +	struct dcp_drv *drv =3D vdev->priv;
> +	struct virtqueue *vqs[DCP_NUM_VQS];
> +	int ret;
> +
> +	ret =3D dcp_virtio_find_vqs(vdev, vqs);
> +	if (ret)
> +		return ret;
> +	drv->vqs_allocated =3D true;
> +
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
> +
> +	return 0;
> +}

[Severity: High]
Can dcp_power_handle_rx() run vring_interrupt() concurrently with
dcp_hfi_quiesce_queues() during freeze, restore error cleanup, and
dcp_virtio_hfi_cleanup()?

All three paths call dcp_hfi_quiesce_queues() before dcp_virtio_del_vqs()
clears power->resp_vq:

CPU0                              CPU1
dcp_hfi_quiesce_queues()          dcp_power_handle_rx()
  virtqueue_disable_cb(resp_vq)     spin_lock_irqsave(&power->irq_lock)
  virtqueue_get_buf(resp_vq)        vring_interrupt(0, power->resp_vq)
  virtqueue_detach_unused_buf()       <-- concurrent vring access
dcp_virtio_del_vqs()
  dcp_power_set_resp_vq(NULL)

Because vm_synchronize_cbs() does not synchronize dcp_power's IPCC IRQ,
vring_interrupt() can corrupt virtqueue state while queues are being
drained (and schedule resp_work after cancel_work_sync()).
dcp_power_set_resp_vq(NULL) should run before virtio_synchronize_cbs(),
work cancellation, and dcp_hfi_quiesce_queues().

[Severity: Medium]
Does calling dcp_hfi_restore_queues() before virtio_device_ready() clear
shutdown_in_progress too early?

dcp_hfi_restore_queues() assigns hfi->cmd_vq and hfi->resp_vq and clears
shutdown_in_progress with a relaxed atomic_set() without holding cmd_lock
or resp_drain_lock.  Before virtio_device_ready() sets DRIVER_OK, a
concurrent sender or callback can observe shutdown_in_progress =3D=3D 0 and
notify a queue in violation of VirtIO 1.x section 3.1.1, or on weakly
ordered ARM64 observe a stale NULL hfi->cmd_vq.

virtio_device_ready() should precede clearing shutdown_in_progress, and
the queue pointer updates and flag clear should be synchronized under
cmd_lock and resp_drain_lock.

[ ... ]

> +static void dcp_virtio_remove(struct virtio_device *vdev)
> +{
> +	struct dcp_drv *drv =3D vdev->priv;
> +
> +	dev_dbg(&vdev->dev, "DCP VirtIO remove\n");
> +
> +	dcp_component_unregister(drv);
> +	dcp_panic_notifier_unregister(drv);
> +
> +	dcp_virtio_hfi_cleanup(drv);
> +
> +	dcp_subsystem_dev_deinit(drv);
> +}

[Severity: High]
Can dcp_hfi_resp_work() dereference freed dcp_crtc and drm_device objects
during dcp_virtio_remove()?

dcp_component_unregister() runs msm_drm_uninit() -> drm_dev_put(), freeing
struct drm_device and all drmm-allocated struct dcp_crtc objects, without
clearing drv->kms, dcp_kms->dev, or dcp_kms->crtcs[].  HFI remains live
until dcp_virtio_hfi_cleanup() runs later:

CPU0                              CPU1
dcp_component_unregister()
  msm_drm_uninit()
    drm_dev_put()
      (frees drm_device, dcp_crtc)
dcp_panic_notifier_unregister()
  synchronize_rcu()               dcp_hfi_resp_work()
                                    dcp_crtc_hfi_vblank_cb()
                                      dcp_crtc_find_by_session_id()
                                        dcp_crtc_get_session()
                                          spin_lock(&dcp_crtc->spin_lock)
                                            <-- use-after-free
dcp_virtio_hfi_cleanup()

Any async VSYNC or frame-scan event arriving during unregister or
synchronize_rcu() will lock freed dcp_crtc memory or dereference freed
dcp_kms->dev.

> +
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
Should dcp_virtio_shutdown() stop HFI and call virtio_device_shutdown()
after msm_kms_shutdown()?

When a virtio_driver provides .shutdown, virtio_dev_shutdown() skips the
default virtio_device_shutdown() call.  Returning without calling
dcp_hfi_stop(), dcp_power_set_resp_vq(NULL), and virtio_device_shutdown()
leaves HFI workqueues, IPCC forwarding, and VirtIO DMA rings active across
IOMMU teardown during reboot or kexec.  This also contradicts the commit
message, which states that shutdown is synchronized with in-flight HFI
activity.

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
.prepare and .complete in dcp_virtio_pm_ops should be wrapped with
pm_sleep_ptr(), and .driver.pm with pm_ptr() (or pm_sleep_ptr(), matching
dcp_power_driver), so the sleep callbacks and ops table can be dropped when
CONFIG_PM_SLEEP is disabled.  The #ifdef CONFIG_PM_SLEEP guards on .freeze
and .restore can also be replaced with pm_sleep_ptr().

[1] https://lore.kernel.org/r/ib5ts37i4f7qx4wqoscawrwnpeld3pcnarb4w7y3z4b3k=
olgkf@5avoy2fyp22l

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D22
