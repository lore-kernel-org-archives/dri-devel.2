Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6925F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbCi9CpU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C69D710E8B0;
	Mon, 21 Dec 2026 09:33:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF0FB10E8F8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B4F6445C8;
 Mon, 21 Dec 2026 09:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DB491F000D9;
 Mon, 21 Dec 2026 09:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845583;
 bh=jkf8e0FX5c3z2K+4Zlnd1ZRUBT7o/t5robqtccz27s0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fbCi9CpUMPCCjM9UOR29wfuVn6AoNcvQNU5IKmksR7rvjL7ShnTz8lMC2tFABX4FE
 wzhhM2xNhtDa3KyItAHK+DsOG8XUJL6twOiPUEtZHb55kKi2xT68zeJlyJWhEQcqFo
 PwegwlCwKOmDhnV9Sgoi9l33WmYyVgzvVG/qkAPbFoRBVt4sARtUSGhRRysWsWBtq7
 3F9fhgiFomtCANEhR/N/5lkjFw0P6azL6qyMaqdDrwDH6fBnurY2C+8G+RK/YzbUT/
 rbYgd3h0FHetflzsa+L1lBrrSj/9dMjNTtLi6IcLoHFBK5jYrOA+oJA39j2Jv4AtTq
 eFybdwrtUHuyg==
Message-ID: <sashiko-outbox-281344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] drm/msm/a6xx: free the preemption buffers on
 destroy
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-7-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-7-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:33:02 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/a6xx: a6xx_destroy() frees preemption BOs before
  stopping worker/IRQ
- [Medium] drm/msm/a6xx: a6xx_preempt_fini() frees BOs before runtime PM
  disable
--

commit 26255ca3cbc159055742cca3e03a8455a6ceb6f8
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/a6xx: free the preemption buffers on destroy

This patch updates a6xx_preempt_fini() to also free and clear
preempt_smmu_bo[] and preempt_postamble_bo, and calls it from a6xx_destroy()
before adreno_gpu_cleanup().

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 6dc8a36d70487..386913a6cbab2 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -2396,6 +2396,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> =20
>  	a6xx_ucode_unload(gpu);
> =20
> +	a6xx_preempt_fini(gpu);
> +
>  	a6xx_llc_slices_destroy(a6xx_gpu);
> =20
>  	adreno_gpu_cleanup(adreno_gpu);

[Severity: Medium]
Does calling a6xx_preempt_fini() before adreno_gpu_cleanup() free the
preemption buffers while gpu->worker, drm_sched, and gpu->irq can still use
them?

In adreno_unbind(), adreno_system_suspend() only waits 1000 ms for
active_submits to drain (shorter than the 10000 ms preempt_timer).  On
timeout it returns -EBUSY, resumes the ring schedulers, and skips
pm_runtime_force_suspend(), while adreno_unbind() still proceeds into
a6xx_destroy().

CPU0                                CPU1
adreno_unbind()
  adreno_system_suspend() -> -EBUSY
    resume_scheduler(gpu)
  a6xx_destroy()
    a6xx_preempt_fini()
      msm_gem_kernel_put(...)
      preempt_bo[i] =3D NULL
                                    recover_worker()
                                      a6xx_recover() -> ...
                                        a6xx_preempt_hw_init()
                                          write preempt[i]
                                            <-- use-after-free
    adreno_gpu_cleanup()
      msm_gpu_cleanup()
        kthread_destroy_worker()

Concurrent recover_worker() or preemption IRQ paths can write through the
unmapped preempt[] / preempt_smmu[] / preempt_postamble_ptr pointers or
program unpinned IOVAs into hardware.  Stopping the worker, schedulers, and
GPU IRQ before calling a6xx_preempt_fini() would avoid this race.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/=
msm/adreno/a6xx_preempt.c
> index 1ce224a347cc2..180a1bef4258b 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> @@ -368,8 +368,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
>  	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
>  	int i;
> =20
> -	for (i =3D 0; i < gpu->nr_rings; i++)
> +	for (i =3D 0; i < gpu->nr_rings; i++) {
>  		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
> +		a6xx_gpu->preempt_bo[i] =3D NULL;
> +		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
> +		a6xx_gpu->preempt_smmu_bo[i] =3D NULL;
> +	}
> +
> +	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
> +	a6xx_gpu->preempt_postamble_bo =3D NULL;
>  }
> =20
>  void a6xx_preempt_init(struct msm_gpu *gpu)

[Severity: Medium]
Can clearing preempt_bo[] here trigger a NULL pointer dereference in
a6xx_preempt_record_reset() when adreno_gpu_cleanup() disables runtime PM?

If adreno_system_suspend() times out with -EBUSY during adreno_unbind() and
the in-flight submit then retires, runtime PM stays enabled with usage_count
at zero.  When adreno_gpu_cleanup() later calls
pm_runtime_dont_use_autosuspend() before pm_runtime_disable(), it
synchronously invokes adreno_runtime_suspend() -> a6xx_gmu_pm_suspend() ->
a6xx_preempt_record_reset():

drivers/gpu/drm/msm/adreno/a6xx_preempt.c:a6xx_preempt_record_reset() {
    ...
	if (gpu->nr_rings =3D=3D 1)
		return;

	for (i =3D 0; i < gpu->nr_rings; i++)
		memset(a6xx_gpu->preempt[i], 0, a6xx_gpu->preempt_bo[i]->size);
}

Because a6xx_preempt_fini() leaves gpu->nr_rings unchanged and
a6xx_gpu->preempt[i] dangling while setting preempt_bo[i] to NULL, this
dereferences a NULL pointer and writes to the unmapped buffer.

a6xx_preempt_fini() also does not cancel a6xx_gpu->preempt_timer with
timer_delete_sync(), leaving the timer able to fire after the preemption
buffers have been freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D7
