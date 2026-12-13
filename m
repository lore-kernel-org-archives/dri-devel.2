Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206EA606A330
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuvMLJXc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F07E10E36D;
	Sun, 13 Dec 2026 21:57:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A08810E36D
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:57:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B41C41737;
 Sun, 13 Dec 2026 21:57:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 684521F01563;
 Sun, 13 Dec 2026 21:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797199056;
 bh=q2/7AEZZW6QYD8HliL748wASV2W9zLb8VlMSPCpWYjE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GuvMLJXcKveBCf5KAUZmnKJ54JEs4DmLx9sz18D6N1ItG139VJhgGvz2y30lcu+v8
 lA6JkJE9CkPKcsKcxeZsJT0MJdDbMRPwQOnDQOQ83mc+YvKR1v7vX1AZ/RX3qBlg60
 wf+PqtYkSg5cMVRX034IZ9w6+psPdf1zkSOVG5GRxvgwooeY3mwYY31GIH8pL+QLGc
 dEroLBBEvabulbRn5ZPfosqC/rIfk1rmEoZCFlw/olqIpHqqtZ3HxrMkVF+8Dim527
 emViTOhhVrD5QpNJmMqYJxPyDB4zg96WPfcRB1SY6A/ityeHMxAwP+5FVSvD1DMeaU
 VFvfi8DYwET8Q==
Message-ID: <sashiko-outbox-267333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/msm/dpu: wait for an SSPP released by another CRTC
To: "Burke Cates" <burke.cates@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213214033.1491655-2-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
 <20261213214033.1491655-2-burke.cates@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:57:36 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dpu: NULL dereference in
  dpu_kms_global_destroy_state()
- [Medium] drm/msm/dpu: legacy cursor ioctl holds global_state.lock
  across vblank waits
- [Medium] drm/msm/dpu: dpu_rm_try_sspp() picks SSPPs with in-flight
  release commits
- [Low] drm/msm/dpu: prepare_commit() holds commit_lock across
  cross-CRTC wait
--

commit 444c39567ee14890b2cb924bc7763458e161c253
Author: Burke Cates <burke.cates@gmail.com>

drm/msm/dpu: wait for an SSPP released by another CRTC

This commit records in dpu_global_state the drm_crtc_commit that released
each unowned SSPP via a new atomic_commit_setup hook, and makes a later
commit taking that SSPP wait for its hw_done completion in
dpu_kms_prepare_commit().  It also disables the async legacy cursor path
when a commit releases an SSPP so hw_done is not signaled before the flush.

Link: https://lore.kernel.org/all/20261201-underrun-fix-v1-1-23af33abd2d7@o=
ss.qualcomm.com/

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index 52945cabd3c29..ed22b0a5bd073 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c

[ ... ]

> @@ -364,6 +369,11 @@ static void dpu_kms_global_destroy_state(struct drm_=
private_obj *obj,
>  				      struct drm_private_state *state)
>  {
>  	struct dpu_global_state *dpu_state =3D to_dpu_global_state(state);
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(dpu_state->sspp_release_commit); i++)
> +		if (dpu_state->sspp_release_commit[i])
> +			drm_crtc_commit_put(dpu_state->sspp_release_commit[i]);
> =20
>  	kfree(dpu_state);
>  }

[Severity: Medium]
Can dpu_state be NULL here during probe error unwind?

dpu_kms_hw_init() ignores the return value of drm_atomic_private_obj_init().
If dpu_kms_global_create_state() fails with -ENOMEM, global_state.state
stays NULL, and a later failure jumping to err_global_obj_fini calls
dpu_kms_global_obj_fini() -> drm_atomic_private_obj_fini(), which passes
NULL to dpu_kms_global_destroy_state().

Previously kfree(NULL) was safe because base is at offset 0 of
struct dpu_global_state, but the new loop dereferences
dpu_state->sspp_release_commit[i] and causes a NULL pointer dereference.
Checking for !state here (and checking drm_atomic_private_obj_init() in
dpu_kms_hw_init()) avoids the crash.

[ ... ]

> @@ -463,6 +473,104 @@ static int dpu_kms_check_mode_changed(struct msm_km=
s *kms, struct drm_atomic_com
>  	return 0;
>  }
> =20
> +/* Record which commit releases an SSPP, for dpu_kms_prepare_commit(). */
> +static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_a=
tomic_commit *state)
> +{

[ ... ]

> +		/* Async commits signal hw_done too early, before the flush. */
> +		state->legacy_cursor_update =3D false;

[Severity: Medium]
Does clearing state->legacy_cursor_update here (together with the hw_done
wait in dpu_kms_prepare_commit()) stall other CRTCs while
dpu_kms->global_state.lock is held?

Legacy cursor ioctls run a blocking drm_atomic_commit() from
drm_mode_cursor_common() while holding all modeset locks acquired into ctx,
including dpu_kms->global_state.lock taken in dpu_crtc_reassign_planes().
Because DPU planes do not define atomic_async_update,
msm_atomic_commit_tail() runs synchronously before those locks are dropped.

Before this change, the async path queued the hrtimer and dropped
global_state.lock in microseconds.  Now a legacy cursor ioctl that releases
or acquires an SSPP sleeps in wait_flush() or
wait_for_completion_timeout(&commit->hw_done, ...) under global_state.lock,
stalling atomic_check and nonblocking commits on all other independent CRTCs
for one or two vblanks.

[ ... ]

> +			commit =3D old_global_state->sspp_release_commit[sspp->idx - SSPP_NON=
E];
> +			if (!commit)
> +				continue;
> +
> +			/* By hw_done, the other CRTC has latched its new state. */
> +			if (!wait_for_completion_timeout(&commit->hw_done, 10 * HZ))
> +				drm_err(dpu_kms->dev,
> +					"[PLANE:%d:%s] timed out waiting for %s to be released\n",
> +					plane->base.id, plane->name, sspp->cap->name);

[Severity: Medium]
Can an unrelated flip on a faster CRTC stall here on a slower CRTC's vblank
even when idle SSPPs are available?

On every plane update, dpu_crtc_reassign_planes() releases all SSPPs for
that CRTC and reallocates from index 0 via dpu_rm_try_sspp(), which picks
the first unowned SSPP without checking whether sspp_release_commit[i] is
still in flight.

If a 60 Hz CRTC hides a cursor or overlay and frees a lower-indexed SSPP
(for example DMA1), the next normal primary-plane flip on a 120 Hz CRTC
drops its own SSPP (say DMA2), takes DMA1, and blocks here waiting for the
60 Hz CRTC's hw_done instead of reusing DMA2 or another idle SSPP.
Deferring SSPPs with an uncompleted sspp_release_commit in dpu_rm_try_sspp()
when idle ones exist would keep independent CRTCs decoupled.

[ ... ]

> @@ -1098,6 +1206,8 @@ static const struct msm_kms_funcs kms_funcs =3D {
>  	.enable_commit   =3D dpu_kms_enable_commit,
>  	.disable_commit  =3D dpu_kms_disable_commit,
>  	.check_mode_changed =3D dpu_kms_check_mode_changed,
> +	.atomic_commit_setup =3D dpu_kms_atomic_commit_setup,
> +	.prepare_commit  =3D dpu_kms_prepare_commit,

[Severity: Low]
Does hooking dpu_kms_prepare_commit() into .prepare_commit hold
kms->commit_lock across the cross-CRTC wait?

msm_atomic_commit_tail() calls kms->funcs->prepare_commit() after
enable_commit() and lock_crtcs(), even though dpu_kms_prepare_commit() does
not access hardware and only waits on another CRTC's commit->hw_done.

If the local CRTC has a pending async cursor update queued on its pre-vblank
timer, a subsequent commit on that CRTC can acquire kms->commit_lock and
sleep on a slower CRTC's hw_done, blocking msm_atomic_async_commit() on
lock_crtcs() so the pending cursor flush misses vblank while also keeping
runtime PM active.  Waiting for cross-CRTC SSPP release before acquiring
lock_crtcs() avoids blocking the local async worker.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213214033.1491=
655-1-burke.cates@gmail.com?part=3D1
