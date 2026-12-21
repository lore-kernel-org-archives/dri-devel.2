Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011F6606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKYUZ5QF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6665410E0C5;
	Mon, 21 Dec 2026 05:32:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C983F10E0C5
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:32:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4DEB26134E;
 Mon, 21 Dec 2026 05:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56C91F000DA;
 Mon, 21 Dec 2026 05:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797831129;
 bh=mucpngFn9WawTd2EHWKsTp8ViFQpX/nVgkr+Gq7NdsQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IKYUZ5QFfYsYTqihyyilTRlb0IKWJH1G7Qp9hi0O2WkEK7q0yQxJVLZXY4TMeZtDX
 01Dxs2Q/Btb6Vl0+M/WlLKR4Kqf/4XS9//MSkA5ehYuOVeoC5PAB3zQcU0YyCwVm8q
 QMOPUo2Zrvj5D5ZT/Uzz+pxlSygZqQ6y668i18+MZ+BreUNnzvhGM8m0+Yy26tUu48
 Hyr6ECOikb/q8nHl90N35l5wZHgalA0jC56YqsiKAr/3HiwAPaKrNbbq30meSaqtnP
 uDh9sgKmnigWYHtaWIgfSHFE6N/oGObFVOWqTv/XPrAKPMT+UKTeiFFiH0kpPsNpf2
 +hW/mMXEFU2wA==
Message-ID: <sashiko-outbox-280963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/adreno: replace smp_mb__{before,after}_atomic()
 with smp_mb() in set_preempt_state()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
References: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:32:08 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/adreno: missing Fixes trailers for set_preempt_state()
  fix
--

commit 99c5fbe62102997c26e4bc7175ecbb3f1889cd6a
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> drm/msm/adreno: replace smp_mb__{before,after}_atomic() with smp_mb() in =
set_preempt_state()
>
> Replace `smp_mb__before_atomic()` and `smp_mb__after_atomic()` around `at=
omic_set(&gpu->preempt_state, new)` with `smp_mb()` in both `a5xx_preempt.c=
` and `a6xx_preempt.h`.
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/gpu/drm/msm/adreno/a5xx_preempt.c:33`
>
> ```c
> {
>         /*
>          * preempt_state may be read by other cores trying to trigger a
>          * preemption or in the interrupt handler so barriers are needed
>          * before...
>          */
>         smp_mb__before_atomic();
>         atomic_set(&gpu->preempt_state, new);
>         /* ... and after*/
>         smp_mb__after_atomic();
> }
>
> /* Write the most recent wptr for the given ring into the hardware */
> ```
>
> Analysis:
> LKMM combinator misbinding in `drivers/gpu/drm/msm/adreno/{a5xx_preempt.c=
,a6xx_preempt.h}` (`set_preempt_state` wraps `atomic_set` with `smp_mb__{be=
fore,after}_atomic()`).
>
> Verification:
> Verified directly against the target source tree; full project build and =
hardware test were not executed in this environment.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a memory-barrier bug in set_preempt_state() for both A5xx and
A6xx/A7xx preemption.  Should this include:

  Fixes: b1fc2839d2f9 ("drm/msm: Implement preemption for A5XX targets")
  Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992658.385236=
8.11965616434980953511@otcaix.iscas.ac.cn?part=3D1
