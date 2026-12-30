Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3E7606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2o1UBtT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0923110E71F;
	Wed, 30 Dec 2026 06:44:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E02410E70F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:43:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 13186611B8;
 Wed, 30 Dec 2026 06:43:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F9C1F000D9;
 Wed, 30 Dec 2026 06:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798613034;
 bh=7WnhcnZrWIKtbimh9q5Nx6zQOKohfd8HlD8bjr7xK4U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=B2o1UBtTAZVQW4i7AGbSvwky8rsWmkSoD7r52gGOkuvjqvEb+Xb1GxeTo5cacs4z2
 XReNa0Zjwuusc2Ny6J2tB1i3Qeq0VqE69G9VBuB3NrL3ytTzMs51uyCuE99TJLAWIs
 AqSnS+JnkhCgxJzd6mcFmTHf+KkQduBjTubOIUA3nnd6cxHRAaLW+VDBasZwOgq0n0
 ODWE8f+U5mNP2SObARnKmBx1BUNc+cYsCJslE0L9N0xa5xFsOktLzZhhDc9bOum2Sw
 c8R+hpdUgLi1DNYIwW1h0pQv0sr43IZCVjVL3PePU8ivfSnGT3qq8qd+HlbD0sY0ak
 tAv1m7CPWR6gg==
Message-ID: <sashiko-outbox-292378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/25] drm/msm/dcp: Add DCP DSI host and panel support
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-16-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-16-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:43:53 +0000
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

Thank you for your contribution! Sashiko AI review found 23 potential
issues to consider:
- [High] drm/msm/dcp: late DCS unmap after IOMMU detach and premature
  mutex_destroy()
- [High] drm/msm/dcp: unreserved IOMMU maps and wrong-domain unmap in
  DCS dual-map
- [High] drm/msm/dcp: unchecked dcs_mapped in dcp_dsi_host_transfer()
- [High] drm/msm/dcp: UAF from conflicting refcounts on embedded
  dsi_host_dev
- [High] drm/msm/dcp: off-by-one DSC chroma and color space enums in HFI
  config
- [Medium] drm/msm/dcp: duplicate dsi_host_dev name from %pOFn in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: missing runtime PM and PANEL_INIT before DSI HFI
  calls
- [Medium] drm/msm/dcp: deprecated devm_drm_of_get_bridge() leaks devres
  and refcounts
- [Medium] drm/msm/dcp: dcp_dsi_link_clock() truncates hs_rate and
  overrides mode clock
- [Medium] drm/msm/dcp: dcp_dsi_host_transfer() skips post_disable on
  disable error
- [Medium] drm/msm/dcp: OF node ref leak on dcp_np in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: premature mutex_destroy() and of_node_put() in
  bridge cleanup
- [Medium] drm/msm/dcp: blocking HFI mode_validate in non-modeset bridge
  atomic_check
- [Medium] drm/msm/dcp: hardcoded 8 bpc for non-DSC panels breaks 10-bit
  alpha scaling
- [Medium] drm/msm/dcp: missing DSC slice geometry divisibility checks
  in atomic_check
- [Medium] drm/msm/dcp: 0-parameter generic MIPI DSI transfers rejected
  with -EINVAL
- [Medium] drm/msm/dcp: hardcoded 8-bit HFI operating mode for 10-bit
  DSI panels
- [Medium] drm/msm/dcp: broken DSC 1.2 4:2:0/4:2:2 setup and missing
  slice checks
- [Low] drm/msm/dcp: mix of guard(mutex) and goto error handling in DSI
  bridge
- [Low] drm/msm/dcp: missing mode->vdisplay max_height check in bridge
  atomic_check
- [Low] drm/msm/dcp: hardcoded BUILT_IN_0 display type ignores dsi_idx
- [Low] drm/msm/dcp: stale comment in dcp_dsi_host_transfer() about
  session creation
- [Low] drm/msm/dcp: dcp_dsi_bridge_get_state() reads internal
  bridge.base.state
--

commit 96176788a7b7c27f378bc0a0d86a4a2c582d59c6
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP DSI host and panel support

This commit adds the DCP MIPI DSI host and DRM bridge implementation,
covering bridge state, DSC setup, DCS transfers, and dual-mapped DCS
buffers.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_bridge.c
> new file mode 100644
> index 0000000000000..81957e06cf888
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c
> @@ -0,0 +1,1042 @@

[ ... ]

> +static struct dcp_dsi_bridge_state *
> +dcp_dsi_bridge_get_state(struct dcp_dsi_bridge *bridge)
> +{
> +	return to_dcp_dsi_bridge_state(drm_priv_to_bridge_state(bridge->bridge.=
base.state));
> +}

[Severity: Low]
Should this use drm_atomic_get_new_bridge_state() instead of reaching into
bridge->bridge.base.state directly?

Reading bridge->base.state without holding bridge->base.lock bypasses the
locking asserted by drm_bridge_get_current_state(), and both
dcp_dsi_bridge_atomic_pre_enable() and dcp_dsi_bridge_atomic_enable() ignore
the struct drm_atomic_commit *state argument they already receive.  Passing
the commit state through to dcp_dsi_bridge_prepare_session() as well would
avoid relying on stall=3Dtrue in drm_atomic_helper_swap_state().

[ ... ]

> +static u64 dcp_dsi_link_clock(enum mipi_dsi_pixel_format format,
> +			      u32 lanes, u32 hs_rate,
> +			      const struct dcp_dsi_hfi_config *cfg,
> +			      const struct drm_display_mode *mode)
> +{
> +	int bpp;
> +	u32 bpp_x16;
> +
> +	bpp =3D mipi_dsi_pixel_format_to_bpp(format);
> +	if (bpp < 0)
> +		return 0;
> +
> +	bpp_x16 =3D cfg->dsc && cfg->dsc->bits_per_pixel ?
> +		cfg->dsc->bits_per_pixel : bpp << 4;
> +
> +	if (hs_rate)
> +		return hs_rate;

[Severity: Medium]
Can hs_rate be truncated here, and should it override the mode-derived link
clock?

struct mipi_dsi_device::hs_rate is an unsigned long (64-bit on arm64), so
passing it through u32 here and in dcp_dsi_bridge_atomic_check() truncates
rates above U32_MAX modulo 2^32 for MODE_VALIDATE and SET_MODE, diverging
from the 64-bit value sent in dcp_hfi_dsi_configure().  In addition, hs_rate
is the peripheral's maximum HS lane frequency rather than a fixed target ra=
te,
so returning it unconditionally skips rejecting over-rate modes and forces
slower modes to the maximum rate.

[ ... ]

> +	guard(mutex)(&dsi_bridge->session_lock);
> +	if (!dsi_bridge->dcs_tx_buf)
> +		return -ENODEV;
> +
> +	/* Serialize DCS transfers */
> +	guard(mutex)(&dsi_bridge->dcs_lock);

[Severity: High]
Can dcp_dsi_host_transfer() submit unmapped IOVAs to firmware before
dcp_dsi_bridge_map_buffers() runs or after dcp_dsi_bridge_unmap_buffers()?

dcp_dsi_bridge_init() registers the MIPI DSI host before
dcp_dpu_kms_hw_init() maps the DCS buffers into the display IOMMU domain, a=
nd
dcp_dpu_kms_hw_init()'s error path unmaps them while leaving dcs_tx_buf
non-NULL.  Checking dsi_bridge->dcs_mapped under dcs_lock would prevent
display SMMU translation faults during early panel probe or after unwind.

> +	if (dsi_bridge->session_open) {
> +		session_id =3D dsi_bridge->session_id;
> +	} else {
> +		/*
> +		 * mipi_dsi_host_ops::transfer() may be called while the host is
> +		 * disabled. Open a transaction-only DCP session in that case;
> +		 * atomic_pre_enable() will create the full display session later.
> +		 */

[Severity: Low]
This comment says atomic_pre_enable() creates the full display session late=
r,
but dcp_dsi_bridge_atomic_pre_enable() only checks dsi_bridge->session_open;
dcp_dsi_bridge_prepare_session() is what creates the session.

> +		ret =3D dcp_hfi_display_enable(kms->hfi, dsi_bridge->intf_idx,
> +					     dsi_bridge->fw_display_id,
> +					     &session_id);
> +		if (ret)
> +			return ret;
> +
> +		temporary_session =3D true;
> +	}

[Severity: Medium]
Can these HFI calls run while kms->pm_dev is runtime-suspended or before
PANEL_INIT has configured the DSI interface?

dcp_subsystem_dev_init() enables runtime PM with autosuspend on kms->pm_dev,
and the HFI transport does not acquire runtime PM internally.  Neither this
temporary-session path nor dcp_dsi_bridge_atomic_check()'s
dcp_hfi_display_mode_validate() calls pm_runtime_resume_and_get(kms->pm_dev=
),
and an out-of-band DCS transfer before the first active modeset also runs
before dcp_dsi_bridge_prepare_session() sends PANEL_INIT.

> +	ret =3D dcp_hfi_dcs_transfer(kms->hfi, session_id, msg,
> +				   dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova,
> +				   dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova, 0,
> +				   dsi_bridge->hfi_config.ctrl_indices[0]);

[Severity: Medium]
Does wiring mipi_dsi_host_ops.transfer directly to dcp_hfi_dcs_transfer()
reject valid 0-parameter generic MIPI DSI transfers?

mipi_dsi_generic_write() with size =3D=3D 0 and mipi_dsi_generic_read() with
num_params =3D=3D 0 pass msg->tx_len =3D=3D 0 (and possibly msg->tx_buf =3D=
=3D NULL),
which dcp_hfi_dcs_transfer() rejects with -EINVAL.

> +	if (temporary_session) {
> +		int cleanup_ret =3D dcp_hfi_display_disable(kms->hfi, session_id);
> +
> +		if (!cleanup_ret)
> +			cleanup_ret =3D dcp_hfi_display_post_disable(kms->hfi, session_id);
> +
> +		if (ret >=3D 0 && cleanup_ret)
> +			ret =3D cleanup_ret;
> +	}

[Severity: Medium]
If dcp_hfi_display_disable() fails here, does skipping
dcp_hfi_display_post_disable() leave the temporary firmware session open?

dcp_dsi_bridge_atomic_enable()'s rollback path still calls
dcp_hfi_display_post_disable() after a DISPLAY_DISABLE error so firmware
closes the session.

[ ... ]

> +	/* Fall back to the DCP INTF graph for directly attached panels. */
> +	dsi_bridge->downstream_bridge =3D
> +		devm_drm_of_get_bridge(dev, dsi_bridge->dcp_np,
> +				       dsi_bridge->intf_idx, 0);
> +	if (IS_ERR(dsi_bridge->downstream_bridge)) {
> +		int ret =3D PTR_ERR(dsi_bridge->downstream_bridge);
> +
> +		dsi_bridge->downstream_bridge =3D NULL;
> +		return ret;
> +	}

[Severity: Medium]
Does this fallback leak devres and panel-bridge references across component
bind/unbind cycles?

devm_drm_of_get_bridge() is deprecated for new drivers because every
drm_panel embeds a drm_bridge.  Calling it on the driverless dsi_host_dev
attaches devres actions that dcp_dsi_component_unbind() never releases, and
when the endpoint resolves to a non-panel bridge, of_drm_find_bridge() drops
its reference before returning, leaving downstream_bridge unrefcounted.
Using of_drm_get_bridge_by_endpoint(dsi_bridge->dcp_np, dsi_bridge->intf_id=
x,
0) and dropping the reference unconditionally in dcp_dsi_component_unbind()
avoids both problems and removes downstream_bridge_ref.

[ ... ]

> +static int dcp_dsi_bridge_setup_dsc(struct drm_dsc_config *dsc,
> +				    const struct drm_display_mode *mode)
> +{
> +	enum drm_dsc_params_type params_type;
> +	int ret;
> +
> +	dsc->pic_width =3D mode->hdisplay;
> +	dsc->pic_height =3D mode->vdisplay;
> +	dsc->convert_rgb =3D !dsc->native_422 && !dsc->native_420;
> +	dsc->slice_chunk_size =3D DIV_ROUND_UP(dsc->slice_width *
> +					dsc->bits_per_pixel, 8 * 16);

[Severity: Medium]
Can a custom atomic mode whose hdisplay or vdisplay is not evenly divisible
by slice_width, slice_count, or slice_height pass atomic check?

dcp_dsi_bridge_setup_dsc() does not validate that slice_width and
slice_height are non-zero and divide mode->hdisplay and mode->vdisplay (or
that slice_count * slice_width =3D=3D mode->hdisplay), so invalid DSC geome=
try
reaches PPS and HFI PANEL_INIT programming and dcp_crtc_setup_mixer_rois()
splits hdisplay into unequal mixer ROIs via integer division.

> +	case 2:
> +		if (dsc->native_422)
> +			params_type =3D DRM_DSC_1_2_422;
> +		else if (dsc->native_420)
> +			params_type =3D DRM_DSC_1_2_420;
> +		else
> +			params_type =3D DRM_DSC_1_2_444;
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +	ret =3D drm_dsc_setup_rc_params(dsc, params_type);
> +	if (ret)
> +		return ret;
> +
> +	dsc->initial_scale_value =3D drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth =3D dsc->bits_per_component + 1;
> +	ret =3D drm_dsc_compute_rc_parameters(dsc);

[Severity: Medium]
Do the DSC 1.2 native_422 and native_420 paths corrupt PPS and RC parameter=
s?

In drivers/gpu/drm/display/drm_dsc_helper.c, drm_dsc_setup_rc_params() looks
up the 4:2:2 and 4:2:0 tables by effective bits_per_pixel, whereas
drm_dsc_compute_rc_parameters() divides slice_width by 2 and expects 2x
container-pixel bits_per_pixel.  Passing unmodified dsc->bits_per_pixel to
both either halves slice_chunk_size and miscomputes RC offsets/delays, or
fails RC lookup and doubles the DSI link clock in dcp_dsi_link_clock() and
dcp_hfi_dsi_configure().

Additionally, native_420 leaves second_line_bpg_offset, nsl_bpg_offset, and
second_line_offset_adj zeroed, having both native_422 and native_420 set is
not rejected, and bits_per_component is not bounded to <=3D 12 (the DSC 1.2
tables accept 16 bpc, which makes line_buf_depth =3D 17 overflow the 4-bit
field into bits_per_component in drm_dsc_pps_payload_pack()).

[ ... ]

> +	guard(mutex)(&dsi_bridge->session_lock);
> +	if (dsi_bridge->session_open)
> +		return 0;
> +
> +	mutex_lock(&dsi_bridge->dsi_lock);

[Severity: Low]
This isn't a bug, but dcp_dsi_bridge_prepare_session() and
dcp_dsi_bridge_atomic_enable() mix guard(mutex) with manual locking and goto
error labels.  Using either scope-based cleanup or explicit mutex_unlock()
with goto consistently in each function follows the Cleanup API conventions.

[ ... ]

> +	ret =3D dcp_hfi_dsi_configure(kms->hfi, dsi_bridge->dsi_idx, mode, dsi,
> +				    &cfg);

[Severity: High]
Does dcp_hfi_dsi_configure() send off-by-one DSC chroma_format and
color_space values to firmware?

hfi_defs_panel.h defines 1-based wire enums (HFI_PANEL_CHROMA_FORMAT_444 =
=3D 1
through 420 =3D 3, and HFI_PANEL_COLOR_SPACE_RGB =3D 1 / YUV =3D 2), whereas
dcp_hfi_dsi_configure() computes 0-based values (0/1/2 and 0/1) and packs
them directly into HFI_PROPERTY_PANEL_COMPRESSION_DATA, sending invalid 0/0
on standard RGB 4:4:4 DSC panels.

[Severity: Medium]
Does dcp_hfi_dsi_configure() always send an 8-bit operating mode even for
10-bit DSI panels?

dcp_dsi_host_attach() accepts MIPI_DSI_FMT_RGB101010 and DSC supports 10 bp=
c,
and hfi_defs_panel.h defines HFI_PANEL_VIDEO_MODE_10_BIT and
HFI_PANEL_CMD_MODE_10_BIT, but dcp_hfi_dsi_configure() hardcodes the 8-bit
modes for HFI_PROPERTY_PANEL_OPERATING_MODE.

[ ... ]

> +	mixer_count =3D dcp_dsi_bridge_get_mixer_count(&cfg, mode);
> +	bpc =3D cfg.dsc ? cfg.dsc->bits_per_component : 8;
> +	dcp_crtc_set_topology_state(crtc_state, mixer_count, bpc);

[Severity: Medium]
Does hardcoding bpc to 8 when DSC is disabled break alpha scaling on non-DSC
10-bit panels?

dcp_dsi_host_attach() accepts MIPI_DSI_FMT_RGB101010, and
dcp_hfi_scale_alpha() in dcp_plane.c checks
topology_bits_per_component >=3D 10 to select unshifted 10-bit alpha versus
alpha << 8.

> +	if (mode->hdisplay > kms->caps->max_width) {
> +		drm_dbg_atomic(kms->dev,
> +			       "INTF%u: mode width %d exceeds DCP max width %u\n",
> +			       dsi_bridge->intf_idx, mode->hdisplay,
> +			       kms->caps->max_width);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this also reject mode->vdisplay > kms->caps->max_height?
dcp_hfi_get_capabilities() populates and requires both max_width and
max_height, and no other mode validation path in drivers/gpu/drm/msm/dcp/
checks caps->max_height.

> +	if (has_dsi) {
> +		ret =3D dcp_hfi_display_mode_validate(kms->hfi,
> +						    dsi_bridge->fw_display_id,
> +					    mode, link_clock);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should dcp_hfi_display_mode_validate() be gated on
crtc_state->mode_changed || crtc_state->connectors_changed?

drm_atomic_helper_check_modeset() calls bridge->atomic_check() for any
connector in the atomic state (including DPMS active_changed toggles and
TEST_ONLY probes), so calling dcp_hfi_display_mode_validate() unconditional=
ly
triggers a blocking synchronous HFI RPC while DRM modeset locks are held ev=
en
when no modeset is occurring.

[ ... ]

> +	domain =3D iommu_get_domain_for_dev(kms->iommu_dev);
> +	if (!domain)
> +		return -ENODEV;
> +
> +	size =3D PAGE_ALIGN(size);
> +	ret =3D dma_get_sgtable(dma_dev, &sgt, cpu_addr, iova, size);
> +	if (ret)
> +		return ret;
> +
> +	mapped =3D iommu_map_sgtable(domain, iova, &sgt, prot);

[Severity: High]
Can these direct iommu_map_sgtable() calls collide with scanout GEM
framebuffers allocated by msm_gem_vm?

msm_kms_init_vm() assigns [0x1000, 0x100000000) on the display IOMMU domain
to msm_gem_vm's drm_mm allocator (covering dcp_virtio's [0x84000000,
0x88000000) range), so mapping dcs_tx_iova and dcs_rx_iova directly without
reserving the ranges in vm->mm or holding vm->mmu_lock risks IOVA collisions
and unsynchronized page-table updates.  In addition, not saving the mapped
domain pointer causes dcp_dsi_dual_unmap_buf() to unmap from the wrong doma=
in
after msm_iommu_detach().

[ ... ]

> +static void dcp_dsi_dual_unmap_buf(struct dcp_dpu_kms *kms, dma_addr_t i=
ova,
> +				   size_t size)
> +{
> +	struct iommu_domain *domain;
> +
> +	if (!kms->iommu_dev || !iova)
> +		return;
> +
> +	domain =3D iommu_get_domain_for_dev(kms->iommu_dev);
> +	if (!domain)
> +		return;
> +
> +	iommu_unmap(domain, iova, PAGE_ALIGN(size));
> +}

[Severity: High]
Does dcp_dsi_dual_unmap_buf() unmap from the wrong IOMMU domain on driver
unbind, and leave dcs_mapped stale across component rebind?

On unbind, dcp_component_unregister() calls component_master_del() before
dcp_dpu_kms_cleanup_bridges(), so dcp_dpu_kms_destroy() detaches and frees
the display IOMMU domain without calling dcp_dsi_bridge_unmap_buffers().
When dcp_dsi_bridge_cleanup() later calls dcp_dsi_dual_unmap_buf(),
iommu_get_domain_for_dev() returns the device's default domain instead of t=
he
detached display domain, triggering a WARN_ON_ONCE in __iommu_unmap() on
non-paging domains or mutating unrelated default-domain mappings.  On a
component unbind/rebind cycle, stale dcs_mapped =3D true also causes
dcp_dsi_bridge_map_buffers() to skip mapping into the new display domain.

> +static void dcp_dsi_init_hfi_config_defaults(struct dcp_dsi_hfi_config *=
cfg,
> +					     u32 dsi_idx)
> +{
> +	memset(cfg, 0, sizeof(*cfg));
> +
> +	cfg->display_type =3D HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0;

[Severity: Low]
Should cfg->display_type be derived from dsi_idx instead of hardcoding
HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0?  On dual-DSI platforms, DSI1 would colli=
de
with DSI0's built-in display type in firmware.

[ ... ]

> +	device_initialize(&dsi_bridge->dsi_host_dev);
> +	dsi_bridge->dsi_host_dev.release =3D dcp_dsi_host_dev_release;
> +	dsi_bridge->dsi_host_dev.parent  =3D dev;
> +	dsi_bridge->dsi_host_dev.of_node =3D of_node_get(np);
> +	dev_set_name(&dsi_bridge->dsi_host_dev, "%pOFn", np);
> +	dsi_bridge->dsi_host.ops =3D &dcp_dsi_host_ops;
> +	dsi_bridge->dsi_host.dev =3D &dsi_bridge->dsi_host_dev;
> +
> +	ret =3D device_add(&dsi_bridge->dsi_host_dev);

[Severity: Medium]
Will %pOFn cause device_add() to fail with -EEXIST on dual-DSI platforms?

%pOFn strips everything from '@' onward, so dsi@0 and dsi@1 both format to
"dsi" under the same kms->pm_dev parent.  Using %pOFP or including dsi_idx
(and checking dev_set_name()'s return value) avoids the sysfs name collisio=
n.

[ ... ]

> +err_unwind_dma:
> +	if (dsi_bridge->dcs_rx_buf) {
> +		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_RX_BUF_SIZE),
> +				  dsi_bridge->dcs_rx_buf,
> +				  dsi_bridge->dcs_rx_iova);
> +	}
> +	if (dsi_bridge->dcs_tx_buf) {
> +		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_TX_BUF_SIZE),
> +				  dsi_bridge->dcs_tx_buf,
> +				  dsi_bridge->dcs_tx_iova);
> +	}
> +	mutex_destroy(&dsi_bridge->session_lock);
> +	mutex_destroy(&dsi_bridge->dsi_lock);
> +	mutex_destroy(&dsi_bridge->dcs_lock);
> +	return ERR_PTR(ret);

[Severity: Medium]
Does err_unwind_dma leak the OF node reference taken on dcp_np?
dcp_dsi_bridge_init() calls of_node_get(dcp_np) before these allocations and
registrations, and dcp_dpu_kms_init_dsi_bridges() returns on error without
calling dcp_dsi_bridge_cleanup().

[ ... ]

> +	of_node_put(dsi_bridge->bridge.of_node);
> +	dsi_bridge->bridge.of_node =3D NULL;
> +	of_node_put(dsi_bridge->dcp_np);
> +	dsi_bridge->dcp_np =3D NULL;
> +
> +	/* Drain any in-flight transfer before unmapping or freeing its buffers=
. */
> +	mutex_lock(&dsi_bridge->session_lock);
> +	mutex_lock(&dsi_bridge->dcs_lock);
> +	__dcp_dsi_bridge_unmap_buffers(dsi_bridge);
> +	if (dsi_bridge->dcs_tx_buf) {
> +		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_TX_BUF_SIZE),
> +				  dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova);
> +		dsi_bridge->dcs_tx_buf =3D NULL;
> +		dsi_bridge->dcs_tx_iova =3D 0;
> +	}
> +	if (dsi_bridge->dcs_rx_buf) {
> +		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_RX_BUF_SIZE),
> +				  dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova);
> +		dsi_bridge->dcs_rx_buf =3D NULL;
> +		dsi_bridge->dcs_rx_iova =3D 0;
> +	}
> +	mutex_unlock(&dsi_bridge->dcs_lock);
> +	mutex_unlock(&dsi_bridge->session_lock);
> +
> +	mutex_destroy(&dsi_bridge->session_lock);
> +	mutex_destroy(&dsi_bridge->dsi_lock);
> +	mutex_destroy(&dsi_bridge->dcs_lock);

[Severity: Medium]
Can destroying the mutexes and dropping bridge.of_node here race with a wok=
en
transfer waiter or an open DRM file descriptor?

CPU0                             CPU1
dcp_dsi_bridge_cleanup()         dcp_dsi_host_transfer()
  mutex_lock(&session_lock)        mutex_lock(&session_lock)
  dcs_tx_buf =3D NULL
  mutex_unlock(&session_lock)
  mutex_destroy(&session_lock)     if (!dcs_tx_buf)
                                     return -ENODEV;
                                   mutex_unlock(&session_lock)
                                     <-- use-after-destroy

An open DRM fd can also keep the devm_drm_bridge_alloc() bridge alive after
drm_dev_unregister(), so readers of bridge.of_node (such as
drm_bridge_atomic_print_priv_state()) and bridge atomic callbacks can still
run after cleanup.  Deferring mutex_destroy() and of_node_put(bridge.of_nod=
e)
to drm_bridge_funcs.destroy would tie them to the bridge's final reference.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_bridge.h
> new file mode 100644
> index 0000000000000..07f7fdfd9ac2a
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h
> @@ -0,0 +1,75 @@

[ ... ]

> +struct dcp_dsi_bridge {
> +	struct drm_bridge    bridge;
> +	struct device        dsi_host_dev;
> +	struct mipi_dsi_host  dsi_host;

[Severity: High]
Can embedding struct device dsi_host_dev inside the devm_drm_bridge_alloc()
struct dcp_dsi_bridge cause a use-after-free in device_release()?

CPU0                             CPU1
                                 open("/sys/.../dsi/uevent")  /* kref+1 */
dcp_dsi_bridge_cleanup()
  drm_bridge_remove(&bridge)
  device_del(&dsi_host_dev)
  put_device(&dsi_host_dev)
devm release -> __drm_bridge_free()
  kfree(dsi_bridge)
                                 close() -> put_device(&dsi_host_dev)
                                   device_release()
                                     <-- use-after-free

The two embedded objects have independent refcounts, and dsi_host_dev does
not hold a drm_bridge_get() reference released in dcp_dsi_host_dev_release(=
).
Taking a bridge reference when initializing dsi_host_dev and dropping it in
dcp_dsi_host_dev_release() (or allocating dsi_host_dev separately) would ke=
ep
the container alive until the final put_device().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D16
