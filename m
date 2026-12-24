Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87063606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpjFi7FM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E66D610F2FA;
	Thu, 24 Dec 2026 06:27:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67DE910F304
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:27:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 799796021C;
 Thu, 24 Dec 2026 06:27:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAFD41F000D9;
 Thu, 24 Dec 2026 06:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093622;
 bh=YSf7ehvhB84bWmK65GZPb4Me7eBI5oa+bnqUeAnUipM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NpjFi7FMdxsmt1Lv37LNgXAS7EtUgj3UT21WG3q3iM+0cwIy6f+Nyk6W1gUSoIVRs
 8IuznAN6kxEiLB+go9z5qB+uwTaXlrFcbMa78oajT2Q+ApY4xBORiSOYo7j/mfHJ1u
 uQ4BmxvDUjcaAe1quNbYaKpJR2/056LSIahmU3o0AX0/VbkItkL2MvFK04DuiwC1eK
 WQHE85YahJlQNu4gr8ceCO1a7WvLOzTk5SasEuGjQyRIfSaFY19NSDfSKY6MPg4HOW
 iapCy4ICB3oetMmXncMrBmRH2nwB89D+l5IbSHF7OndpQxa/4SbiS6PauFSgURuyEG
 aNu9YK6QgWwkA==
Message-ID: <sashiko-outbox-286935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/25] drm/msm/dcp: Add DCP DSI host and panel support
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-16-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-16-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:27:01 +0000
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

Thank you for your contribution! Sashiko AI review found 26 potential
issues to consider:
- [High] drm/msm/dcp: unchecked and unsynchronized dcs_mapped in DCS
  transfer path
- [High] drm/msm/dcp: IOMMU mapping size mismatch on 16K/64K pages in
  dcp_dsi_dual_map_buf()
- [High] drm/msm/dcp: unreserved raw IOVAs mapped into display IOMMU
  domain
- [High] drm/msm/dcp: missing IOMMU_CACHE for coherent DCS buffers in
  dual-map
- [High] drm/msm/dcp: component_mutex deadlock and unsafe teardown on
  cleanup
- [High] drm/msm/dcp: UAF from conflicting refcounts on embedded
  dsi_host_dev
- [High] drm/msm/dcp: off-by-one DSC chroma and color space enums in HFI
  config
- [Medium] drm/msm/dcp: deprecated devm_drm_of_get_bridge() risks
  unrefcounted bridge UAF
- [Medium] drm/msm/dcp: duplicate dsi_host_dev name from %pOFn in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: hardcoded 8 bpc for non-DSC panels breaks 10-bit
  alpha scaling
- [Medium] drm/msm/dcp: missing DSC slice geometry divisibility checks
  in atomic_check
- [Medium] drm/msm/dcp: temporary DCS session skips post_disable on
  disable failure
- [Medium] drm/msm/dcp: wrong read byte count and 0-param generic
  failure in transfer
- [Medium] drm/msm/dcp: OF node reference leak of dcp_np on error in
  dcp_dsi_bridge_init()
- [Medium] drm/msm/dcp: unsafe teardown order and dangling state in
  dcp_dsi_bridge_cleanup()
- [Medium] drm/msm/dcp: missing session_lock in bridge enable/disable
  callbacks
- [Medium] drm/msm/dcp: unsynchronized access to dsi_device->dsc during
  atomic commits
- [Medium] drm/msm/dcp: unsynchronized dsi_device access races with DSI
  host detach
- [Medium] drm/msm/dcp: blocking HFI mode_validate IPC on non-modeset
  atomic checks
- [Medium] drm/msm/dcp: broken DSC 1.2 4:2:0/4:2:2 setup and missing
  slice checks
- [Medium] drm/msm/dcp: missing runtime PM and PANEL_INIT before DSI HFI
  calls
- [Medium] drm/msm/dcp: hardcoded 8-bit HFI operating mode for 10-bit
  DSI panels
- [Low] drm/msm/dcp: stale comment in dcp_dsi_host_transfer() about
  session creation
- [Low] drm/msm/dcp: mix of guard/scoped_guard and goto error handling
  in DSI bridge
- [Low] drm/msm/dcp: stale session_id left set on -ENODEV in
  prepare_session
- [Low] drm/msm/dcp: hardcoded BUILT_IN_0 display type ignores dsi_idx
--

commit 7c39aa0c3183047aadc250294ba0746ab7e68080
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP DSI host and panel support

This commit adds the DCP DSI bridge driver and MIPI DSI host implementation
for firmware-delegated DSI displays, including bridge atomic state, DSC
setup, DCS command transfers, and dual-mapped DCS buffers.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_bridge.c
> new file mode 100644
> index 0000000000000..9dc91c18b6ff0
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c

[ ... ]

> +	switch (dsi->format) {
> +	case MIPI_DSI_FMT_RGB888:
> +	case MIPI_DSI_FMT_RGB666:
> +	case MIPI_DSI_FMT_RGB666_PACKED:
> +	case MIPI_DSI_FMT_RGB565:
> +	case MIPI_DSI_FMT_RGB101010:
> +		break;
> +	default:
> +		dev_err(&dsi->dev, "unsupported pixel format %u\n", dsi->format);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does dcp_hfi_dsi_configure() send the wrong HFI operating mode for 10-bit
panels?

dcp_dsi_host_attach() accepts MIPI_DSI_FMT_RGB101010 and
dcp_dsi_bridge_setup_dsc() supports 10-bpc DSC, but dcp_hfi_dsi_configure()
always packs an 8-bit mode instead of the 10-bit modes defined in
hfi_defs_panel.h:

drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c:dcp_hfi_dsi_configure() {
    ...
	p +=3D HFI_PACK(p, HFI_PROPERTY_PANEL_OPERATING_MODE,
		       is_cmd_mode ? HFI_PANEL_CMD_MODE_8_BIT :
		       HFI_PANEL_VIDEO_MODE_8_BIT);
    ...
}

This leaves 10-bit panels configured in 8-bit mode in DCP firmware.

[ ... ]

> +static int dcp_dsi_host_detach(struct mipi_dsi_host *host,
> +			       struct mipi_dsi_device *dsi)
> +{
> +	struct dcp_dsi_bridge *dsi_bridge =3D to_dcp_dsi_host(host);
> +
> +	component_del(&dsi_bridge->dsi_host_dev, &dcp_dsi_component_ops);
> +	dsi_bridge->dsi_device =3D NULL;
> +	return 0;
> +}

[Severity: Medium]
Can clearing dsi_bridge->dsi_device without a lock cause a NULL pointer
dereference in dcp_dsi_link_clock()?

msm_drm_uninit() calls drm_dev_unregister() rather than drm_dev_unplug(),
so an in-flight atomic ioctl on an already-open DRM fd can run concurrently
with panel unbind:

CPU0                              CPU1
dcp_dsi_bridge_atomic_check()
  if (dsi_bridge->dsi_device)
                                  dcp_dsi_host_detach()
                                    component_del(...)
                                    dsi_bridge->dsi_device =3D NULL
  dcp_dsi_link_clock()
    dsi =3D dsi_bridge->dsi_device
    dsi->format  <-- NULL pointer dereference

dcp_dsi_bridge_prepare_session() also dereferences dsi_bridge->dsi_device
under session_lock, which dcp_dsi_host_detach() does not acquire.

> +static ssize_t dcp_dsi_host_transfer(struct mipi_dsi_host *host,
> +				     const struct mipi_dsi_msg *msg)
> +{
> +	struct dcp_dsi_bridge *dsi_bridge =3D to_dcp_dsi_host(host);
> +	struct dcp_dpu_kms *kms =3D dsi_bridge->kms;
> +	u32 session_id;
> +	bool temporary_session =3D false;
> +	ssize_t ret;
> +
> +	guard(mutex)(&dsi_bridge->session_lock);
> +	if (!dsi_bridge->dcs_tx_buf)
> +		return -ENODEV;
> +
> +	/* Serialize DCS transfers */
> +	guard(mutex)(&dsi_bridge->dcs_lock);

[Severity: High]
Can dcp_dsi_host_transfer() submit unmapped IOVAs to DCP firmware before
dcp_dsi_bridge_map_buffers() runs?

dcp_dsi_bridge_init() registers the MIPI DSI host and synchronously probes
child panel devices before dcp_dpu_kms_hw_init() calls
dcp_dsi_bridge_map_buffers().  A panel issuing a DCS transfer during probe
(or after dcp_dsi_bridge_unmap_buffers() on an error unwind) passes the
!dsi_bridge->dcs_tx_buf check while dcs_mapped is false.

In addition, dcp_dsi_bridge_map_buffers() and
dcp_dsi_bridge_unmap_buffers() mutate dcs_mapped and the display IOMMU
mappings without holding session_lock or dcs_lock, racing with concurrent
transfers and risking SMMU translation faults.

> +	if (dsi_bridge->session_open) {
> +		session_id =3D dsi_bridge->session_id;
> +	} else {
> +		/*
> +		 * mipi_dsi_host_ops::transfer() may be called while the host is
> +		 * disabled. Open a transaction-only DCP session in that case;
> +		 * atomic_pre_enable() will create the full display session later.
> +		 */

[Severity: Low]
This comment says atomic_pre_enable() will create the full display session
later, which contradicts dcp_dsi_bridge_atomic_pre_enable().  That callback
only checks dsi_bridge->session_open and records -ENODEV if false;
dcp_dsi_bridge_prepare_session() creates the session.

> +		ret =3D dcp_hfi_display_enable(kms->hfi, dsi_bridge->intf_idx,
> +					     dsi_bridge->fw_display_id,
> +					     &session_id);
> +		if (ret)
> +			return ret;
> +
> +		temporary_session =3D true;
> +	}

[Severity: Medium]
Can HFI commands here and in dcp_dsi_bridge_atomic_check() run while
kms->pm_dev is runtime-suspended or before PANEL_INIT?

Neither dcp_dsi_host_transfer() nor dcp_dsi_bridge_atomic_check() calls
pm_runtime_resume_and_get(kms->pm_dev), even though dcp_subsystem_dev uses
runtime PM autosuspend and dcp_hfi_send_sync() does not resume it.  An
off-screen backlight update or an atomic check after autosuspend can
therefore fail or time out.

A DCS transfer before the first active modeset also runs DISPLAY_ENABLE and
DCS_TRANSFER before dcp_dsi_bridge_prepare_session() has called
dcp_hfi_dsi_configure() to program the controller and DCS buffer addresses.

> +	ret =3D dcp_hfi_dcs_transfer(kms->hfi, session_id, msg,
> +				   dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova,
> +				   dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova, 0,
> +				   dsi_bridge->hfi_config.ctrl_indices[0]);

[Severity: Medium]
Does dcp_hfi_dcs_transfer() violate the mipi_dsi_host_ops::transfer()
contract for read packets and 0-parameter generic transfers?

mipi_dsi_host_ops::transfer() must return the number of bytes received for
read packets, but dcp_hfi_dcs_transfer() always returns msg->tx_len:

drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c:dcp_hfi_dcs_transfer() {
    ...
	if (msg->rx_len > 0)
		memcpy(msg->rx_buf, rx_buf, msg->rx_len);

	return msg->tx_len;
}

This breaks panel drivers that verify the returned byte count on multi-byte
reads.  dcp_hfi_dcs_transfer() also rejects !msg->tx_buf || !msg->tx_len
with -EINVAL, breaking valid 0-parameter generic DSI packets.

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
Does skipping dcp_hfi_display_post_disable() when dcp_hfi_display_disable()
fails leak the temporary firmware session?

Both the normal disable sequence and the rollback path in
dcp_dsi_bridge_atomic_enable() still invoke dcp_hfi_display_post_disable()
after a DISPLAY_DISABLE error so firmware tears down the session.

[ ... ]

> +	/* Fall back to the DCP INTF graph for directly attached panels. */
> +	dsi_bridge->downstream_bridge =3D
> +		devm_drm_of_get_bridge(dev, dsi_bridge->dcp_np,
> +				       dsi_bridge->intf_idx, 0);

[Severity: Medium]
Should this call of_drm_get_bridge_by_endpoint() instead of the deprecated
devm_drm_of_get_bridge()?

devm_drm_of_get_bridge() is deprecated for new drivers now that every
drm_panel embeds a drm_bridge.  If the endpoint at dcp_np resolves to a
non-panel bridge, devm_drm_of_get_bridge() falls back to
of_drm_find_bridge(), which drops its bridge reference before returning and
leaves dsi_bridge->downstream_bridge unrefcounted, risking a use-after-free
if that bridge driver is unbound.

Using of_drm_get_bridge_by_endpoint(dsi_bridge->dcp_np,
dsi_bridge->intf_idx, 0) acquires a counted reference uniformly and allows
removing downstream_bridge_ref.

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
Should dcp_dsi_bridge_setup_dsc() validate that mode->hdisplay and
mode->vdisplay are divisible by the DSC slice dimensions?

Userspace atomic commits can supply custom modes.  Without checking
divisibility by slice_width, slice_count, and slice_height, an incompatible
mode passes atomic_check and produces unequal integer-divided mixer ROIs in
dcp_crtc_setup_mixer_rois() along with invalid DSC geometry in firmware.

[ ... ]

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
Is DSC 1.2 native_422/native_420 handling consistent with
drm_dsc_compute_rc_parameters() and dcp_dsi_link_clock()?

drm_dsc_setup_rc_params() looks up rc_parameters_1_2_422[] and
rc_parameters_1_2_420[] using un-doubled effective bpp, whereas
drm_dsc_compute_rc_parameters() divides slice_width by 2 and expects 2x
container-pixel bpp.  Passing the same dsc->bits_per_pixel to both produces
either half the required slice_chunk_size and PPS bpp, or a doubled link
clock in dcp_dsi_link_clock().

For native_420, second_line_bpg_offset, nsl_bpg_offset, and
second_line_offset_adj are also left zeroed; native_420 and native_422 are
not checked for mutual exclusion; and line_buf_depth =3D
dsc->bits_per_component + 1 overflows the 4-bit PPS3 field at 16 bpc.

[ ... ]

> +	guard(mutex)(&dsi_bridge->session_lock);
> +	if (dsi_bridge->session_open)
> +		return 0;
> +
> +	dsi_bridge->session_id =3D dsi_bridge->fw_display_id;
> +
> +	if (!dsi_bridge->dsi_device)
> +		return -ENODEV;

[Severity: Low]
Does returning -ENODEV here leave dsi_bridge->session_id set to
fw_display_id while session_open is false?

Every other failure path jumps to err_clear_session and resets session_id
to 0.  Checking !dsi_bridge->dsi_device before assigning session_id keeps
the closed-session invariant intact.

> +	dcp_dsi_bridge_build_hfi_config(dsi_bridge, state, &cfg);
> +	/* Publish checked DSC values for the panel's PPS command. */
> +	if (dsi_bridge->dsi_device->dsc)
> +		*dsi_bridge->dsi_device->dsc =3D state->dsc;

[Severity: Medium]
Can overwriting *dsi_bridge->dsi_device->dsc here race with
dcp_dsi_bridge_atomic_check()?

On a non-blocking commit, drm_atomic_helper_commit() swaps state and drops
DRM modeset locks before queuing commit work, so prepare_session() writes
the shared struct drm_dsc_config under session_lock while the next
atomic_check() reads it without session_lock:

kworker                           CPU1
dcp_dsi_bridge_prepare_session()  dcp_dsi_bridge_atomic_check()
  lock(&session_lock)               /* holds modeset locks only */
  *dsi_device->dsc =3D state->dsc     state->dsc =3D *dsi_device->dsc
                                      <-- data race / torn copy

dcp_dsi_bridge_atomic_create_state() also copies *dsi_device->dsc without
session_lock.

> +	ret =3D dcp_hfi_dsi_configure(kms->hfi, dsi_bridge->dsi_idx,
> +				    mode,
> +				    dsi_bridge->dsi_device,
> +				    &cfg);

[Severity: High]
Does dcp_hfi_dsi_configure() pack off-by-one DSC chroma format and color
space enums into HFI_PROPERTY_PANEL_COMPRESSION_DATA?

hfi_defs_panel.h defines 1-based enums (HFI_PANEL_CHROMA_FORMAT_444 =3D 1,
HFI_PANEL_COLOR_SPACE_RGB =3D 1), but dcp_hfi_dsi_configure() sends 0-based
values:

drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c:dcp_hfi_dsi_configure() {
    ...
	if (cfg->dsc) {
		u32 chroma_format =3D 0;
		u32 color_space =3D 0;

		if (cfg->dsc->native_422)
			chroma_format =3D 1;
		else if (cfg->dsc->native_420)
			chroma_format =3D 2;
		if (cfg->dsc->native_422 || cfg->dsc->native_420)
			color_space =3D 1;
    ...
}

Every RGB 4:4:4 DSC panel therefore sends invalid 0/0 to firmware, and
4:2:2/4:2:0 panels send mismatched values.

[ ... ]

> +err_clear_session:
> +	dsi_bridge->session_id   =3D 0;
> +	dsi_bridge->session_open =3D false;
> +	dcp_dsi_bridge_clear_session(dsi_bridge);
> +
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but dcp_dsi_bridge_prepare_session() mixes guard(mutex)
with goto err_clear_session, and dcp_dsi_bridge_atomic_enable() mixes goto
err_disable with scoped_guard(mutex).  Kernel Cleanup API conventions
prefer either scope-based cleanup or goto unwinding per function, not both.

[ ... ]

> +	if (dcp_dsi_bridge_get_state(dsi_bridge)->prepare_error)
> +		return;
> +	if (!dsi_bridge->session_open)
> +		return;
> +
> +	ret =3D dcp_hfi_display_post_enable(kms->hfi, dsi_bridge->session_id);

[ ... ]

> +err_disable:
> +	drm_err(bridge->dev,
> +		"INTF%u: bridge enable failed; rolling back session\n",
> +		dsi_bridge->intf_idx);
> +	ret =3D dcp_hfi_display_disable(kms->hfi, dsi_bridge->session_id);
> +	if (ret)
> +		drm_warn(bridge->dev,
> +			 "INTF%u: rollback DISPLAY_DISABLE failed: %d\n",
> +			 dsi_bridge->intf_idx, ret);
> +	ret =3D dcp_hfi_display_post_disable(kms->hfi, dsi_bridge->session_id);
> +	if (ret)
> +		drm_warn(bridge->dev,
> +			 "INTF%u: rollback DISPLAY_POST_DISABLE failed: %d\n",
> +			 dsi_bridge->intf_idx, ret);
> +	scoped_guard(mutex, &dsi_bridge->session_lock) {
> +		dsi_bridge->session_id   =3D 0;
> +		dsi_bridge->session_open =3D false;
> +	}
> +	dcp_dsi_bridge_clear_session(dsi_bridge);

[Severity: Medium]
Can dcp_dsi_bridge_atomic_enable() race with dcp_dsi_host_transfer() during
error rollback?

dcp_dsi_bridge_atomic_enable() reads session_open and session_id outside
session_lock and sends DISPLAY_DISABLE and DISPLAY_POST_DISABLE before
taking session_lock to clear session_open:

CPU0                              CPU1
dcp_dsi_bridge_atomic_enable()
  err_disable:
    dcp_hfi_display_disable(...)
                                  dcp_dsi_host_transfer()
                                    lock(&session_lock)
                                    if (session_open)  /* still true */
                                      dcp_hfi_dcs_transfer(session_id)
                                        <-- uses closing session
    dcp_hfi_display_post_disable(...)

dcp_dsi_bridge_atomic_pre_enable() also reads session_open without
session_lock, and dcp_dsi_bridge_atomic_disable() logs session_open and
session_id before acquiring session_lock.

[ ... ]

> +	mixer_count =3D dcp_dsi_bridge_get_mixer_count(&cfg, mode);
> +	bpc =3D cfg.dsc ? cfg.dsc->bits_per_component : 8;
> +	dcp_crtc_set_topology_state(crtc_state, mixer_count, bpc);

[Severity: Medium]
Does hardcoding bpc to 8 when DSC is absent break 10-bit alpha scaling on
MIPI_DSI_FMT_RGB101010 panels?

dcp_hfi_scale_alpha() in dcp_plane.c checks topology_bits_per_component >=3D
10 to choose between unshifted 10-bit alpha and alpha << 8, so non-DSC
10-bit panels get the wrong alpha scaling unless bpc is derived from
dsi_bridge->dsi_device->format.

[ ... ]

> +	if (dsi_bridge->dsi_device) {
> +		u64 link_clock =3D dcp_dsi_link_clock(dsi_bridge,
> +						    &cfg, mode);
> +
> +		ret =3D dcp_hfi_display_mode_validate(kms->hfi,
> +						    dsi_bridge->fw_display_id,
> +						    mode, link_clock);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should dcp_hfi_display_mode_validate() be gated on
crtc_state->mode_changed || crtc_state->connectors_changed?

drm_atomic_helper_check_modeset() calls mode_fixup() ->
drm_atomic_bridge_chain_check() for every connector in the atomic state
even without a modeset, so non-modeset commits touching a connector
property (or TEST_ONLY checks) block on a synchronous VirtIO HFI round-trip
while holding DRM modeset locks.

[ ... ]

> +	domain =3D iommu_get_domain_for_dev(kms->iommu_dev);
> +	if (!domain)
> +		return -ENODEV;
> +
> +	ret =3D dma_get_sgtable(dma_dev, &sgt, cpu_addr, iova, size);
> +	if (ret)
> +		return ret;
> +
> +	mapped =3D iommu_map_sgtable(domain, iova, &sgt, prot);

[Severity: High]
Can mapping raw firmware-domain IOVAs directly into kms->iommu_dev's domain
collide with msm_gem_vm scanout framebuffers?

msm_kms_init_vm() gives msm_gem_vm's drm_mm allocator ownership of
[0x1000, 0x100000000) on kms->iommu_dev, but dcp_dsi_dual_map_buf() maps
iova directly without reserving [iova, iova + PAGE_ALIGN(size)) in vm->mm,
and dcp_dsi_dual_unmap_buf() unmaps it directly.  When msm_gem_vma_new()
allocates a scanout GEM VMA overlapping dcs_tx_iova or dcs_rx_iova,
msm_iommu_map() hits an already-populated PTE and fails, or
dcp_dsi_dual_unmap_buf() tears down an active GEM mapping.

> +	if (mapped !=3D PAGE_ALIGN(size)) {
> +		if (mapped > 0)
> +			iommu_unmap(domain, iova, mapped);
> +		ret =3D mapped < 0 ? mapped : -EIO;

[Severity: High]
Does this size check fail unconditionally on 16K and 64K PAGE_SIZE kernels?

dcp_dsi_bridge_init() allocates SZ_4K buffers via dma_alloc_coherent(), and
dma_get_sgtable() with unaligned size (4096) produces a 4096-byte
scatterlist for vmalloc-backed IOMMU allocations in
iommu_dma_get_sgtable().  On a 4K-granule SMMU, iommu_map_sgtable() maps
4096 bytes and returns 4096, which does not match PAGE_ALIGN(size) (16384
or 65536), failing dcp_dsi_bridge_map_buffers() with -EIO and breaking
display initialization.

Passing PAGE_ALIGN(size) to dma_get_sgtable() would match
dcp_dsi_dual_unmap_buf().

[ ... ]

> +	cfg->display_type =3D HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0;
> +	cfg->num_ctrls =3D 1;
> +	cfg->ctrl_indices[0] =3D dsi_idx;
> +	cfg->num_phys =3D 1;
> +	cfg->phy_indices[0] =3D dsi_idx;

[Severity: Low]
Should cfg->display_type be derived from dsi_idx instead of hardcoding
HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0?

hfi_defs_panel.h defines HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0 through
BUILT_IN_4 for separate built-in displays, so a second DSI instance
collides with DSI0's display type in firmware.

[ ... ]

> +	dsi_bridge->dsi_host_dev.parent  =3D dev;
> +	dsi_bridge->dsi_host_dev.of_node =3D of_node_get(np);
> +	dev_set_name(&dsi_bridge->dsi_host_dev, "%pOFn", np);
> +	dsi_bridge->dsi_host.ops =3D &dcp_dsi_host_ops;
> +	dsi_bridge->dsi_host.dev =3D &dsi_bridge->dsi_host_dev;
> +
> +	ret =3D device_add(&dsi_bridge->dsi_host_dev);

[Severity: Medium]
Does %pOFn cause a sysfs name collision when two DSI bridges are
initialized?

lib/vsprintf.c truncates %pOFn at '@', so both dsi@0 and dsi@1 under
kms->pm_dev are named "dsi", causing the second device_add() to fail with
-EEXIST.  Using %pOFP or incorporating dsi_idx avoids the collision.

[ ... ]

> +err_unwind_dma:
> +	if (dsi_bridge->dcs_rx_buf) {
> +		dma_free_coherent(dma_dev, DCP_DSI_DCS_RX_BUF_SIZE,
> +				  dsi_bridge->dcs_rx_buf,
> +				  dsi_bridge->dcs_rx_iova);
> +	}
> +	if (dsi_bridge->dcs_tx_buf) {
> +		dma_free_coherent(dma_dev, DCP_DSI_DCS_TX_BUF_SIZE,
> +				  dsi_bridge->dcs_tx_buf,
> +				  dsi_bridge->dcs_tx_iova);
> +	}
> +	mutex_destroy(&dsi_bridge->session_lock);
> +	mutex_destroy(&dsi_bridge->dcs_lock);
> +	return ERR_PTR(ret);
> +}

[Severity: Medium]
Does err_unwind_dma leak the of_node_get(dcp_np) reference taken earlier in
dcp_dsi_bridge_init()?

On error, dcp_dpu_kms_init_dsi_bridges() returns without calling
dcp_dsi_bridge_cleanup(), so err_unwind_dma needs
of_node_put(dsi_bridge->dcp_np).

[ ... ]

> +	ret =3D dcp_dsi_dual_map_buf(kms, dma_dev, dsi_bridge->dcs_tx_buf,
> +				   dsi_bridge->dcs_tx_iova,
> +				   DCP_DSI_DCS_TX_BUF_SIZE, IOMMU_READ);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D dcp_dsi_dual_map_buf(kms, dma_dev, dsi_bridge->dcs_rx_buf,
> +				   dsi_bridge->dcs_rx_iova,
> +				   DCP_DSI_DCS_RX_BUF_SIZE, IOMMU_WRITE);

[Severity: High]
Does omitting IOMMU_CACHE here break DMA coherency for DCS transfers on
DMA-coherent platforms?

dcp_dsi_bridge_init() allocates dcs_tx_buf and dcs_rx_buf with
dma_alloc_coherent(dma_dev, ...), which produces cacheable CPU mappings
when dma_dev (dcp_virtio) is dma-coherent, and dcp_hfi_dcs_transfer()
accesses them with plain memcpy()/memset().  Dual-mapping those pages into
kms->iommu_dev without IOMMU_CACHE (or coherency reconciliation) lets the
display SMMU read stale RAM on TX and bypass CPU caches on RX.

[ ... ]

> +void dcp_dsi_bridge_cleanup(struct dcp_dsi_bridge *dsi_bridge)
> +{
> +	struct device *dma_dev =3D dsi_bridge->kms->hfi->dma_dev;
> +
> +	drm_bridge_remove(&dsi_bridge->bridge);
> +	of_node_put(dsi_bridge->bridge.of_node);
> +	of_node_put(dsi_bridge->dcp_np);

[Severity: Medium]
Can dropping bridge.of_node and dcp_np here before
mipi_dsi_host_unregister() cause a use-after-free?

dcp_dsi_component_bind() can still dereference dsi_bridge->dcp_np until
mipi_dsi_host_unregister() detaches the component, and
drm_bridge_atomic_print_priv_state() dereferences bridge->of_node whenever
it is non-NULL while the bridge remains on bridge_lingering_list before
drm_dev_put().  Neither pointer is cleared to NULL after of_node_put().

> +	mipi_dsi_host_unregister(&dsi_bridge->dsi_host);
> +	device_del(&dsi_bridge->dsi_host_dev);
> +	put_device(&dsi_bridge->dsi_host_dev);
> +
> +	dcp_dsi_bridge_unmap_buffers(dsi_bridge);
> +	dma_free_coherent(dma_dev, DCP_DSI_DCS_TX_BUF_SIZE,
> +			  dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova);
> +
> +	dma_free_coherent(dma_dev, DCP_DSI_DCS_RX_BUF_SIZE,
> +			  dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova);
> +
> +	mutex_destroy(&dsi_bridge->session_lock);
> +	mutex_destroy(&dsi_bridge->dcs_lock);
> +}

[Severity: High]
Does calling mipi_dsi_host_unregister() from dcp_dsi_bridge_cleanup()
self-deadlock on component_mutex?

On both driver unbind and bind error paths, dcp_dsi_bridge_cleanup() is
invoked while component_mutex is already held, and
mipi_dsi_host_unregister() detaches child DSI devices into
dcp_dsi_host_detach() -> component_del():

component_master_del()
  lock(&component_mutex)
  ...
    dcp_dpu_kms_destroy()
      dcp_dsi_bridge_cleanup()
        mipi_dsi_host_unregister()
          dcp_dsi_host_detach()
            component_del()
              lock(&component_mutex)  <-- self-deadlock

In addition, msm_drm_uninit() runs dcp_dsi_bridge_cleanup() before
component_unbind_all(), deleting dsi_host_dev before
dcp_dsi_component_unbind() runs; dcs_tx_buf and dcs_rx_buf are freed
without locking or setting dcs_tx_buf =3D NULL; and session_lock/dcs_lock a=
re
destroyed while the drm_bridge still has live references.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_bridge.h
> new file mode 100644
> index 0000000000000..9e62161a46518
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h

[ ... ]

> +struct dcp_dsi_bridge {
> +	struct drm_bridge    bridge;
> +	struct device        dsi_host_dev;
> +	struct mipi_dsi_host  dsi_host;

[Severity: High]
Can embedding struct device dsi_host_dev inside a devm_drm_bridge_alloc()
container cause a use-after-free when their refcounts drop in different
orders?

kfree(dsi_bridge) is tied solely to bridge.refcount in __drm_bridge_free(),
while dsi_host_dev has an independent kobject refcount exposed in sysfs.
dcp_dsi_bridge_init() does not take a drm_bridge_get() reference for
dsi_host_dev:

CPU0                              CPU1
open("/sys/.../dsi/uevent")
  get_device(&dsi_host_dev)
                                  dcp_dsi_bridge_cleanup()
                                    drm_bridge_remove(&bridge)
                                    device_del(&dsi_host_dev)
                                    put_device(&dsi_host_dev)
                                  /* devm releases last bridge ref */
                                  __drm_bridge_free()
                                    kfree(dsi_bridge)
close(fd)
  put_device(&dsi_host_dev)  <-- use-after-free

Calling drm_bridge_get(&dsi_bridge->bridge) when initializing dsi_host_dev
and drm_bridge_put() in dcp_dsi_host_dev_release() keeps the container
alive until dsi_host_dev is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D16
