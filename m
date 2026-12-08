Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9013C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJuKPHhU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC5BB10E4A9;
	Tue,  8 Dec 2026 14:59:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4D4610E4A9;
 Tue,  8 Dec 2026 14:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796741938; x=1828277938;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=1g9IOqGTuvnK0Ay9zg5ddSR/yKgEjFkiTCQoAEDkk80=;
 b=OJuKPHhUgo9GNYdidnSZrVNcVT1NVgM4zscj/q4KGRphDXTOCVxXlgVM
 QsbIVfW1ex9bfBJfMgCsyPWj9p0LTOJcyDo9loudcAGjKknd8dROMIHou
 Bbp0f9ml3QKtQJZyo4AO2EzbDOW+U5rD/Xl4JeStsG5sLyXRNk/DmR+eF
 JHS6vL/5TWXvNOgvAiCJoGYDge8p5CLh66yZjvIOc7qp3LIF4Qj21Z/HN
 rhO2rufdniP+0LEo4DijbT7slTAKa8YuKNUd8oPG8K705vefJYbT9zE5e
 Cin7kF1BkxRcYLSmGYxUCKFHsOdYqHfwVA4txYvRWeVk+BeDki90SNMz7 g==;
X-CSE-ConnectionGUID: ykvunbpvQyeYcd7y+PwCoQ==
X-CSE-MsgGUID: FWNY7gmWS8CvHVTLB7ZkBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5665878"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5665878"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:58:58 -0800
X-CSE-ConnectionGUID: 5hLcQap/RWCBgpw2MVaWjQ==
X-CSE-MsgGUID: LiP1+arqT2O6faX5fOCbrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15398064"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.224])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:58:55 -0800
Date: Tue, 8 Dec 2026 16:58:51 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Arun R Murthy <arun.r.murthy@intel.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 ville.syrjala@intel.com, 20261208090216.2515934-1-arun.r.murthy@intel.com
Subject: Re: [PATCH] drm/atomic: Drop unchanged planes from an async flip
 commit
Message-ID: <axgbK-rF57m2dnvL@intel.com>
References: <20261208-b4-async_noop_planes-v1-1-aac838656110@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-b4-async_noop_planes-v1-1-aac838656110@intel.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:47:09PM +0530, Arun R Murthy wrote:
> With DRM_MODE_PAGE_FLIP_ASYNC the core only lets the fb of the flipping
> plane change and rejects any other property change, but userspace may
> still list other planes with their current values. Those no-op planes
> still end up in the commit, so the driver sees planes that don't take
> part in the flip and has to reject or special case them.
> 
> Filter out the planes that have no change at all (no property value and
> no new in-fence) once the properties are parsed, so the driver only sees
> the planes that actually participate in the async flip. This is only done
> for async flips, and only when some plane has a new fb: if userspace flips
> to the current fb the commit is left alone so that the flip still happens.

https://lore.kernel.org/dri-devel/20261116091130.13950-1-ville.syrjala@linux.intel.com/

> 
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
> For DRM_MODE_PAGE_FLIP_ASYNC the drm core only lets the fb of the
> flipping plane change, and rejects any other property change. Compositor
> may still list the other planes in the atomic commit with the values they
> already have. Those are no-ops, but they still make the planes part of the
> commit, so the driver sees planes that don't take part in the flip and has
> to rejects them. 
> 
> Filter these planes out in the drm core, only for async flips, so the
> driver only sees the planes that actually participate in the flip. A plane
> is dropped only if nothing changed on it: no property value and no new
> in-fence. Any plane that does change is kept, so the existing checks still
> reject it.
> 
> Tested on an Intel xe platform with a new IGT subtest,
> kms_async_flips@unchanged-planes-atomic, which async flips the primary
> plane while listing the overlay plane again with the same fb and
> properties:
> 
>  - without the patch the flip fails with -EINVAL,
>  - with the patch it passes on all four pipes, a real property change
>    (alpha) on the overlay plane is still rejected with -EINVAL, and a sync
>    commit right after the async flip works.
> 
> Test-with: 20261208090216.2515934-1-arun.r.murthy@intel.com
> ---
>  drivers/gpu/drm/drm_atomic_uapi.c | 79 ++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 78 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atomic_uapi.c
> index 139210b093e86219af5987b2b5bf5d88acd60bd3..18492e44743d119637ae5ea2fec9ceddde21e553 100644
> --- a/drivers/gpu/drm/drm_atomic_uapi.c
> +++ b/drivers/gpu/drm/drm_atomic_uapi.c
> @@ -1601,6 +1601,81 @@ static void complete_signaling(struct drm_device *dev,
>  	kfree(fence_state);
>  }
>  
> +/*
> + * Whether userspace asked for anything on @plane that differs from what is
> + * currently committed, i.e. any property value or a new in-fence.
> + */
> +static bool plane_state_changed(struct drm_plane *plane,
> +				const struct drm_plane_state *old_state,
> +				const struct drm_plane_state *new_state)
> +{
> +	struct drm_mode_object *obj = &plane->base;
> +	int i;
> +
> +	if (old_state->fence != new_state->fence)
> +		return true;
> +
> +	for (i = 0; i < obj->properties->count; i++) {
> +		struct drm_property *prop = obj->properties->properties[i];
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
> +		if (old_val != new_val)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/*
> + * An async flip commit can only change the fb of the plane(s) taking part in
> + * the flip. Userspace may still list the other planes with their current
> + * values, which are no-ops, so drop those states.
> + */
> +static void drop_unchanged_planes_for_async_flip(struct drm_atomic_commit *state)
> +{
> +	struct drm_plane *plane;
> +	struct drm_plane_state *old_plane_state, *new_plane_state;
> +	bool fb_changed = false;
> +	int i;
> +
> +	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
> +				       new_plane_state, i) {
> +		if (old_plane_state->fb != new_plane_state->fb) {
> +			fb_changed = true;
> +			break;
> +		}
> +	}
> +
> +	if (!fb_changed)
> +		return;
> +
> +	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
> +				       new_plane_state, i) {
> +		int idx = drm_plane_index(plane);
> +
> +		if (plane_state_changed(plane, old_plane_state, new_plane_state))
> +			continue;
> +
> +		drm_dbg_atomic(state->dev,
> +			       "[PLANE:%d:%s] unchanged, dropped from async flip\n",
> +			       plane->base.id, plane->name);
> +
> +		plane->funcs->atomic_destroy_state(plane, state->planes[idx].state_to_destroy);
> +		state->planes[idx].ptr = NULL;
> +		state->planes[idx].state_to_destroy = NULL;
> +		state->planes[idx].old_state = NULL;
> +		state->planes[idx].new_state = NULL;
> +	}
> +}
> +
>  static void
>  set_async_flip(struct drm_atomic_commit *state)
>  {
> @@ -1764,8 +1839,10 @@ int drm_mode_atomic_ioctl(struct drm_device *dev,
>  	if (ret)
>  		goto out;
>  
> -	if (arg->flags & DRM_MODE_PAGE_FLIP_ASYNC)
> +	if (arg->flags & DRM_MODE_PAGE_FLIP_ASYNC) {
> +		drop_unchanged_planes_for_async_flip(state);
>  		set_async_flip(state);
> +	}
>  
>  	if (arg->flags & DRM_MODE_ATOMIC_TEST_ONLY) {
>  		ret = drm_atomic_check_only(state);
> 
> ---
> base-commit: 7564712b474768644ae158b3379cfab6ab376e0e
> change-id: 20261208-b4-async_noop_planes-b6aaba233cc9
> 
> Best regards,
> -- 
> Arun R Murthy <arun.r.murthy@intel.com>

-- 
Ville Syrjälä
Intel
