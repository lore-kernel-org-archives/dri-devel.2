Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F60606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtpW4s20
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EDE510E4F1;
	Thu, 24 Dec 2026 06:25:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B10F10E4F1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:25:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 314D76060D;
 Thu, 24 Dec 2026 06:25:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A7E1F000D9;
 Thu, 24 Dec 2026 06:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093500;
 bh=OR2HZiEE/UWGk1KeJszNnv9l8kYM5KUABDmz5TafeNw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JtpW4s20EuNQ3nPt5MlhlW93BZo7jVtdo4MN9rigC9Gmt3aQGaciqapkT1lo2S1CY
 F82Wj/SbVCwfEY1DMVJXpGCgraB2FClV6700XCtqR5weN5orw9Y7AjN13XrnBlD/J+
 0t1RA3Wii+RTp1V31J9ut99yzmitalBio0vEOyNUeVI8PQ2aE7u6K/NdaPi2fWRa3k
 Weljd4nilbLFaVMCGMWuqa08lrk91XTGdxmbiQbcC18akESpM1E6GvqUSsBy8rcgXb
 ex71XLxPLb3G345SBZZqcdkOH7p3Lk5RoUt2TycQd1mPjoeqWFt7QrihAOttekCyp9
 xZyig4J/Cowvw==
Message-ID: <sashiko-outbox-286934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/25] drm/msm/dcp: Register DCP display pipeline
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-18-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-18-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:24:59 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/msm/dcp: non-zero max_vblank_count corrupts vblank counter
  accounting
- [High] drm/msm/dcp: dcp_dpu_kms_cleanup_bridges() deadlocks under
  component_mutex
- [High] drm/msm/dcp: missing remote check and mismatched CRTC/encoder
  pairing
- [High] drm/msm/dcp: unsynchronized commit_pm_active races across
  commits
- [High] drm/msm/dcp: dangling drv->kms and crtcs pointers cause HFI UAF
- [High] drm/msm/dcp: duplicated msm_kms_init() and unbalanced runtime
  PM in dcp_kms_init()
- [Medium] drm/msm/dcp: vblank_disable_immediate causes per-frame HFI
  VSYNC RPCs
- [Medium] drm/msm/dcp: encoder-to-CRTC display_id pairing mismatch in
  pipeline setup
- [Medium] drm/msm/dcp: invalid possible_crtcs masks when max_crtc_count
  is clamped
- [Medium] drm/msm/dcp: signed min_t(int) on caps->num_displays causes
  stack UAF/UB
- [Medium] drm/msm/dcp: dcp_dsi_bridge_init() leaks dcp_np ref on error
  unwind
- [Medium] drm/msm/dcp: dcp_dpu_kms_hw_init() maps/unmaps DCS buffers
  unlocked
- [Medium] drm/msm/dcp: unreserved DCS IOVAs in kms->vm allow IOMMU
  collisions
- [Low] drm/msm/dcp: check_mode_changed() reads modeset flags before
  calculation
--

commit 43301feb79c86b4bd87175328924f7215a656bba
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Register DCP display pipeline

This commit wires up the DCP KMS backend by adding power and IOMMU setup,
parsing firmware capabilities and the device-tree display graph, and
registering the DRM planes, CRTCs, encoders, bridges, and connectors.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_dpu_kms.c
> index 61a4d85653594..67a4abd4fac2d 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c

[ ... ]

> @@ -59,3 +78,644 @@ bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dc=
p_kms,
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

[Severity: Medium]
Can scanout GEM allocations collide with the raw-mapped DCS buffer IOVAs
in kms->vm?

msm_kms_init_vm() gives kms->vm ownership of [0x1000, 0x100000000), which
includes the HFI iommu-ranges window [0x84000000, 0x88000000).
dcp_dsi_bridge_map_buffers() maps dcs_tx_iova and dcs_rx_iova directly
into that same IOMMU domain via iommu_map_sgtable() without reserving
those intervals in to_msm_vm(kms->vm)->mm.  If vm->mm later hands out an
overlapping IOVA for a framebuffer, msm_iommu_map() fails with -EEXIST or
subsequent unmap tears down active DCS PTEs and causes SMMU faults.

[ ... ]

> +	dev->max_vblank_count =3D 0xffffffff;

[Severity: High]
Does setting max_vblank_count to 0xffffffff corrupt vblank accounting when
DCP has no hardware vblank counter?

dcp_crtc_get_vblank_counter() returns drm_crtc_vblank_count(crtc) rather
than an independently advancing hardware counter.  During
drm_crtc_vblank_on(), drm_reset_vblank_timestamp() sets vblank->last =3D N
and increments vblank->count to N + 1, creating a permanent +1 offset.
Because max_vblank_count is non-zero, drm_update_vblank_count() takes the
hardware-counter path and computes diff =3D (cur_vblank - vblank->last) =3D=
 1
on every vblank disable, enable, or query, spuriously advancing
vblank->count without any hardware vblank while never interpolating real
vblanks missed while VSYNC is disabled.

> +	dev->vblank_disable_immediate =3D true;

[Severity: Medium]
Does vblank_disable_immediate cause unnecessary VirtIO HFI VSYNC RPCs on
every frame?

msm_atomic_commit_tail() calls vblank_get() before flush_commit() and
vblank_put() after wait_flush().  With vblank_disable_immediate set, DRM
skips drm_vblank_offdelay and disables vblank right away in
drm_handle_vblank(), so continuous page flipping triggers
dcp_hfi_display_event_deregister_async() and
dcp_hfi_display_event_register_async() over VirtIO on every commit.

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

[Severity: Medium]
Can dcp_dsi_bridge_map_buffers() and this err_cleanup path race with
concurrent DCS transfers in dcp_dsi_host_transfer()?

The MIPI DSI host is already registered in dcp_dpu_kms_init_dsi_bridges()
before dcp_dpu_kms_hw_init() runs, so a probed panel can invoke
dcp_dsi_host_transfer() under dsi_bridge->session_lock and dcs_lock.
Neither dcp_dsi_bridge_map_buffers() nor dcp_dsi_bridge_unmap_buffers()
acquires those locks before mutating dcs_mapped, unmapping the DCS IOVAs,
or detaching the IOMMU domain, which can cause SMMU faults during an
in-flight DCS transfer.

[ ... ]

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
> +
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
Can overlapping commits race on the unlocked commit_pm_active boolean and
leak runtime PM references or abort frames?

msm_atomic_commit_tail() calls enable_commit() before lock_crtcs() and
disable_commit() after unlock_crtcs(), and commits on separate CRTCs or
async cursor updates can run concurrently:

CPU0 (commit A)                   CPU1 (commit B)
msm_atomic_commit_tail()
  enable_commit()
    pm_runtime_resume_and_get()
    commit_pm_active =3D true
  lock_crtcs()
                                  msm_atomic_commit_tail()
                                    enable_commit()
                                      pm_runtime_resume_and_get()
                                      commit_pm_active =3D true
                                    lock_crtcs() ... waits
  unlock_crtcs()
  disable_commit()
    pm_runtime_put_autosuspend()
    commit_pm_active =3D false
                                    dcp_crtc_atomic_begin()
                                      !commit_pm_active  <-- aborts -EIO
                                    disable_commit()
                                      skips put  <-- PM ref leaked

Two concurrent disable_commit() calls can also both observe
commit_pm_active as true and double-put, causing a runtime PM refcount
underflow or premature suspend while another commit is active.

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
Is dcp_dpu_kms_check_mode_changed() effective when called from
msm_atomic_check()?

msm_atomic_check() invokes kms->funcs->check_mode_changed() before
drm_atomic_helper_check_modeset() computes mode_changed, active_changed,
and connectors_changed, so those flags are still false from
__drm_atomic_helper_crtc_duplicate_state() on normal modesets.  Setting
planes_changed is also never read anywhere in DCP, and
drm_atomic_helper_check_modeset() already adds affected planes on
modesets.

[ ... ]

> +static void dcp_dpu_kms_destroy(struct msm_kms *kms)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D to_dcp_dpu_kms(kms);
> +
> +	dcp_dpu_kms_cleanup_bridges(dcp_kms);

[Severity: High]
Does calling dcp_dpu_kms_cleanup_bridges() here (and on error in
dcp_dpu_kms_setup_bridges() and dcp_dpu_setup_pipeline()) self-deadlock
on component_mutex?

Both component bind and unbind hold component_mutex across these paths:

msm_drm_unbind()  [holds component_mutex]
  msm_drm_uninit()
    msm_drm_kms_uninit()
      dcp_dpu_kms_destroy()
        dcp_dpu_kms_cleanup_bridges()
          dcp_dsi_bridge_cleanup()
            mipi_dsi_host_unregister()
              dcp_dsi_host_detach()
                component_del()
                  mutex_lock(&component_mutex)  <-- self-deadlock

Because msm_drm_uninit() calls msm_drm_kms_uninit() before
component_unbind_all() and drm_dev_put(), this also tears down
dsi_host_dev, the bridge, DMA buffers, and mutexes while the component is
still bound and the bridge is still on encoder->bridge_chain.  In
addition, cleaning up and clearing dcp_kms->dsi_bridge[] on -EPROBE_DEFER
breaks deferred bind retries; dcp_dpu_kms_destroy() should only unmap the
display-domain DCS buffers and leave bridge teardown to
dcp_component_unregister().

[ ... ]

> +	msm_kms_destroy(&dcp_kms->base);
> +}

[Severity: High]
Can asynchronous HFI events use-after-free ddev and dcp_crtc after
dcp_dpu_kms_destroy() or early dcp_kms_init() failures?

dcp_kms_init() publishes dcp_kms->dev and drv->kms, and
dcp_dpu_setup_pipeline() stores drmm-allocated CRTCs in dcp_kms->crtcs[]
without synchronization.  Neither dcp_dpu_kms_destroy() nor the error paths
clear drv->kms, dcp_kms->dev, or dcp_kms->crtcs[] or flush hfi->resp_work
before drm_dev_put() frees ddev and the CRTCs:

CPU0                              CPU1 (hfi->resp_work)
msm_drm_uninit()
  dcp_dpu_kms_destroy()
    (drv->kms, crtcs[] not cleared)
  drm_dev_put(ddev)
    frees ddev and dcp_crtc
                                  dcp_hfi_resp_work()
                                    dcp_crtc_hfi_vblank_cb()
                                      drv->kms !=3D NULL
                                      dcp_crtc_find_by_session_id()
                                        spin_lock(&dcp_crtc->spin_lock)
                                          <-- use-after-free

During dcp_virtio_remove(), dcp_component_unregister() runs before HFI
queues are stopped, leaving this window open whenever VSYNC or frame
events are in flight.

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
Does omitting the remote-endpoint availability check here permanently hang
component master binding when any port has no enabled panel?

Unlike dcp_dpu_kms_setup_bridges(), this loop never checks
of_graph_get_remote_port_parent(ep_np) or
of_device_is_available(remote_np) before calling
drm_of_component_match_add().  Because component_add() is only called in
dcp_dsi_host_attach() when a downstream panel probes and attaches, an
empty endpoint or disabled remote panel adds a match entry that is never
satisfied, preventing component_master_add_with_match() from ever binding.
This asymmetry also causes dsi_bridge[] entries for inactive ports to
diverge from the encoders created in dcp_dpu_kms_setup_bridges().

[ ... ]

> +		bridge =3D dcp_dsi_bridge_init(dcp_kms, dsi_np, dpu_np,
> +					     intf_idx, dsi_idx, fw_display_id);
> +		if (IS_ERR(bridge)) {
> +			ret =3D PTR_ERR(bridge);
> +			of_node_put(dsi_np);
> +			return ret;
> +		}

[Severity: Medium]
Does dcp_dsi_bridge_init() leak the OF node reference taken on dpu_np when
initialization fails?

dcp_dsi_bridge_init() sets dsi_bridge->dcp_np =3D of_node_get(dcp_np), but
its err_unwind_dma path returns ERR_PTR(ret) without calling
of_node_put(dsi_bridge->dcp_np), and dcp_dsi_bridge_funcs has no .destroy
callback to release it when devm frees the bridge.

[ ... ]

> +	max_crtc_count =3D min(max_crtc_count, DCP_DPU_MAX_CRTCS);
> +	max_crtc_count =3D min_t(int, max_crtc_count,
> +			       dcp_kms->caps->num_displays);
> +	max_crtc_count =3D min_t(int, max_crtc_count,
> +			       ARRAY_SIZE(dcp_kms->dsi_bridge));

[Severity: Medium]
Can min_t(int, ...) on u32 caps->num_displays produce a negative
max_crtc_count and pass uninitialized primary_planes[] pointers to
dcp_crtc_init()?

dcp_hfi_parse_init_caps_kv() stores payload[0] into caps->num_displays
with no upper-bound check.  If bit 31 is set, casting to signed int makes
max_crtc_count negative, which causes undefined behavior in
(1UL << max_crtc_count), leaves primary_planes[] unwritten with
primary_idx =3D=3D 0, and then bypasses the CRTC loop bound because
dcp_kms->num_crtcs >=3D max_crtc_count promotes max_crtc_count to unsigned
int.  Using unsigned int for max_crtc_count, total_planes, and primary_idx
with min_t(unsigned int, ...) avoids the sign conversion.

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
> +			goto err_cleanup_bridges;
> +		}
> +
> +		if (type =3D=3D DRM_PLANE_TYPE_PRIMARY)
> +			primary_planes[primary_idx++] =3D plane;
> +	}
> +
> +	max_crtc_count =3D min(max_crtc_count, primary_idx);

[Severity: Medium]
Can planes and encoders end up with invalid possible_crtcs bitmasks when
max_crtc_count is clamped?

possible_crtcs is computed before max_crtc_count is clamped to
primary_idx, so when total_planes < max_crtc_count, planes advertise CRTC
bits that are never created; when max_crtc_count is 0, orphan overlay
planes with possible_crtcs =3D 0 are registered.  In dcp_dpu_drm_obj_init(),
setting encoder->possible_crtcs =3D BIT(enc_idx) for every encoder also sets
out-of-range bits whenever max_crtc_count was clamped below the encoder
count, triggering WARN() in validate_encoder_possible_crtcs() during
drm_dev_register().

> +	dcp_kms->num_crtcs =3D 0;
> +	for (i =3D 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
> +		u32 display_id;
> +
> +		if (dcp_kms->num_crtcs >=3D max_crtc_count)
> +			break;
> +		if (!dcp_kms->dsi_bridge[i])
> +			continue;
> +
> +		display_id =3D dcp_kms->dsi_bridge[i]->fw_display_id;
> +		if (dcp_dpu_kms_get_crtc(dcp_kms, display_id)) {
> +			drm_err(dev, "duplicate firmware display ID %u\n",
> +				display_id);
> +			ret =3D -EINVAL;
> +			goto err_cleanup_bridges;
> +		}
> +
> +		crtc =3D dcp_crtc_init(dcp_kms, primary_planes[dcp_kms->num_crtcs],
> +				     display_id);
> +		if (IS_ERR(crtc)) {
> +			ret =3D PTR_ERR(crtc);
> +			drm_err(dev, "CRTC init failed: %d\n", ret);
> +			goto err_cleanup_bridges;
> +		}
> +		dcp_kms->crtcs[dcp_kms->num_crtcs].crtc =3D crtc;
> +		dcp_kms->crtcs[dcp_kms->num_crtcs++].display_id =3D display_id;
> +	}

[Severity: Medium]
Can encoders be paired with the wrong CRTC fw_display_id on multi-DSI
device trees?

dcp_dpu_kms_setup_bridges() creates encoders in DT graph port order and
skips ports without an available remote, while this loop creates CRTCs in
ascending dsi_bridge[] index order without checking whether each bridge
was attached, and dcp_dpu_drm_obj_init() assigns
encoder->possible_crtcs =3D BIT(enc_idx) by ordinal position.  If
dsi_bridge[0] has no active remote while dsi_bridge[1] is active, the
DSI1 encoder is bound to a CRTC carrying DSI0's fw_display_id, so
dcp_dpu_kms_prepare_crtc_session() targets the wrong bridge.

[ ... ]

> +	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
> +	if (ret)
> +		return ret;
> +
> +	pm_runtime_enable(dcp_kms->pm_dev);
> +	dcp_kms->rpm_enabled =3D true;

[Severity: High]
Does dcp_kms_init() duplicate msm_kms_init() and pm_runtime_enable() that
already ran during probe?

dcp_virtio_probe() calls dcp_subsystem_dev_init() (which enables runtime
PM on dcp_subsystem_dev->dev) and msm_kms_init(&dcp_kms->base,
&dcp_dpu_kms_funcs) before registering the component master.  Calling
msm_kms_init() again here overwrites kms->wq and all MAX_CRTCS
pending_timers[] workers, leaking the first workqueue and kthreads on
every boot, while the second pm_runtime_enable() triggers an unbalanced
pm_runtime_enable warning.  On removal, both dcp_dpu_kms_destroy() and
dcp_subsystem_dev_deinit() also call pm_runtime_disable() on the same
device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D18
