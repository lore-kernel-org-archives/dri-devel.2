Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39BA606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiMQbxZn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AE5510E0FC;
	Tue, 22 Dec 2026 03:10:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E03F110E0FC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 03:10:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AB5B440D88;
 Tue, 22 Dec 2026 03:10:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC981F000D9;
 Tue, 22 Dec 2026 03:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797909007;
 bh=L9+xUWZx7tVWqFC4JV6cR469jXQaFiC6PSvA+sI6AIo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QiMQbxZnAKwEtEe0stDW/EiAcyK9d/9j5ySiTT0GdOjg9UJ9bgFww9bdjNFhFBsLT
 WKyFFuzXDu5UvUq9lG2eE8UEI+hJSdUCJolxfJ7M+jQnvXeICcnCEUlDjhqLBvE3pv
 87B6R0cdSTDsQzriyw54MOK1jNJNXmpS6QjXUsRLfygg9tyZV8RHXgZpFHXiAieCBS
 mOFmNzhHLqQ66I/6m5XlOsBrYPcaTzsPAbpFYPbD+B04M0DasEb+3WUBv0Ua/5fndY
 OfIzqRtbA004NAJSHnii2LoDl7jUSw0rT3cTBKzRIW3Y75L6Dvd1fGXYsUdc55k1cz
 qqcdFSnVIdg7g==
Message-ID: <sashiko-outbox-283674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/adreno: replace
 smp_mb__{before,after}_atomic() with smp_mb()
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179790806012.1290947.4377342161022995082@otcaix.iscas.ac.cn>
References: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
 <179790806012.1290947.4377342161022995082@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:10:07 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/msm/adreno: commit message falsely claims arm64 lacks
  ordering
- [Low] drm/msm/adreno: set_preempt_state() comment misstates smp_mb()
  semantics
- [Low] drm/msm/adreno: missing Fixes tag for A6xx/A7xx/A8xx
  set_preempt_state()
--

commit a678e680a4a1daf28cafc963f2573e1a08f378d1
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

> drm/msm/adreno: replace smp_mb__{before,after}_atomic() with smp_mb()
>
> set_preempt_state() in both a5xx_preempt.c and a6xx_preempt.h wraps
> atomic_set() with smp_mb__before_atomic() and smp_mb__after_atomic().
> Because atomic_set() is not an atomic RMW operation, those barriers
> provide no hardware ordering on weakly ordered architectures such as
> arm64.

[Severity: Low]
Is this claim about arm64 accurate?

Neither arm64 nor arm overrides __smp_mb__before_atomic() or
__smp_mb__after_atomic(), so both default to __smp_mb() (dmb(ish)) via
include/asm-generic/barrier.h and already emit full hardware barriers.

The reason to use smp_mb() around atomic_set() is that the atomic barrier
helpers are only defined for RMW atomics and become compiler barriers on
architectures like x86 where RMW atomics already imply full ordering.

> Replace both barriers with smp_mb() in a5xx_preempt.c and a6xx_preempt.h
> to match the ordering described in the comments.
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on Adreno hardware.
>
> Fixes: b1fc2839d2f9 ("drm/msm: Implement preemption for A5XX targets")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This also updates the a6xx/a7xx/a8xx copy of set_preempt_state() in
a6xx_preempt.h, which was originally introduced in a6xx_preempt.c.  Should
this also include:

  Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets=
")

> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c b/drivers/gpu/drm/=
msm/adreno/a5xx_preempt.c
> index 0deac58bc22e0..bebe018256fa1 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
> @@ -25,15 +25,11 @@ static inline bool try_preempt_state(struct a5xx_gpu =
*a5xx_gpu,
>  static inline void set_preempt_state(struct a5xx_gpu *gpu,
>  		enum preempt_state new)
>  {
> -	/*
> -	 * preempt_state may be read by other cores trying to trigger a
> -	 * preemption or in the interrupt handler so barriers are needed
> -	 * before...
> -	 */
> -	smp_mb__before_atomic();
> +	/* Make earlier updates visible before changing preempt_state. */
> +	smp_mb();
>  	atomic_set(&gpu->preempt_state, new);
> -	/* ... and after*/
> -	smp_mb__after_atomic();
> +	/* Order the state change before subsequent GPU accesses. */
> +	smp_mb();
>  }

[Severity: Low]
Does this comment misstate what smp_mb() orders?

smp_mb() is a CPU-to-CPU barrier (dmb(ish) on arm64/arm, and barrier() on
!CONFIG_SMP), so it only orders the preempt_state store before subsequent
CPU memory accesses, not GPU or MMIO accesses (which rely on barriered
writel() or wmb()).

Describing it as GPU ordering could mislead future changes into relying on
it for relaxed MMIO writes.  The same comment appears in a6xx_preempt.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179790806012.129094=
7.4377342161022995082@otcaix.iscas.ac.cn?part=3D1
