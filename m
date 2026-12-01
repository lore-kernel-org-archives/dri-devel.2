Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956B8606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvUNOd+K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 071AD10F7F8;
	Tue,  1 Dec 2026 11:30:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C5DA10F7F8
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 11:30:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2D48442B7C;
 Tue,  1 Dec 2026 11:30:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4FB1F000C1;
 Tue,  1 Dec 2026 11:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796124637;
 bh=lQVboI8Lcp7xBCSFzA0HtxyGmoGJku08qeLHDy2WdZM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SvUNOd+KUrdzoNLzsXAFsa95tVKy0ddsS3sG0Bi0BbnFb9Wj1XUzQM3pajSXhTYJK
 0IRsVtYkWwD8TWmXvtCXtu1IQVtlHwdq/Pds0Bmu7qGYi4DyOfOgrCsDFQuJRsq9p/
 B3xf/qGicEFqHwjeq446McghSgdv63hUoJ34aqUnNlmo8OXeFpfbU1CReK88d97YWf
 Q3zcDty25O81edALGlV5kRPRnQG0AUX+R/Lmp+nzjygX/4y2Sv0gDAUW+WtkKkQQn5
 AVK63bRNjtb5JOO0HlNdX7/Xs3jHeJ30kLNyvV9+fVLinIEcoWtwxlMgelCmls+gWA
 yex5J5hqPrGhQ==
Message-ID: <sashiko-outbox-243176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
References: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:30:37 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dpu: unconditional cross-CRTC vblank wait in
  dpu_kms_prepare_commit()
- [High] drm/msm/dpu: unserialized cross-CRTC SSPP handoff in single
  atomic commit
--

commit a58356a3168d597e094d7d9c722e69170e0b36c9
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

drm/msm: serialize cross-CRTC SSPP reassignment to fix underrun

This commit vetoes async updates when SSPP ownership changes across CRTCs
and tracks CRTC commits in dpu_global_state->pending_commits so subsequent
commits wait for prior resource updates to complete.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index cc86e06790c4f..0950983c29112 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> @@ -356,6 +356,9 @@ dpu_kms_global_duplicate_state(struct drm_private_obj=
 *obj)
> =20
>  	__drm_atomic_helper_private_obj_duplicate_state(obj, &state->base);
> =20
> +	/* The new state will track its own commits during commit setup. */
> +	memset(state->pending_commits, 0, sizeof(state->pending_commits));
> +
>  	return &state->base;
>  }

[ ... ]

> @@ -462,6 +471,77 @@ static int dpu_kms_check_mode_changed(struct msm_kms=
 *kms, struct drm_atomic_com
>  	return 0;
>  }
> =20
> +static int dpu_kms_atomic_commit_setup(struct msm_kms *kms,
> +				       struct drm_atomic_commit *state)
> +{
> +	struct dpu_kms *dpu_kms =3D to_dpu_kms(kms);
> +	struct drm_private_state *priv_state;
> +	struct dpu_global_state *global_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_crtc *crtc;
> +	int i;
> +
> +	priv_state =3D drm_atomic_get_new_private_obj_state(state, &dpu_kms->gl=
obal_state);
> +	if (!priv_state)
> +		return 0;
> +
> +	global_state =3D to_dpu_global_state(priv_state);
> +	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
> +		if (crtc_state->commit)
> +			global_state->pending_commits[drm_crtc_index(crtc)] =3D
> +				drm_crtc_commit_get(crtc_state->commit);
> +	}
> +
> +	return 0;
> +}
> +
> +static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomi=
c_commit *state)
> +{
> +	struct dpu_kms *dpu_kms =3D to_dpu_kms(kms);
> +	struct drm_private_state *priv_state;
> +	struct dpu_global_state *global_state;
> +	unsigned int i;
> +	int ret;
> +
> +	priv_state =3D drm_atomic_get_old_private_obj_state(state, &dpu_kms->gl=
obal_state);
> +	if (!priv_state)
> +		return;
> +
> +	global_state =3D to_dpu_global_state(priv_state);
> +	/*
> +	 * Virtual planes on different CRTCs can reuse the same SSPP. The
> +	 * per-CRTC and per-plane dependencies do not cover that handoff.
> +	 * Wait for the previous resource update before programming hardware.
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(global_state->pending_commits); i++) {
> +		if (!global_state->pending_commits[i])
> +			continue;
> +
> +		ret =3D drm_crtc_commit_wait(global_state->pending_commits[i]);
> +		if (ret)
> +			drm_err(kms->dev, "CRTC %u resource commit wait timed out\n", i);
> +	}
> +}

[Severity: High]
Does dpu_kms_prepare_commit() serialize every plane update across all
CRTCs even when no SSPP changes ownership?

In dpu_crtc_atomic_check(), any commit with planes_changed or zpos_changed
calls dpu_crtc_reassign_planes() or dpu_crtc_assign_planes(), both of
which call dpu_kms_get_global_state() and duplicate dpu_kms->global_state:

drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c:dpu_crtc_atomic_check() {
	...
	if (crtc_state->planes_changed || crtc_state->zpos_changed) {
		if (dpu_use_virtual_planes)
			rc =3D dpu_crtc_reassign_planes(crtc, crtc_state);
		else
			rc =3D dpu_crtc_assign_planes(crtc, crtc_state);
		if (rc < 0)
			return rc;
	}
	...
}

Because dpu_kms_atomic_commit_setup() records crtc_state->commit whenever
global_state is present in the atomic state, and non-async commits only
signal flip_done and hw_done after wait_flush() finishes waiting for
vblank, every ordinary page flip on one CRTC forces the next page flip or
cursor update on another CRTC to block in drm_crtc_commit_wait() until the
first CRTC's vblank completes.  This throttles independent displays (such
as a 120Hz panel paired with a 60Hz external monitor) to each other's
vblank.  Note that if dpu_kms_prepare_commit() is changed to wait only
when sspp_to_crtc_id[] changes, dpu_kms_global_duplicate_state() also
cannot unconditionally zero all of pending_commits[], or an intermediate
commit on an unrelated CRTC would drop the pending commit reference before
the destination CRTC waits on it.

[Severity: High]
Can an SSPP still be reassigned across two active CRTCs without waiting
for the source CRTC's vblank when both CRTCs are updated in the same
atomic commit?

When a single atomic commit updates planes on both CRTC 0 and CRTC 1,
dpu_crtc_reassign_planes() runs for CRTC 0 first and calls
dpu_rm_release_all_sspp(), clearing global_state->sspp_to_crtc_id[i] =3D 0
in the new global state.  When dpu_crtc_reassign_planes() then runs for
CRTC 1 in the same atomic_check, dpu_rm_try_sspp() only checks whether
global_state->sspp_to_crtc_id[i] is non-zero in the new state and can
immediately assign that same SSPP to CRTC 1.

During commit, dpu_kms_prepare_commit() only waits on
old_priv_state->pending_commits[] from prior commits, which are already
complete.  drm_atomic_helper_commit_planes() then programs the shared SSPP
registers for CRTC 1 and flushes both CRTCs before CRTC 0 has latched the
SSPP detach at its next vblank, allowing both CRTCs to drive the same SSPP
simultaneously and trigger an underrun.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-underrun-f=
ix-v1-1-23af33abd2d7@oss.qualcomm.com?part=3D1
