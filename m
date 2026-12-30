Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94896606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUvoRB9i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3D9410E703;
	Wed, 30 Dec 2026 06:43:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 274B910E703
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:43:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A18C611B8;
 Wed, 30 Dec 2026 06:43:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929581F000DA;
 Wed, 30 Dec 2026 06:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798613002;
 bh=OTpMm7gWBh3V+lJXLkXylj0KNZCZFBVsKhdlTxrMEys=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gUvoRB9icQE/0DBTVvDaUIwO0JMZ9AxLBDt88axKNaijIwmCPT8uCNLy51/A7Asek
 VQqKPmMZ1yTRsxC9gXi3079odxM3u6tKtUZKd39EjN0y7pK+6e1Q81RUjOfq+wuY4R
 z28NsF88nn9WEnxhebHuw9CX4UNF7Lb3PNe6UrVIT9mBVSkhqOYwENZBEuVSQeJc4h
 PFE+dmo911FFnZM+jV+j/YJGeQzik9m7vAawzytFmmdCOpsTyVz5twoxir2aZOWdos
 YQvlhmxhle0QEUiP9asYLYLzRbco6JYoNZa/DiRvv7bsMgy0SCr6TF/wR+Ltlv/Znu
 FdYYcA61UydkA==
Message-ID: <sashiko-outbox-292376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 24/25] drm/msm: Register the DCP backend
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:43:21 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] drm/msm/dcp: dcp_dpu_kms_destroy() detaches VM before unmapping
  DCS buffers
- [High] drm/msm/dcp: unsynchronized commit_pm_active races across
  concurrent commits
- [High] drm/msm/dcp: GPU and KMS component master conflict breaks
  binding
- [High] drm/msm/dcp: HFI callback UAF after sub-component unbind or
  unload
- [High] drm/msm/dcp: dcp_power_irq() teardown race causes UAF and vq
  corruption
- [Medium] drm/msm/dcp: NULL component_match dereference in
  dcp_component_register()
- [Medium] drm/msm/dcp: missing dma_set_mask_and_coherent() in
  dcp_subsystem_dev_init()
- [Medium] drm/msm/dcp: OF node refcount leak on dcp_np in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: dcp_dsi_dual_map_buf() maps IOVAs without
  reserving in kms->vm
- [Medium] drm/msm/dcp: missing drm_bridge reference for embedded
  dsi_host_dev
- [Medium] drm/msm/dcp: unlocked reinit_completion() races with
  dcp_power_handle_rx()
- [Medium] drm/msm/dcp: HFI callbacks enabled after
  dcp_component_register()
- [Medium] drm/msm/dcp: double msm_kms_init() leaks workqueue and timer
  kthreads
- [Medium] drm/msm/dcp: signed num_displays truncation causes uninit
  plane use
- [Medium] drm/msm/dcp: unverified grandparent drvdata cast in
  dcp_power_get_from_vdev()
--

commit 0fe2c3fe4d5392d03861193ea642d39a47831159
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Register the DCP backend

This commit registers and unregisters the DCP backend during MSM DRM module
init and exit.

> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
> index 20bf751fb3605..3dc1fedf0650a 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
>  	DBG("init");
>  	msm_mdp_register();
>  	msm_dpu_register();
> +	msm_dcp_register();
>  	msm_dsi_register();
>  	msm_hdmi_register();
>  	msm_dp_register();

[Severity: High]
Will activating DCP alongside Adreno break component master binding under
the default separate_gpu_kms =3D -1 setting?

msm_separate_gpu_kms_auto() counts only MDSS and MDP4 display subsystems,
so on a DCP SoC with one Adreno GPU msm_separate_gpu_kms_components()
returns true and adreno_probe() creates a standalone GPU master for the GPU
and GMU nodes.  dcp_component_register() still unconditionally calls
msm_add_gpu_components(), so both masters compete for the same GPU and GMU
components and whichever binds second can never bind (and if DCP wins first,
msm_drm_bind() still selects the KMS-only msm_kms_driver without GPU
rendering).

[Severity: High]
Can concurrent commits race on the unsynchronized dcp_kms->commit_pm_active
boolean and leak runtime PM references or abort active frames with -EIO?

msm_atomic_commit_tail() calls enable_commit() before lock_crtcs() and
disable_commit() after unlock_crtcs(), and msm_atomic_async_commit() also
calls disable_commit() after unlock_crtcs().  Overlapping commits across
CRTCs, or an async commit overlapping the next commit on the same CRTC, can
interleave:

CPU0 (commit A)                   CPU1 (commit B)
unlock_crtcs()
                                  dcp_dpu_kms_enable_commit()
                                    pm_runtime_resume_and_get()
                                    commit_pm_active =3D true
dcp_dpu_kms_disable_commit()
  if (commit_pm_active)
    pm_runtime_put_autosuspend()
    commit_pm_active =3D false
                                  dcp_crtc_atomic_begin()
                                    if (!commit_pm_active)  <-- -EIO abort
                                  dcp_dpu_kms_disable_commit()
                                    /* skips put, PM ref leaked */

Commit B drops the frame with -EIO and leaks its runtime PM reference,
keeping the device permanently active; two concurrent disable_commit() calls
can also both put the same reference and underflow usage_count.

[Severity: Medium]
Are HFI display callbacks silently dropped during synchronous component bind
in dcp_virtio_probe()?

dcp_virtio_probe() sets drv->hfi_cb_enabled =3D true only after
dcp_component_register() returns.  When all matched components are already
present, component_master_add_with_match() binds synchronously and runs
msm_drm_kms_post_init() -> drm_client_setup(), whose initial commit waits in
dcp_crtc_wait_for_commit_done() for dcp_crtc_hfi_frame_scan_start_cb().

Because dcp_crtc_hfi_kms_lock() returns NULL while !drv->hfi_cb_enabled, all
HFI VSYNC and frame scan events are dropped until probe finishes, stalling
the initial modeset for DCP_FRAME_DONE_TIMEOUT_MS (500 ms).

[Severity: Medium]
Does calling msm_kms_init() in both dcp_virtio_probe() and dcp_kms_init()
leak the ordered workqueue and pending-timer kthread workers?

dcp_virtio_probe() initializes dcp_kms->base via msm_kms_init(), which
allocates kms->wq and MAX_CRTCS kthread workers in kms->pending_timers[].
When the component master binds, dcp_kms_init() calls msm_kms_init() a
second time on the same struct msm_kms, overwriting and leaking the first
set.

The probe error path after msm_kms_init() and an unbound dcp_virtio_remove()
also skip msm_kms_destroy(), leaking those workers with references to freed
dcp_kms memory.

[Severity: Medium]
Can dcp_component_register() pass a NULL match pointer to
component_master_add_with_match()?

When the DT node has no populated graph port endpoints (allowed by
qcom,dcp.yaml) and no GPU node matches, both dcp_dpu_kms_init_dsi_bridges()
and msm_add_gpu_components() return 0 leaving match as NULL.
component_master_add_with_match() unconditionally dereferences match->num,
causing a NULL pointer dereference during probe.

[Severity: Medium]
Should dcp_subsystem_dev_init() call dma_set_mask_and_coherent(dev, ~0) like
msm_drv_probe() does?

of_platform_device_create() defaults dcp_subsystem_dev to a 32-bit DMA mask,
and of_dma_configure_id() keeps it when dma-ranges is absent.  Because
msm_gem.c:get_pages() maps GEM scatterlists against dcp_subsystem_dev,
64-bit platforms with more than 4 GiB of RAM are constrained to 32-bit DMA
and can fail GEM mapping with -EIO under IOMMU passthrough once SWIOTLB is
exhausted.

[Severity: Medium]
Does the err_unwind_dma path in dcp_dsi_bridge_init() leak the OF node
reference taken on dsi_bridge->dcp_np?

dcp_dsi_bridge_init() calls of_node_get(dcp_np) before dma_alloc_coherent(),
device_add(), and mipi_dsi_host_register(), but err_unwind_dma returns
ERR_PTR(ret) without calling of_node_put(dsi_bridge->dcp_np), and the caller
does not drop that reference.

[Severity: Medium]
Can GEM framebuffer allocations collide with the raw DCS SMMU mappings
installed by dcp_dsi_dual_map_buf()?

dcp_dsi_dual_map_buf() calls iommu_map_sgtable() directly into
kms->iommu_dev's domain at dcs_tx_iova and dcs_rx_iova without reserving
those ranges in kms->vm's drm_mm allocator.  Because the parent VirtIO
iommu-ranges window (0x84000000..0x88000000) falls inside kms->vm's
[0x1000, 0x100000000) range, msm_gem_vma_new() can hand those IOVAs out to
framebuffers, causing -EEXIST mapping failures or unmapping live DCS PTEs
on VMA teardown.

[Severity: Medium]
Can struct dcp_dsi_bridge be freed while an external reference to its
embedded dsi_host_dev is still held?

dcp_dsi_bridge_init() allocates struct dcp_dsi_bridge via
devm_drm_bridge_alloc() on dcp_subsystem_dev and registers the embedded
dsi_host_dev without taking drm_bridge_get() (and dcp_dsi_host_dev_release()
does not call drm_bridge_put()).  On teardown, dcp_virtio_remove() destroys
dcp_subsystem_dev right after put_device(&dsi_bridge->dsi_host_dev), so
devres frees struct dcp_dsi_bridge immediately even if sysfs or udev still
holds a reference, causing a use-after-free on later accesses and release.

[Severity: Medium]
Does unlocked reinit_completion(&power->power_notify_done) in
dcp_power_send_notify() race with complete() in dcp_power_handle_rx()?

dcp_power_send_notify() calls reinit_completion() (an unlocked store to
x->done) without holding power->irq_lock, while dcp_power_handle_rx()
unconditionally calls complete(&power->power_notify_done) under
power->irq_lock on every shared IPCC/VirtIO RX interrupt:

dcp_power_send_notify()
  mutex_lock(&power->power_notify_lock)
  <hardirq>
    dcp_power_handle_rx()
      complete(&power->power_notify_done)  <-- data race on x->done
  reinit_completion(&power->power_notify_done)

An asynchronous or VirtIO-response interrupt during probe, suspend, or
resume causes a data race on power_notify_done.done and can also wake
wait_for_completion_timeout() before firmware acknowledges the power notify.

[Severity: Medium]
Can a firmware-supplied caps->num_displays value >=3D 0x80000000 pass an
uninitialized stack pointer from primary_planes[] into dcp_crtc_init()?

dcp_dpu_setup_pipeline() narrows u32 caps->num_displays to signed int via
min_t(int, max_crtc_count, dcp_kms->caps->num_displays), making
max_crtc_count negative.  That causes a negative shift in
1UL << max_crtc_count, skips primary plane allocation so primary_planes[]
stays uninitialized, and then bypasses if (dcp_kms->num_crtcs >=3D
max_crtc_count) because unsigned num_crtcs promotes negative max_crtc_count
to a large unsigned value.

[Severity: Medium]
Can dcp_power_get_from_vdev() type-confuse an unrelated grandparent device's
drvdata as struct dcp_power?

dcp_virtio_probe() accepts any VirtIO device compatible with generic
"virtio,device34", and dcp_power_get_from_vdev() casts
dev_get_drvdata(dev->parent->parent) directly to struct dcp_power * without
verifying power_dev->driver or its DT compatible.  If a virtio,device34 node
probes outside a qcom,dcp-power hierarchy, dcp_power_set_resp_vq() locks
irq_lock and writes resp_vq into another driver's private data.

> @@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
>  	msm_dsi_unregister();
>  	msm_mdp_unregister();
>  	msm_dpu_unregister();
> +	msm_dcp_unregister();
>  }

[Severity: High]
Can asynchronous HFI callbacks dereference freed drm_device and dcp_crtc
objects when Adreno or a DSI panel unbinds before dcp_virtio_remove()?

msm_drm_unregister() calls adreno_unregister() before msm_dcp_unregister(),
and a DSI panel can also detach independently via dcp_dsi_host_detach().
Both trigger msm_drm_unbind() -> msm_drm_uninit() -> drm_dev_put(ddev),
freeing ddev and all drmm-allocated dcp_crtc objects, while
dcp_dpu_kms_destroy() never clears drv->hfi_cb_enabled or synchronizes under
drv->hfi_cb_lock:

CPU0                        CPU1 (dcp_hfi_resp_work)
adreno_unregister()
  ... -> msm_drm_uninit()
    dcp_dpu_kms_destroy()
    drm_dev_put(ddev)
    /* frees ddev & crtcs */
                            dcp_crtc_hfi_vblank_cb()
                              dcp_crtc_hfi_kms_lock()
                                /* hfi_cb_enabled still true */
                              dcp_crtc_find_by_session_id()
                                dcp_crtc_get_session()  <-- use-after-free

Disabling drv->hfi_cb_enabled under drv->hfi_cb_lock in
dcp_dpu_kms_destroy() (and unregistering DCP before Adreno in
msm_drm_unregister()) would close this window.

[Severity: High]
Can dcp_power_irq() corrupt resp_vq or schedule hfi->resp_work after
teardown frees struct dcp_hfi?

dcp_virtio_hfi_cleanup(), dcp_virtio_freeze(), and the dcp_virtio_restore()
error path all run dcp_hfi_stop(), virtio_synchronize_cbs(), and
dcp_hfi_quiesce_queues() before dcp_virtio_del_vqs() detaches
power->resp_vq.  virtio_synchronize_cbs() only synchronizes the VirtIO MMIO
IRQ, not the separate IPCC power_notify_irq handled by
dcp_power_handle_rx():

CPU0                               CPU1 (dcp_power_irq)
                                   dcp_power_handle_rx()
                                     vring_interrupt(0, resp_vq)
                                       dcp_hfi_resp_callback()
                                         /* shutdown_in_progress =3D=3D 0 */
dcp_hfi_stop()
virtio_synchronize_cbs()
dcp_hfi_quiesce_queues()
  cancel_work_sync(&hfi->resp_work)
                                         schedule_work(&hfi->resp_work)
dcp_virtio_del_vqs()
  dcp_power_set_resp_vq(..., NULL)
/* devres frees struct dcp_hfi */
                                   dcp_hfi_resp_work()  <-- use-after-free

Until dcp_power_set_resp_vq(..., NULL) runs, hardirq vring_interrupt() also
races locklessly with dcp_hfi_quiesce_queues() draining resp_vq.

[Severity: High]
Does dcp_dpu_kms_destroy() detach and drop kms->vm before unmapping the DCS
buffers, leaving dsi_bridge->dcs_mapped stale?

Unlike the error path in dcp_dpu_kms_hw_init(), dcp_dpu_kms_destroy() calls
msm_vm->mmu->funcs->detach() and drm_gpuvm_put(kms->vm) without first
calling dcp_dsi_bridge_unmap_buffers() on each bridge.  On
dcp_virtio_remove(), dcp_component_unregister() then calls
dcp_dpu_kms_cleanup_bridges() -> dcp_dsi_bridge_cleanup(), which sees
dcs_mapped still true and calls iommu_unmap() against the restored default
IOMMU domain instead of the detached display domain.

On sub-component unbind and rebind, dcp_dsi_bridge_map_buffers() also sees
dcs_mapped still true and skips mapping the DCS buffers into the new display
IOMMU domain, causing SMMU faults on later DCS transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D24
