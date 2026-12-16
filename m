Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F81606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVYOSMsQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01FAA112565;
	Wed, 16 Dec 2026 08:34:50 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5935B10E166
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:52:56 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so253076866b.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400374; cv=none;
 d=google.com; s=arc-20260327;
 b=Afr+nfLFPLDa9qVaLLabbisbYIYyW994s9UU1p8/n+wY4r26CU9bYTQUzpcbPcDvzv
 pTlmxhMOmgBMIby7+SYOaK+EMQB5ct8i+0pgYHbQzRo/hXi8cqVNVR+QsXjNmMat5yLe
 R5AHxUPPmoYkgBme3wNJwN5KbEmFWpTNNdjMNIEtCbICgBEaYjymB6koxrWZTd9ZwlcS
 Pp6GDclKfGN65fzr9aIg7mT7A4o8mjwTYUUCna/MvtulN6sXhX+E4Iq1P08vErWKXX+/
 jN3ucAMwrRBHNtA8Pl/t6wCDGOUtDwa5pakfDWW9E8xBMb1j9juA8zUA5NeGTuTEngso
 UEJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=J4QEZdCtyVB6QrmJFRaXWTjy/dSorEpfFZH+R08klEJ3IeSATVHJzloL1AbOt9BEAG
 hXfoYKmpZ12/qaktpfYolkqJA7W7jQJGderE+TzN7RpLpJx4eIyk0oRN1DIDFx9dbR7w
 EbF6LevUlzF+k8XIhFp9ePM6aOTyid3MpGrgEmFGiDka8upFXuOoDOyY2RF5uwUtmBxX
 mMxb+s37Ri1aO+Vccaty/b8wsrk96JvpN8Xf9+ULvG6PGXcdxvOBjaaludXbmaSWq1sd
 LeqdL8YD85LLOHyOJrxvdtkXKxn7gKtUidvVFZAaS2cTUfiDT8x0AewWeAj+dInrmJ53
 CddQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797400374; x=1798005174; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
 b=FVYOSMsQMrsiVP1IjotvlHbbZVWPm5s+xDs5UkMSVasMaYgl3QAzJbVHHf19pr30EB
 WfUT4Dgg/pxtuGvyNYSvtrnHGkifyIccdx62yAzyTfG9GkS6mnlPUF8VYc6rdKjd/fD6
 6b/3arN6fklnyUpedFLTgclA+lyzhe1NUNcijEuWFSjiXhpcatO3BzALd8yHTRqFh1l+
 MopKQ2G6e9gTE2SsqnUtk81TaXSGaxkP86RtBlnay7x83lZXR2RDBop9NDYO+8Et17be
 QFHJIRB6OottxztnvgNi4Nro7xr0Z/3BlyLroICZyKlh/GcF3Z/hnP38WCVfmEsz9u6u
 2abQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797400374; x=1798005174;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
 b=afjQro5StY+3oGcHhsksM1MgRcbFTt6wjeuf85Ftgsv/u81aTU7xrT4n01mDXJVZmI
 4Mp/Wtn3xXSyEBt6Vy8or96ijACPGsisvMc8NCLP+vDuhWz0b6x6hRYh8d9aGyfhJq+0
 M7DyH1X6bPSbCncu9w/FDs9pnJyPBEkyPEFQR1aldyaAZss+UbCL8HcuMT1lDyL7CMPI
 cy8gqCqQHyOyYmCSCDLqJt2FusySJTC6mZyaWnYMAVQxPKNjMXWRrHEZ3NAAcpnYeTkd
 4ITpcZryhtWS3jg8Y/wKlphvdGSPLFu2UOPr79Pospr7CuitJyxSqdoGSImvQJ5kSju+
 TuvQ==
X-Gm-Message-State: AB4q+uE3zOrNuc/+cgkIIcoWgfZ5wgJyPSOLQ5pLzScXrqbLQPqSke9w
 kiBgovBb5QwdUXrAOv8NJUkn2hmbKap/hl+5rwUa+MS+CgMH0oJWIIyhuYqKXHfEhd+PKgZu+l5
 Noi6gmBekgLMy8oip2YGP5uSoiNQvSlHWF2GF
X-Gm-Gg: AZFdTZfDXYK0QxwYz4mfRCwnKZvLCfzUdrT5oYWJYiZFTf3VX4Rhs9n6RxT+DaeHfod
 88O1sjQDjO3bORH+S4JxL6wtEwY/zhxQrtbp/rs2B8gzuTvpmWh3Z5xtjWtVfHwPfaLrePxXwc3
 f6dvVClUdBURRJo3f2VsBkz+gVYeBk3pQbdD+q8OWT0Ms2oBB6Yp+Ry5gLYN6EaHolyPIBr1NxL
 +9HRjPuzX/uHxJRKlMcp9fmJwhiv52lebzfhUGsf/OJBFyITYRwEfuMcZ77GoeYn/caMRjsz43C
 FcqYTaWVRIsRP2vlmzIiqOhPxhEXOBQYkxT8E6il9Bo57FpD+HwEubcuMMBsJQcaCp6C5SWpAbK
 nCTagHjUB30nZ6Onmb60cxByxB3fgouMNQ6BxuMjaeuYL91L4tjQu+p6so7BWu8p1R8rFlK2A+s
 5YR3JX5C7+Jy/mLD4J
X-Received: by 2002:a17:906:c14a:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c5674a66d5dmr62495566b.5.1797400373601; Tue, 15 Dec 2026
 21:52:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216052702.79263-1-dracen1111@gmail.com>
 <20261216052702.79263-3-dracen1111@gmail.com>
 <sashiko-outbox-272187@kernel.org>
In-Reply-To: <sashiko-outbox-272187@kernel.org>
From: Dracen <dracen1111@gmail.com>
Date: Wed, 16 Dec 2026 13:52:41 +0800
X-Gm-Features: Aa3M54qFeQzdBWZaU3At46S9fj6qUfaHF2Bjx13El1iMfW5Zp1x86bhG1BJZLNw
Message-ID: <CABZ_COksE9d+hYfugTEE+8bep+j7jfpV2arJ9qxXmH7+BRSkDA@mail.gmail.com>
Subject: Re: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise
 DRIVER_SYNCOBJ_TIMELINE
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review =E2=80=94 all three findings are valid and confirmed:

1. Unbounded sync_op_count / kvmalloc WARN_ON_ONCE and OOM:
   I will cap sync_op_count (e.g. PANFROST_MAX_SYNC_OPS =3D 4096 with a
   compile-time static_assert), returning -EINVAL when exceeded, and
   allocate the temporary sync_op and signal arrays with
   GFP_KERNEL_ACCOUNT.

2. O(N^2) chain walk / soft lockup in panfrost_push_sync_signals():
   Capping sync_op_count bounds per-ioctl work (both sorting and chain
   insertion), and adding cond_resched() inside
   panfrost_push_sync_signals() (which runs outside locks) avoids RCU
   stalls or soft lockups even on long pre-existing chains.

3. iter.chain reference leak in panfrost_add_sync_deps():
   Confirmed that dma_fence_unwrap_first() acquires a reference on
   iter.chain that is only released when the iterator runs to
   completion. I will drop iter.chain via dma_fence_put(iter.chain) on
   the early error exit path.

I will fold all three fixes into v2 once there is feedback on the UAPI
RFC questions in the cover letter.


On Wed, Dec 16, 2026 at 1:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/panfrost: unbounded sync_op_count triggers kvmalloc
>   WARN_ON_ONCE and OOM
> - [High] drm/panfrost: unbounded sync_op_count causes CPU soft lockup
>   and O(N^2) walk
> - [Medium] drm/panfrost: leaked iter.chain dma_fence ref in
>   panfrost_add_sync_deps()
> --
>
> commit 8ff26cc3607c5389b23dfb2840807a4b33c7f76a
> Author: Dracen W <dracen1111@gmail.com>
>
> drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
>
> This commit adds the DRM_IOCTL_PANFROST_SUBMIT2 ioctl with binary and
> timeline syncobj support, bumps the driver minor version to 1.8, and
> advertises DRIVER_SYNCOBJ_TIMELINE.
>
> > diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/=
panfrost/panfrost_drv.c
> > index 8ea0e6aa7bc8e..406ba2da663c5 100644
> > --- a/drivers/gpu/drm/panfrost/panfrost_drv.c
> > +++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
>
> [ ... ]
>
> > @@ -399,6 +413,334 @@ static int panfrost_ioctl_submit(struct drm_devic=
e *dev, void *data,
>
> [ ... ]
>
> > +static struct drm_panfrost_sync_op *
> > +panfrost_copy_sync_ops(u64 user_ptr, u32 count, u32 stride)
> > +{
> > +     struct drm_panfrost_sync_op *ops;
> > +     u8 __user *in_ptr;
> > +     size_t total_user_bytes;
> > +     int ret =3D 0;
> > +
> > +     if (!count)
> > +             return NULL;
> > +
> > +     if (stride < sizeof(*ops) || stride > SZ_4K)
> > +             return ERR_PTR(-EINVAL);
> > +
> > +     if (check_mul_overflow((size_t)count, (size_t)stride,
> > +                            &total_user_bytes))
> > +             return ERR_PTR(-EFAULT);
> > +
> > +     if (stride !=3D sizeof(*ops)) {
> > +             uintptr_t end;
> > +
> > +             if (check_add_overflow((uintptr_t)user_ptr, total_user_by=
tes,
> > +                                    &end))
> > +                     return ERR_PTR(-EFAULT);
> > +     }
> > +
> > +     ops =3D kvmalloc_objs(*ops, count);
> > +     if (!ops)
> > +             return ERR_PTR(-ENOMEM);
>
> [Severity: High]
> Can an unprivileged user trigger the INT_MAX WARN_ON_ONCE in
> __kvmalloc_node_noprof() or exhaust kernel memory via sync_op_count?
>
> sync_op_count has no upper bound and kvmalloc_objs() omits __GFP_NOWARN
> and __GFP_ACCOUNT.  Passing sync_op_count =3D 0x08000000 with stride 16
> requests 2 GiB before copy_from_user() runs, hitting WARN_ON_ONCE in
> __kvmalloc_node_noprof() (crashing panic_on_warn=3D1 systems).
>
> A smaller count still allocates nearly 2 GiB of unaccounted memory for
> ops, and panfrost_prepare_sync_signals() does the same for 24-byte
> panfrost_sync_signal entries (which can exceed INT_MAX on their own)
> plus up to sig_count dma_fence_chain_alloc() objects, risking OOM.
>
> Should sync_op_count be capped to a limit like DRM_SYNCOBJ_MAX_HANDLES?
>
> [ ... ]
>
> > +static int panfrost_add_sync_deps(struct drm_file *file,
> > +                               struct panfrost_job *job,
> > +                               const struct drm_panfrost_sync_op *ops,
> > +                               u32 op_count)
> > +{
> > +     u32 i;
> > +
> > +     for (i =3D 0; i < op_count; i++) {
> > +             struct dma_fence_unwrap iter;
> > +             struct dma_fence *fence, *f;
> > +             int ret;
> > +
> > +             if (panfrost_sync_op_is_signal(&ops[i]))
> > +                     continue;
> > +
> > +             ret =3D drm_syncobj_find_fence(file, ops[i].handle,
> > +                                          ops[i].timeline_value, 0, &f=
ence);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             /*
> > +              * Unwrap container fences (chains/arrays) so drm_sched s=
ees
> > +              * the underlying scheduler fences for deduplication and
> > +              * pipelining.
> > +              */
> > +             dma_fence_unwrap_for_each(f, &iter, fence) {
> > +                     if (dma_fence_is_signaled(f))
> > +                             continue;
> > +
> > +                     ret =3D drm_sched_job_add_dependency(&job->base,
> > +                                                        dma_fence_get(=
f));
> > +                     if (ret) {
> > +                             dma_fence_put(fence);
> > +                             return ret;
> > +                     }
> > +             }
>
> [Severity: Medium]
> Does returning here leak the dma_fence reference held in iter.chain?
>
> dma_fence_unwrap_first() takes a reference on head in iter.chain that is
> normally released only when dma_fence_unwrap_next() finishes the loop.
> If drm_sched_job_add_dependency() fails (e.g. -ENOMEM), returning early
> drops only fence and leaks iter.chain, pinning the chain in memory.
>
> [ ... ]
>
> > +static void panfrost_push_sync_signals(struct panfrost_sync_signal *si=
gnals,
> > +                                    u32 count, struct dma_fence *fence=
)
> > +{
> > +     u32 i;
> > +
> > +     for (i =3D 0; i < count; i++) {
> > +             if (signals[i].chain) {
> > +                     drm_syncobj_add_point(signals[i].syncobj,
> > +                                           signals[i].chain,
> > +                                           fence, signals[i].point);
> > +                     /* Chain ownership transferred to syncobj. */
> > +                     signals[i].chain =3D NULL;
> > +             } else {
> > +                     drm_syncobj_replace_fence(signals[i].syncobj, fen=
ce);
> > +             }
> > +     }
> > +}
>
> [Severity: High]
> Can a single ioctl cause a CPU soft lockup or RCU stall in this loop?
>
> With no cap on sync_op_count, an unprivileged user can pass N ascending
> timeline points for one syncobj.  Each drm_syncobj_add_point() walks the
> unsignaled chain via dma_fence_chain_for_each() without yielding, giving
> O(N^2) uninterruptible steps (around 20 billion for 200,000 points).
>
> panfrost_prepare_sync_signals() also calls non-yielding sort() instead
> of sort_nonatomic() on the unbounded signals array.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216052702.79=
263-1-dracen1111@gmail.com?part=3D2
