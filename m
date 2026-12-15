Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88BF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCA6TZk9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 336BA10FD8D;
	Tue, 15 Dec 2026 10:55:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98CFA10FD8D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:55:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8156543BCC;
 Tue, 15 Dec 2026 10:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C33B1F00936;
 Tue, 15 Dec 2026 10:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332118;
 bh=ArVbXjq1meN3pT+1ukDhJ5x+1g4aXy2NbKo8MAsp7EE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hCA6TZk9Lh7t8nYDKbinjBYjwyMBERFN49Nnw3FuU/6FCFBUxyxsrL9LhduUUxCrI
 vqzhWUdcketepb8/G3xiZRoJK2XfsE5u2JRwnJjIQdEeTPlqdd3spjgrAk8j5rlITh
 aCyYluj7ArdO5xeYCweub9r/H2Aodv1bXo/+sDXi8GNT+bJ0bnUZHXy9MShoLCzx/q
 C96vSY9NHDRpzKSIIeAqK57+TeYl0cOhhDN67axp/iD68sUj6Y6NXPYBvbtVh2FPfR
 XfEVCxpKkZcQxyHwkv4UVCoGw4zgdLx2jMlfAdIVUkHZvguWtzLDbKLAOBYL99zbvx
 o9RbtnpVGboOQ==
Message-ID: <sashiko-outbox-270433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/15] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-6-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-6-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:55:17 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] accel/rocket: UAF and ABA reuse on unreferenced
  core->attached_domain
- [High] accel/rocket: stale core->attached_domain on
  iommu_attach_group() error
- [Medium] accel/rocket: rocket_core_fini() detaches IOMMU while job/IRQ
  active
- [Medium] accel/rocket: redundant rk_iommu handshakes after runtime
  autosuspend
- [Medium] accel/rocket: idle attached cores cause IRQ-off IOTLB zaps on
  BO unmap
- [Low] accel/rocket: unused rocket_drv.h include added to rocket_core.c
--

commit 088faea7453dcf810d3a2d2c2c61f75702f5f3c3
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This patch caches the currently attached IOMMU domain on each rocket_core
so consecutive jobs in the same VM reuse it instead of detaching and
re-attaching per job, detaching only on domain switch, core reset, or core
teardown.

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 336354524ab36..c8cbb96e06741 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -13,6 +13,7 @@
>  #include <linux/reset.h>
> =20
>  #include "rocket_core.h"
> +#include "rocket_drv.h"
>  #include "rocket_job.h"

[Severity: Low]
Is rocket_drv.h used in this file?  None of its declarations are
referenced in rocket_core.c, unless rocket_core_fini() is updated to drop a
rocket_vm reference as noted below.

> @@ -116,9 +117,19 @@ void rocket_core_fini(struct rocket_core *core)
>  {
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);
> +
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);
> +
> +	if (core->attached_domain) {
> +		iommu_detach_group(NULL, core->iommu_group);
> +		core->attached_domain =3D NULL;
> +	}
>  	iommu_group_put(core->iommu_group);
>  	core->iommu_group =3D NULL;
> -	rocket_job_fini(core);
>  }

[Severity: Medium]
Can rocket_core_fini() detach the IOMMU while a job and its IRQ are still
active?

rocket_job_fini() only stops the scheduler workqueues and reset work; it
does not abort core->in_flight_job, reset the core, or synchronize the
devm-managed core->irq.  On a platform unbind with a job in flight,
iommu_detach_group() can disable paging mid-DMA or stall-timeout rk_iommu.

A concurrent rocket_job_handle_irq() can also submit the next task of a
multi-task job after detach, or call pm_runtime_put_autosuspend() after
pm_runtime_disable() has already run.

Masking interrupts, synchronizing core->irq, clearing core->in_flight_job
under core->job_lock, and resetting the core before detaching the IOMMU
and disabling runtime PM would avoid these races.

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index db5f9a8a038a4..5a600bec2a64c 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -68,6 +68,7 @@ struct rocket_core {
>  	struct reset_control_bulk_data resets[2];
> =20
>  	struct iommu_group *iommu_group;
> +	struct iommu_domain *attached_domain;

[Severity: Critical]
Does storing a raw iommu_domain pointer here cause a use-after-free when a
client closes its file descriptor?

vm->domain is owned by the kref-counted struct rocket_vm and freed by
rocket_vm_destroy() -> iommu_domain_free() once the file, its BOs, and its
jobs drop their references.  With per-job detach removed, closing the fd
after a job completes frees rk_domain and its page tables while
core->iommu_group is still attached, tripping
WARN_ON(!list_empty(&rk_domain->iommus)) in rk_iommu_domain_free().

A subsequent pm_runtime_resume_and_get() -> rk_iommu_resume() ->
rk_iommu_enable() then dereferences the freed rk_domain->dt_dma, and the
next iommu_detach_group() corrupts freed slab memory in
rk_iommu_identity_attach().  Comparing raw pointers is also vulnerable to
ABA reuse if a new client allocates rk_domain at the same address, causing
rocket_job_run() to skip re-attaching.

Holding a kref-counted struct rocket_vm * reference on rocket_core across
the attached window and calling rocket_vm_put() after iommu_detach_group()
would keep the domain alive.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 10ed897254bf4..ccd46ad59bb91 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_s=
ched_job *sched_job)
>  	if (ret < 0)
>  		goto err_put_fences;
> =20
> -	ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> -	if (ret < 0)
> -		goto err_put_pm;
> +	/*
> +	 * Attach the job's IOMMU domain only when it differs from the one
> +	 * already attached. Re-attaching per job toggles the rk_iommu
> +	 * stall/reset handshake on an idle NPU MMU, which is slow and
> +	 * noisy; keep the domain attached across jobs instead.
> +	 */
> +	if (core->attached_domain !=3D job->vm->domain) {
> +		if (core->attached_domain)
> +			iommu_detach_group(NULL, core->iommu_group);
> +
> +		ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> +		if (ret < 0)
> +			goto err_put_pm;

[Severity: High]
Does this leave core->attached_domain stale if iommu_attach_group() fails?

iommu_detach_group() switches the group to rk_identity_domain with paging
disabled, and a failed iommu_attach_group() does not re-attach the old
domain.  Because core->attached_domain still holds the old domain on
err_put_pm, a later job for that domain skips iommu_attach_group() and
runs DMA with IOMMU paging disabled.

Clearing core->attached_domain to NULL immediately after
iommu_detach_group() keeps the cached state in sync.

> +
> +		core->attached_domain =3D job->vm->domain;
> +	}

[Severity: Medium]
Can switching domains after pm_runtime_resume_and_get() trigger redundant
rk_iommu handshakes after autosuspend?

Because core->dev is linked to iommu->dev via DL_FLAG_PM_RUNTIME, resuming
an autosuspended core for a different client first runs rk_iommu_resume()
-> rk_iommu_enable() for the stale attached domain.  The domain switch
then runs rk_iommu_disable() on detach followed by a second
rk_iommu_enable() for the new domain.

Since rk_iommu_identity_attach() and rk_iommu_attach_device() only touch
hardware when the IOMMU is runtime-active, switching domains before
pm_runtime_resume_and_get() (or detaching on runtime suspend) avoids the
two extra handshakes.

> @@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core =
*core)
>  				return;
>  			}
> =20
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job =3D NULL;

[Severity: Medium]
Does keeping idle cores attached during the 50 ms autosuspend window
regress BO unmap latency and IRQ-off time?

While an idle core stays linked in rk_domain->iommus and runtime-active,
rocket_gem_bo_free() -> iommu_unmap() runs rk_iommu_zap_iova() with local
IRQs disabled, writing RK_MMU_ZAP_ONE_LINE once per 4-KiB page per MMU
bank (up to 4096 MMIO writes per 4 MiB chunk on RK3588).

BO creation in rocket_ioctl_create_bo() similarly zaps all attached active
idle cores under dt_lock and iommus_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D5
