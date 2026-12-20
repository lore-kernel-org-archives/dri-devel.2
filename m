Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E09606A684
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AugLkD+Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DEC910E21E;
	Sun, 20 Dec 2026 22:44:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEAA510E21E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:44:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6212600C1;
 Sun, 20 Dec 2026 22:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894271F000D9;
 Sun, 20 Dec 2026 22:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797806643;
 bh=nNioNf91j7xN+bWsqlaRuRkHBw1M3KVUU75wmGuyp/Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AugLkD+YmYXqMhbj+FXwMENDj6XIUxmP0+u8R4nWAR7M/QW8fokG0G+oY9yQRIzVa
 lzMEAyWEMpHGzzVFDi8ggMFUg8rVPsWHXdjB0EC2l3U6HssOvkYgfkrIXNYC0yjyGp
 4de30IjxPS9X4JBUq2+Ar1zi7TaFlO/GJuuGFiQD7QvGBMOOO2vOSU7PQVEFA7QsEN
 ziupyoPMzVeDK4E9yclqKKuRhnPJVH2OxtpEINbtzntBndXnmGSNO3y+hzMHsYm4AV
 hRe11by2NyauH++lr/YCuKWq8k71uM6NKbTXgrVBqXlscALDhHlEkuqtd1DbXq1tV8
 okMBMyxnv2vuA==
Message-ID: <sashiko-outbox-280697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] drm/etnaviv: Add an ioctl to read back the clock
 rate of jobs
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-9-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-9-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:44:03 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/etnaviv: leaked job_history refs on pending events in
  etnaviv_gpu_unbind()
- [Medium] drm/etnaviv: event_free() leaves stale job_history and fence
  pointers
- [Medium] drm/etnaviv: irq_handler() records detached jobs before hang
  recovery reset
--

commit f5d7898d8a6d6a062354d9a82d1ee0145421210b
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Add an ioctl to read back the clock rate of jobs

This commit adds a per-file, per-pipe ring buffer that records the
timestamps and core clock rate of completed GPU jobs, along with the
DRM_IOCTL_ETNAVIV_JOB_HISTORY ioctl to read those records from userspace.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 720057bb1377e..0f521cb59ebb4 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1301,6 +1303,7 @@ static void event_free(struct etnaviv_gpu *gpu, uns=
igned int event)
>  		dev_warn(gpu->dev, "event %u is already marked as free",
>  			 event);
>  	} else {
> +		etnaviv_job_history_put(gpu->event[event].job_history);
>  		clear_bit(event, gpu->event_bitmap);
>  		complete(&gpu->event_free);
>  	}

[Severity: Medium]
Can leaving gpu->event[event].job_history and gpu->event[event].fence
non-NULL here cause a use-after-free in irq_handler()?

During hang recovery, etnaviv_gpu_recover_hang() ignores -EBUSY from
etnaviv_hw_reset(), calls event_free() on active slots, and re-enables
interrupts without clearing VIVS_HI_INTR_ACKNOWLEDGE.  Once the canceled
job finishes and the DRM file closes, the etnaviv_job_history is freed.

If a latched or late interrupt for that slot fires before it is reused,
irq_handler() sees the stale fence pointer and calls etnaviv_event_record(),
dereferencing the freed job_history in hardirq context.  If the file is
still open, it instead records a bogus completion for a hung job.

Clearing gpu->event[event].job_history and gpu->event[event].fence to NULL
in event_free() prevents irq_handler() from using stale pointers.

[ ... ]

> @@ -1703,6 +1734,8 @@ static irqreturn_t irq_handler(int irq, void *data)
>  			 */
>  			if (fence_after(fence->seqno, gpu->completed_fence))
>  				gpu->completed_fence =3D fence->seqno;
> +			/* a reader that waited for the fence finds the record */
> +			etnaviv_event_record(&gpu->event[event], core_rate, now);
>  			dma_fence_signal_timestamp(fence, now);
> =20
>  			event_free(gpu, event);

[Severity: Medium]
Can irq_handler() record jobs that hang recovery has already detached for
cancellation or resubmission?

etnaviv_sched_timedout_job() calls drm_sched_stop() before
etnaviv_core_dump() and etnaviv_gpu_recover_hang(), leaving gpu->irq
enabled until etnaviv_gpu_recover_hang() calls disable_irq():

kworker                           <hardirq>
etnaviv_sched_timedout_job()
  drm_sched_stop()
    dma_fence_remove_callback()
  etnaviv_core_dump()
                                  irq_handler()
                                    etnaviv_event_record()  <-- stale record
  etnaviv_gpu_recover_hang()
    disable_irq()
  drm_sched_resubmit_jobs()

A timed-out guilty job later completed with -ECANCELED still gets a record,
violating the UAPI contract that hung jobs have no record.  An innocent job
that finishes in this window is resubmitted with the same out_fence_id and
emits a duplicate record that may have a different core_rate after reset.

[ ... ]

> @@ -1964,7 +1997,7 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
>  	gpu->drm =3D NULL;
>  	xa_destroy(&gpu->user_fences);
> =20
> -	gpu->core_rate =3D 0;
> +	WRITE_ONCE(gpu->core_rate, 0);
> =20
>  	mutex_unlock(&gpu->lock);
>  }

[Severity: Medium]
Does etnaviv_gpu_unbind() leak struct etnaviv_job_history references for
events that are still active in gpu->event_bitmap?

etnaviv_gpu_submit() takes a job_history reference per event slot that only
event_free() releases.  Because etnaviv_sched_ops has no cancel_job,
drm_sched_fini() leaves in-flight events undrained, and etnaviv_gpu_unbind()
tears down the GPU without freeing remaining bits in gpu->event_bitmap.

Each undrained event permanently leaks its roughly 14 KiB job_history
reference, and on rebind etnaviv_gpu_init() clears gpu->event_bitmap with
bitmap_zero() without putting them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D9
