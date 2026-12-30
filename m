Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A83606A68E
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYuLbbKR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 397E610E4C9;
	Wed, 30 Dec 2026 06:42:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E454210E6FC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:41:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC2E64020F;
 Wed, 30 Dec 2026 06:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC761F000D9;
 Wed, 30 Dec 2026 06:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612918;
 bh=L8NDYZF53FPWB7iksnU/ANbpWGfGaF8ZCh8SnJcRR90=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gYuLbbKRmvraK+BQIlFVGerljK6h1xvz3R+s6GdP4/mbpBArD/luoWEAeyWjCVEEC
 oagDjIgS2WP48IDwcPtzzo9vztr7bXzu5he7g5B/nFbop2uTJq5GxE3lxvLJ/bc1Ph
 U2zOT7IcYoarH2eWB1T6TW3NeXsqXT/xmrawugBTIHdYHsHJuw4d/VjubsRyy2gLvy
 h/4Tt9W7hPidMQbiXF/7WJCq3fRtUYndUaiorNRbwyP6LjBFNFW+1xCcm7qQZByaS9
 hkqpoW4OypagaQgbHScetq7zN0xJ4eWEayoQR8Z9BomvZXQP/8O+X6XiAXTiqkQyiJ
 mt9yPBaiBnosQ==
Message-ID: <sashiko-outbox-292374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 18/25] drm/msm/dcp: Register DCP display pipeline
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-18-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-18-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:41:57 +0000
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

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] drm/msm/dcp: missing remote check in
  dcp_dpu_kms_init_dsi_bridges()
- [High] drm/msm/dcp: huge vblank count jump on first VSYNC after CRTC
  enable
- [High] drm/msm/dcp: unsynchronized publication and missing cleanup of
  KMS/CRTC state
- [High] drm/msm/dcp: dcp_dpu_kms_destroy() detaches VM without
  unmapping DCS buffers
- [High] drm/msm/dcp: pipe_alloc_obj drmm teardown outlives
  devm-allocated dcp_kms
- [High] drm/msm/dcp: unsynchronized commit_pm_active races across
  commits
- [High] drm/msm/dcp: missing cross-CRTC commit sync on pipe_alloc_obj
- [High] drm/msm/dcp: duplicated msm_kms_init() leaks workqueue and
  kthreads
- [Medium] drm/msm/dcp: encoder-to-CRTC display_id pairing mismatch in
  pipeline setup
- [Medium] drm/msm/dcp: invalid plane and encoder possible_crtcs masks
  when clamped
- [Medium] drm/msm/dcp: vblank_disable_immediate set without hw counter
  or timestamps
- [Medium] drm/msm/dcp: vblank_disable_immediate causes per-frame HFI
  VSYNC RPCs
- [Medium] drm/msm/dcp: signed min_t(int) on num_displays causes UB and
  bad ptr
- [Medium] drm/msm/dcp: unreserved DCS IOVAs in kms->vm allow IOMMU
  collisions
- [Medium] drm/msm/dcp: dcp_dsi_host_transfer() races with IOMMU unmap
  and detach
- [Medium] drm/msm/dcp: dcp_dsi_bridge_init() leaks dcp_np ref on error
  path
- [Medium] drm/msm/dcp: plane and disable callbacks bypass
  commit_pm_active check
- [Low] drm/msm/dcp: check_mode_changed() reads modeset flags before
  calculation
--

commit 30cf633f1a3f547fe2796555d963a1381d537316
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Register DCP display pipeline

This commit implements DCP display pipeline registration, including power
and IOMMU initialization, device-tree display graph parsing, and creation of
DRM planes, CRTCs, encoders, bridges, and connectors.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_dpu_kms.c
> index 62b9142e34f1a..c589de1f9beb4 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c

[ ... ]

> @@ -4,10 +4,101 @@
> +struct dcp_pipe_alloc_state {
> +	struct drm_private_state base;
> +};

[Severity: High]
Can concurrent nonblocking atomic commits across two CRTCs program the same
HFI hardware pipe on both displays because dcp_pipe_alloc_state carries no
drm_crtc_commit dependency?

dcp_plane_pipe_busy() checks other planes' current plane->state->visible and
hfi_pipe_id.  Once Commit A swaps plane->state to visible=3Dfalse and drops
pipe_alloc_obj.lock, Commit B on another CRTC sees the pipe as free without
waiting for Commit A's commit_work to detach it in hardware:

CPU0 (CRTC 0, Commit A)           CPU1 (CRTC 1, Commit B)
drm_atomic_helper_swap_state()
  P1->state->visible =3D false
  unlock(pipe_alloc_obj.lock)
                                  dcp_plane_atomic_check(P2)
                                    dcp_plane_pipe_busy() -> false
                                    assigns pipe X to P2
                                  dcp_plane_atomic_update(P2)
                                    programs pipe X on CRTC 1
dcp_plane_atomic_disable(P1)
  detaches pipe X  <-- conflicts with live CRTC 1 scanout

In addition, if Commit B completes before Commit A, Commit B's
drm_atomic_helper_swap_state() frees Commit A's new pipe_alloc_obj state
while Commit A is still executing commit_tail.  Tracking a drm_crtc_commit
reference in dcp_pipe_alloc_state and waiting on it in commit_tail would
serialize cross-CRTC pipe handoffs.

[ ... ]

> +static void dcp_pipe_alloc_obj_fini(struct drm_device *dev, void *data)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D data;
> +
> +	drm_atomic_private_obj_fini(&dcp_kms->pipe_alloc_obj);
> +}
> +
> +static int dcp_pipe_alloc_obj_init(struct dcp_dpu_kms *dcp_kms)
> +{
> +	int ret;
> +
> +	ret =3D drm_atomic_private_obj_init(dcp_kms->dev,
> +					  &dcp_kms->pipe_alloc_obj,
> +					  "dcp_pipe_alloc",
> +					  &dcp_pipe_alloc_state_funcs);
> +	if (ret)
> +		return ret;
> +
> +	return drmm_add_action_or_reset(dcp_kms->dev,
> +					 dcp_pipe_alloc_obj_fini, dcp_kms);
> +}

[Severity: High]
Does registering dcp_pipe_alloc_obj_fini() via drmm_add_action_or_reset()
cause a use-after-free on dcp_kms when userspace holds /dev/dri/cardX open
across device removal?

dcp_virtio_probe() allocates dcp_kms with devm_kzalloc() on
dcp_subsystem_dev.  During dcp_virtio_remove(), dcp_subsystem_dev_deinit()
calls of_platform_device_destroy() -> device_del() -> devres_release_all(),
which frees dcp_kms immediately even while an open DRM fd keeps ddev alive:

CPU0 (remove)                     CPU1 (userspace)
dcp_component_unregister()
  drm_dev_put(ddev)  /* ref > 0 */
dcp_subsystem_dev_deinit()
  of_platform_device_destroy()
    devres_release_all() -> frees dcp_kms
                                  close(/dev/dri/cardX)
                                    drm_managed_release()
                                      dcp_pipe_alloc_obj_fini(dcp_kms)
                                        drm_atomic_private_obj_fini()
                                          <-- use-after-free on dcp_kms

Sub-component unbind and rebind with an open DRM fd also re-initializes the
same embedded pipe_alloc_obj on the new ddev, corrupting the old ddev's
privobj_list and later destroying the live pipe_alloc_obj when the old fd
closes.  Allocating the private object with drmm_kzalloc() (or tying dcp_kms
lifetime to drm_device) would avoid the lifetime mismatch.

[ ... ]

> @@ -63,3 +154,636 @@ bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *d=
cp_kms,
> +	vm =3D msm_kms_init_vm(dev, NULL);
> +	if (IS_ERR(vm)) {
> +		drm_err(dev, "SMMU/IOMMU init failed: %pe\n", vm);
> +		ret =3D PTR_ERR(vm);
> +		goto err_cleanup;
> +	}
> +	kms->vm =3D vm;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
> +		if (!dcp_kms->dsi_bridge[i])
> +			continue;
> +
> +		ret =3D dcp_dsi_bridge_map_buffers(dcp_kms->dsi_bridge[i]);
> +		if (ret) {
> +			drm_err(dev, "failed to map DSI%u DCS buffers: %d\n", i, ret);
> +			goto err_cleanup;
> +		}
> +	}

[Severity: Medium]
Can GEM scanout VMA allocations collide with the dual-mapped DCS buffer
IOVAs because dcp_dsi_bridge_map_buffers() maps them directly into the
IOMMU domain without reserving them in kms->vm?

msm_kms_init_vm() creates kms->vm's drm_mm allocator over
[0x1000, 0x100000000), which encompasses the VirtIO HFI iommu-ranges window
[0x84000000, 0x88000000).  When framebuffer IOVA usage or fragmentation
reaches the DCS buffer IOVAs, drm_mm can hand those addresses to a GEM VMA,
causing msm_iommu_map() to fail with -EINVAL or corrupting live DCS PTEs.

[ ... ]

> +	dev->vblank_disable_immediate =3D true;

[Severity: High]
Does leaving dev->max_vblank_count at 0 while providing
dcp_crtc_get_vblank_timestamp() cause a huge jump in vblank->count on the
first HFI VSYNC after every CRTC enable?

Because dcp_crtc_get_vblank_timestamp() returns false when !in_vblank_irq,
drm_crtc_vblank_on() -> drm_reset_vblank_timestamp() stores vblank->time =
=3D 0.
When the first HFI VSYNC arrives with in_vblank_irq =3D=3D true,
drm_update_vblank_count() sees max_vblank_count =3D=3D 0 with a non-zero
framedur_ns and computes:

drivers/gpu/drm/drm_vblank.c:drm_update_vblank_count() {
    ...
	} else if (rc && framedur_ns) {
		u64 diff_ns =3D ktime_to_ns(ktime_sub(t_vblank, vblank->time));
    ...
		diff =3D DIV_ROUND_CLOSEST_ULL(diff_ns, framedur_ns);
    ...
}

Subtracting vblank->time (0) from the 64-bit firmware timestamp_ns adds
timestamp_ns / framedur_ns to vblank->count, corrupting vblank sequence
numbers on every modeset.

[Severity: Medium]
Does setting dev->vblank_disable_immediate =3D true violate the DRM vblank
contract when DCP has no hardware vblank counter and cannot report
timestamps outside IRQ context?

With vblank_disable_immediate enabled, drm_handle_vblank() disables HFI
VSYNC as soon as vblank->refcount hits 0.  Because dev->max_vblank_count is
0 and dcp_crtc_get_vblank_timestamp() returns false when !in_vblank_irq,
non-IRQ calls to drm_update_vblank_count() compute diff =3D 0, leaving vbla=
nk
counts frozen across disabled intervals.

[Severity: Medium]
Does setting dev->vblank_disable_immediate =3D true also trigger two VirtIO
HFI RPCs on every frame commit during continuous page flipping?

msm_atomic_commit_tail() calls vblank_get() before flush_commit() and
vblank_put() after wait_flush().  With disable_immediate set, every frame
deregisters HFI_EVENT_VSYNC via dcp_hfi_send_cmd_async() and re-registers
it on the next commit instead of keeping VSYNC enabled across consecutive
frames via drm_vblank_offdelay.

[ ... ]

> +err_cleanup:
> +	for (i =3D 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
> +		if (dcp_kms->dsi_bridge[i])
> +			dcp_dsi_bridge_unmap_buffers(dcp_kms->dsi_bridge[i]);
> +	}
> +
> +	if (kms->vm) {
> +		struct msm_gem_vm *msm_vm =3D to_msm_vm(kms->vm);
> +
> +		if (msm_vm->mmu && msm_vm->mmu->funcs->detach)
> +			msm_vm->mmu->funcs->detach(msm_vm->mmu);
> +		drm_gpuvm_put(kms->vm);
> +		kms->vm =3D NULL;
> +	}
> +	pm_runtime_put_autosuspend(dcp_kms->pm_dev);
> +	return ret;
> +}

[Severity: Medium]
Can dcp_dsi_host_transfer() issue DCS DMA against unmapped IOVAs or race
with IOMMU domain detachment here and in dcp_dpu_kms_destroy()?

The MIPI DSI host is already registered before dcp_dpu_kms_hw_init() runs
and remains registered until after dcp_dpu_kms_destroy() returns.
dcp_dsi_host_transfer() only checks dsi_bridge->dcs_tx_buf and ignores
dsi_bridge->dcs_mapped, so a concurrent panel transfer can enter right after
dcp_dsi_bridge_unmap_buffers() drops dcs_lock (or while
dcp_dpu_kms_destroy() detaches msm_vm->mmu) and trigger SMMU translation
faults.

> +static void dcp_dpu_kms_enable_commit(struct msm_kms *kms)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D to_dcp_dpu_kms(kms);
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(dcp_kms->pm_dev);
> +	if (ret < 0) {
> +		dcp_kms->commit_pm_active =3D false;
> +		drm_err_ratelimited(dcp_kms->dev,
> +				    "pm_runtime_resume_and_get failed: %d\n",
> +				    ret);
> +		return;
> +	}
> +
> +	dcp_kms->commit_pm_active =3D true;
> +}

[Severity: Medium]
When pm_runtime_resume_and_get() fails and clears commit_pm_active, why do
dcp_plane_atomic_update(), dcp_plane_atomic_disable(),
dcp_crtc_atomic_disable(), dcp_dsi_bridge_atomic_disable(), and
dcp_dsi_bridge_atomic_post_disable() still submit HFI commands?

Only dcp_crtc_atomic_begin() checks commit_pm_active and sets
cstate->hfi_error =3D -EIO.  On an active CRTC, plane callbacks still mutate
firmware layer state without CRTC updates or a commit kickoff, and modeset
disable callbacks run before dcp_crtc_atomic_begin() without checking
commit_pm_active at all.

> +static void dcp_dpu_kms_disable_commit(struct msm_kms *kms)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D to_dcp_dpu_kms(kms);
> +
> +	if (dcp_kms->commit_pm_active) {
> +		pm_runtime_put_autosuspend(dcp_kms->pm_dev);
> +		dcp_kms->commit_pm_active =3D false;
> +	}
> +}

[Severity: High]
Can overlapping commits race on the unlocked shared boolean
dcp_kms->commit_pm_active, leaking runtime PM references or spuriously
aborting commits with -EIO?

msm_atomic_commit_tail() calls enable_commit() before lock_crtcs() and
disable_commit() after unlock_crtcs(), so commits can overlap even on a
single CRTC:

CPU0 (Commit A)                   CPU1 (Commit B)
unlock_crtcs()
                                  dcp_dpu_kms_enable_commit()
                                    pm_runtime_resume_and_get() /* ref=3D2 =
*/
                                    commit_pm_active =3D true
dcp_dpu_kms_disable_commit()
  pm_runtime_put_autosuspend()    /* ref=3D1 */
  commit_pm_active =3D false
                                  dcp_crtc_atomic_begin()
                                    !commit_pm_active -> hfi_error =3D -EIO
                                  dcp_dpu_kms_disable_commit()
                                    skips put  <-- permanent PM ref leak

Two concurrent disable_commit() calls can also both see
commit_pm_active =3D=3D true and double-put, underflowing the PM usage coun=
t.
Tracking active commit PM references with an atomic counter or per-commit
state would avoid this race.

> +static int dcp_dpu_kms_check_mode_changed(struct msm_kms *kms,
> +					  struct drm_atomic_commit *state)
> +{
> +	struct drm_crtc_state *new_crtc_state, *old_crtc_state;
> +	struct drm_crtc *crtc;
> +	int i;
> +
> +	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state,
> +				      new_crtc_state, i) {
> +		if (!drm_atomic_crtc_needs_modeset(new_crtc_state))
> +			continue;
> +		if (!new_crtc_state->active)
> +			continue;
> +		new_crtc_state->planes_changed =3D true;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is dcp_dpu_kms_check_mode_changed() effective as written?

msm_atomic_check() invokes kms->funcs->check_mode_changed() before
drm_atomic_helper_check() -> drm_atomic_helper_check_modeset() computes
mode_changed, active_changed, or connectors_changed, so
drm_atomic_crtc_needs_modeset() is false for normal modesets.  Nothing in
DCP reads crtc_state->planes_changed either, so this callback appears to be
dead code.

[ ... ]

> +static void dcp_dpu_kms_destroy(struct msm_kms *kms)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D to_dcp_dpu_kms(kms);
> +
> +	if (kms->vm) {
> +		struct msm_gem_vm *msm_vm =3D to_msm_vm(kms->vm);
> +
> +		if (msm_vm->mmu && msm_vm->mmu->funcs->detach) {
> +			drm_dbg_driver(dcp_kms->dev,
> +				       "detaching IOMMU domain from dcp-dpus\n");
> +			msm_vm->mmu->funcs->detach(msm_vm->mmu);
> +		}
> +
> +		drm_gpuvm_put(kms->vm);
> +		kms->vm =3D NULL;
> +	}
> +
> +	msm_kms_destroy(&dcp_kms->base);
> +}

[Severity: High]
Does dcp_dpu_kms_destroy() detach and free kms->vm without first calling
dcp_dsi_bridge_unmap_buffers() on each dcp_kms->dsi_bridge[]?

Unlike dcp_dpu_kms_hw_init()'s err_cleanup path, dcp_dpu_kms_destroy()
leaves dsi_bridge->dcs_mapped set to true.  On driver removal,
dcp_component_unregister() calls dcp_dpu_kms_cleanup_bridges() after
component_master_del(), so dcp_dsi_dual_unmap_buf() calls iommu_unmap()
against the restored default IOMMU domain rather than the freed display
domain; on component unbind and rebind, dcp_dsi_bridge_map_buffers() sees
dcs_mapped =3D=3D true and skips mapping the DCS buffers into the new displ=
ay
domain, causing DCS IOMMU faults.

[ ... ]

> +int dcp_dpu_kms_init_dsi_bridges(struct dcp_dpu_kms *dcp_kms,
> +				 struct component_match **matchptr)
> +{
> +	struct device_node *dpu_np =3D dcp_kms->dpus_np;
> +	struct device_node *ep_np, *dsi_np, *child_np, *proto_np;
> +	struct of_endpoint ep;
> +	int ret;
> +
> +	for_each_of_graph_port(dpu_np, port_np) {
> +		u32 intf_idx, dsi_idx, fw_display_id;
> +		struct drm_bridge *bridge;
> +
> +		ep_np =3D of_get_next_child(port_np, NULL);
> +		if (!ep_np)
> +			continue;
> +
> +		ret =3D of_graph_parse_endpoint(ep_np, &ep);
> +		of_node_put(ep_np);
> +		if (ret)
> +			continue;

[Severity: High]
Does dropping ep_np without checking of_graph_get_remote_port_parent() and
of_device_is_available() deadlock component-master bind when a display port
has an empty endpoint or a disabled remote panel?

dcp_dpu_kms_init_dsi_bridges() unconditionally adds dsi_np via
drm_of_component_match_add(), whereas dcp_dpu_kms_setup_bridges() skips
missing or disabled remotes.  Because dcp_dsi_bridge.c only calls
component_add() from dcp_dsi_host_attach() when a downstream DSI peripheral
attaches, an unused port (such as an empty endpoint in the SoC dtsi) leaves
the component match unsatisfied forever and prevents the entire DCP display
subsystem from binding.

[ ... ]

> +		bridge =3D dcp_dsi_bridge_init(dcp_kms, dsi_np, dpu_np,
> +					     intf_idx, dsi_idx, fw_display_id);
> +		if (IS_ERR(bridge)) {
> +			ret =3D PTR_ERR(bridge);
> +			of_node_put(dsi_np);
> +			return ret;
> +		}

[Severity: Medium]
Does dcp_dsi_bridge_init() leak its OF node reference on dsi_bridge->dcp_np
when initialization fails?

dcp_dsi_bridge_init() takes a reference via of_node_get(dcp_np) before
allocating the DCS DMA buffers and registering the DSI host, but its
err_unwind_dma path returns ERR_PTR(ret) without calling
of_node_put(dsi_bridge->dcp_np).

[ ... ]

> +	max_crtc_count =3D min(max_crtc_count, DCP_DPU_MAX_CRTCS);
> +	max_crtc_count =3D min_t(int, max_crtc_count,
> +			       dcp_kms->caps->num_displays);
> +	max_crtc_count =3D min_t(int, max_crtc_count,
> +			       ARRAY_SIZE(dcp_kms->dsi_bridge));

[Severity: Medium]
Can casting u32 dcp_kms->caps->num_displays to signed int via min_t(int)
cause undefined shift behavior and pass uninitialized stack pointers to
dcp_crtc_init()?

dcp_hfi_parse_init_caps_kv() stores payload[0] directly into
caps->num_displays without an upper-bound check.  If firmware reports a
value >=3D 0x80000000U, max_crtc_count becomes negative, so
(1UL << max_crtc_count) invokes undefined behavior and primary_planes[] is
never populated; then the unsigned comparison (dcp_kms->num_crtcs >=3D
max_crtc_count) promotes max_crtc_count back to a huge unsigned value,
entering the CRTC loop with uninitialized primary_planes[] entries.  Using
unsigned int / min_t(unsigned int, ...) avoids the sign conversion.

> +	total_planes =3D min_t(int, dcp_kms->caps->max_planes,
> +			     DCP_DPU_MAX_CRTCS * DCP_DPU_MAX_PLANES);
> +
> +	for (i =3D 0; i < total_planes; i++) {
> +		enum drm_plane_type type;
> +		unsigned long possible_crtcs;
> +
> +		possible_crtcs =3D ((1UL << max_crtc_count) - 1)
> +				 << dev->mode_config.num_crtc;
> +
> +		if (primary_idx < max_crtc_count)
> +			type =3D DRM_PLANE_TYPE_PRIMARY;
> +		else
> +			type =3D DRM_PLANE_TYPE_OVERLAY;
> +
> +		plane =3D dcp_plane_init(dev, U32_MAX, type, possible_crtcs);
> +		if (IS_ERR(plane)) {
> +			ret =3D PTR_ERR(plane);
> +			drm_err(dev, "plane init failed: %d\n", ret);
> +			goto err_return;
> +		}
> +
> +		if (type =3D=3D DRM_PLANE_TYPE_PRIMARY)
> +			primary_planes[primary_idx++] =3D plane;
> +	}
> +
> +	max_crtc_count =3D min(max_crtc_count, primary_idx);

[Severity: Medium]
Can plane and encoder possible_crtcs masks reference non-existent CRTCs when
max_crtc_count is clamped?

possible_crtcs is computed from max_crtc_count before clamping
max_crtc_count to primary_idx (and if max_crtc_count is 0, the loop still
creates orphan overlay planes with possible_crtcs =3D 0).  In
dcp_dpu_drm_obj_init(), every encoder is also unconditionally given
BIT(enc_idx), which triggers WARN() in validate_encoder_possible_crtcs()
during drm_dev_register() whenever max_crtc_count was clamped below the
encoder count.

[ ... ]

> +	/* v1 - Encoders map one-to-one to CRTCs; cloning is unsupported. */
> +	drm_for_each_encoder(encoder, dev) {
> +		encoder->possible_crtcs =3D BIT(enc_idx);
> +		encoder->possible_clones =3D 0;
> +		enc_idx++;
> +	}

[Severity: Medium]
Can this 1:1 ordinal pairing mis-wire encoders to the wrong CRTC
display_id on multi-DSI configurations?

dcp_dpu_kms_setup_bridges() creates encoders in DT graph port order and
skips ports with unavailable remotes, while dcp_dpu_setup_pipeline() creates
CRTCs in ascending dcp_kms->dsi_bridge[] array index order.  If DT port@0
maps to dsi@1 and port@1 maps to dsi@0 (or if dsi_bridge[0] has no active
remote while dsi_bridge[1] does), encoder 0 is paired with CRTC 0's wrong
fw_display_id, causing session preparation and publication via
dcp_dpu_kms_get_crtc() to target the wrong bridge or fail.

[ ... ]

> +int dcp_kms_init(struct drm_device *ddev)
> +{
> +	struct msm_drm_private *priv =3D ddev->dev_private;
> +	struct dcp_dpu_kms *dcp_kms =3D to_dcp_dpu_kms(priv->kms);
> +	struct dcp_drv *drv =3D dcp_kms->drv;
> +	int ret;
> +
> +	dcp_kms->dev =3D ddev;
> +	if (drv) {
> +		drv->kms =3D dcp_kms;
> +		dcp_kms->pm_dev =3D &drv->dcp_subsystem_dev->dev;
> +	}

[Severity: High]
Can asynchronous HFI display event callbacks hit a use-after-free on freed
dcp_crtc and drm_device objects on sub-component unbind or bind failure?

Neither dcp_kms_init() nor dcp_dpu_setup_pipeline() holds
drv->hfi_cb_lock while mutating dcp_kms->dev, dcp_kms->crtcs[], and
dcp_kms->num_crtcs, and neither dcp_kms_init()'s error paths nor
dcp_dpu_kms_destroy() acquires down_write(&drv->hfi_cb_lock) to clear
drv->kms, dcp_kms->dev, and dcp_kms->num_crtcs before drm_dev_put(ddev):

CPU0 (panel unbind)               CPU1 (HFI event worker)
component_del()
  msm_drm_uninit()
    dcp_dpu_kms_destroy()
      /* drv->kms & crtcs[] kept */
    drm_dev_put(ddev)
      frees ddev & dcp_crtc[]
                                  dcp_crtc_hfi_kms_lock(drv)
                                    down_read(&drv->hfi_cb_lock)
                                    dcp_crtc_find_by_session_id()
                                      spin_lock_irqsave(&dcp_crtc->spin_loc=
k)
                                        <-- use-after-free

Even though a later patch in the series wraps drv->kms =3D dcp_kms under
hfi_cb_lock in dcp_kms_init(), dcp_dpu_kms_destroy() and the error paths
still leave drv->kms, dcp_kms->dev, and dcp_kms->crtcs[] populated after
drm_dev_put(ddev).

[ ... ]

> +	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
> +	if (ret)
> +		return ret;

[Severity: High]
Does calling msm_kms_init() here leak kms->wq and all MAX_CRTCS
pending_timers kthread workers on every normal bind?

dcp_virtio_probe() already calls msm_kms_init(&dcp_kms->base,
&dcp_dpu_kms_funcs) before registering the component master.  When the
component master binds and invokes dcp_kms_init(), this second
msm_kms_init() overwrites kms->wq and kms->pending_timers[i].worker without
destroying the previously allocated workqueue and kthreads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D18
