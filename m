Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA42606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxlNb5es
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B11AF10F625;
	Thu, 24 Dec 2026 06:38:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FCA410F60B
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:38:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D50E0611F9;
 Thu, 24 Dec 2026 06:38:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BF631F000DA;
 Thu, 24 Dec 2026 06:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798094290;
 bh=6QF3U+aI5hWZuaXUOas++UNqCsnIrHtCJEha6AyRkn8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZxlNb5es2k2hv7VPYH9NET+5rJrWamIqn7m9PutwxDqhRjbXsgLyXvjf6Z5lYQxMc
 xTnDjMXoAnNcjAVO7rhDvMe8QYJJH/TXJKv/EE5cDlmGSyvnIO4fW+PczLFzwHEMc2
 S1n8NWagIVSDLJEgMg7aV8Y7OihS42gRXGmDnkbwRPf1zBWVsMbJHBv/+NVBnOEmMW
 P+DF4tCT4JELFemBhwq1m2NXQuaRN7G9FQzjYUf+m1yhoMvsbKazi3HxHNhbWzrO14
 0xzfUVk0HoylubNWbG9Hv7c/fZcMC4cCJpNHpJA7XYU1eHrZVnHB1kw/18i2l4Lf5v
 +1jfqISj5mPEg==
Message-ID: <sashiko-outbox-286944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/25] drm/msm: Register the DCP backend
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:38:09 +0000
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
- [High] drm/msm/dcp: unsynchronized commit_pm_active races across
  concurrent commits
- [High] drm/msm/dcp: DMA cache coherency mismatch on dual-mapped DCS
  buffers
- [High] drm/msm/dcp: IPCC IRQ teardown race in dcp_virtio_hfi_cleanup()
- [High] drm/msm/dcp: stack UAF on timeout in dcp_hfi_send_sync_on_vq()
- [High] drm/msm/dcp: lock mismatch on hfi->caps_cache causes races and
  NULL deref
- [High] drm/msm/dcp: use-after-free of dcp_crtc and drm_device in HFI
  callbacks
- [High] drm/msm/dcp: GPU/KMS component conflict breaks binding with
  Adreno GPU
- [High] drm/msm/dcp: component_mutex self-deadlock in
  dcp_dpu_kms_destroy()
- [Medium] drm/msm/dcp: race between pending_kickoff_cnt and
  pending_seq_id on kickoff
- [Medium] drm/msm/dcp: NULL component_match dereference in
  dcp_component_register()
- [Medium] drm/msm/dcp: unbalanced double pm_runtime_enable() on
  dcp_subsystem_dev
- [Medium] drm/msm/dcp: missing dma_set_mask_and_coherent() on
  dcp_subsystem_dev
- [Medium] drm/msm/dcp: OF node ref leak on error path in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: missing session_lock in
  dcp_dsi_bridge_atomic_enable()
- [Medium] drm/msm/dcp: unreserved IOMMU mapping in
  dcp_dsi_dual_map_buf()
- [Medium] drm/msm/dcp: missing drm_bridge ref for embedded dsi_host_dev
- [Medium] drm/msm/dcp: resource_vote_work UAF from cancel order in
  dcp_hfi_stop()
- [Medium] drm/msm/dcp: unlocked reinit_completion() races with
  dcp_power_handle_rx()
- [Medium] drm/msm/dcp: unverified grandparent drvdata cast in
  dcp_power_get_from_vdev()
- [Medium] drm/msm/dcp: divide-by-zero in dcp_plane_calc_bw() when
  vtotal =3D=3D vdisplay
- [Medium] drm/msm/dcp: double msm_kms_init() leaks workqueue and
  pending timer kthreads
- [Low] drm/msm/dcp: signed truncation of caps->num_displays causes
  negative shift
- [Low] drm/msm/dcp: uninitialized stack buf in dcp_hfi_log_pipe_ids()
  when count is 0
--

commit 6bd8995fb6d6d3ff4b5eb20b574031761542a875
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Register the DCP backend

This commit registers the DCP backend during MSM DRM module initialization
and unregisters it on module exit.

> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
> index 20bf751fb3605..3dc1fedf0650a 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
>  	DBG("init");
>  	msm_mdp_register();
>  	msm_dpu_register();
> +	msm_dcp_register();

[Severity: High]
Does registering the DCP backend break component binding on platforms that
also have an Adreno GPU?

msm_separate_gpu_kms_auto() counts only msm_count_mdss() + msm_count_mdp4()
and omits DCP, so on a DCP-only SoC with one GPU it returns true by default
and adreno_probe() creates a standalone GPU component master.  Meanwhile
dcp_component_register() unconditionally calls msm_add_gpu_components()
without the !msm_separate_gpu_kms_components() guard used in msm_drv_probe(=
).

Because a component can belong to only one aggregate device, whichever
master claims the GPU and GMU components second never binds.  If DCP wins
first, msm_drm_bind() binds it with msm_kms_driver (no render node or GPU
ioctls) while Adreno stays unbound.  Gating msm_add_gpu_components() on
!msm_separate_gpu_kms_components() and counting DCP in
msm_separate_gpu_kms_auto() would avoid the conflict.

[Severity: High]
Can concurrent commits race on dcp_kms->commit_pm_active and leak a runtime
PM reference or abort frames with -EIO?

msm_atomic_commit_tail() calls enable_commit() before lock_crtcs() and
disable_commit() after unlock_crtcs(), and msm_atomic_async_commit() calls
disable_commit() after unlock_crtcs() as well.  Two commits on different
CRTCs, or an async commit racing with the next commit on the same CRTC,
share the single unlocked boolean dcp_kms->commit_pm_active:

CPU0 (commit A)                   CPU1 (commit B)
unlock_crtcs()
                                  dcp_dpu_kms_enable_commit()
                                    pm_runtime_resume_and_get()
                                    commit_pm_active =3D true
dcp_dpu_kms_disable_commit()
  pm_runtime_put_autosuspend()
  commit_pm_active =3D false
                                  dcp_crtc_atomic_begin()
                                    !commit_pm_active  <-- fails -EIO
                                  dcp_dpu_kms_disable_commit()
                                    skips put          <-- PM ref leak

Two concurrent disable_commit() calls can also both call
pm_runtime_put_autosuspend() and underflow the usage count.  Tracking the
runtime PM reference per commit or with an atomic counter would fix this.

[Severity: High]
Are the dual-mapped DCS TX and RX buffers cache-incoherent between the CPU
and the display SMMU on ARM64?

dcp_dsi_bridge_init() allocates dcs_tx_buf and dcs_rx_buf via
dma_alloc_coherent() on virtio@9be8000, which is dma-coherent and returns
cacheable CPU mappings on ARM64.  dcp_dsi_bridge_map_buffers() then maps
those same pages into kms->iommu_dev's ARM LPAE SMMU domain via
dcp_dsi_dual_map_buf() passing only IOMMU_READ or IOMMU_WRITE without
IOMMU_CACHE, creating non-cacheable SMMU PTEs.

dcp_hfi_dcs_transfer() writes tx_buf, zeroes rx_buf right before DMA, and
reads rx_buf back with no cache maintenance.  DSI DMA can therefore observe
stale DRAM for TX commands, and dirty zeroed CPU cache lines can mask or
overwrite RX readback data.

[Severity: High]
Can dcp_power_handle_rx() still run vring_interrupt() and schedule
hfi->resp_work during dcp_virtio_hfi_cleanup() and dcp_virtio_freeze()?

Both functions call dcp_hfi_stop(), virtio_reset_device(),
virtio_synchronize_cbs(), and dcp_hfi_quiesce_queues() before
dcp_virtio_del_vqs() clears power->resp_vq.  virtio_synchronize_cbs() does
not synchronize the separate IPCC IRQ handled by dcp_power_handle_rx():

CPU0 (dcp_virtio_remove)          CPU1 (<hardirq> dcp_power_handle_rx)
dcp_hfi_stop()
virtio_synchronize_cbs()
                                  vring_interrupt(0, power->resp_vq)
                                    dcp_hfi_resp_callback()
dcp_hfi_quiesce_queues()
  cancel_work_sync(&resp_work)
  virtqueue_get_buf(resp_vq)
                                      schedule_work(&hfi->resp_work)
dcp_virtio_del_vqs()
  dcp_power_set_resp_vq(NULL)
devres frees hfi
                                  dcp_hfi_resp_work()  <-- use-after-free

Hardirq vring_interrupt() can also mutate resp_vq concurrently with
virtqueue_get_buf() and virtqueue_detach_unused_buf().  Detaching
power->resp_vq and synchronizing the IPCC IRQ before quiescing queues and
canceling work would close this window.

[Severity: High]
Can a synchronous HFI command timeout cause a stack use-after-free in
dcp_hfi_send_sync_on_vq() and dcp_hfi_dsi_wait()?

Both functions allocate struct dcp_hfi_completion on the stack and, on
timeout, lock hfi->resp_drain_lock, call dcp_hfi_pending_find() while
ignoring its return value, and return.  However, dcp_hfi_resp_work() drops
hfi->resp_drain_lock before calling dcp_hfi_complete_pending():

CPU0 (dcp_hfi_send_sync_on_vq)    CPU1 (dcp_hfi_resp_work)
wait_for_completion_timeout()
  (expires)
                                  spin_unlock(&hfi->resp_drain_lock)
                                  dcp_hfi_complete_pending()
                                    dcp_hfi_pending_find() -> comp
dcp_hfi_pending_find() -> NULL
return -ETIMEDOUT (pops stack)
                                    memcpy(comp->resp_data, ...)  <-- UAF
                                    complete(&comp->done)         <-- UAF

dcp_hfi_dsi_configure() also ignores a NULL return from
dcp_hfi_pending_find(hfi, packet_id3) on its header A submission error path.
When dcp_hfi_pending_find() returns NULL, the caller needs to wait with
wait_for_completion(&comp.done) before returning.

[Severity: High]
Can the lock mismatch on hfi->caps_cache corrupt its embedded completions
and cause a NULL pointer dereference?

dcp_hfi_dispatch_event() writes hfi->caps_cache and calls complete() on
device_done and display_done under hfi->caps_lock, while
dcp_hfi_get_capabilities() and dcp_hfi_send_device_init() hold only
hfi->caps_cache_lock and never take hfi->caps_lock.  When
dcp_hfi_caps_cache_stop() zeroes hfi->caps_cache with memset(), it zeroes
the embedded struct completion wait queue heads while dcp_hfi_resp_work()
is still active.

A concurrent or late DEVICE_CAPS or DISPLAY_CAPS packet then causes
complete() to traverse a zeroed wait queue head and oops.  In addition,
dcp_hfi_get_capabilities() reads vig_buf, dma_buf, vig_r1_buf, and
dma_r1_buf without hfi->caps_lock or waiting for pipe-caps completion,
allowing torn capability reads during normal probe.

[Severity: High]
Can async HFI display callbacks dereference freed dcp_crtc and drm_device
objects during teardown?

dcp_virtio_remove() calls dcp_component_unregister(drv) before
dcp_virtio_hfi_cleanup(drv), and an independent sub-component unbind runs
msm_drm_unbind() without stopping HFI at all.  msm_drm_uninit() runs
dcp_dpu_kms_destroy() and drm_dev_put(ddev), freeing ddev and all
drmm-allocated dcp_crtc instances, while dcp_dpu_kms_destroy() leaves
drv->kms, dcp_kms->num_crtcs, and dcp_kms->crtcs[] populated:

CPU0 (dcp_virtio_remove)          CPU1 (dcp_hfi_resp_work)
dcp_component_unregister()
  msm_drm_uninit()
    dcp_dpu_kms_destroy()
    drm_dev_put(ddev)
      frees ddev and dcp_crtc
                                  dcp_crtc_hfi_vblank_cb()
                                    dcp_crtc_find_by_session_id()
                                      spin_lock(&dcp_crtc->spin_lock)
                                        <-- use-after-free
dcp_virtio_hfi_cleanup()

Any VSYNC or frame scan event arriving before HFI work stops locks a freed
dcp_crtc->spin_lock or passes a freed dcp_kms->dev to drm_err_ratelimited().

[Severity: Medium]
Can dcp_crtc_commit_kickoff() race with dcp_crtc_hfi_frame_scan_start_cb()
and underflow pending_kickoff_cnt to -1?

dcp_crtc_commit_kickoff() sets pending_kickoff_cnt from 0 to 1 before
updating pending_seq_id, with no lock or ordering.  After a prior commit N
times out in dcp_crtc_wait_for_commit_done(), pending_kickoff_cnt is reset
to 0 while pending_seq_id stays at N:

CPU0 (dcp_crtc_commit_kickoff)    CPU1 (dcp_crtc_hfi_frame_scan_start_cb)
atomic_cmpxchg(cnt, 0, 1)
                                  seq =3D=3D pending_seq_id (stale N)
                                  atomic_cmpxchg(cnt, 1, 0)
pending_seq_id =3D commit_seq_id
dcp_hfi_display_commit() -> err
atomic_dec(cnt)  <-- cnt becomes -1

Once pending_kickoff_cnt reaches -1, every subsequent commit fails
atomic_cmpxchg(cnt, 0, 1) and drops frames with -EBUSY forever; if
dcp_hfi_display_commit() succeeds instead, dcp_crtc_wait_for_commit_done()
returns prematurely before scanout.

[Severity: Medium]
Can dcp_component_register() pass a NULL match pointer to
component_master_add_with_match()?

When a DCP DT node has no populated graph ports (valid under qcom,dcp.yaml)
and no GPU node is present, both dcp_dpu_kms_init_dsi_bridges() and
msm_add_gpu_components() return 0 leaving match =3D=3D NULL.
component_master_add_with_match() then unconditionally dereferences
match->num, causing a kernel NULL pointer dereference during probe.

[Severity: Medium]
Does registering DCP trigger an unbalanced double pm_runtime_enable() on
dcp_subsystem_dev on every bind?

dcp_subsystem_dev_init() calls pm_runtime_enable(&drv->dcp_subsystem_dev->d=
ev)
during dcp_virtio_probe(), and dcp_kms_init() calls
pm_runtime_enable(dcp_kms->pm_dev) a second time on the same device when the
component master binds.  Every normal bind hits the "Unbalanced
pm_runtime_enable!" warning, and teardown calls pm_runtime_disable() twice
(in dcp_dpu_kms_destroy() and dcp_subsystem_dev_deinit()).

[Severity: Medium]
Does dcp_subsystem_dev_init() leave dcp_subsystem_dev with a 32-bit DMA
mask?

Standard MSM backends widen the master device DMA mask via
dma_set_mask_and_coherent(master_dev, ~0) in msm_drv_probe(), which DCP
bypasses.  Because of_platform_device_create() leaves coherent_dma_mask at
DMA_BIT_MASK(32) and msm_gem.c:get_pages() maps every GEM buffer through
dcp_subsystem_dev, 64-bit systems with more than 4 GiB of RAM fall back to
SWIOTLB bounce buffering under IOMMU passthrough and fail GEM allocations
once SWIOTLB fills up.

[Severity: Medium]
Does dcp_dsi_bridge_init() leak the dcp_np device_node reference on error
paths?

dcp_dsi_bridge_init() acquires a reference with
dsi_bridge->dcp_np =3D of_node_get(dcp_np), but err_unwind_dma (reached if
dma_alloc_coherent(), device_add(), or mipi_dsi_host_register() fails) never
calls of_node_put(dsi_bridge->dcp_np), and its caller does not release it.

[Severity: Medium]
Can dcp_dsi_bridge_atomic_enable() race with dcp_dsi_host_transfer() on
session_open and session_id?

dcp_dsi_bridge_atomic_enable() reads session_open and session_id, calls
dcp_hfi_display_post_enable(), and on error rollback tears down the session
with dcp_hfi_display_disable() and dcp_hfi_display_post_disable() without
holding dsi_bridge->session_lock, acquiring the lock only afterward to clear
session_open.  A concurrent dcp_dsi_host_transfer() (for instance from
backlight sysfs) can see session_open =3D=3D true and send DCS commands on a
session being torn down, causing transfer errors or firmware session
desynchronization.

[Severity: Medium]
Can dcp_dsi_dual_map_buf() collide with GEM framebuffer IOVA allocations in
kms->vm?

msm_kms_init_vm() gives the [0x1000, 0x100000000) IOVA range of
kms->iommu_dev's domain to kms->vm's drm_mm allocator, and
dcp_dsi_dual_map_buf() maps dcs_tx_iova and dcs_rx_iova directly into that
same domain (within 0x84000000..0x88000000 on hawi) without reserving them
in kms->vm.  msm_gem_vma_new() can therefore allocate those IOVAs to GEM
framebuffers, failing with -EEXIST or unmapping live DCS SMMU PTEs on VMA
teardown.

[Severity: Medium]
Can struct dcp_dsi_bridge be freed while its embedded dsi_host_dev still has
live references?

struct dcp_dsi_bridge embeds struct device dsi_host_dev inside a
devm_drm_bridge_alloc() allocation owned by dcp_subsystem_dev, but
dcp_dsi_bridge_init() never takes a drm_bridge_get() reference for
dsi_host_dev and dcp_dsi_host_dev_release() only puts dev->of_node.  During
dcp_virtio_remove(), of_platform_device_destroy() can free dcp_dsi_bridge
while an external sysfs or driver-core reference to dsi_host_dev is still
held, causing a use-after-free.

[Severity: Medium]
Can dcp_hfi_resp_work() re-queue hfi->resource_vote_work after
dcp_hfi_stop() cancels it?

dcp_hfi_stop() cancels resource_vote_work before resp_work:

CPU0 (dcp_hfi_stop)               CPU1 (dcp_hfi_resp_work)
                                  shutdown_in_progress =3D=3D 0
shutdown_in_progress =3D 1
cancel_work_sync(&resource_vote_work)
                                  dcp_hfi_dispatch_event()
                                    schedule_work(&resource_vote_work)
cancel_work_sync(&resp_work)
devres frees hfi
                                  dcp_hfi_resource_vote_work()
                                    <-- use-after-free

Canceling resp_work and resp_repost_work before resource_vote_work avoids
re-arming resource_vote_work after it has been canceled.

[Severity: Medium]
Can reinit_completion(&power->power_notify_done) in dcp_power_send_notify()
race with hardirq dcp_power_handle_rx()?

dcp_power_send_notify() calls reinit_completion() (an unlocked plain store)
under power->power_notify_lock, while dcp_power_handle_rx() unconditionally
calls complete(&power->power_notify_done) from hardirq under power->irq_lock
on every shared IPCC interrupt.  This races on power_notify_done.done and
lets an unrelated VirtIO response interrupt complete the wait before
firmware acknowledges the power transition.

[Severity: Medium]
Can dcp_power_get_from_vdev() misinterpret an unrelated driver's drvdata as
struct dcp_power?

dcp_virtio_driver matches the generic { VIRTIO_ID_VENDOR, PCI_VENDOR_ID_QCO=
M }
ID and dcp_virtio_probe() checks only virtio,device34, after which
dcp_power_get_from_vdev() casts dev_get_drvdata(dev->parent->parent) to
struct dcp_power * without verifying that the grandparent is bound to
dcp_power_driver or compatible with qcom,dcp-power.  If a non-DCP Qualcomm
virtio,device34 device probes, dcp_power_set_resp_vq() locks and overwrites
offsets inside an unrelated driver's private data.

[Severity: Medium]
Can dcp_plane_calc_bw() divide by zero when a mode has vtotal =3D=3D vdispl=
ay?

drm_mode_validate_basic() permits vdisplay =3D=3D vsync_start =3D=3D vsync_=
end =3D=3D
vtotal (giving vbp =3D=3D vpw =3D=3D vfp =3D=3D 0), and neither dcp_plane_c=
alc_perf()
nor the mode validation paths check vtotal > vdisplay.  dcp_plane_calc_bw()
then executes do_div(prefill_bw, 0), corrupting the prefill bandwidth
calculation or triggering a UBSAN divide-by-zero trap.

[Severity: Medium]
Does calling msm_kms_init() in both dcp_virtio_probe() and dcp_kms_init()
leak a workqueue and MAX_CRTCS kthread workers on every bind?

dcp_virtio_probe() calls msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs),
allocating kms->wq and spawning MAX_CRTCS pending-timer kthread workers, and
dcp_kms_init() then calls msm_kms_init() a second time on the same struct,
overwriting kms->wq and kms->pending_timers[].  The same resources also leak
if dcp_virtio_probe() fails after msm_kms_init() or removes before binding.

[Severity: Low]
Can min_t(int, max_crtc_count, dcp_kms->caps->num_displays) in
dcp_dpu_setup_pipeline() cause a negative shift?

caps->num_displays is a u32 populated from firmware with no upper-bound
check, so values >=3D 0x80000000 turn negative when cast to int and cause
undefined behavior in 1UL << max_crtc_count.  Using min_t(u32, ...) or
validating an upper bound in dcp_hfi_get_capabilities() avoids the signed
truncation.

[Severity: Low]
Does dcp_hfi_log_pipe_ids() pass an uninitialized stack buffer to dev_dbg()
when count is 0?

char buf[128] is never NUL-terminated before the loop, so when
dcp_hfi_get_capabilities() calls it with count =3D=3D 0 (for example after
parsing an R1 caps buffer with zero pipe indices), dev_dbg() reads
uninitialized stack memory and can read past buf[128] under debug logging.

[ ... ]

> @@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
>  	msm_dsi_unregister();
>  	msm_mdp_unregister();
>  	msm_dpu_unregister();
> +	msm_dcp_unregister();

[Severity: High]
Does msm_dcp_unregister() self-deadlock on component_mutex during teardown?

dcp_dpu_kms_destroy() calls dcp_dpu_kms_cleanup_bridges() while
component_mutex is already held by component_master_del():

dcp_component_unregister()
  component_master_del()
    mutex_lock(&component_mutex)
    msm_drm_unbind() -> ... -> dcp_dpu_kms_destroy()
      dcp_dpu_kms_cleanup_bridges()
        mipi_dsi_host_unregister()
          dcp_dsi_host_detach()
            component_del()
              mutex_lock(&component_mutex)  <-- self-deadlock

This wedges module unload, device unbind, and KMS init error unwinding, and
tears down the DSI bridges before component_unbind_all() runs.
dcp_component_unregister() already calls dcp_dpu_kms_cleanup_bridges() right
after component_master_del() releases component_mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D24
