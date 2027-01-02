Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5963E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJbwdEcX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3C8110ECFB;
	Sat,  2 Jan 2027 10:57:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21FC510ECC6
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:57:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7620B6014D;
 Sat,  2 Jan 2027 10:57:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1748E1F000CA;
 Sat,  2 Jan 2027 10:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887430;
 bh=VvE2oJ9gg2sEgZyonRiCSanwwFFadWaE1H4pc8dU9KA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bJbwdEcXgRzOanDXUoHyr7dU3yMb+7qCGxNZskMQ3j4lFcXeBwy1WwuvMfbm1y+sA
 /+dgtmdnLPFc7Cc1WZg4iDZvVTrJeNMGDDhFq71pNOQZGdOzGuYsOaTwoPEQJxJSKR
 gl62KTVVT94Nzs55yT6a12eeU9jqstsL6XzaTivVhQR7t5UugJj4MuAJTYd8rqADXK
 Szqb82bOuBImmSrnG1bPVkUZUSMjezG4bo9TOmEpl06LvelhT8yv0MMxBlgNwG2hjC
 BoidSEqtnP1i9ny6wxOZ14afxXgB1+MDTxYV19yh9AYXPX/yrjN4y+4oGxzffnWQiN
 Eid87IhjmWZsQ==
Message-ID: <sashiko-outbox-295334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] accel/ethosu: cap the number of jobs in a submit ioctl
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <0ad7be56f14f4b89a66ca97327eb8ba4.v2.15515732093@163.com>
References: <0ad7be56f14f4b89a66ca97327eb8ba4.v2.15515732093@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:57:09 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/ethosu: SZ_1M cap still allows 40 MiB vmalloc and
  1M-job loop DoS
- [Low] accel/ethosu: missing Fixes trailer for ethosu_ioctl_submit()
  job_count fix
--

commit 037cdcdd0f658e890f4007b194d218331cd361fa
Author: Hao Liu <15515732093@163.com>

> accel/ethosu: cap the number of jobs in a submit ioctl
>
> ethosu_ioctl_submit() takes a user-controlled job_count and uses it,
> unbounded, to size a kvmalloc_objs() allocation, a copy_from_user()
> of job_count * sizeof(*jobs), and the loop that creates and submits
> one job per entry. kvmalloc() requests above INT_MAX bytes trigger
> the allocator's WARN, so a local user with access to the accel
> device can splat the kernel log at will (e.g. job_count =3D
> 0xffffffff); below that, a merely huge count still forces a
> multi-hundred-MB allocation and copy before any job is validated.
>
> Cap job_count at 1M, the same bound drm/syncobj applies to its user
> handle arrays. That keeps the copied array at 40 MB worst case and
> far above any real submission batch -- jobs run sequentially on one
> NPU, so batches anywhere near the cap are not useful. Counts above
> the cap are rejected with -EINVAL before any allocation.
>
> Signed-off-by: Hao Liu <15515732093@163.com>

[Severity: Low]
This fixes an unbounded user-controlled allocation in ethosu_ioctl_submit().
Should this include:

  Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")

> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/eth=
osu_job.c
> index d4fc71436caef..741077be5e33e 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c

[ ... ]

> @@ -20,6 +21,13 @@
>  #include "ethosu_gem.h"
>  #include "ethosu_job.h"
> =20
> +/*
> + * Upper bound on the number of jobs a single submit ioctl may carry.
> + * Matches the 1M cap drm/syncobj applies to its user handle arrays;
> + * keeps the copied job array allocation bounded.
> + */
> +#define ETHOSU_MAX_JOBS_PER_SUBMIT	SZ_1M
> +
>  #define JOB_TIMEOUT_MS 500
> =20
>  static struct ethosu_job *to_ethosu_job(struct drm_sched_job *sched_job)

[Severity: Medium]
Is SZ_1M still too large a cap for ETHOSU_MAX_JOBS_PER_SUBMIT?

Any local user with accel device access can pass job_count =3D SZ_1M to
ethosu_ioctl_submit(), allocating 40 MiB of unaccounted GFP_KERNEL vmalloc
memory before copy_from_user() or validation.  On 32-bit Arm, a few concurr=
ent
calls can exhaust system-wide vmalloc space.

For valid jobs, the loop runs up to 1,048,576 iterations without checking
fatal_signal_pending(), keeping the 40 MiB array live while allocating
ethosu_job, dma_fence, and drm_sched_fence via unaccounted GFP_KERNEL per
job.  One uninterruptible ioctl can pin hundreds of megabytes of slab memor=
y.

Using a much smaller cap, or copying jobs in small fixed batches while
checking fatal_signal_pending() in the loop, would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0ad7be56f14f4b89a66=
ca97327eb8ba4.v2.15515732093@163.com?part=3D1
