Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A52606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRydEJoT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D58410EB76;
	Sun, 13 Dec 2026 22:08:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32BD110EB76
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:08:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CB00A40AEF;
 Sun, 13 Dec 2026 22:08:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7931F01562;
 Sun, 13 Dec 2026 22:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797199717;
 bh=bh1tl26Z4RiklkW8yFo6vp5R2c33oDWceabhrgx2v10=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NRydEJoTjwZ+LNkCi+ukepjht5IMaauWMib++kwffHVK9H405Fr1U9LZvSHf7eHRD
 oREzNLvHxlkI7aNKp7rvBq8KAgA9nJVaaZd1EMU8ZBoQkeS9KtefhYTF1MFMhSbmkT
 xIqF/J58SzsZj2MzrcIOaM12xk5x+hlhzVd8+si8K+Tt4GSshS+uSFX859pST+VB5N
 Cbc+34FfrYhpzlc7VsZV34L8fqSPrSmgvERi7Ns9UGzDcTSTHMfMsjf+ZrtgGuruLe
 gvZZTb+6ikpDYw8KfbI4OnWncSSSNwAO9NU4L0qVqA9QzNy+dWMehE3tv4G2xvewUc
 EtX7Hp4KXaLZw==
Message-ID: <sashiko-outbox-267341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm/dpu: handle SSPPs handed over within one
 commit
To: "Burke Cates" <burke.cates@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213214033.1491655-3-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
 <20261213214033.1491655-3-burke.cates@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:08:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dpu: async commit reads swapped sspp_donor_mask and
  waits unlocked
- [Medium] drm/msm/dpu: inline donor wait in dpu_kms_flush_commit()
  stalls other CRTCs
- [Medium] drm/msm/dpu: dpu_rm_try_sspp() ignores in-flight
  sspp_release_commit
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] drm/msm/dpu: stale hw_dspp pointers in
  dpu_crtc_assign_resources() [1]
--

commit af4e389be7c421435ee1f76ef5a0a4e57170d6ee
Author: Burke Cates <burke.cates@gmail.com>

drm/msm/dpu: handle SSPPs handed over within one commit

This commit avoids reassigning an SSPP from one CRTC to another within a
single atomic commit when another SSPP of the same type is free.  When no
other SSPP is available, it records the donor CRTC in sspp_donor_mask and
waits for donor CRTCs to latch in dpu_kms_flush_commit() before kicking off
the recipient CRTC.

Link: https://lore.kernel.org/all/sashiko-outbox-243176@kernel.org/

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 845b9472917ab..d5d3549535258 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1181,6 +1181,8 @@ static struct drm_crtc_state *dpu_crtc_duplicate_st=
ate(struct drm_crtc *crtc)
>  	/* duplicate base helper */
>  	__drm_atomic_helper_crtc_duplicate_state(crtc, &cstate->base);
> =20
> +	cstate->sspp_donor_mask =3D 0;
> +
>  	return &cstate->base;
>  }

[Severity: High]
This problem wasn't introduced by this patch, but dpu_crtc_assign_resources=
()
leaves stale mixers[i].hw_dspp pointers [1] in the state copied by
kmemdup() here when a mode change decreases num_dspp:

drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c:dpu_crtc_assign_resources() {
    ...
		if (i < num_dspp)
			cstate->mixers[i].hw_dspp =3D to_dpu_hw_dspp(hw_dspp[i]);
    ...
}

Because the remaining entries are never cleared to NULL, later updates can
program DSPP blocks that have been released and reassigned to another CRTC.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index ed22b0a5bd073..1cc33e7203918 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c

[ ... ]

> @@ -648,6 +641,26 @@ static void dpu_kms_wait_flush(struct msm_kms *kms, =
unsigned crtc_mask)
>  		dpu_kms_wait_for_commit_done(kms, crtc);
>  }
> =20
> +static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
> +{
> +	struct dpu_kms *dpu_kms =3D to_dpu_kms(kms);
> +	struct drm_crtc *crtc;
> +
> +	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
> +		if (!crtc->state->active)
> +			continue;
> +
> +		/*
> +		 * Let CRTCs that hand over an SSPP to this one latch first. They
> +		 * have a lower index, so they have been flushed already.
> +		 */
> +		dpu_kms_wait_flush(kms, to_dpu_crtc_state(crtc->state)->sspp_donor_mas=
k);
> +
> +		trace_dpu_kms_commit(DRMID(crtc));
> +		dpu_crtc_commit_kickoff(crtc);
> +	}
> +}

[Severity: Medium]
Can an async single-CRTC flush read sspp_donor_mask from a later commit's
swapped crtc->state and wait on an unlocked donor CRTC outside crtc_mask?

In msm_atomic_commit_tail(), a single-CRTC legacy cursor update (Commit A)
on CRTC 1 queues msm_atomic_async_commit() and signals hw_done before
flushing.  A following multi-CRTC handover commit (Commit B) can then swap
crtc1->state before the async worker runs:

CPU0 (Commit B)                      CPU1 (atomic-worker-1)
---------------                      ----------------------
                                     msm_atomic_commit_tail(Commit A, CRTC1)
                                       queue msm_atomic_async_commit(CRTC1)
                                       drm_atomic_helper_commit_hw_done()
drm_atomic_helper_swap_state()
  crtc1->state =3D state_B
  (sspp_donor_mask =3D BIT(0))
                                     msm_atomic_async_commit(kms, 1)
                                       lock_crtcs(kms, BIT(1))
                                       dpu_kms_flush_commit(kms, BIT(1))
                                         dpu_kms_wait_flush(kms, BIT(0))
                                           <-- waits on CRTC0 unlocked

Because atomic-worker-1 holds only commit_lock[1] and vblank_get() for
CRTC 1, dpu_encoder_wait_for_commit_done() on CRTC 0 can race with a
concurrent commit on CRTC 0, corrupting commit_done_timedout and
pending_kickoff_cnt or invoking the IRQ fallback twice.  Masking
sspp_donor_mask with crtc_mask would prevent waiting on CRTCs outside the
current flush.

[Severity: Medium]
Does waiting inline for donors inside this loop stall unrelated higher-index
CRTCs?

msm_atomic_commit_tail() holds commit_lock for all CRTCs in crtc_mask across
dpu_kms_flush_commit(), and dpu_kms_wait_flush() sleeps until the donor's
next vblank latch.  In a 3-CRTC commit where CRTC 0 hands an SSPP to CRTC 1
and CRTC 2 has sspp_donor_mask =3D=3D 0, CRTC 2 is not kicked off until CRT=
C 0
latches, dropping frames on CRTC 2; in a 4-CRTC commit with two independent
handovers, the donor waits are serialized instead of overlapping.

Flushing CRTCs with sspp_donor_mask =3D=3D 0 in a first pass before waiting=
 on
donors and flushing recipients would avoid stalling unrelated CRTCs.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm=
/disp/dpu1/dpu_rm.c
> index 7e77d88f89592..07a788b20738b 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c

[ ... ]

> @@ -820,12 +827,27 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct d=
pu_rm *rm,
>  		if (reqs->rot90 && !(hw_sspp->cap->features & DPU_SSPP_INLINE_ROTATION=
))
>  			continue;
> =20
> -		global_state->sspp_to_crtc_id[i] =3D crtc_id;
> +		/*
> +		 * Another CRTC gives this up in the same commit, but still scans
> +		 * it out. Take it only if no other SSPP of this type is free.
> +		 */
> +		old_crtc_id =3D old_global_state->sspp_to_crtc_id[i];
> +		if (old_crtc_id && old_crtc_id !=3D crtc_id) {
> +			if (found < 0)
> +				found =3D i;
> +			continue;
> +		}
> =20
> -		return rm->hw_sspp[i];
> +		found =3D i;
> +		break;
>  	}

[Severity: Medium]
Can dpu_rm_try_sspp() pick an unowned SSPP whose release commit is still in
flight, coupling a faster CRTC to a slower one?

When a 60 Hz CRTC 0 releases a lower-index SSPP (such as DMA_0),
sspp_to_crtc_id[DMA_0] becomes 0 while sspp_release_commit[DMA_0] still
points to CRTC 0's uncompleted commit.  If a 120 Hz CRTC 1 (already using
DMA_1) runs dpu_crtc_reassign_planes() before CRTC 0 latches, old_crtc_id
for DMA_0 is 0, so this loop immediately switches CRTC 1 from DMA_1 to
DMA_0.

dpu_kms_prepare_commit() then stalls CRTC 1 on commit->hw_done for the rest
of CRTC 0's frame, dropping frames on the 120 Hz display even though DMA_1
was already available.  Deferring SSPPs whose sspp_release_commit is still
incomplete (or preferring old_crtc_id =3D=3D crtc_id) would avoid this stal=
l.

[1] https://sashiko.dev/#/bug/linux-3d672a93-a71a-4fe1-9d21-be3832c0ba1d

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213214033.1491=
655-1-burke.cates@gmail.com?part=3D2
