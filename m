Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D5B606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGVCt4jx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1628310E0D3;
	Mon, 21 Dec 2026 07:17:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BA7410E025;
 Mon, 21 Dec 2026 07:17:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 09CCC40849;
 Mon, 21 Dec 2026 07:17:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4A371F000D9;
 Mon, 21 Dec 2026 07:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797837419;
 bh=56cowFJ86m1ErXthRPbPPa7XwBZ/8of1vZhNiZb6B3w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XGVCt4jxQ+AqzbjOztSl0SGlNYUnNoXuGCQNRVZoKjrIDF6ERpwtQ3jUx58stizBZ
 KldxONySLVrN7xEILXFmLOzj7mIdskPlvzjxlypQZoQzgEJf280ZbST2btcc9UtvHw
 tePoF40kmkzEzbkDxFdz1bvvpwFAFuY6exNRBuU84z7PyjyKWjEK6UFVukj02JpJ01
 9s0q3Dpb4S7w6vL8nMwTtpXs8hYI02EJsB83lPBSS2zL0Jl1oFQz41qoO7OoZUlyWb
 lY2U+vPPuCacwyOft7/LM/2fZxib1FlzI5Iskd9l7PC0W+Dq62ta17eMstfW4n9Kw/
 7v9G2UvyngU4g==
Message-ID: <sashiko-outbox-281070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <58a3072b3ff53123ea2553db8b4df236075c8f92.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
 <58a3072b3ff53123ea2553db8b4df236075c8f92.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:16:57 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915/panel: !old_crtc_state->inherited skips VRR anchor
  on resume
- [Medium] drm/i915/panel: VRR anchor accepts joiner modes that disable
  VRR/LRR
- [Medium] drm/i915/panel: no fallback if VRR anchor fails
  intel_dp_compute_config()
- [Low] drm/i915/panel: shadowed old_crtc_state and dead !fixed_mode
  check
- [Low] drm/i915/panel: unused linux/overflow.h include instead of
  linux/math64.h
--

commit 99e5071a5d55962aaf4acd2c88e7adbe6a121169
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit anchors VRR-capable quirked MRR panels to their highest
validated refresh rate fixed mode on full modesets so subsequent refresh
rate switches can stay seamless via vblank stretching.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..1df7d89243332 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c
> @@ -29,9 +29,11 @@
>   */
> =20
>  #include <linux/kernel.h>
> +#include <linux/overflow.h>
>  #include <linux/pwm.h>

[Severity: Low]
Nothing in intel_panel.c uses symbols from <linux/overflow.h>, while the new
mul_u32_u32() calls come from <linux/math64.h>.  Should this include
<linux/math64.h> instead?

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		enum drm_mode_status status;

[ ... ]

> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;

[Severity: Medium]
Can this pick a high-refresh eDP fixed mode that requires pipe joining?

intel_dp_mode_valid_format() iterates for_each_joiner_candidate() and retur=
ns
MODE_OK even when a mode only fits with multiple joined pipes.

Anchoring a single-pipe lower-refresh mode onto such a mode forces pipe
joining, which makes intel_vrr_compute_config() clear vrr.in_range and
disable VRR and LRR, or fails the commit with -EINVAL in
intel_atomic_check_joiner() if the adjacent CRTC is already enabled.

[ ... ]

> @@ -243,14 +363,58 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  					  struct intel_connector *connector)
>  {
>  	struct drm_display_mode *adjusted_mode =3D &crtc_state->hw.adjusted_mod=
e;
> +	const struct intel_crtc_state *old_crtc_state =3D
> +		intel_atomic_get_old_crtc_state(state,
> +						to_intel_crtc(crtc_state->uapi.crtc));
>  	const struct drm_display_mode *fixed_mode =3D NULL;
>  	int vrefresh, fixed_mode_vrefresh;

[ ... ]

> +	if (state->base.allow_modeset &&
> +	    !old_crtc_state->inherited &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Medium]
Does !old_crtc_state->inherited skip anchoring on suspend/resume?

During __intel_display_driver_resume(), intel_modeset_readout_hw_state() se=
ts
inherited =3D true on all CRTCs, including disabled ones, and resume commits
via drm_atomic_helper_commit_duplicated_state() without intel_initial_commi=
t()
clearing inherited on inactive CRTCs.

A system suspended at a lower refresh rate then resumes on that lower clock
family, causing a full modeset on the next switch to high refresh rate.
Checking !(old_crtc_state->inherited && old_crtc_state->hw.enable) would ke=
ep
BIOS fastboot on active pipes while still anchoring on resume.

[Severity: Medium]
What happens if the anchor chosen by panel_anchor_fixed_mode() fails later =
in
intel_dp_compute_config()?

Static intel_dp_mode_valid_format() is looser than dynamic link computation:
for eDP DSC it does not verify compressed link bandwidth, and it cannot che=
ck
atomic-state limits such as HDR 30 bpp or bw_constrained retries.

When intel_dp_compute_formats() rejects the higher-clock anchor,
intel_dp_compute_config() returns the error directly without falling back to
a lower fixed mode, breaking valid lower-refresh modesets.

[ ... ]

>  	/*
>  	 * Attempt a VRR based refresh rate change if possible
>  	 * when userspace has forbidden a full modeset.
>  	 */
> -	if (!state->base.allow_modeset) {
> +	if (!state->base.allow_modeset && !fixed_mode) {
>  		struct intel_crtc *crtc =3D to_intel_crtc(crtc_state->uapi.crtc);
>  		const struct intel_crtc_state *old_crtc_state =3D
>  			intel_atomic_get_old_crtc_state(state, crtc);

[Severity: Low]
This inner old_crtc_state shadows the outer one added at the top of
intel_panel_compute_config_vrr() with an identical lookup (triggering
-Wshadow under W=3D2).  Also, fixed_mode is only assigned when allow_modese=
t is
true, so the && !fixed_mode check here is always true and can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7457cbbb3b4f89a7004=
a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
