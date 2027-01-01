Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494B606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/GtlDHk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 225E610E288;
	Fri,  1 Jan 2027 15:38:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0815110E288
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:38:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B08FE43A89;
 Fri,  1 Jan 2027 15:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EFF61F000C4;
 Fri,  1 Jan 2027 15:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798817880;
 bh=eD5fs5k0dxR+XHgafx3YfWRyNDewdc4pDhjU8yYBZGs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X/GtlDHkooI6ljlUHQI4MSoYWIHMRx1MU2WEVEqgCRLmjVkenoTFEPjBliuSZEdtW
 AGip97kmUS8SdyidJp/6iIUvCcw1c+9jmqiYOMP/K7CjcsUVzO60FXSOQGgAzqzBTc
 YUo/rZVVpcUvcHVQY9PGuH+z5RbDugcZEiPQDVvLsPD0ylXmV6osX8no9Hd6mVPfVS
 H2eL9z7xXE3He//t12DH7sL8RLHtF+ukBJASOdrcwoBRXzDGSbL0FfF3Yt33oIsDuk
 Hy5jqCUcUin9sg7FzJj+czzkJVfGEseE9UpkpErPdn46MT6NuILsk5ESiIDsnR3qdF
 WTbaMO/2vtcWw==
Message-ID: <sashiko-outbox-294824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and
 completion
To: "Nguyen Cong Thanh" <congthanh.ml.2509@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
 <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 15:37:58 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] accel/ethosu: ethosu_job_timedout() leaves IRQ enabled across
  check and reset
--

commit 44a8169376561bbfe5089d17da5c178e10885528
Author: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

accel: ethosu: Fix race between job timeout and completion

This commit pauses the scheduler workqueues and calls synchronize_irq() in
ethosu_job_timedout() before checking whether the timed-out job has already
signaled, and adds a second synchronize_irq() after resetting the NPU.

> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/eth=
osu_job.c
> index d4fc71436caef..2cfb9b40058ad 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c
> @@ -294,6 +294,14 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(s=
truct drm_sched_job *bad)
>  			return DRM_GPU_SCHED_STAT_NO_HANG;
>  	}
> =20
> +	/* The job may have completed by now. Do not let the next one start. */
> +	drm_sched_wqueue_stop(&dev->sched);
> +	synchronize_irq(dev->irq);
> +	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
> +		drm_sched_wqueue_start(&dev->sched);
> +		return DRM_GPU_SCHED_STAT_NO_HANG;
> +	}
> +
>  	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0=
x%x: 0x%x\n",
>  		running ? "running" : "stopped",
>  		cmdaddr, bocmds[cmdaddr / 4]);
> @@ -306,6 +314,9 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(st=
ruct drm_sched_job *bad)
>  	pm_runtime_force_suspend(dev->base.dev);
>  	pm_runtime_force_resume(dev->base.dev);
> =20
> +	/* A late IRQ must not complete the next job. */
> +	synchronize_irq(dev->irq);
> +
>  	/* Restart the scheduler */
>  	drm_sched_start(&dev->sched, 0);

[Severity: High]
Can leaving dev->irq enabled after synchronize_irq() still allow a late IRQ
to perform unclocked MMIO during pm_runtime_force_suspend()?

synchronize_irq() only waits for handlers already in flight, so the still
running NPU can raise an IRQ right after the fence check:

CPU0                                CPU1
ethosu_job_timedout()
  synchronize_irq(dev->irq)
  dma_fence_is_signaled(...) -> 0
  ...
  pm_runtime_force_suspend()
    clk_bulk_disable_unprepare()
                                    ethosu_job_irq_handler()
                                      readl_relaxed(NPU_REG_STATUS)
                                        <-- unclocked MMIO

ethosu_device_suspend() gates the NPU clocks via clk_bulk_disable_unprepare=
()
while ethosu_job_irq_handler() or ethosu_job_handle_irq() can still access
NPU_REG_STATUS and NPU_REG_CMD.  On ARM64 SoCs such as i.MX93 this can cause
an external abort (SError) or bus hang.

The second synchronize_irq() runs after pm_runtime_force_resume(), so it
cannot prevent unclocked MMIO during suspend.

Separately, if a completion IRQ arrives during dev_err() or drm_sched_stop(=
),
ethosu_job_handle_irq() signals job->done_fence while ethosu_job_timedout()
still logs a timeout error and resets the NPU.

Since dev->irq is requested exclusively, calling disable_irq(dev->irq) befo=
re
the dma_fence_is_signaled() check and re-enabling it on the early return and
after the reset would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101152414.6853=
88-1-congthanh.ml.2509@gmail.com?part=3D1
