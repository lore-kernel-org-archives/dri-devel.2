Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AA0606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX73DtvF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB0FA10E516;
	Fri,  1 Jan 2027 12:42:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E8A610E516
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:42:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CF2B60A8A;
 Fri,  1 Jan 2027 12:42:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2083F1F000CA;
 Fri,  1 Jan 2027 12:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798807328;
 bh=3LXxA4uJDxSt4pNgQiGefA7bMmfBEOKdIFsn4CcKQVA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eX73DtvFUhs8tSDmp0Oy2kYWq/hxNfRvk6o70iL57ztZt9AXITtF2qMS+AzcYy/qX
 jjjmPKsYhVp+FG0aLFiAGZl3LLB2vUzFn4IpHY3+bN8KTFMLrtE33VuGy03XcaWpHS
 GpNEYmBAb7csMqRnGL0PmE8CZ9J8CgGC0ZJiXQXv5EI9ap4AuI9q9z7don7SGGuHyo
 W+/vZWI27huM9nEPNZ8uSrlkgeNDg2IK7BGhYBHzDIPwbiB4w8+zQronNwp6kDKOL2
 ce4RRu5Q3U7BBdOYwkZZuIx5Z6WfIHVa2iHgxM+piovTjb9LKyAl2Hyj89n3S21Vgu
 ZFnGDz6ka/sxA==
Message-ID: <sashiko-outbox-294712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
To: "Nguyen Cong Thanh" <congthanh.ml.2509@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
 <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:42:07 +0000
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
- [Medium] accel/ethosu: ethosu_reset() in ethosu_job_timedout() races
  with perfmon MMIO
--

commit 499c4b05e1449aeef12db7555cb611c9c7580808
Author: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

accel: ethosu: Use a soft reset on job timeout

This commit exports ethosu_reset() and calls it in ethosu_job_timedout()
to soft reset the NPU on job timeout, falling back to
pm_runtime_force_suspend() and pm_runtime_force_resume() only if the
soft reset fails.

> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/eth=
osu_job.c
> index 8e85130f62b53..54c311bcc527f 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c
> @@ -309,9 +309,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(s=
truct drm_sched_job *bad)
> =20
>  	WRITE_ONCE(dev->in_flight_job, NULL);
> =20
> -	/* Proceed with reset now. */
> -	pm_runtime_force_suspend(dev->base.dev);
> -	pm_runtime_force_resume(dev->base.dev);
> +	/* Stop the NPU before the buffers of the job can be freed. */
> +	if (ethosu_reset(dev)) {
> +		/* Power cycle the NPU as a last resort. */
> +		dev_err(dev->base.dev, "NPU reset failed\n");
> +		pm_runtime_force_suspend(dev->base.dev);
> +		pm_runtime_force_resume(dev->base.dev);
> +	}

[Severity: Medium]
Can ethosu_reset() race with concurrent pmu_regs MMIO from perfmon
ioctls?

Because the timed-out job still holds its runtime PM reference, the
device remains RPM_ACTIVE while ethosu_reset() asserts RESET_PENDING_CSL
and polls NPU_REG_STATUS for up to a second.  ethosu_job_timedout() does
not hold dev->perfmon_state.lock or clear dev->perfmon_state.active.

CPU0                               CPU1
ethosu_job_timedout()
  ethosu_reset()
    writel_relaxed(RESET_PENDING_CSL,
                   NPU_REG_RESET)
    readl_poll_timeout(STATUS)     ethosu_ioctl_perfmon_get_values()
                                     ethosu_perfmon_stop()
                                       lock(&perfmon_state.lock)
                                       ethosu_perfmon_stop_locked()
                                         pm_runtime_get_if_active() -> 1
                                         readl/writel(pmu_regs) <-- race

When the timed-out job has an active perfmon, pm_runtime_get_if_active()
succeeds and ethosu_perfmon_stop_locked() reads and writes
ethosu->pmu_regs while the NPU is resetting.  This can corrupt captured
PMU values, drop register writes, or trigger bus errors on strict
interconnects.

Holding dev->perfmon_state.lock across stopping any active perfmon and
calling ethosu_reset() would serialize pmu_regs accesses against the
soft reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101122322.6370=
80-1-congthanh.ml.2509@gmail.com?part=3D2
