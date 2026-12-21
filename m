Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA9606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoyaRJsP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24BC610F652;
	Mon, 21 Dec 2026 13:53:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3284F10F64E;
 Mon, 21 Dec 2026 13:53:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02465440EB;
 Mon, 21 Dec 2026 13:53:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1DB1F000D9;
 Mon, 21 Dec 2026 13:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797861180;
 bh=Py6tf3Pki7EOu39dhdG0KqoC4MAGNCg+QXzGA2Kebbc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HoyaRJsPwSS1C2rbJU/2qTaemvDVDjqO/bweCLz2SmkgAe46p/WopTaUeCXTQr3Ij
 HiAmrZlEcv5Nto0AIHZHqqiAOvjfEPAoaFiIecBT+xiqBA2mA+cQ7gnO4D3myDpAte
 7T32dmc8feIZWNNrV23q8d3I7pV776QwHj7vAvRb/PNlW6ipUvUiE3/ImP1ZCUUo0u
 7jtAV57cGT/LKIjASVG9fDVVxupA82AYt0j9+x5xypv4qHNX39pzP2pofjJJQvSFPE
 HNKPOemYOCZhVgCgd+oP7gQKIoZlV0pQKXUHFtl5dAFnlA4VRt2nVqbiJj4qxvCEP1
 YsWNc7SPEnUzA==
Message-ID: <sashiko-outbox-281749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe: Signal TLB invalidation fences only after
 the GT reset
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-fix-tlb-inval-reset-order-v1-2-345ba3e9df51@gmail.com>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
 <20261221-fix-tlb-inval-reset-order-v1-2-345ba3e9df51@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:53:00 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe: premature GGTT TLB fence signalling windows in
  gt_reset_worker()
- [High] drm/xe: defer_cancel in xe_tlb_inval_issue() bypassed on CT
  errors
- [Low] drm/xe: inaccurate Fixes trailer citing fc108a8b759f
--

commit 61e2c3b8f6ddf596ec1db37f764d64db84358fb4
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

> drm/xe: Signal TLB invalidation fences only after the GT reset
>
> A signalled TLB invalidation fence promises that the GPU can no longer
> translate the invalidated address range. In gt_reset_worker(), the
> driver currently calls xe_uc_stop(), then xe_tlb_inval_reset(), and only
> then do_gt_reset(). Nothing before do_gt_reset() halts engine execution
> (xe_gt_sanitize() only clears submission_state.enabled,
> xe_uc_stop_prepare() stops GSC/SLPC, and xe_uc_stop() stops CT and host
> schedulers), so non-hung engines keep running with stale TLB entries
> until GDRST completes.
>
> The comment inside xe_tlb_inval_reset() states that it signals pending
> fences "under the assumption that we have completed a full GT reset".
> Fault-mode and long-running VMs rely solely on that fence: once it
> signals, xe_vma_userptr_do_inval() in xe_userptr.c calls
> drm_gpusvm_unmap_pages(), the MMU notifier returns, mm can free the
> pages, and a still-running GPU engine can write through stale entries
> into freed or reused memory.
>
> A second path breaks the same contract: while the CT is STOPPED during
> the reset, __guc_ct_send_locked() returns -ECANCELED (and
> xe_guc_tlb_inval.c maps -ENODEV from a disabled CT to -ECANCELED), and
> xe_tlb_inval_issue() immediately signals the fence and returns 0.
>
> Move xe_tlb_inval_reset() in gt_reset_worker() to right after
> do_gt_reset(), and run it unconditionally before checking err so the
> error path clears defer_cancel and signals pending fences before
> err_out calls xe_uc_start() and wedges the GT. On a failed GDRST or
> wedged device (gt_wedge_worker(), mode 2, and -ENOTRECOVERABLE squash),
> no TLB invalidation guarantee exists; signalling here avoids blocking
> MMU notifiers indefinitely on a wedged device. No split of
> xe_tlb_inval_reset() is needed because do_gt_reset() does not restart
> the GuC or CT; both seqno_recv advancement and fence signalling still
> run before do_gt_restart() restarts uC submission.
>
> Add xe_tlb_inval_defer_cancel(), guarded by ops->initialized() (matching
> xe_tlb_inval_reset()) and seqno_lock, and cleared by
> xe_tlb_inval_reset(). Call it before xe_uc_stop() in gt_reset_worker().
> While set, -ECANCELED leaves the fence armed on pending_fences so the
> post-reset xe_tlb_inval_reset() sweep signals it. Scoping deferral to
> gt_reset_worker() avoids breaking callers that return -ECANCELED with
> no upcoming reset sweep: send_tlb_inval_ggtt() MMIO/VF paths, idle
> zero-queue send_tlb_inval_ctx_ppgtt(), -ENODEV remapped during suspend,
> and vf_post_migration_shutdown().
>
> This bug was found by reading the code and has not been reproduced on
> hardware. The changed objects (xe_gt.o, xe_tlb_inval.o,
> xe_guc_tlb_inval.o, xe_gt_sriov_vf.o) were built with W=3D1,
> CONFIG_DRM_XE=3Dm, and CONFIG_DRM_XE_DEBUG=3Dy on x86_64 with no warnings,
> and the change has not been run. This patch and message were drafted
> with help from an AI coding assistant.
>
> Fixes: fc108a8b759f ("drm/xe: Add TLB invalidation fence")
> Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

[Severity: Low]
The Fixes trailer points to fc108a8b759f ("drm/xe: Add TLB invalidation
fence"), but commit 7b24cc3e309f ("drm/xe/gt: tweak placement for signalling
TLB fences after GT reset") later moved xe_gt_tlb_invalidation_reset() after
do_gt_reset(), and commit 83a7173bacc9 ("drm/xe: Move TLB invalidation reset
before HW reset") reintroduced the pre-reset placement.  Immediate fence
signalling on CT send failure was introduced by commit 9f9f09d40716 ("drm/x=
e:
Signal invalidation fence immediately if CT send fails").

Should the Fixes trailer be replaced with:

  Fixes: 83a7173bacc9 ("drm/xe: Move TLB invalidation reset before HW reset=
")
  Fixes: 9f9f09d40716 ("drm/xe: Signal invalidation fence immediately if CT=
 send fails")

> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> index d52a4a3306615..a8b7fec5f4784 100644
> --- a/drivers/gpu/drm/xe/xe_gt.c
> +++ b/drivers/gpu/drm/xe/xe_gt.c
> @@ -996,11 +996,11 @@ static void gt_reset_worker(struct work_struct *w)
>  	xe_uc_stop_prepare(&gt->uc);
>  	xe_pagefault_reset(gt_to_xe(gt), gt);
> =20
> +	xe_tlb_inval_defer_cancel(&gt->tlb_inval);
>  	xe_uc_stop(&gt->uc);
> =20
> -	xe_tlb_inval_reset(&gt->tlb_inval);
> -
>  	err =3D do_gt_reset(gt);
> +	xe_tlb_inval_reset(&gt->tlb_inval);
>  	if (err)
>  		goto err_out;

[Severity: High]
Can GGTT TLB invalidation fences still signal prematurely in two windows
around xe_tlb_inval_defer_cancel()?

First, earlier in gt_reset_worker(), xe_gt_sanitize() calls
xe_guc_submit_disable() and clears guc->submission_state.enabled before
sleeping calls such as xe_force_wake_get() and xe_uc_stop_prepare().  While
defer_cancel is still false, any concurrent xe_tlb_inval_ggtt() fails the
submission_state.enabled check in send_tlb_inval_ggtt() and returns
-ECANCELED (doing no invalidation at all on SR-IOV VF), so
xe_tlb_inval_issue() immediately signals the fence before do_gt_reset().

Second, calling xe_tlb_inval_defer_cancel() before xe_uc_stop() enables
defer_cancel while GuC CT and G2H completion handling are still active:

CPU0 (reset)         CPU1                     CPU2
defer_cancel =3D true
                     send_tlb_inval_ggtt()
                       fence1 seqno=3DN
                       returns -ECANCELED
                       stays on pending_fences
                                              xe_tlb_inval_range()
                                                sends seqno=3DN+1
                                              xe_tlb_inval_done_handler()
                                                signals fence1 <-- early
xe_uc_stop()
do_gt_reset()

Because selective PPGTT invalidation N+1 does not flush GGTT TLBs, fence1
signals while engines are still executing before do_gt_reset(), allowing
recycled GGTT slots and freed backing pages to be reused while stale GGTT
translations remain active.  Note that simply moving
xe_tlb_inval_defer_cancel() before xe_gt_sanitize() would widen this second
window and could leave defer_cancel set if xe_force_wake_get() fails and
jumps to err_out.

> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tl=
b_inval.c
> index 72fc6b4dc92ff..96417490d92f9 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c

[ ... ]

> @@ -318,11 +336,12 @@ static void xe_tlb_inval_fence_prep(struct xe_tlb_i=
nval_fence *fence)
>  	mutex_lock(&(__tlb_inval)->seqno_lock); 		\
>  	xe_tlb_inval_fence_prep((__fence));			\
>  	__ret =3D op((__tlb_inval), (__fence)->seqno, ##args);	\
> -	if (__ret < 0)						\
> +	if (__ret < 0 && !(__ret =3D=3D -ECANCELED &&		\
> +			   (__tlb_inval)->defer_cancel))	\
>  		xe_tlb_inval_fence_signal_unlocked((__fence));	\
>  	mutex_unlock(&(__tlb_inval)->seqno_lock);		\
>  								\
> -	/* Undelivered: fence already signalled, report done */	\
> +	/* Undelivered: signalled now or deferred to reset */	\
>  	(__ret =3D=3D -ECANCELED || __ret =3D=3D -ENOTRECOVERABLE) ? 0 : __ret;=
	\
>  })

[Severity: High]
Can CT errors other than -ECANCELED bypass defer_cancel and signal the fence
before do_gt_reset() completes?

When a GT reset is triggered by a broken or deadlocked GuC CT channel,
ct->ctbs.h2g.info.broken remains set across xe_guc_ct_stop() and is checked
ahead of XE_GUC_CT_STATE_STOPPED:

drivers/gpu/drm/xe/xe_guc_ct.c:__guc_ct_send_locked() {
...
	if (unlikely(ct->ctbs.h2g.info.broken)) {
		ret =3D -ECONNABORTED;
		goto out;
	}
...
	if (ct->state =3D=3D XE_GUC_CT_STATE_STOPPED || xe_gt_recovery_pending(gt)=
) {
		ret =3D -ECANCELED;
		goto out;
	}
}

Because xe_tlb_inval_issue() only defers and squashes -ECANCELED,
-ECONNABORTED (as well as -EDEADLK from guc_ct_send_locked() or -ENODEV from
send_page_reclaim()) immediately signals the fence and returns a negative
error.  Callers such as xe_vma_userptr_do_inval() only warn on the error and
proceed to unmap pages while non-hung GPU engines are still running before
do_gt_reset(), and xe_tlb_inval_range_tilemask_submit() aborts early without
invalidating media_gt or remaining tiles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-tlb-in=
val-reset-order-v1-0-345ba3e9df51@gmail.com?part=3D2
