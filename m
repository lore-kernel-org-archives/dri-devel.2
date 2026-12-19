Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73864606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQi2LzVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D144410E84E;
	Sat, 19 Dec 2026 16:49:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 581D610E873
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 16:49:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14BC14522B;
 Sat, 19 Dec 2026 16:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6AC1F000D9;
 Sat, 19 Dec 2026 16:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797698966;
 bh=3WJxGqge8br1YU7hayB4EzaoP/foci8ho6SwcZwDl4g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TQi2LzVQnB2Y56+NkNq8Mn/A1Vqc9OIhWo3lwy6V9UK62fb77W0WqVtN/WmC/+a/0
 pxCJQLVDkmvwUdZ5Jpi5lpD96R+RjtcXf2YZYLMxsxvFdrT0hBPh6xUkWgweXeawLk
 m3G0ry9ioBQZoiC6gavhOs4mgu9LSmicjWpLujPIoh8s/qDqq3bU7ruXflbK2JvZnq
 sIzhDznZ+QPCRCoBog0HHCLjQ7/WZT/QnA6T7YJ5bh62GxlaVFRJfku0UlvijlXNrn
 uc0JOpB0lIxPvo5Mv2xO1RIPVn/zCYF9BeV4spdHpyT09pgk4t1PObhvx6SwYMe4MT
 LdkiieYb5Aumg==
Message-ID: <sashiko-outbox-279681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/nouveau: add job_timeout_ms module parameter
To: "Jan van der Lugt" <janlugt@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218215027.21486-5-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-5-janlugt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 16:49:25 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: job_timeout_ms=3D0 triggers immediate TDR in
  nouveau_sched_init()
- [Medium] drm/nouveau: raising job_timeout_ms breaks hardcoded 15s and
  30s waits
- [Low] drm/nouveau: unbounded job_timeout_ms misbehaves in
  msecs_to_jiffies()
--

commit 4ed30fdbb74938f6f6f30b11d85b5df671a896a1
Author: Jan van der Lugt <janlugt@gmail.com>

drm/nouveau: add job_timeout_ms module parameter

This commit adds a read-only job_timeout_ms module parameter to configure
the DRM scheduler job timeout in nouveau_sched_init() instead of using a
hardcoded 10-second timeout.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_sched.c b/drivers/gpu/drm/no=
uveau/nouveau_sched.c
> index 680ddffefca1e..7bc9267dc5ad4 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_sched.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
> @@ -14,6 +14,10 @@
> =20
>  #define NOUVEAU_SCHED_JOB_TIMEOUT_MS		10000
> =20
> +static unsigned int nouveau_job_timeout_ms =3D NOUVEAU_SCHED_JOB_TIMEOUT=
_MS;
> +MODULE_PARM_DESC(job_timeout_ms, "GPU job timeout in ms (default 10000)"=
);
> +module_param_named(job_timeout_ms, nouveau_job_timeout_ms, uint, 0444);

[Severity: Medium]
What happens if job_timeout_ms=3D0 is passed?

In drm_sched_start_timeout(), timeout detection is only disabled when
sched->timeout equals MAX_SCHEDULE_TIMEOUT.  Passing 0 gives
msecs_to_jiffies(0) =3D=3D 0, which queues work_tdr with zero delay on every
job submission and kills every exec channel via
nouveau_exec_job_timeout() -> nouveau_channel_kill().

Should nouveau_sched_init() reject 0, fall back to
NOUVEAU_SCHED_JOB_TIMEOUT_MS, or map 0 to MAX_SCHEDULE_TIMEOUT and
document that in MODULE_PARM_DESC?

[ ... ]

> @@ -411,7 +415,7 @@ nouveau_sched_init(struct nouveau_sched *sched, struc=
t nouveau_drm *drm,
>  		.ops =3D &nouveau_sched_ops,
>  		.num_rqs =3D DRM_SCHED_PRIORITY_COUNT,
>  		.credit_limit =3D credit_limit,
> -		.timeout =3D msecs_to_jiffies(NOUVEAU_SCHED_JOB_TIMEOUT_MS),
> +		.timeout =3D msecs_to_jiffies(nouveau_job_timeout_ms),
>  		.name =3D "nouveau_sched",
>  		.dev =3D drm->dev->dev
>  	};

[Severity: Low]
Can large values of nouveau_job_timeout_ms misbehave in
msecs_to_jiffies()?

__msecs_to_jiffies() treats values >=3D 0x80000000U as negative and returns
MAX_JIFFY_OFFSET, which drops backward on 32-bit kernels.

On 32-bit HZ=3D1000 kernels, _msecs_to_jiffies() returns values up to
0x7fffffff unclamped: 0x7fffffff matches MAX_SCHEDULE_TIMEOUT and disables
timeouts, while values above MAX_JIFFY_OFFSET (0x3ffffffe) can wrap
(long)delta < 0 in calc_wheel_index() and expire the timer immediately.

Clamping nouveau_job_timeout_ms to an upper bound such as
jiffies_to_msecs(MAX_JIFFY_OFFSET) would avoid these boundary issues.

[Severity: Medium]
Does raising job_timeout_ms above 15000 ms break hardcoded driver waits
that assume a 10-second job timeout?

In nouveau_bo_move_ntfy(), moving a BO with legacy or kernel VMAs waits
with a hardcoded 15 * HZ in dma_resv_wait_timeout(), then hits
WARN_ON(ret <=3D 0) and calls nouveau_vma_unmap() while a >15s job is still
running.

On channel close, nouveau_abi16_chan_fini() -> nouveau_channel_idle() hits
the 15 * HZ timeout from nouveau_fence_emit(), and nouveau_sched_fini()
then waits uninterruptibly in wait_event() for up to job_timeout_ms,
risking hung-task warnings at >=3D 120000 ms.

nouveau_gem_ioctl_cpu_prep() also hardcodes 30 * HZ in
dma_resv_wait_timeout() and will return -EBUSY prematurely for BOs held by
jobs running longer than 30 seconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218215027.2148=
6-1-janlugt@gmail.com?part=3D4
