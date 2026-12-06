Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046F3606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpmkkdkR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 318B310E174;
	Sun,  6 Dec 2026 08:20:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCB9D10E174
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:20:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9185E415CA;
 Sun,  6 Dec 2026 08:20:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF321F0092B;
 Sun,  6 Dec 2026 08:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796545222;
 bh=4/eY87ydN+ltsfK71o6+/XkdTnAQRtxjbBtbmjtGM78=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kpmkkdkRjyLgrzkSGrVHyT3gCjIm6UXlAc0o9f04alfPaUasoDbcaTsb+i7NbhKav
 nrbI4pZqNzKngCdd75ruXqLcQMvL2tyMAKFBsW7An7IhMHpogFU5qe7Xvr3BFKkBSF
 wtYuYGVZ6PYfQZYo978FPa8Qw0AFEBbrxhFAHGhr/LyhoAGy57MRH5PkWUCVUAQ/Uf
 ILmPN3g5t0/urpl+zzGgKko6SAbs3v89luDGBs5BtOxlFudalAH5PYbRSRhfTT4If+
 6xeE558uxbwleU17ojv43/kALJLxLd8G6dFO48qMpM6oFPCEkU1FblHgoy/aljT6lF
 xdRxWEktCk++A==
Message-ID: <sashiko-outbox-252274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] accel/rocket: Move open files off a core at unbind
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261206-rocket-fixes-v4-7-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-7-75a6279bce98@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:20:22 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: rocket_job_reinit_entities() sleeps under
  global sched_lock
--

commit 80055d1e435e7ef6547f6c5393acea9de712db2d
Author: Arun Iyengar <aiyengar1990@gmail.com>

accel/rocket: Move open files off a core at unbind

This commit tracks open files on a list under rdev->sched_lock and rebuilds
or updates their scheduler entities when an NPU core is bound or unbound.
It also moves rdev->sched_lock and rdev->cores to DRM-managed allocations
so they stay valid until the DRM device is released.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 53f0751d7a1ec..c57bbbfe55d2e 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> +/*
> + * Move every open file's entity onto the cores that are up. An entity o=
n a
> + * removing core is rebuilt, as drm_sched_fini() frees its run queue: the
> + * flush in drm_sched_entity_destroy() runs its queued jobs, which fail.
> + */
> +void rocket_job_reinit_entities(struct rocket_device *rdev)
> +{
> +	struct rocket_file_priv *rocket_priv;
> +
> +	guard(mutex)(&rdev->sched_lock);
> +
> +	list_for_each_entry(rocket_priv, &rdev->files, node) {
> +		struct drm_sched_entity *entity =3D &rocket_priv->sched_entity;
> +
> +		guard(mutex)(&rocket_priv->entity_lock);
> +
> +		if (rocket_priv->closed)
> +			continue;
> +
> +		if (rocket_priv->num_scheds && !rocket_job_on_removing_core(entity)) {
> +			rocket_priv->num_scheds =3D rocket_job_up_scheds(rocket_priv);
> +			drm_sched_entity_modify_sched(entity, rocket_priv->scheds,
> +						      rocket_priv->num_scheds);
> +			continue;
> +		}
> +
> +		if (rocket_priv->num_scheds) {
> +			drm_sched_entity_destroy(entity);
> +			rocket_priv->num_scheds =3D 0;
> +
> +			/* No second job of the file on the NPU */
> +			if (rocket_priv->last_job_fence)
> +				dma_fence_wait(rocket_priv->last_job_fence, false);
> +		}
> +
> +		rocket_job_entity_init(rocket_priv);
> +	}
> +}

[Severity: Medium]
Can holding the global rdev->sched_lock across the rdev->files loop stall
job submissions on healthy cores?

While rdev->sched_lock is held, rocket_job_reinit_entities() acquires each
file's entity_lock and can sleep in drm_sched_entity_destroy() and
dma_fence_wait().  A concurrent rocket_job_close() holds entity_lock while
draining queued jobs on healthy cores.

On core unbind, drm_sched_entity_destroy() also waits for BO or dma-buf
dependency fences before rocket_job_run() can fail queued jobs with -ENODEV.

Every concurrent rocket_job_push() on remaining healthy cores already holds
BO reservation locks from drm_gem_lock_reservations() when it blocks on
rdev->sched_lock.  Serializing submissions per file, or moving sleeping
entity teardown out of rdev->sched_lock, would keep healthy cores unblocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-rocket-fix=
es-v4-0-75a6279bce98@gmail.com?part=3D7
