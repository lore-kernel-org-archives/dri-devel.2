Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE91B606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCTo8LOO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45BB610EBF3;
	Wed,  9 Dec 2026 16:42:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19D2C10EC21
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:42:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02D5B44630;
 Wed,  9 Dec 2026 16:42:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7D31F00936;
 Wed,  9 Dec 2026 16:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834553;
 bh=bkRgbeiGzFOSbdsE3rchdS5gsg159vlAOnQ4EeCa2Y0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cCTo8LOOQVPSSbX97iPsOgJQGdt3U/nGHTYjo8VGs7819DZ+eFOh1tBoXgdaHL7Yj
 daQw1tKlQJIrH6fho8BysFbhgCBw4MZVom82ocI++0vgk9d6uEveD03ZjwttEf7cOx
 +B6jrWLGReBag+zoM2dXX/T540EkD/4sbK1JxjtkSjt2JT+1PV7zF41U0eJYH9kkOg
 4vZXUN2ODn4n83zkhEH36uR7gcAPhmUtyPwnfqyYB69EyCYf+nzWEvi+Q/fvr9H+f4
 OIHspJyOX+pC6FbqxC8SZiQWTaOn/RSDkfGFPWp2EP7pynB3dpNyNgxq/uZnY4HX+1
 +REiQ94ThvwcA==
Message-ID: <sashiko-outbox-259180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/17] drm/panthor: Quiesce scheduler tick during
 system suspend
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-14-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-14-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:42:33 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panthor: panthor_sched_post_resume() unconditionally
  queues tick_work
- [Low] drm/panthor: missing Fixes trailer for forced-suspend tick race
  fix
--

commit 32d946539f330dbb4f60a5922a2d49a4775230b2
Author: Karunika Choo <karunika.choo@arm.com>

> drm/panthor: Quiesce scheduler tick during system suspend
>
> A scheduler tick can run during forced system suspend and access GPU
> registers after the clocks have been disabled.
>
> Add system suspend callbacks that disable and drain tick work before
> forced suspend. Re-enable and queue a fresh tick after forced resume or
> when suspend fails.
>
> Signed-off-by: Karunika Choo <karunika.choo@arm.com>

[Severity: Low]
This fixes a race where tick_work can run during forced system suspend.
Should this include:

  Fixes: 4bdca1150792 ("drm/panthor: Add the driver frontend block")

[ ... ]

> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/pa=
nthor/panthor_sched.c
> index c46f69ade7a06..a9863070ea0b2 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> @@ -4047,6 +4047,21 @@ void panthor_job_update_resvs(struct drm_exec *exe=
c, struct drm_sched_job *sched
>  				DMA_RESV_USAGE_BOOKKEEP, DMA_RESV_USAGE_BOOKKEEP);
>  }
> =20
> +void panthor_sched_pre_suspend(struct panthor_device *ptdev)
> +{
> +	struct panthor_scheduler *sched =3D ptdev->scheduler;
> +
> +	disable_delayed_work_sync(&sched->tick_work);
> +}
> +
> +void panthor_sched_post_resume(struct panthor_device *ptdev)
> +{
> +	struct panthor_scheduler *sched =3D ptdev->scheduler;
> +
> +	enable_delayed_work(&sched->tick_work);
> +	panthor_sched_resume(ptdev);
> +}

[Severity: Medium]
Does calling panthor_sched_resume() unconditionally here wake an already
runtime-suspended GPU on every system resume?

When the GPU is idle before system suspend, pm_runtime_force_resume()
leaves it in RPM_SUSPENDED and returns 0.  Queueing tick_work via
panthor_sched_resume() then invokes panthor_device_resume_and_get(),
forcing a full runtime resume, firmware boot, and a redundant second tick.

On a failed pm_runtime_force_resume(), panthor_device_system_resume()
still calls panthor_sched_post_resume(), queueing tick_work on the failed
device, clearing ptdev->pm.recovery_needed, and triggering drm_WARN_ON()
on repeated failure.

On a failed pm_runtime_force_suspend() (such as -EINVAL when pm.state is
not PANTHOR_DEVICE_PM_STATE_ACTIVE), runtime PM stays RPM_ACTIVE, so
queueing tick_work allows register accesses while pm.state is inactive.

Keeping enable_delayed_work(&sched->tick_work) unconditional preserves
balance with panthor_sched_pre_suspend(), while panthor_sched_resume()
could be guarded on the device having actually resumed and being active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D13
