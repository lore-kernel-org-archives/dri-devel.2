Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4314606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUWzxckL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D2BE10E0BF;
	Tue, 15 Dec 2026 13:18:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8920510E0BF
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:18:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F3D1960575
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:18:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980091F01565;
 Tue, 15 Dec 2026 13:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340713;
 bh=iT7N9SJKd8/NWNBUblcKGYULdkmCeEb5JZiPePzU7H8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UUWzxckLGHmG3oq/Zyf9QfkjT9nawt3sz56jfCw/+CsqA4ei8w94H/m3go+8TOuwN
 K0FZwjOedpayfy7+zgqw4LTeU6u6iHUSPfTJ78BZICJjX+E/LLvr9sSrhEAx6Cerqi
 Jd5z9yXWvswVGBcSWA96EMZv1f/tzB2bM6BvAEgRd+76oFAAVDXKwLRfsIN+mnEYjr
 clQvXAJeFvd6+1l39h6P0uX9QRgqbkxnxOh2h85gsKUdhh86wpu3gRxvRwBVAGhc26
 QAeXiLSdtGc3AgzP2oKW3WVj3ijcLCAR2GVj/+b+5XmhMixzgjTx5xxSvXd/g3MDee
 emJx0r+DXXZOg==
Message-ID: <sashiko-outbox-270657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 03/10] drm/atomic: Allow filling a commit with
 pristine object states
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-3-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-3-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:18:33 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/atomic: lost driver-private state on reset commits breaks
  drivers
- [Medium] drm/atomic: atomic_create_state() drops default
  max_requested_bpc on reset
- [Low] drm/atomic: color_mgmt_changed misses driver-private color
  properties on reset
- [Low] drm/atomic: incomplete kernel-doc contract for
  drm_atomic_commit_fill_with_defaults()
--

commit 7c270600d914e8a6cb1c82724bdf066feac268bf
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic: Allow filling a commit with pristine object states

This commit adds drm_atomic_commit_fill_with_defaults(), which populates an
atomic commit with fresh default states from the atomic_create_state() hooks
while enforcing lease boundaries and preserving helper-maintained fields
such as adjusted_mode and best_encoder.

> diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> index b6f9f2536d63e..d2a3c41049602 100644
> --- a/drivers/gpu/drm/drm_atomic.c
> +++ b/drivers/gpu/drm/drm_atomic.c
> @@ -1721,6 +1721,328 @@ bool drm_atomic_implements_create_state(struct dr=
m_device *dev)
>  }
>  EXPORT_SYMBOL(drm_atomic_implements_create_state);
> =20
> +/**
> + * drm_atomic_commit_fill_with_defaults - populate a commit with pristin=
e states

[ ... ]

> + * Returns:
> + * 0 on success, -EDEADLK if a modeset lock couldn't be acquired,
> + * -EACCES if the reset would need to access an object @file_priv
> + *  doesn't hold a lease on, or if its lease was revoked, or another
> + *  negative error code if a driver hook failed.
> + */

[Severity: Low]
Should the kernel-doc for this exported helper also document its caller
preconditions, locking contract, and non-hook error returns?

Callers must initialize commit->acquire_ctx, pass an empty commit (the
set_*_state() helpers overwrite array slots without freeing prior states
or connector references), and verify drm_atomic_implements_create_state()
first because the CRTC and plane loops dereference atomic_create_state()
unconditionally.  The helper leaves the acquired modeset locks held on
both success and failure, may leave commit partially populated on error
(requiring drm_atomic_commit_clear() and drm_modeset_backoff() on
-EDEADLK), and can return -EOPNOTSUPP or -ENOMEM itself rather than from
a driver hook.

[ ... ]

> +		crtc_state->color_mgmt_changed =3D
> +			crtc->state->degamma_lut !=3D crtc_state->degamma_lut ||
> +			crtc->state->ctm !=3D crtc_state->ctm ||
> +			crtc->state->gamma_lut !=3D crtc_state->gamma_lut;

[Severity: Low]
Can this miss driver-private color management properties on a non-modeset
reset?

Both this check and the plane color_pipeline comparison below only inspect
core color pointers.  On amdgpu_dm built with AMD_PRIVATE_COLOR, private
CRTC and plane color properties (such as plane degamma_lut, shaper_lut,
and hdr_mult) rely on color_mgmt_changed to trigger hardware updates in
amdgpu_dm_commit_planes(), so resetting them while core color properties
are NULL leaves color_mgmt_changed false and keeps stale color settings
programmed in hardware.

[ ... ]

> +		drm_mode_copy(&crtc_state->adjusted_mode,
> +			      &crtc->state->adjusted_mode);

[Severity: High]
Does carrying over only adjusted_mode and best_encoder leave driver-private
CRTC, plane, and connector state zeroed on non-modeset reset commits?

Later commits in the series ("drm/amd/display: Take over the current
stream and dc_state", "drm/vc4: Carry the HVS channel over to created
CRTC states", and "drm/msm/dpu1: Carry the mixers over to created CRTC
states") handle amdgpu_dm, vc4, and msm/dpu1, but enabling
DRM_CAP_ATOMIC_RESET for every driver that passes
drm_atomic_implements_create_state() leaves other in-tree drivers broken
when a reset re-applies an active configuration without a full modeset:

- msm/mdp5: mdp5_plane_atomic_check_with_state() releases old hardware
  pipes from the new plane state's hwpipe/r_hwpipe rather than
  old_plane_state, permanently leaking pipes when
  mdp5_plane_create_state() leaves them NULL.  Also, keeping a CRTC
  active with no visible planes lets mdp5_encoder_atomic_check() set ctl
  while mdp5_crtc_atomic_check() returns early before setting
  pipeline.mixer, causing a NULL pointer dereference of mixer->lm in
  blend_setup().
- nouveau (dispnv50): nv50_wndw_atomic_check_acquire() skips populating
  asyw->image when the framebuffer is unchanged without a modeset,
  failing cursor commits with -EINVAL in curs507a_acquire() and leaving
  window state zeroed; nv50_head_atomic_check() similarly skips
  nv50_head_atomic_check_mode() leaving head parameters zeroed, and
  nouveau_conn_atomic_set_property() leaves asyc->set.mask clear when
  resetting connector properties to defaults.
- arm/komeda: komeda_crtc_create_state() leaves affected_pipes,
  clock_ratio, and max_slave_zorder zeroed, so a non-modeset reset
  commits clock_ratio as 0 and passes zeroed affected_pipes to
  komeda_release_unclaimed_resources().
- ast: ast_crtc_helper_atomic_check() only populates ast_state->vmode on
  a modeset, leaving vmode NULL on non-modeset reset commits.

[ ... ]

> +		connector_state =3D connector->funcs->atomic_create_state(connector);
> +		if (IS_ERR(connector_state)) {
> +			drm_connector_list_iter_end(&conn_iter);
> +			ret =3D PTR_ERR(connector_state);
> +			return ret;
> +		}

[Severity: Medium]
Does calling atomic_create_state() here drop the probe-time default for
max_requested_bpc?

drm_connector_attach_max_bpc_property() writes the default max directly
onto the probe-time connector->state, whereas
__drm_atomic_helper_connector_state_init() leaves max_requested_bpc and
max_bpc zeroed.  On drivers using
drm_atomic_helper_connector_create_state() or
drm_bridge_connector_create_state() with max_bpc (such as dw-hdmi or
meson_encoder_hdmi), a reset produces max_requested_bpc =3D 0, which
drm_atomic_connector_check() clamps into max_bpc =3D 0, breaking >8 bpc
output and causing drm_atomic_helper_check_modeset() to set
connectors_changed =3D true.  Similarly,
amdgpu_dm_connector_atomic_create_state() hardcodes
max_requested_bpc =3D 8 while probe sets 16, silently downgrading bpc and
forcing a spurious modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D3
