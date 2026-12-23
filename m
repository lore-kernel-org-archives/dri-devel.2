Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A87606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdyDRIOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD80710E61A;
	Wed, 23 Dec 2026 00:08:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F7DD10E61A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 00:08:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8EFE60576;
 Wed, 23 Dec 2026 00:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405401F000D9;
 Wed, 23 Dec 2026 00:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797984526;
 bh=Wx3epGWnY8xOjRB7vrdjsfACd2YBIX+9stbuMYq0V54=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jdyDRIOKkvAsd+ZYZVuzLhj9bQ95ae6vFpJXAd0bj7sCnGVVS7o9KR7NmZlExJr3V
 u+uBOvTxgywQx63+9v5DXmm2T1FFNR87ZPl6BKVMyBtHLnpt1DD3266MVdq4Ks5rRH
 +dql9R3fIptckjMUyZ3XPFFcg25yjjwWLtQs5jPcFa1MuL76k6XMI1jy76d+TNs/4o
 iUKtfX/TfD8tkAAQ9Bxth+PK6lypeUz9JVuE6RtdVnxu3VRtZrbBv9x4+1t1t1/Zu1
 IYOvG45Wayz4BcKNr3w6+q920wsSxynGsdl9y7P4m+24exCLGHsVqI48lXZBUCEwbS
 ahUnprPYg7oyg==
Message-ID: <sashiko-outbox-285163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/mdp5: Assign new pipes to planes restored on
 resume
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-drm-msm-mdp5-resume-pipes-v1-1-cf97703e117b@enser.io>
References: <20261222-b4-drm-msm-mdp5-resume-pipes-v1-1-cf97703e117b@enser.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 00:08:45 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/mdp5: unlocked glob_state read and UAF in
  mdp5_pipe_owned_by()
- [Medium] drm/msm/mdp5: leak of owned hwpipe in
  mdp5_plane_atomic_check_with_state()
--

commit 852c2a79b0fe7c2d23015dca4c53c83566b02b69
Author: Erik Peterson <emcp@enser.io>

drm/msm/mdp5: Assign new pipes to planes restored on resume

This commit adds mdp5_pipe_owned_by() and uses it in
mdp5_plane_atomic_check_with_state() to drop stale hwpipe pointers that are
no longer assigned to the plane in the MDP5 global state, so planes restored
on resume allocate new pipes instead of reusing or releasing unowned ones.

> diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c b/drivers/gpu/drm/=
msm/disp/mdp5/mdp5_pipe.c
> index b830910a16197..fba2ab4f65a24 100644
> --- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c
> +++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c
> @@ -119,6 +119,23 @@ int mdp5_pipe_assign(struct drm_atomic_commit *s, st=
ruct drm_plane *plane,
>  	return 0;
>  }
> =20
> +/*
> + * Whether the committed global state still assigns @hwpipe to @plane. A=
 NULL
> + * @hwpipe is trivially owned.
> + */
> +bool mdp5_pipe_owned_by(struct mdp5_kms *mdp5_kms, struct drm_plane *pla=
ne,
> +			struct mdp5_hw_pipe *hwpipe)
> +{
> +	struct mdp5_global_state *state;
> +
> +	if (!hwpipe)
> +		return true;
> +
> +	state =3D mdp5_get_existing_global_state(mdp5_kms);
> +
> +	return state->hwpipe.hwpipe_to_plane[hwpipe->idx] =3D=3D plane;
> +}

[Severity: High]
Can this cause a use-after-free of mdp5_global_state?

mdp5_plane_atomic_check_with_state() calls mdp5_pipe_owned_by() without
holding mdp5_kms->glob_state.lock.  On multi-CRTC MDP5 devices, checking one
CRTC only locks that CRTC and its plane, while another CRTC commit can take
glob_state.lock, swap glob_state.state, and free the old mdp5_global_state:

CPU0 (CRTC 0 plane check)         CPU1 (CRTC 1 commit)
mdp5_plane_atomic_check_with_state()
  mdp5_pipe_owned_by()
    state =3D mdp5_get_existing_global_state()
                                  mdp5_get_global_state()
                                    lock(&glob_state.lock)
                                  drm_atomic_helper_swap_state()
                                    glob_state.state =3D new_state
                                  unlock(&glob_state.lock)
                                  drm_atomic_commit_put()
                                    mdp5_global_destroy_state()
                                      kfree(old_state)
    state->hwpipe.hwpipe_to_plane[idx]  <-- use-after-free

Even if the old state is not freed in time, checking ownership before
mdp5_pipe_assign() or mdp5_pipe_release() takes glob_state.lock leaves a da=
ta
race and TOCTOU window.

Acquiring glob_state.lock in mdp5_pipe_owned_by() would serialize independe=
nt
CRTC commits on every plane check; reconciling mdp5_state->hwpipe and
mdp5_state->r_hwpipe against plane->state (or checking
state->state->duplicated) avoids touching glob_state altogether.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c b/drivers/gpu/drm=
/msm/disp/mdp5/mdp5_plane.c
> index 7e878c6982477..213628909d53b 100644
> --- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
> +++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
> @@ -260,6 +260,20 @@ static int mdp5_plane_atomic_check_with_state(struct=
 drm_crtc_state *crtc_state,
>  				new_hwpipe =3D true;
>  		}
> =20
> +		/*
> +		 * The plane state can name pipes that the global state no
> +		 * longer assigns to this plane: drm_atomic_helper_resume()
> +		 * commits the plane states saved at suspend, after the
> +		 * suspend commit released their pipes. Such pipes are neither
> +		 * ours to keep nor ours to release, so assign new ones.
> +		 */
> +		if (!mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->hwpipe) ||
> +		    !mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->r_hwpipe)) {
> +			mdp5_state->hwpipe =3D NULL;
> +			mdp5_state->r_hwpipe =3D NULL;
> +			new_hwpipe =3D true;
> +		}
> +
>  		/* (re)assign hwpipe if needed, otherwise keep old one: */
>  		if (new_hwpipe) {
>  			/* TODO maybe we want to re-assign hwpipe sometimes
> @@ -304,6 +318,16 @@ static int mdp5_plane_atomic_check_with_state(struct=
 drm_crtc_state *crtc_state,
> =20
>  		}
>  	} else {
> +		struct mdp5_kms *mdp5_kms =3D get_kms(plane);
> +
> +		/* see above: pipes we no longer own are only forgotten */
> +		if (!mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->hwpipe) ||
> +		    !mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->r_hwpipe)) {
> +			mdp5_state->hwpipe =3D NULL;
> +			mdp5_state->r_hwpipe =3D NULL;
> +			return 0;
> +		}
> +
>  		ret =3D mdp5_pipe_release(state->state, mdp5_state->hwpipe);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can clearing both hwpipe and r_hwpipe when only one is unowned leak the oth=
er
pipe in mdp5_global_state?

In both the enabled and disabled branches above, if one pipe is unowned whi=
le
the other is still assigned to this plane, zeroing both pointers skips
mdp5_pipe_release() for the still-owned pipe.  Its slot stays occupied in
hwpipe_to_plane[] with no plane referencing it, eventually causing -ENOMEM.

On MDP_CAP_SRC_SPLIT targets, mdp5_pipe_assign() does not check whether r_c=
ur
is already in use, so a wide plane can steal one pipe of a dual-pipe plane
while leaving the other assigned.  Checking and clearing hwpipe and r_hwpipe
independently would ensure any still-owned pipe is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-drm-msm=
-mdp5-resume-pipes-v1-1-cf97703e117b@enser.io?part=3D1
