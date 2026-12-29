Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2394606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 05:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdBHlc0v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0741C10E037;
	Tue, 29 Dec 2026 05:00:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C96110E037
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 05:00:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A1A4601E3;
 Tue, 29 Dec 2026 05:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C397A1F000D9;
 Tue, 29 Dec 2026 05:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798520440;
 bh=UqeJIEtnVW+FiLZSJmKS+oFi1aBF6H/5YITnHAyODJQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FdBHlc0vfn5sxXWpDWU/YjjUM/a8lPCvSDngXSnNDP4mH11BK5xUVNxye5YgPOCyD
 M5F5Y/jPojt35E+Q9qUEGo4+ELWS63kZKVhal/iGEJzFuOQEiDGNhghcDzG3rVYsAT
 zvBj+MRtYcRQlgNzDDExbBXXttj/Em/vM0NYXsuo7dFbIzHEnn+FBxwj4uuighqGTg
 UtM55RjTorDdjcDsnl2XqRQh8vBlteJ2BTIURiX4SJm+86kg1RBCJTnHVx0ictwMMP
 0/Lnf+2k4ZnOdgmOnQW/6Z665YTIQpWOg7Rw1lvwiCTyoirCZ6X0rUbhIohBcSuBTt
 YlldEx1USlUuQ==
Message-ID: <sashiko-outbox-291166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in
 etnaviv_gpu_unbind()
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229044906.2618216-1-0xbeac@gmail.com>
References: <20261229044906.2618216-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 05:00:40 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/etnaviv: disable_irq() before suspend prevents GPU halt
  during unbind
--

commit 42e0a5ef7af3e3ed9695b5684223b5b798fb3384
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/etnaviv: disable IRQ before destroying workqueue in etnaviv_gpu_unbind()

This commit requests the GPU IRQ with IRQF_NO_AUTOEN, enables it in
etnaviv_gpu_bind(), and reorders etnaviv_gpu_unbind() to stop the
scheduler, disable the IRQ, and destroy the workqueue before suspending
the hardware.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 9faf528899225..9182ffc89575f 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1857,10 +1858,11 @@ static void etnaviv_gpu_unbind(struct device *dev=
, struct device *master,
> =20
>  	DBG("%s", dev_name(gpu->dev));
> =20
> -	destroy_workqueue(gpu->wq);
> -
>  	etnaviv_sched_fini(gpu);
> =20
> +	disable_irq(gpu->irq);
> +	destroy_workqueue(gpu->wq);
> +
>  	if (IS_ENABLED(CONFIG_PM)) {
>  		pm_runtime_get_sync(gpu->dev);
>  		pm_runtime_put_sync_suspend(gpu->dev);

[Severity: High]
Does calling disable_irq() here prevent in-flight GPU jobs from retiring,
stopping pm_runtime_put_sync_suspend() from halting the hardware before
gpu->buffer and gpu->mmu_context are torn down?

Because etnaviv_sched_ops has no .cancel_job callback, in-flight jobs keep
running after etnaviv_sched_fini().  Each job holds runtime PM references
from event_alloc() and credits in gpu->sched.credit_count that are only
released when irq_handler() runs event_free() and signals the job fence.

Disabling gpu->irq while jobs are active leaks those references and keeps
credit_count non-zero.  Worse, destroy_workqueue() drains any pending
sync_point_worker(), which calls etnaviv_gpu_start_fe() and restarts the
GPU front-end after interrupts are already masked.

Because the runtime PM usage count stays above zero (and
etnaviv_gpu_rpm_suspend() returns -EBUSY while credit_count is non-zero),
pm_runtime_put_sync_suspend() skips etnaviv_gpu_hw_suspend() and
etnaviv_gpu_clk_disable().

etnaviv_gpu_unbind() ignores that failure and immediately frees
gpu->buffer and tears down gpu->mmu_context and the global IOMMU state
while the GPU is still clocked and performing DMA against them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044906.2618=
216-1-0xbeac@gmail.com?part=3D1
