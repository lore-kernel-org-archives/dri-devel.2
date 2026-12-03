Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C283606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCJOQ9FR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75D7910E153;
	Thu,  3 Dec 2026 17:10:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6ECA10E153;
 Thu,  3 Dec 2026 17:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796317805; x=1827853805;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=IvCZ7RMrqkp9FXzSBNm5d7e1DduLylDVoQ0m0dnndWM=;
 b=ZCJOQ9FRxyBXAT/UQqWJODlWJLhmO+EUsJBzZRLRHKSkDG7c+Hfy+uoT
 1lQilxgxPcF5c+GZrq4KwkJyqToCHkltFL7hSDpCOxVtvsikC32DlQn7Y
 fvP7OzpmWBCXl0HbiRkxAa6PK0E1CiL0+deCrktcH+CgXqfaaFABDZLZD
 q5EqHbsf3wDCFYTjA9bTdich3pV0qXdnKPkr8CJ8DsttXmbTdxJVGo+fy
 gfnL4Q9EHFbI+SKa0ySt2ObrBgRO0I7GKzXceS8IYcZNPw5Zm8Nnc3+r8
 w6NFAy4xMF00lmb2pArM3hbIQL6tCXCk6T5lPUkYbJrKjd/I1fhjp+kfR A==;
X-CSE-ConnectionGUID: p+SzD5S1Txmz9oZkbsN47w==
X-CSE-MsgGUID: FEugiwImSOm9Tdo/ji+RvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148593"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5148593"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:10:01 -0800
X-CSE-ConnectionGUID: OC655rmSQRuD8K+fetbsXA==
X-CSE-MsgGUID: c9H+oBUDTlKb8vPT+eNcTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13653228"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.117])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:09:58 -0800
Date: Thu, 3 Dec 2026 19:09:53 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: ville.syrjala@intel.com, rodrigo.vivi@intel.com,
 jani.nikula@linux.intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, sashiko-reviews@lists.linux.dev,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH RESEND v3] drm/i915/display: Handle struct
 drm_plane_state.ignore_damage_clips
Message-ID: <axGiYfUocY3jjzAP@intel.com>
References: <20261124084108.528317-1-tzimmermann@suse.de>
 <axGPkHDdBjGRyfjK@intel.com>
 <6ff6d43b-fa7e-475b-b15c-6854f7da189d@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6ff6d43b-fa7e-475b-b15c-6854f7da189d@suse.de>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:44:19PM +0100, Thomas Zimmermann wrote:
> Hi
> 
> Am 03.12.26 um 16:49 schrieb Ville Syrjälä:
> > On Tue, Nov 24, 2026 at 09:40:01AM +0100, Thomas Zimmermann wrote:
> >> Call drm_atomic_helper_check_plane_damage() in plane_atomic_check()
> >> before copying the damage information to guarantees that ignore_damage_clips
> >> from struct drm_plane_state has the correct value. Although i915 does not
> >> directly modify or use the flag, DRM's damage iterator will soon rely on
> >> it.
> >>
> >> As a side effect, if the CRTC has been marked for a full modeset before
> >> the call to drm_atomic_helper_check_plane_damage() happens, the plane now
> >> ignores all damage clips and does a full update.
> >>
> >> Git commit 35ed38d58257 ("drm: Allow drivers to indicate the damage
> >> helpers to ignore damage clips") introduced ignore_damage_clips to
> >> selectively ignore damage clipping for certain framebuffer changes. The
> >> mode-setting pipeline can disabled damage clippings for an atomic commit
> >> by setting ignore_damage_clips in struct drm_plane_state. The atomic
> >> commit will then do a full display update.
> >>
> >> Future directions: there's currently a multitude of options that affect
> >> damage clipping; with different places seeing different state. In order
> >> to unify this, drm_atomic_helper_check_plane_state() will soon evaluate
> >> all options in a single place and set ignore_damage_clips accordingly. All
> >> later stages of the mode-setting pipeline will only look at this field.
> >>
> >> v3:
> >> - fix the call to drm_atomic_helper_check_plane_state()
> >> - use primary-CRTC's plane state (Sashiko)
> >> - note full-plane updates in commit description
> >> v2:
> >> - move _check_plane_damage() before reading damage first time (Sashiko)
> >> - expand commit description
> >>
> >> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
> >> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> >> ---
> >>   drivers/gpu/drm/i915/display/intel_plane.c | 10 +++++++++-
> >>   1 file changed, 9 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
> >> index d23de0f34e4b..058e92f383e4 100644
> >> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> >> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> >> @@ -955,7 +955,7 @@ static int plane_atomic_check(struct intel_atomic_state *state,
> >>   		intel_atomic_get_new_plane_state(state, plane);
> >>   	const struct intel_plane_state *old_plane_state =
> >>   		intel_atomic_get_old_plane_state(state, plane);
> >> -	const struct intel_plane_state *new_primary_crtc_plane_state;
> >> +	struct intel_plane_state *new_primary_crtc_plane_state;
> >>   	const struct intel_plane_state *old_primary_crtc_plane_state;
> >>   	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);
> >>   	const struct intel_crtc_state *old_crtc_state =
> >> @@ -978,6 +978,14 @@ static int plane_atomic_check(struct intel_atomic_state *state,
> >>   		old_primary_crtc_plane_state = old_plane_state;
> >>   	}
> >>   
> >> +	/*
> >> +	 * Prepare plane-damage state before using it; do this on all
> >> +	 * display versions to keep the underlying DRM plane state in
> >> +	 * good shape.
> >> +	 */
> >> +	drm_atomic_helper_check_plane_damage(&state->base,
> >> +					     &new_primary_crtc_plane_state->uapi);
> > This seems to be making assumptions about what the
> > hardware/driver aims to do with the damage. And we don't
> > even know yet whether a full modeset is going to happen
> > or not, so this more or less just adding checks that we
> > anyway have to repeat later.
> >
> > I also really dislike the fact that the helper is now messing
> > with the actual uapi provided blob. IMO nothing but the
> > direct uapi facing code should ever mutate the uapi state.
> >
> > In general I think the entire damage helper is rather
> > overengineered. All we really want is a trivial
> >
> > for_each_damage_rect
> > 	drm_rect_union()
> >
> > to get the full uapi damage, and then we can do with it as
> > we wish. I have a local branch where I'm rewriting our PSR
> > selective fetch stuff and there I used just such a simple
> > approach.
> >
> > So, I suspect this wouldn't actually break anything, but
> > it's not really doing anything useful either. And as
> > mentioned I think the "mutate the uapi state in the helper"
> > approach is very wrong.
> 
> That's not working now and it never will. The damage is nothing more 
> than a hint from userspace. We already have plenty of exceptions, as you 
> know. And the worst part is that state is currently inconsistent across 
> different steps of the modeset.  Specifically when we commit a state, we 
> should already know what to do. Instead the damage-handling code keeps 
> on evaluating the old plane state to detect damage. The current 
> situation is quite a mess.
> 
> If you really want something special for i915, maybe fork the damage 
> logic. All the other drivers would be better off with a refactored approach.

I think what you want is just the usual derived vs. uapi state
approach where you move the unionized damage drm_rect into 
drm_plane_state. Have the helper fill that and have the drivers
just use it. Then you can adjust that via some helpers during
atomic_check() if you need to, without having to mess with the
uapi state.

-- 
Ville Syrjälä
Intel
