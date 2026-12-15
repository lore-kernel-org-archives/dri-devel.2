Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2249D606A33B
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDKetNbO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D6D811201A;
	Tue, 15 Dec 2026 15:15:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6FB311200E;
 Tue, 15 Dec 2026 15:15:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0286162521;
 Tue, 15 Dec 2026 15:15:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860211F00936;
 Tue, 15 Dec 2026 15:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347744;
 bh=qlXXQhfOsCFFc9s/C7yC5uP2KuVC80PZb7LxbZ9x54M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fDKetNbOeqI+WJB3DI/71HdAj0v0bFbQiIOBFyScASL3mv7in5uOqBg7vDo0Mf0xI
 yiwVSf0vOFeGFlhrL7K0vSyOuDvZVliJzSne08QBWoDM8hCC993YVMhlsbdxEmXuOJ
 gpnZjsAJ/T/3bHGWV8TOC3f9pzxFHUAqUqFyNTSp6z257i6Jft6YtDQzdDa2x7agY2
 SjErj4gNtekfbpenyMQDZqSOoSd4LlolWgpdGidU4s5ojpwd0xuM8v36qD5UbU/V3u
 UKCM1nWKXysV1HgEmPXs49hkTg8ooW3SVxW9DDbS+UgFDrcXapgy0x4klWOJutQtmo
 618B1a82go4xg==
Message-ID: <sashiko-outbox-270922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 01/11] [DO-NOT-REVIEW] drm/i915/color: Plane color
 pre-work
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-2-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-2-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:15:44 +0000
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/i915: glk_lut_3d_commit() calls intel_de_read() under
  local_irq_disable()
- [Medium] drm/i915/display: missing colorop check in
  intel_async_flip_check_hw()
- [Medium] drm/i915/display: unconditional
  drm_atomic_add_affected_colorops() per flip
- [Medium] drm/i915/color: unconditional LUT_3D_READY arming and busy
  writes
- [Low] drm/i915: monolithic commit bundles undisclosed fixes and
  ABI/safety changes
- [Low] drm/i915: missing Fixes trailer for 3D LUT bugs from commit
  65db7a1f9cf7
--

commit c92a3bbe68f2e0bb40548e39b36f0c8209639718
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

> drm/i915/color: Plane color pre-work
>
> This is pre-work for the cursor color pipeline and is being reviewed
> separately in:
>
> [1] https://patchwork.freedesktop.org/series/181103/
> [2] https://patchwork.freedesktop.org/series/179091/
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

[Severity: Low]
Should this commit be split into separate patches with self-contained
commit messages?  Right now it bundles several unrelated functional
changes under a placeholder message and Patchwork links, including a new
-EINVAL rejection for force_black in intel_async_flip_check_hw(),
removing the LUT_3D_READY early-return guard from commit 65db7a1f9cf7
("drm/i915/color: Add 3D LUT to color pipeline"), fixing the 3D LUT
red/blue axis order, scoping and disabling plane 3D LUTs, adding
conditional plane color updates with DSB sizing, and clearing color
enable bits on linked NV12 Y planes.

[Severity: Low]
This patch fixes several 3D LUT bugs introduced by commit 65db7a1f9cf7
("drm/i915/color: Add 3D LUT to color pipeline") (the red/blue axis
transposition in glk_load_lut_3d(), non-primary planes overwriting
LUT_3D_CTL, joiner secondary planes using uapi.crtc instead of hw.crtc,
and leaving LUT_3D_CTL enabled on plane disable).  Should the 3D LUT
fixes include:

  Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm=
/i915/display/intel_color.c
> index 4070dc8d97d9b..cd611593277dd 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c

[ ... ]

> @@ -4112,18 +4113,28 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>  {
>  	struct intel_display *display =3D to_intel_display(crtc->base.dev);
>  	const struct drm_color_lut32 *lut =3D blob->data;
> -	int i, lut_size =3D drm_color_lut32_size(blob);
>  	enum pipe pipe =3D crtc->pipe;
> +	int r, g, b;
> =20
> -	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
> -		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs=
\n",
> +	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
> +		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, loading LUTs any=
way\n",
>  			crtc->base.base.id, crtc->base.name);
> -		return;
> -	}
> =20
> +	/*
> +	 * The hardware walks the table with blue as the fastest axis, the
> +	 * colorop blob with red.
> +	 */
>  	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), LUT_3D_AUTO_INCREM=
ENT);
> -	for (i =3D 0; i < lut_size; i++)
> -		intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe), glk_3dlut_10(&lut[=
i]));
> +	for (r =3D 0; r < LUT_3D_SIZE; r++) {
> +		for (g =3D 0; g < LUT_3D_SIZE; g++) {
> +			for (b =3D 0; b < LUT_3D_SIZE; b++) {
> +				int i =3D r + LUT_3D_SIZE * (g + LUT_3D_SIZE * b);
> +
> +				intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe),
> +						   glk_3dlut_10(&lut[i]));
> +			}
> +		}
> +	}
>  	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), 0);
>  }

[Severity: Medium]
Can removing the early return here and in glk_lut_3d_commit() corrupt
the 3D LUT while hardware is still copying staging RAM?  Hardware clears
LUT_3D_READY once it finishes loading the buffer into internal working
RAM, so proceeding to overwrite LUT_3D_INDEX, all 4913 LUT_3D_DATA
entries, and LUT_3D_CTL while LUT_3D_READY is still set races with that
copy and risks visual corruption or drm_err() spam.

Separately, icl_plane_update_noarm() now skips glk_load_lut_3d() unless
need_color_update or intel_crtc_needs_modeset() is set, but
icl_plane_update_arm() still calls intel_color_plane_commit_arm()
unconditionally on every flip.  When hw.lut_3d is active, that
re-asserts LUT_3D_READY on every steady-state flip even though no new
3D LUT was loaded, widening the window where LUT_3D_READY remains set.
Should intel_color_plane_commit_arm() be gated the same way, and writes
skipped when LUT_3D_READY is still set?

> @@ -4133,11 +4144,9 @@ static void glk_lut_3d_commit(struct intel_dsb *ds=
b, struct intel_crtc *crtc, bo
>  	enum pipe pipe =3D crtc->pipe;
>  	u32 val =3D 0;
> =20
> -	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
> -		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not committing c=
hange\n",
> +	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
> +		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, committing chang=
e anyway\n",
>  			crtc->base.base.id, crtc->base.name);
> -		return;
> -	}

[Severity: High]
Can calling intel_de_read() here sleep in atomic context on
CONFIG_PREEMPT_RT kernels?

On INTEL_COMMIT_MMIO commits, intel_pipe_update_start() disables
interrupts via local_irq_disable() before
intel_crtc_planes_update_arm(NULL, ...) runs both
intel_color_plane_commit_arm() and the newly added
icl_plane_disable_arm() -> intel_color_plane_disable_arm() ->
glk_lut_3d_commit(NULL, ...).  On Display Ver >=3D 35 (driven by xe with
DMC wakelock enabled by default), intel_de_read() calls
intel_dmc_wl_get() and intel_dmc_wl_put(), which acquire the sleepable
spinlock_t wl->lock while hardware interrupts are disabled.

POWER_DOMAIN_DC_OFF is already held here and the register write below
uses intel_de_write_fw() via intel_de_write_dsb(), so should this use
intel_de_read_fw()?

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29f..3380338476d13 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -6432,6 +6432,13 @@ static int intel_async_flip_check_hw(struct intel_=
atomic_state *state, struct in
>  				    plane->base.base.id, plane->base.name);
>  			return -EINVAL;
>  		}
> +
> +		if (old_plane_state->force_black !=3D new_plane_state->force_black) {
> +			drm_dbg_kms(display->drm,
> +				    "[PLANE:%d:%s] Force black cannot be changed in async flip\n",
> +				    plane->base.base.id, plane->base.name);
> +			return -EINVAL;
> +		}
>  	}
> =20
>  	return 0;

[Severity: Medium]
Should intel_async_flip_check_hw() also reject plane colorop changes
(for example via new_plane_state->need_color_update) during async flips?

drm_atomic_set_property() does not block DRM_MODE_OBJECT_COLOROP updates
when DRM_MODE_PAGE_FLIP_ASYNC is set, so a colorop change passes
atomic_check with do_async_flip true.  The async flip then returns early
in intel_crtc_planes_update_noarm() and intel_plane_update_arm(),
skipping intel_color_plane_program_pipeline(), PLANE_COLOR_CTL, and
intel_color_plane_commit_arm().

Because need_color_update is reset to false on the next duplicated plane
state and icl_plane_update_noarm() now gates
intel_color_plane_program_pipeline() on it, the subsequent synchronous
flip enables the color blocks in hardware without ever loading the new
LUT or CSC tables.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm=
/i915/display/intel_plane.c
> index 4a430d6a0ba98..b4cedd428d74f 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c

[ ... ]

> @@ -994,11 +996,21 @@ static int plane_atomic_check(struct intel_atomic_s=
tate *state,
>  					   old_primary_crtc_plane_state,
>  					   new_primary_crtc_plane_state);
> =20
> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
> +		ret =3D drm_atomic_add_affected_colorops(&state->base,
> +						       new_primary_crtc_plane_state->uapi.plane);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	intel_plane_copy_uapi_to_hw_state(state,
>  					  new_plane_state,
>  					  new_primary_crtc_plane_state,
>  					  crtc);

[Severity: Medium]
Does calling drm_atomic_add_affected_colorops() unconditionally here add
unnecessary per-flip allocation and list-walk overhead when no colorop
changed?

On every sync or async page flip with an active color pipeline (and
repeated for each secondary pipe under joiner),
drm_atomic_add_affected_colorops() walks the device-wide colorop_list
and duplicates every colorop state for the plane via kmalloc_obj() and
blob refcounting.  Since intel_plane_color_copy_uapi_to_hw_state() only
reads colorop state while the plane's mutex is already held in
state->acquire_ctx, it could fall back to iter_colorop->state when
drm_atomic_get_new_colorop_state() returns NULL instead of pulling all
colorops into every commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D1
