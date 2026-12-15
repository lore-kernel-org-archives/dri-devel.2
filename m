Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B960A2601
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARmIwdny
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87E9F10E42F;
	Tue, 15 Dec 2026 13:27:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4D3C10E42F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:27:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6AE7D42A4F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:27:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9E11F01569;
 Tue, 15 Dec 2026 13:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797341269;
 bh=XkXB6e7UFBd+52w0yr+fFmnkaEU5YO8r8C7M3srjYJY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ARmIwdnyhs8Z5XZ3+oajqxRLjO5FPJ6ZlPcYpm9WvjnMQooZjyZQstZnpOe3edc0L
 OL6bOnibTrCLcn3poryrL4ybOTiC7xV5wfVeIa3Rg2dxzWBf7QJkjZ5rL4aWBcDF0N
 CQiNEsJS+GdTDIffLvUCLpaxixKto7NkcZB1LoPYW42xF9PXrsCFushhcexDRIQ99Z
 YOX5eGeJQqgTIwJPBPruUoVzrinPjjyoSJhDiJ+/CksRTvC12nzx6KN9fz1JE8JXup
 MXjgRv/K5tUbn4KfPspl21CfdYzGRw8ccqSu2sGCBjOxVIcfM//Wr8jhsGsRIOedQj
 M+UYtDbIZAthQ==
Message-ID: <sashiko-outbox-270664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 09/10] drm/atomic-uapi: Add DRM_MODE_ATOMIC_RESET flag
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-9-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-9-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:27:48 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/atomic-uapi: DRM_MODE_ATOMIC_RESET triggers slab OOB in
  virtio-gpu
- [High] drm/atomic-uapi: blanket ATOMIC_RESET enablement breaks
  unaudited drivers
- [High] drm/vmwgfx: vmw_du_plane_create_state() drops SOU backing BO on
  atomic reset
- [Low] drm: commit message omits new DRM_CAP_ATOMIC_RESET UAPI
  capability
--

commit 33e3c9700ca78bf0814a33723ec06ea620993107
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
Should the commit message also mention the new DRM_CAP_ATOMIC_RESET UAPI
capability?  The patch defines DRM_CAP_ATOMIC_RESET (0x16) in
include/uapi/drm/drm.h and exposes it through DRM_IOCTL_GET_CAP, so it
would be helpful to document this UAPI addition in the commit log.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atom=
ic_uapi.c
> index 139210b093e86..cdfcc551cb5c9 100644
> --- a/drivers/gpu/drm/drm_atomic_uapi.c
> +++ b/drivers/gpu/drm/drm_atomic_uapi.c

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
> +
>  	for (i =3D 0; i < arg->count_objs; i++) {

[Severity: High]
Can this cause a slab out-of-bounds access on virtio-gpu?

virtio_gpu_plane_funcs sets .atomic_create_state to
drm_atomic_helper_plane_create_state(), which allocates only
struct drm_plane_state, while virtio_gpu_plane_duplicate_state() allocates
struct virtio_gpu_plane_state with a trailing fence pointer.  Because all
virtio-gpu KMS objects implement atomic_create_state,
drm_atomic_implements_create_state() returns true.

When a DRM_MODE_ATOMIC_RESET commit attaches a dumb or imported
framebuffer to a cursor or guest_blob primary plane,
virtio_gpu_plane_prepare_fb() casts the undersized state via
to_virtio_gpu_plane_state() and writes vgplane_st->fence out of bounds.

virtio_gpu_resource_flush() and virtio_gpu_plane_cleanup_fb() also read
vgplane_st->fence out of bounds and pass adjacent slab memory to
dma_fence_wait_timeout() and dma_fence_put(), corrupting adjacent slab
objects or crashing the kernel.

[Severity: High]
Can this cause a use-after-free of the Screen Object backing BO on vmwgfx
SOU?

vmwgfx passes drm_atomic_implements_create_state(), and
vmw_du_plane_create_state() leaves vps->uo and vps->bo_size zeroed instead
of carrying over the active buffer reference as
vmw_du_plane_duplicate_state() does.

When a DRM_MODE_ATOMIC_RESET commit keeps an active SOU CRTC on the same
mode (mode_changed is false), vmw_sou_primary_plane_prepare_fb() sees a
NULL vps->uo and allocates a new VRAM buffer instead of reusing the
current one.

Because vmw_sou_crtc_mode_set_nofb() is skipped, sou->buffer and the host
SVGA Screen Object keep referencing the old BO while
vmw_sou_primary_plane_cleanup_fb() unpins and frees it, so subsequent
blits can corrupt reallocated VRAM.

On STDU, zeroed vps->uo also causes vmw_stdu_primary_plane_prepare_fb() to
allocate a fresh uninitialized GB surface instead of reusing the current
one when re-applying the same framebuffer with partial FB_DAMAGE_CLIPS.

[ ... ]

> diff --git a/drivers/gpu/drm/drm_ioctl.c b/drivers/gpu/drm/drm_ioctl.c
> index 9039a39c43243..f666a13da6bf4 100644
> --- a/drivers/gpu/drm/drm_ioctl.c
> +++ b/drivers/gpu/drm/drm_ioctl.c

[ ... ]

> @@ -304,6 +305,10 @@ static int drm_getcap(struct drm_device *dev, void *=
data, struct drm_file *file_
>  		req->value =3D drm_core_check_feature(dev, DRIVER_ATOMIC) &&
>  			     dev->mode_config.async_page_flip;
>  		break;
> +	case DRM_CAP_ATOMIC_RESET:
> +		req->value =3D drm_core_check_feature(dev, DRIVER_ATOMIC) &&
> +			     drm_atomic_implements_create_state(dev);
> +		break;
>  	default:
>  		return -EINVAL;
>  	}

[Severity: High]
Should DRM_CAP_ATOMIC_RESET require explicit per-driver opt-in instead of
auto-enabling every atomic driver that implements atomic_create_state()?

Blanket enablement exposes unaudited drivers whose atomic_create_state()
hooks were converted from init-only reset callbacks.  Beyond the
virtio-gpu out-of-bounds access noted above, nouveau dispnv50 breaks on
non-modeset DRM_MODE_ATOMIC_RESET commits.

In dispnv50, nv50_head_create_state() zeroes asyh->olut.visible, so when
color_mgmt_changed is false, nv50_head_atomic_check() sees
!asyh->olut.visible && armh->olut.visible and sets asyh->clr.olut =3D true,
disabling active identity output LUTs.

nouveau_conn_atomic_create_state() also leaves asyc->set.mask zeroed, so
nv50_head_atomic_check() and nv50_outp_atomic_check() skip recomputing
mode, or.bpc, view, dither, and procamp, failing to reset hardware
connector defaults and committing zeroed derived state.

Similarly, nv50_wndw_atomic_check() skips nv50_wndw_atomic_check_lut()
when a visible plane keeps its format with !color_mgmt_changed, leaving
asyw->xlut and asyw->csc zeroed in the committed plane state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D9
