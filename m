Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA96606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS1KwQel
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 135E81135B1;
	Fri, 18 Dec 2026 10:56:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C83E1135B2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:56:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B0E9430C6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BEE81F000D9;
 Fri, 18 Dec 2026 10:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797591394;
 bh=kLN5PCj/MqnvjqWoQi7/VivtgnpKk1q/rlVRB5vImnA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GS1KwQelTG5Sf33V/+O+cBXHn5J0yxIUd50esxtAfYfwuEcmHOWwIlu7dzS3KKOxS
 GWDCu3ixwST2wH5gdiCeRfI8z82WLrWbSk2kNDz4e2olzZG/UwHdGE/xH5Xf+4vcRe
 e9TCkvtGD/DsyLqVt5l996VcSyPmjRKMMzR+ZgFDEv+kM6SyQhejf2Veem0d/FuLzx
 KoHS98q2mb42Jq9sCk1u2pQtwTaN5ayNTHMvT6hmG2PHV8gv6OKyfJqru+3qREAT8c
 PC343QUrl44qwKw+d8Q0WJ0tTpr37bp89h4Bv6+6K3GG38T20NzMf94mEB1ML3nuoY
 yl12OTqEB3jZA==
Message-ID: <sashiko-outbox-277377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 8/9] drm/atomic-uapi: Add DRM_MODE_ATOMIC_RESET flag
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-reset-state-flag-v15-8-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
 <20261218-drm-reset-state-flag-v15-8-3e176d137240@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:56:33 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/vmwgfx: vmw_du_plane_create_state() drops SOU backing BO on
  atomic reset
- [High] drm: blanket DRM_CAP_ATOMIC_RESET enablement breaks unaudited
  drivers
- [Medium] drm/atomic: __drm_atomic_helper_connector_state_init() resets
  max_bpc to 0
- [Medium] drm/atomic-uapi: prepare_signaling() ignores
  self_refresh_active on reset
- [Low] drm: commit message omits newly added DRM_CAP_ATOMIC_RESET UAPI
  cap
--

commit 4be9cfae71cfca0c6a6a38f537be695a2805bd4c
Author: Sebastian Wick <sebastian.wick@redhat.com>

> drm/atomic-uapi: Add DRM_MODE_ATOMIC_RESET flag
>
> Userspace currently has no atomic way to reset all KMS object states
> to their defaults. To bring a display pipeline to a known state, a
> compositor must explicitly set every property on every object, which
> requires tracking which properties exist and what their defaults are.
>
> Introduce DRM_MODE_ATOMIC_RESET (0x0800) which, when passed to the
> atomic ioctl, fills the commit with default states for all KMS
> objects before applying the properties supplied in the request.
> Properties not explicitly included in the commit remain at their
> defaults (CRTCs inactive, planes disabled, connectors unbound, and
> so on).
>
> The flag cannot be combined with DRM_MODE_PAGE_FLIP_ASYNC, since a
> full state reset is incompatible with an async flip.
>
> Since the commit contains every CRTC of the device or lease, including
> the ones that are disabled before and after it, no page flip event is
> attached to those: they can't report a flip, and drm_atomic_crtc_check()
> would reject the whole commit. Such a CRTC doesn't count towards the
> CRTCs that can signal either, so a commit that leaves them all disabled
> while asking for an event is still rejected instead of waiting for an
> event that would never come.
>
> Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
> Signed-off-by: Sebastian Wick <sebastian.wick@redhat.com>
> Co-developed-by: Maxime Ripard <mripard@kernel.org>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>

[Severity: Low]
Should the commit message also mention the new DRM_CAP_ATOMIC_RESET
capability added to include/uapi/drm/drm.h and exposed via
DRM_IOCTL_GET_CAP?

[ ... ]

> diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atom=
ic_uapi.c
> index 139210b093e86..cdfcc551cb5c9 100644
> --- a/drivers/gpu/drm/drm_atomic_uapi.c
> +++ b/drivers/gpu/drm/drm_atomic_uapi.c
> @@ -1440,10 +1440,29 @@ static int prepare_signaling(struct drm_device *d=
ev,
> =20
>  	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
>  		s32 __user *fence_ptr;
> +		bool page_flip_event;
> =20
>  		fence_ptr =3D get_out_fence_for_crtc(crtc_state->state, crtc);
> =20
> -		if (arg->flags & DRM_MODE_PAGE_FLIP_EVENT || fence_ptr) {
> +		page_flip_event =3D arg->flags & DRM_MODE_PAGE_FLIP_EVENT;
> +
> +		/*
> +		 * A commit with the DRM_MODE_ATOMIC_RESET flag contains
> +		 * every CRTC of the device or lease, even the ones that are
> +		 * disabled before and after the commit. Those can't report
> +		 * a page flip, and drm_atomic_crtc_check() would reject the
> +		 * whole commit, so don't attach any event to them.
> +		 */
> +		if (page_flip_event && !fence_ptr &&
> +		    (arg->flags & DRM_MODE_ATOMIC_RESET) &&
> +		    !crtc_state->active) {
> +			struct drm_crtc_state *old_crtc_state;
> +
> +			old_crtc_state =3D drm_atomic_get_old_crtc_state(state, crtc);
> +			page_flip_event =3D old_crtc_state->active;
> +		}

[Severity: Medium]
Should this check drm_atomic_crtc_effectively_active(old_crtc_state)
instead of old_crtc_state->active?

On drivers using the panel self-refresh helpers (such as msm/dpu1 or
rockchip VOP), drm_self_refresh_helper_entry_work() clears active and
sets self_refresh_active after an idle delay, while
drm_atomic_crtc_get_property() still reports ACTIVE =3D 1 to userspace.  A
multi-CRTC DRM_MODE_ATOMIC_RESET commit with DRM_MODE_PAGE_FLIP_EVENT
that disables a self-refresh CRTC then succeeds while silently dropping
its flip-completion event, which can stall a compositor waiting on it.

Handling this consistently also requires updating the matching
!old_crtc_state->active checks in drm_atomic_crtc_check() and
drm_atomic_helper_setup_commit(), as well as sending crtc->state->event
before the self_refresh_active early return in dpu_crtc_disable().

[ ... ]

> @@ -1686,6 +1713,17 @@ int drm_mode_atomic_ioctl(struct drm_device *dev,
>  	fence_state =3D NULL;
>  	num_fences =3D 0;
> =20
> +	if (arg->flags & DRM_MODE_ATOMIC_RESET) {
> +		if (!drm_atomic_implements_create_state(dev)) {
> +			ret =3D -EOPNOTSUPP;
> +			goto out;
> +		}
> +
> +		ret =3D drm_atomic_commit_fill_with_defaults(file_priv, state);
> +		if (ret)
> +			goto out;
> +	}

[Severity: High]
Can this free the active SOU backing buffer while the host Screen Object
is still using it on vmwgfx?

vmw_du_plane_create_state() leaves vps->uo and vps->bo_size zeroed,
unlike vmw_du_plane_duplicate_state().  When a DRM_MODE_ATOMIC_RESET
commit re-applies the active mode without a modeset,
vmw_sou_primary_plane_prepare_fb() sees a NULL vps->uo and allocates a
new VRAM BO instead of reusing the active one.

Because mode_changed remains false, vmw_sou_crtc_mode_set_nofb() does
not run to update sou->buffer or redefine the host Screen Object.
vmw_sou_primary_plane_cleanup_fb() then unpins and drops the last
reference to the active BO, leaving sou->buffer dangling and corrupting
VRAM once TTM reallocates that region.

[Severity: Medium]
Does calling atomic_create_state() here reset max_requested_bpc to 0
instead of the property default on connectors that attach max bpc?

drm_connector_attach_max_bpc_property() initializes max_requested_bpc
and max_bpc to max only on the initial state, while
__drm_atomic_helper_connector_state_init() leaves both zeroed.  On
drivers such as meson (meson_encoder_hdmi) or rockchip (dw-hdmi), a
DRM_MODE_ATOMIC_RESET commit omitting max bpc then leaves
max_requested_bpc at 0 and drm_atomic_connector_check() clamps max_bpc
to 0.

As a result, drm_atomic_helper_check_modeset() sets connectors_changed
and rejects non-modeset reset commits with -EINVAL, while modeset reset
commits expose an out-of-range max bpc of 0 and drop >8 bpc formats.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_ioctl.c b/drivers/gpu/drm/drm_ioctl.c
> index 9039a39c43243..f666a13da6bf4 100644
> --- a/drivers/gpu/drm/drm_ioctl.c
> +++ b/drivers/gpu/drm/drm_ioctl.c
> @@ -304,6 +305,10 @@ static int drm_getcap(struct drm_device *dev, void *=
data, struct drm_file *file_
>  		req->value =3D drm_core_check_feature(dev, DRIVER_ATOMIC) &&
>  			     dev->mode_config.async_page_flip;
>  		break;
> +	case DRM_CAP_ATOMIC_RESET:
> +		req->value =3D drm_core_check_feature(dev, DRIVER_ATOMIC) &&
> +			     drm_atomic_implements_create_state(dev);
> +		break;

[Severity: High]
Is gating DRM_CAP_ATOMIC_RESET solely on
drm_atomic_implements_create_state() safe for drivers whose
atomic_create_state() hooks were never audited for live commits?

On virtio-gpu, virtio_gpu_plane_funcs uses
drm_atomic_helper_plane_create_state(), which allocates only
sizeof(struct drm_plane_state) instead of struct virtio_gpu_plane_state
with its trailing fence field.  A DRM_MODE_ATOMIC_RESET commit attaching
a framebuffer then writes vgplane_st->fence out of bounds in
virtio_gpu_plane_prepare_fb() and passes adjacent slab memory to
dma_fence_put() in virtio_gpu_plane_cleanup_fb().

Several other drivers break on live resets as well:

- msm/mdp5: mdp5_crtc_create_state() zeroes pipeline.intf and cmd_mode,
  causing a NULL pointer dereference in mdp5_crtc_atomic_check() on a
  no-modeset reset and leaking the pp_done IRQ in
  mdp5_crtc_atomic_disable().
- arm/display/komeda: komeda_crtc_create_state() leaves affected_pipes
  at 0, so komeda_release_unclaimed_resources() returns early without
  releasing active pipeline resources.
- nouveau/dispnv50: nv50_head_create_state() zeroes olut.visible and
  derived state, causing non-modeset resets to disable active OLUTs in
  nv50_head_atomic_check() and leave xlut and csc zeroed in
  nv50_wndw_atomic_check().

Gating DRM_CAP_ATOMIC_RESET and DRM_MODE_ATOMIC_RESET on an explicit
per-driver opt-in flag in addition to
drm_atomic_implements_create_state() would avoid exposing unaudited
drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-reset-=
state-flag-v15-0-3e176d137240@kernel.org?part=3D8
