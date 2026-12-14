Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F333F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4wA1LNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A19A10E326;
	Mon, 14 Dec 2026 17:51:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75A3E10F906
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:51:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1711143E50;
 Mon, 14 Dec 2026 17:51:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1861F01564;
 Mon, 14 Dec 2026 17:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797270708;
 bh=En7HTNWAkOig5ImIXWwCIfebTio8VlXE0z/g6D3Uhbc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=G4wA1LNQUNZhnOdZYi1XDD7tiwXBoJyHdDvW0JXKMTdgYUuR6+gHEe23qbR4M4Efi
 /8b2N51PwgEKwfrzTiQ4RG3nrdz1Xokm0vsBCOOQ/JcgTSyqEB5Nvs8grxkrFoI+b+
 8BC/a55uLJiDxKLJSsEVMWbUaMysZuVh5YRbc6wlMCBA/NXB3gVew4dFfT3jVSNBrv
 fc/u5JCT4wGRUDjThkY6JxbpOyCv7C1MJ2C8WkBfQBwaEpWd8qi7qffzJ6y+L5Xw5l
 gjY20bifgx+Q41w74D9BsQ6iUpk5I3V3H/7n2QjIohc3tKjY6ONFWdkYyBijAmZdmV
 QcaN/6f4WJy2A==
Message-ID: <sashiko-outbox-269205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/mdp5: add GAMMA_LUT support for MDP5 v1.14
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-mdp5-gamma-lut-v1-1-0ab6a13b0a39@proton.me>
References: <20261214-mdp5-gamma-lut-v1-1-0ab6a13b0a39@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:51:47 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/msm/mdp5: static CRTC id DSPP check mismatches dynamic
  mixer assignment
- [Medium] drm/msm/mdp5: dual-LM pipeline.r_mixer ignored in gamma setup
  and DSPP flush
- [Medium] drm/msm/mdp5: missing GAMMA_LUT length check in
  mdp5_crtc_atomic_check()
- [Medium] drm/msm/mdp5: non-modeset mixer reassignment skips gamma
  update and flush
- [Medium] drm/msm/mdp5: v1.7 PGC offset applied to SMP-era v1.11 and
  v1.12 hardware
- [Low] drm/msm/mdp5: unchecked drm_mode_crtc_set_gamma_size() in
  mdp5_crtc_init()
- [Low] drm/msm/mdp5: manual shift truncation in mdp5_crtc_setup_gamma()
  LUT write
- [Low] drm/msm/mdp5: crtc_flush_all() lacks active and dspp.count
  guards for DSPP
- [Low] drm/msm/mdp5: 1541 strongly-ordered writel() calls in
  mdp5_crtc_setup_gamma()
--

commit f6363a683fb8919e490865be1e12fc5f63b511db
Author: Devon Openheim <devopenm@proton.me>

drm/msm/mdp5: add GAMMA_LUT support for MDP5 v1.14

This commit adds DRM GAMMA_LUT support for MDP5 CRTCs backed by a DSPP on
MDSS PP v3 hardware using the 1024-entry 10-bit PGC LUT at
dspp.base + 0x17c0.  It programs and flushes the DSPP LUT on color
management changes and modesets, and exposes both legacy and atomic gamma
properties during CRTC initialization.

> diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/=
msm/disp/mdp5/mdp5_crtc.c
> index 1e1fff37380c7..f9258e1162804 100644
> --- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c

[ ... ]

> @@ -102,6 +116,33 @@ static u32 crtc_flush(struct drm_crtc *crtc, u32 flu=
sh_mask)
>  	return mdp5_ctl_commit(ctl, pipeline, flush_mask, start);
>  }
> =20
> +static bool mdp5_dspp_has_pgc_v1_7(int rev)
> +{
> +	/*
> +	 * MDSS PP v3 (PGC at dspp.base + 0x17c0) was introduced in MDP5 v1.7
> +	 * (msm8996) and used on v1.11+ (msm8976/8952/8937/8917/8953).
> +	 * Revisions v1.8 (msm8939) and v1.9 (msm8994) still use pre-v1.7 layou=
t.
> +	 */
> +	return rev =3D=3D 7 || rev >=3D 11;
> +}

[Severity: Medium]
Does rev >=3D 11 mistakenly enable the v1.7 PGC register layout on SMP-era
v1.11 (msm8x76) and v1.12 (msm8952) hardware?

In mdp5_cfg.c, msm8x76_config and msm8952_config are legacy SMP-era cores
(MDP_CAP_SMP, no MDP_CAP_CDM or standalone cursor pipe), whereas the v1.7
0x1800-byte DSPP layout with GC at +0x17c0 is only confirmed on non-SMP
revisions 7, 14, 15, and 16.

On pre-v1.7 0x400-byte DSPP blocks (GC_BASE at +0x2b0 in mdp5.xml),
writes to dspp.base[0] + 0x17c0 on every modeset or DPMS wake land
outside the DSPP block in unrelated or unmapped MDSS register space.
Restricting this to rev =3D=3D 7 || rev >=3D 14 or a per-SoC capability avo=
ids
misprogramming v1.11 and v1.12.

> +
> +static bool mdp5_crtc_needs_gamma_update(const struct drm_crtc_state *cs=
tate)
> +{
> +	return cstate->color_mgmt_changed ||
> +	       drm_atomic_crtc_needs_modeset(cstate);
> +}

[Severity: Medium]
Can mdp5_crtc_setup_pipeline() assign or reassign a mixer without
triggering mdp5_crtc_needs_gamma_update()?

On non-modeset plane updates, mdp5_crtc_setup_pipeline() sets new_mixer
and reassigns pipeline->mixer and pipeline->r_mixer whenever
need_right_mixer toggles (for example when a plane crosses
hw_cfg->lm.max_width on source-split hardware) or when a plane first
becomes visible after a plane-less modeset.

Because neither color_mgmt_changed nor drm_atomic_crtc_needs_modeset() is
set, the newly assigned mixer's DSPP is left unprogrammed or holding
stale LUT state without a DSPP flush.

[ ... ]

> @@ -131,6 +172,10 @@ static u32 crtc_flush_all(struct drm_crtc *crtc)
>  	if (r_mixer)
>  		flush_mask |=3D mdp_ctl_flush_mask_lm(r_mixer->lm);
> =20
> +	if (mdp5_crtc_needs_gamma_update(crtc->state) && mixer->dspp >=3D 0 &&
> +	    mdp5_dspp_has_pgc_v1_7(mdp5_cfg_get_hw_rev(get_kms(crtc)->cfg)))
> +		flush_mask |=3D mdp_ctl_flush_mask_dspp(mixer->dspp);
> +
>  	return crtc_flush(crtc, flush_mask);
>  }

[Severity: Low]
Should this DSPP flush guard also check crtc->state->active and
mixer->dspp < hw_cfg->dspp.count to match mdp5_crtc_setup_gamma()?

msm_atomic_commit_tail() calls drm_atomic_helper_commit_planes() with
flags =3D 0, so mdp5_crtc_atomic_flush() still runs on DPMS off or inactive
GAMMA_LUT updates while mdp5_cstate->ctl remains set.  In those cases
mdp5_crtc_setup_gamma() returns early without touching DSPP registers,
but crtc_flush_all() still queues or writes a spurious DSPP flush bit.

[ ... ]

> @@ -792,6 +837,67 @@ static void mdp5_crtc_atomic_begin(struct drm_crtc *=
crtc,
>  	DBG("%s: begin", crtc->name);
>  }
> =20
> +static void mdp5_crtc_setup_gamma(struct drm_crtc *crtc)
> +{
> +	struct mdp5_crtc_state *mdp5_cstate =3D to_mdp5_crtc_state(crtc->state);
> +	struct mdp5_hw_mixer *mixer =3D mdp5_cstate->pipeline.mixer;

[Severity: Medium]
What happens in dual-LM / source-split mode when pipeline.r_mixer is
active?

Both mdp5_crtc_setup_gamma() and crtc_flush_all() only handle
pipeline.mixer and ignore pipeline.r_mixer.  On msm8x96, LM0 (dspp 0)
pairs with LM1 (dspp 1), so DSPP1 is never programmed or flushed and the
right half of the display stays uncorrected or stale.

On msm8937 and msm8x53, LM1 has no DSPP (dspp =3D -1), so
mdp5_crtc_atomic_check() needs to reject gamma_lut when r_mixer lacks a
DSPP to avoid applying gamma to only half the screen.

[ ... ]

> +	if (crtc->state->gamma_lut->length <
> +	    MDP5_DSPP_PGC_ENTRIES * sizeof(*lut))
> +		return;

[Severity: Medium]
Should gamma_lut->length be validated in mdp5_crtc_atomic_check() instead
of silently returning here?

drm_atomic_crtc_set_property() passes expected_size =3D -1 to
drm_property_replace_blob_from_id(), so undersized blobs (such as 256
entries) pass core validation and succeed on both TEST_ONLY and real
atomic commits.

Returning silently in atomic_flush leaves stale hardware gamma active
while crtc_flush_all() still flushes DSPP.  Checking the exact length in
mdp5_crtc_atomic_check() before the early return on !cnt and returning
-EINVAL upholds the atomic contract.

[ ... ]

> +	for (i =3D 0; i < MDP5_DSPP_PGC_TBL_LEN; i++) {
> +		u32 even, odd;
> +
> +		even =3D (lut[i * 2].green >> 6) & 0x3ff;
> +		odd =3D (lut[i * 2 + 1].green >> 6) & 0x3ff;

[Severity: Low]
Can this use drm_color_lut_extract(..., 10) instead of right-shifting by
6?

Right-shifting floors the 16-bit LUT values instead of rounding to
nearest, introducing a 1-LSB downward bias (for example 0x003f becomes 0
instead of 1), and the & 0x3ff mask is redundant for a 16-bit value.
drm_color_mgmt.h is already included here and dpu1 uses
drm_color_lut_extract(..., 10) for the same DSPP PGC table.

> +		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C0_DATA_OFF,
> +			   even | (odd << 16));
> +
> +		even =3D (lut[i * 2].blue >> 6) & 0x3ff;
> +		odd =3D (lut[i * 2 + 1].blue >> 6) & 0x3ff;
> +		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C1_DATA_OFF,
> +			   even | (odd << 16));
> +
> +		even =3D (lut[i * 2].red >> 6) & 0x3ff;
> +		odd =3D (lut[i * 2 + 1].red >> 6) & 0x3ff;
> +		mdp5_write(mdp5_kms, gc_base + MDP5_DSPP_PGC_C2_DATA_OFF,
> +			   even | (odd << 16));
> +	}

[Severity: Low]
Does calling mdp5_write() 1536 times in this loop add unnecessary memory
barriers inside mdp5_crtc_atomic_flush()?

Each mdp5_write() runs a WARN_ON check and a full writel(), which emits
dma_wmb() before every 32-bit store on arm64 while commit_lock is held.

Consecutive writes to these auto-incrementing PGC data registers are
already ordered with writel_relaxed(), as dpu_hw_setup_gc() does in dpu1.
Checking enable_count once and using writel_relaxed() for the LUT data
before the final ordered swap/enable writes avoids the extra latency.

[ ... ]

> @@ -1355,5 +1462,20 @@ struct drm_crtc *mdp5_crtc_init(struct drm_device =
*dev,
> =20
>  	drm_crtc_helper_add(crtc, &mdp5_crtc_helper_funcs);
> =20
> +	{
> +		struct mdp5_kms *mdp5_kms =3D get_kms(crtc);
> +		const struct mdp5_cfg_hw *hw_cfg =3D
> +			mdp5_cfg_get_hw_config(mdp5_kms->cfg);
> +
> +		if (mdp5_dspp_has_pgc_v1_7(mdp5_cfg_get_hw_rev(mdp5_kms->cfg)) &&
> +		    hw_cfg->dspp.count > 0 &&
> +		    id < hw_cfg->lm.count &&
> +		    hw_cfg->lm.instances[id].dspp >=3D 0) {

[Severity: High]
Does indexing hw_cfg->lm.instances[id].dspp statically match how
mdp5_mixer_assign() allocates mixers at runtime?

CRTC id is not bound to LM id; mdp5_mixer_assign() picks mixers
dynamically without checking DSPP availability:

drivers/gpu/drm/msm/disp/mdp5/mdp5_mixer.c:mdp5_mixer_assign() {
    ...
		if (!(*mixer) || cur->caps & MDP_LM_CAP_PAIR)
			*mixer =3D cur;
    ...
}

On msm8x96 (rev 7), both LM0 (dspp =3D 0) and LM2 (dspp =3D -1) have
MDP_LM_CAP_PAIR, so the loop overwrites LM0 with LM2 for the first CRTC
enabled.  CRTC 0 advertises GAMMA_LUT but always gets LM2 (dspp =3D -1),
making mdp5_crtc_setup_gamma() return early on every commit even on a
single-display setup.

On two-CRTC msm8937/msm8x53 setups, enabling CRTC 1 before CRTC 0
similarly hands LM0 (dspp =3D 0) to CRTC 1 and leaves CRTC 0 with LM1
(dspp =3D -1), silently dropping gamma updates.

> +			drm_mode_crtc_set_gamma_size(crtc, MDP5_DSPP_PGC_ENTRIES);
> +			drm_crtc_enable_color_mgmt(crtc, 0, false,
> +						   MDP5_DSPP_PGC_ENTRIES);
> +		}

[Severity: Low]
Should the return value of drm_mode_crtc_set_gamma_size() be checked?

drm_mode_crtc_set_gamma_size() allocates crtc->gamma_store with kcalloc()
and returns -ENOMEM while resetting crtc->gamma_size to 0 on failure.
Ignoring the error still attaches the atomic GAMMA_LUT property while
legacy gamma ioctls fail with -ENOSYS; checking ret and returning
ERR_PTR(ret) matches the rest of mdp5_crtc_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mdp5-gamma=
-lut-v1-1-0ab6a13b0a39@proton.me?part=3D1
