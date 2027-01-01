Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FA3606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e06bdK6N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52D3110E4CB;
	Fri,  1 Jan 2027 12:40:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E515710E4CB
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:40:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7355C4228B;
 Fri,  1 Jan 2027 12:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CD41F000C4;
 Fri,  1 Jan 2027 12:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798807240;
 bh=FwMMSmkpGtt4P+ncfbX78YSV3wTfcirVIsViyVPrBkk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e06bdK6NV+lXZ2cEYVwBf5Eg8qhGDH6DuqFf0fUrabZkVPZUcUzKODxAxNWL/a4B/
 RCz1X0X2buAG8zm6t9j6EgcJsISXWz6DsB5nOUrFT+7qvmIB3yTO2du9gpbDeT317i
 1GGngH3cSJNLgXjZPnQ+VG9faD8QLlNp5er5DV5cDGt39AFbi9oYwnzYVpDWnCYy9Z
 gZ4nhIEEcIZ+Pvc2UeZeFrq64KGNUJMWfRiLrLQrF5xd2UOQb1E6OnclfUWtjkz6mq
 Cvt+bk2iV47U/jJRsmWeiSvQJ1jbLJZmcl/HgWsFgoCPHum1QfRDwJrr8trNrg1gbV
 Q9ANJOJeanjJQ==
Message-ID: <sashiko-outbox-294710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] accel: ethosu: Fix race between job timeout and
 completion
To: "Nguyen Cong Thanh" <congthanh.ml.2509@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
 <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:40:39 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] accel/ethosu: enable_irq() triggers unclocked MMIO at
  usage_count 1
- [Medium] accel/ethosu: ethosu_job_timedout() races with
  drm_sched_run_job_work()
--

commit 1c91c2676fb77adf2c177dd25cbc89123aa145c0
Author: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

accel: ethosu: Fix race between job timeout and completion

This commit disables the NPU IRQ in ethosu_job_timedout(), returns
DRM_GPU_SCHED_STAT_NO_HANG if the timed-out job's finished fence is
already signaled, and re-enables the IRQ after resetting the device.

> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/eth=
osu_job.c
> index d4fc71436caef..8e85130f62b53 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c
> @@ -294,6 +294,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(s=
truct drm_sched_job *bad)
>  			return DRM_GPU_SCHED_STAT_NO_HANG;
>  	}
> =20
> +	/* The job may have completed by now, and the next one started. */
> +	disable_irq(dev->irq);
> +	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
> +		enable_irq(dev->irq);
> +		return DRM_GPU_SCHED_STAT_NO_HANG;
> +	}

[Severity: Medium]
Can ethosu_job_timedout() still race with drm_sched_run_job_work() here
and cancel the next job?

sched->timeout_wq and sched->submit_wq run concurrently, and
drm_sched_stop() is only called after this check.  If the NPU finishes
bad and its IRQ signals job->done_fence before drm_sched_run_job_work()
attaches sched_job->cb, bad->s_fence->finished is still unsignaled:

CPU0 (work_tdr)                   CPU1 (work_run_job)
ethosu_job_timedout()             drm_sched_run_job_work()
                                    ethosu_job_run(bad)
                                    <IRQ signals job->done_fence>
  disable_irq(dev->irq)
  dma_fence_is_signaled(...)
    -> false (cb not added yet)
                                    dma_fence_add_callback() -> -ENOENT
                                    drm_sched_job_done(bad, 0)
                                    ethosu_job_run(next_job)
  drm_sched_stop(&dev->sched, bad)
  ... resets NPU, cancels next_job <-- spurious -ECANCELED

Calling drm_sched_wqueue_stop() alongside disable_irq() before the check
(and drm_sched_wqueue_start() on the DRM_GPU_SCHED_STAT_NO_HANG path)
would close this window.

[ ... ]

> @@ -305,6 +312,7 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(st=
ruct drm_sched_job *bad)
>  	/* Proceed with reset now. */
>  	pm_runtime_force_suspend(dev->base.dev);
>  	pm_runtime_force_resume(dev->base.dev);
> +	enable_irq(dev->irq);

[Severity: High]
Can enable_irq() here trigger ethosu_job_irq_handler() while NPU clocks
are gated off?

When a single job is in flight, dev->power.usage_count is 1 (held from
ethosu_job_push() until ethosu_job_cleanup()).  Any IRQ raised while
dev->irq is masked across dev_err() and drm_sched_stop() stays pending.

pm_runtime_force_suspend() then gates NPU clocks, and
pm_runtime_need_not_resume() returns true for usage_count <=3D 1, leaving
needs_force_resume false.  pm_runtime_force_resume() therefore skips
ethosu_device_resume(), so clocks remain off.

Calling enable_irq(dev->irq) immediately resends the pending IRQ and
runs ethosu_job_irq_handler(), which reads NPU_REG_STATUS with clocks
disabled and can cause an SError or SoC bus hang.

Commit "accel: ethosu: Use a soft reset on job timeout" narrows this to
the ethosu_reset() fallback path, where the same sequence still runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101122322.6370=
80-1-congthanh.ml.2509@gmail.com?part=3D1
