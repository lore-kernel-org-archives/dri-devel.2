Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AF5606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQpZaZCF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29353113577;
	Fri, 18 Dec 2026 10:25:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A179C113577
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:25:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A88C42E58;
 Fri, 18 Dec 2026 10:25:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ACC21F000D9;
 Fri, 18 Dec 2026 10:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589519;
 bh=3J3rGCMMRFeJcZ7DkekNNGpeW+FPDTrbk7EEctSUE7A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hQpZaZCFVByMzAEdI+db0voZ9LmDHE2PHvuT48CJWlDksHrGzBL10KzQiTyVRC4W6
 gI0JSCeu/LfdjZK7uL6C9tplV0fiylmrNczJtF1eWQHJnvALxgn/zX93BDgHxs1InJ
 6u2XSTrgDwpHs+/g9sTg9EjJtXfWvEOvrpjB5sELGHQQVeucP9ONnQ+DpBCBI6IH+y
 ZMXjTgNTpgakj0OWTRxR5FYZEXMBKujhFFaDlUFcEvaEbjW6QSRnAIJz6zYlu3y6/j
 7WoySUq6wHvHGuWyjpz51UxvcuvFR0BFqsFQDEFzx/v99I+LNABWFTsNCCQncgSKaD
 0VP4RCwDPE4ng==
Message-ID: <sashiko-outbox-277308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com>
References: <20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:25:18 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/vkms: non-atomic flush in vkms_crtc_atomic_flush() causes
  state UAF
--

commit e52c82bdb7d0dc787f9b2681b1c867d4f8c0ec82
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: fix CPU lockup when a commit spans two CRTCs

This commit removes vkms_crtc_atomic_begin() and moves vkms_output->lock
to wrap only the composer_state assignment in vkms_crtc_atomic_flush(),
switching event_lock to spin_lock_irq()/spin_unlock_irq().

Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk=
9E5V8jMf5Q@mail.gmail.com/

> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index ab8ef23d93c40..3aa6d4f59bdac 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
[ ... ]
>  static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>  				   struct drm_atomic_commit *state)
> -	__releases(&vkms_output->lock)
>  {
>  	struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc);
> =20
>  	if (crtc->state->event) {
> -		spin_lock(&crtc->dev->event_lock);
> +		spin_lock_irq(&crtc->dev->event_lock);
> =20
>  		if (drm_crtc_vblank_get(crtc) !=3D 0)
>  			drm_crtc_send_vblank_event(crtc, crtc->state->event);
>  		else
>  			drm_crtc_arm_vblank_event(crtc, crtc->state->event);
> =20
> -		spin_unlock(&crtc->dev->event_lock);
> +		spin_unlock_irq(&crtc->dev->event_lock);
> =20
>  		crtc->state->event =3D NULL;
>  	}
> =20
> +	/* Publish composer_state under the same lock the vblank timer takes. */
> +	spin_lock_irq(&vkms_output->lock);
>  	vkms_output->composer_state =3D to_vkms_crtc_state(crtc->state);
> -
>  	spin_unlock_irq(&vkms_output->lock);
>  }

[Severity: High]
Can releasing crtc->dev->event_lock before updating
vkms_output->composer_state cause a use-after-free of the old
vkms_crtc_state?

When the composer is enabled (such as during a writeback job or CRC
capture), vkms_crtc_handle_vblank_timeout() can fire in the
interrupt-enabled window between spin_unlock_irq(&crtc->dev->event_lock)
and spin_lock_irq(&vkms_output->lock):

CPU0 (commit)                   CPU1 (vblank hrtimer)
vkms_crtc_atomic_flush()
  spin_lock_irq(&event_lock)
  drm_crtc_arm_vblank_event()
  spin_unlock_irq(&event_lock)
                                vkms_crtc_handle_vblank_timeout()
                                  spin_lock(&output->lock)
                                  drm_crtc_handle_vblank()
                                    /* completes flip_done */
                                  state =3D output->composer_state /* old */
                                  spin_unlock(&output->lock)
  spin_lock_irq(&output->lock)
  output->composer_state =3D new
  spin_unlock_irq(&output->lock)
vkms_atomic_commit_tail()
  wait_for_flip_done()
  flush_work(&old->composer_work)
  cleanup_planes()
  ...
  vkms_atomic_crtc_destroy_state()
    kfree(old)
                                  state->frame_end =3D frame
                                    <-- use-after-free
                                  queue_work(..., &state->composer_work)

Because flip_done is already signalled, vkms_atomic_commit_tail() can
complete wait_for_flip_done() and flush_work() before queue_work() runs,
unmapping the old framebuffers and freeing the old vkms_crtc_state while
the hrtimer still writes to it and queues composer_work.

Even without the use-after-free, the hrtimer composes the old state for
the new commit's vblank, attributing a stale CRC to the post-flip frame.

Acquiring spin_lock_irq(&vkms_output->lock) at the start of
vkms_crtc_atomic_flush() across both the event block (using plain
spin_lock()/spin_unlock() for event_lock) and the composer_state update
preserves atomicity while still holding only one output lock at a time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-lock-=
scope-v1-1-f01390694a12@gmail.com?part=3D1
