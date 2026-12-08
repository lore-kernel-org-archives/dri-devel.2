Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83604606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULgbVqT1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E476210E51A;
	Tue,  8 Dec 2026 09:44:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9147110E401;
 Tue,  8 Dec 2026 09:44:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DFC9D44F2C;
 Tue,  8 Dec 2026 09:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A719E1F00A10;
 Tue,  8 Dec 2026 09:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796723048;
 bh=12uKsPuriBpfCuCWu2AjKbdzWbpEIA/KzK4krzFJYZ8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ULgbVqT14fh1PIvF5tsM4aKKWLKfddaasyRWGtLzdMMapQFoRtXvSEtaGsj001QSc
 jvL5eZ3Go3KvE/T5FaqlycKw3Ho721VYrKjZ+s6zGcpjTha4loNz83aFCzlsFTK/RK
 fbvFMW3VdQ/0UTK1aeTdpXJmxYMOJwsB4vohVankOtNpZqfTfwjDz35J34eECJOTjb
 41Sfxtk+RQXAOfU0QRVXPod47QH6bmE2XAf95S5t6DkJeCzjbsCqATkHDO47rZbWjJ
 SlGquESHz+mlTZFedM+fCEVv3m4Jy3w63opek93fZPB3VpHpWv33yrSgxyPhYMsijB
 v5rpOv49sWpYQ==
Message-ID: <sashiko-outbox-256120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/atomic: Drop unchanged planes from an async flip
 commit
To: "Arun R Murthy" <arun.r.murthy@intel.com>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
In-Reply-To: <20261208-b4-async_noop_planes-v1-1-aac838656110@intel.com>
References: <20261208-b4-async_noop_planes-v1-1-aac838656110@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:44:08 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/atomic: data race and wrong fence check in
  plane_state_changed()
- [High] drm/atomic: plane_state_changed() mishandles transient
  FB_DAMAGE_CLIPS
- [High] drm/atomic: global fb_changed breaks multi-CRTC flips and
  orphans CRTCs
- [Medium] drm/atomic: plane_state_changed() ignores color_mgmt_changed
- [Medium] drm/atomic: drop_unchanged_planes_for_async_flip() skips
  implicit fence sync
- [Low] drm/atomic: fb-only guard skips filtering on same-fb async flips
--

commit 611718ee0a94b5c26eada8fd280cd13ccf5d7fce
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/atomic: Drop unchanged planes from an async flip commit

This commit filters out planes with no property or in-fence changes from
DRM_MODE_PAGE_FLIP_ASYNC atomic commits once properties are parsed, as
long as at least one plane in the commit has a new framebuffer.

> diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atom=
ic_uapi.c
> index 139210b093e86..18492e44743d1 100644
> --- a/drivers/gpu/drm/drm_atomic_uapi.c
> +++ b/drivers/gpu/drm/drm_atomic_uapi.c
> @@ -1601,6 +1601,81 @@ static void complete_signaling(struct drm_device *=
dev,
>  	kfree(fence_state);
>  }
> =20
> +/*
> + * Whether userspace asked for anything on @plane that differs from what=
 is
> + * currently committed, i.e. any property value or a new in-fence.
> + */
> +static bool plane_state_changed(struct drm_plane *plane,
> +				const struct drm_plane_state *old_state,
> +				const struct drm_plane_state *new_state)
> +{
> +	struct drm_mode_object *obj =3D &plane->base;
> +	int i;
> +
> +	if (old_state->fence !=3D new_state->fence)
> +		return true;

[Severity: High]
Can reading old_state->fence here race with a prior nonblocking commit
worker clearing it?

__drm_atomic_helper_plane_duplicate_state() always resets state->fence to
NULL, so new_state->fence is only non-NULL when userspace supplied an
IN_FENCE_FD in the current ioctl.  A prior nonblocking commit installs
new_plane_state as plane->state while its fence is still set, drops
plane->mutex, and clears plane->state->fence =3D NULL later in commit_work
without holding plane->mutex:

CPU0 (drm_mode_atomic_ioctl)        kworker (commit_work)
drm_modeset_lock(&plane->mutex)
...
plane_state_changed()
  old_state->fence !=3D new_state->fence  <-- data race
                                    drm_atomic_helper_wait_for_fences()
                                      dma_fence_put(new_plane_state->fence)
                                      new_plane_state->fence =3D NULL

The same race occurs on i915/xe in intel_atomic_commit_fence_wait().
When the prior commit is still waiting on its fence, old_state->fence is
non-NULL while new_state->fence is NULL, so an unchanged plane is kept and
the driver rejects the async flip with -EINVAL.  Conversely, if userspace
passes an IN_FENCE_FD wrapping the same dma_fence pointer still in
old_state->fence, the comparison is false and the plane and its fence wait
are silently dropped.

Checking "if (new_state->fence) return true;" avoids touching
old_state->fence and detects whether the current commit passed an in-fence.

> +	for (i =3D 0; i < obj->properties->count; i++) {
> +		struct drm_property *prop =3D obj->properties->properties[i];
> +		u64 old_val, new_val;
> +
> +		/* Can't be changed, and has no state to compare (e.g. "type") */
> +		if (prop->flags & DRM_MODE_PROP_IMMUTABLE)
> +			continue;
> +
> +		if (drm_atomic_plane_get_property(plane, old_state, prop, &old_val) ||
> +		    drm_atomic_plane_get_property(plane, new_state, prop, &new_val))
> +			return true;
> +
> +		if (old_val !=3D new_val)
> +			return true;
> +	}

[Severity: High]
Does comparing old_val and new_val for FB_DAMAGE_CLIPS break because
fb_damage_clips is transient per-commit state?

__drm_atomic_helper_plane_duplicate_state() always clears
state->fb_damage_clips to NULL, while old_state->fb_damage_clips keeps the
previous commit's blob.  If a prior commit set FB_DAMAGE_CLIPS on an
overlay or cursor plane, old_val is that blob ID while new_val is 0, so
the unchanged plane is kept and the driver rejects the async flip with
-EINVAL.

Conversely, if userspace explicitly reuses the same damage blob ID from
the previous commit on a plane whose fb did not change, old_val =3D=3D new_=
val
causes the plane and its requested damage update to be silently dropped.
Checking new_state->fb_damage_clips directly and skipping
prop_fb_damage_clips in this loop would handle both cases.

> +	return false;
> +}

[Severity: Medium]
Should plane_state_changed() also check new_state->color_mgmt_changed?

When userspace modifies a drm_colorop property in drm_atomic_set_property(),
the core adds colorop->plane to the commit and records the change only in
plane_state->color_mgmt_changed without changing any property on the plane
itself.  If another plane changes fb, drop_unchanged_planes_for_async_flip()
destroys the plane state while leaving the modified drm_colorop_state in
state->colorops[].

Drivers such as amdgpu_dm (should_reset_plane()) and i915/xe then never
see the dropped plane or color_mgmt_changed, so they neither reject the
colorop update during async flip nor reprogram hardware, while
drm_atomic_helper_swap_state() still commits the new colorop->state.

> +static void drop_unchanged_planes_for_async_flip(struct drm_atomic_commi=
t *state)
> +{
> +	struct drm_plane *plane;
> +	struct drm_plane_state *old_plane_state, *new_plane_state;
> +	bool fb_changed =3D false;
> +	int i;
> +
> +	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
> +				       new_plane_state, i) {
> +		if (old_plane_state->fb !=3D new_plane_state->fb) {
> +			fb_changed =3D true;
> +			break;
> +		}
> +	}
> +
> +	if (!fb_changed)
> +		return;

[Severity: Low]
Will checking only old_plane_state->fb !=3D new_plane_state->fb here skip
filtering when a same-fb async flip updates IN_FENCE_FD or
FB_DAMAGE_CLIPS?

drm_atomic_set_property() allows IN_FENCE_FD and FB_DAMAGE_CLIPS to change
on async flips.  If userspace async-flips the primary plane with its
current fb plus a new in-fence or damage clips while listing an unchanged
overlay plane, fb_changed stays false, the overlay plane is kept, and
drivers like i915/xe reject the commit with -EINVAL.  Checking
plane_state_changed() in the first pass would preserve the flipping plane
while still dropping unchanged ones.

> +	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
> +				       new_plane_state, i) {
> +		int idx =3D drm_plane_index(plane);
> +
> +		if (plane_state_changed(plane, old_plane_state, new_plane_state))
> +			continue;
> +
> +		drm_dbg_atomic(state->dev,
> +			       "[PLANE:%d:%s] unchanged, dropped from async flip\n",
> +			       plane->base.id, plane->name);
> +
> +		plane->funcs->atomic_destroy_state(plane, state->planes[idx].state_to_=
destroy);
> +		state->planes[idx].ptr =3D NULL;
> +		state->planes[idx].state_to_destroy =3D NULL;
> +		state->planes[idx].old_state =3D NULL;
> +		state->planes[idx].new_state =3D NULL;
> +	}
> +}

[Severity: High]
Won't tracking fb_changed globally across all CRTCs drop same-fb flips on
another CRTC and leave orphaned CRTCs in state?

In a multi-CRTC async flip where CRTC A flips to a new fb and CRTC B flips
to its current fb, fb_changed becomes true globally and CRTC B's plane is
dropped while CRTC B stays in state->crtcs[] with crtc_state->async_flip
set by set_async_flip().  On i915/xe, intel_plane_atomic_calc_changes()
never runs for CRTC B, so do_async_flip stays false while uapi.async_flip
latches true without running the first-frame async flip transition; on
amdgpu_dm, planes_count =3D=3D 0 skips plane programming for CRTC B.

Similarly, if userspace flips CRTC A and lists unchanged planes belonging
to CRTC B, drm_atomic_get_plane_state() has already added CRTC B to
state->crtcs[] and prepare_signaling() has already attached its event or
out-fence.  Leaving that orphaned CRTC in state with async_flip set causes
intel_async_flip_check_uapi() to fail the whole commit with -EINVAL if
CRTC B is inactive or uses a joiner, or serializes CRTC A against CRTC B
if active.

[ ... ]

> @@ -1764,8 +1839,10 @@ int drm_mode_atomic_ioctl(struct drm_device *dev,
>  	if (ret)
>  		goto out;
> =20
> -	if (arg->flags & DRM_MODE_PAGE_FLIP_ASYNC)
> +	if (arg->flags & DRM_MODE_PAGE_FLIP_ASYNC) {
> +		drop_unchanged_planes_for_async_flip(state);
>  		set_async_flip(state);
> +	}

[Severity: Medium]
Could dropping unchanged planes here skip implicit dma_resv fence
synchronization on drivers that already accept multi-plane async flips?

drop_unchanged_planes_for_async_flip() runs before drm_atomic_commit()
calls drm_atomic_helper_prepare_planes() and prepare_fb().  Before
prepare_fb() runs, new_state->fence only reflects explicit IN_FENCE_FD,
not implicit DMA_RESV_USAGE_WRITE fences extracted by
drm_gem_plane_helper_prepare_fb().

Drivers such as amdgpu_dm and nouveau already accept async flip commits
containing an unchanged-fb plane and rely on prepare_fb() to wait on its
implicit write fence.  Dropping that plane before prepare_fb() bypasses
the fence wait, allowing scanout or flip completion before pending GPU
writes to that framebuffer finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-async_n=
oop_planes-v1-1-aac838656110@intel.com?part=3D1
