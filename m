Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE0560F2742
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jfo39Zjy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1A6B10F899;
	Mon, 21 Dec 2026 17:29:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08F8010F891
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:29:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4D07454BA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:29:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986991F000D9;
 Mon, 21 Dec 2026 17:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797874169;
 bh=W7ud9P04YfLQvjxKEJlSwCewKXArS1pTSQ1l/mBNgGs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Jfo39ZjyYNOzJZ5lzzuEEwaeIOTvpE09wasB96pqSLgT4hMYiPegra5ltbZFGFIOw
 EKpBUe72Bvq0v7iTK+uHpVIaP+U8tvD8yBBBLR/HRsVjxeD8iXDbur2yRLy6C3E8YG
 7RxNcSaaZDCqRzIqHPhPszhmTBBZtFtyXBcwG9T4Yi8J//2H1UsvRLnMFr8/E40rdj
 ZswiOV0u0KxfLJxQXMkCIH04c3faqKu2AvEaGBrL6TVMPuo7gD+c0wBmgB3atR9kcW
 KQMMdFkXjAoPFXqNraZTammGlk3h2GVPNFmudAFhAUma8BoNTtXLHm39Bpq7A4dpbw
 xJmTyHLmsxT4w==
Message-ID: <sashiko-outbox-282066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] drm/xe: reference VM from PT BOs
To: "Sasha Levin" <sashal@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-9-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-9-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:29:29 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: workqueue self-deadlock on xe->ttm.wq in
  xe_ttm_bo_destroy()
--

commit fd7b814c2d7e013e0893bcba219a54c4889be1b0
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: reference VM from PT BOs

This commit extends VM reference counting in __xe_bo_create_locked() and
xe_ttm_bo_destroy() to page-table BOs (XE_BO_FLAG_PAGETABLE) so that the
shared VM dma-resv stays valid until all PT BOs are destroyed.

Link: https://patch.msgid.link/20260925201526.1355279-2-matthew.brost@intel=
.com

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 1813c8ab05009..111001bd1ae88 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1976,7 +1976,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_obj=
ect *ttm_bo)
>  		xe_drm_client_remove_bo(bo);
>  #endif
> =20
> -	if (bo->vm && xe_bo_is_user(bo))
> +	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
>  		xe_vm_put(bo->vm);
> =20
>  	if (bo->parent_obj)

[Severity: High]
Can calling xe_vm_put() here deadlock on xe->ttm.wq during driver
teardown?

With PT BOs holding a VM reference, the kernel migration VM and
transitively xe->drm stay alive until m->pt_bo and vm->pt_root[]->bo are
destroyed.  On an integrated GPU with init_on_free enabled,
ttm_bo_release() defers system-memory BO destruction onto xe->ttm.wq.

Because nothing flushes xe->ttm.wq before xe_device_destroy(), the
deferred work item can drop the final drm_device reference during PCI
unbind or rmmod xe:

teardown thread                    xe->ttm.wq kworker
devres_release_all()
  xe_migrate_fini()
    xe_bo_put(m->pt_bo)
      ttm_bo_release()
        queue_work(bdev->wq, ...)
    xe_vm_close_and_put(vm)
  devm_drm_dev_init_release()
    drm_dev_put(&xe->drm)
                                   ttm_bo_delayed_delete()
                                     ... -> xe_ttm_bo_destroy()
                                       xe_vm_put(bo->vm)
                                         drm_gpuvm_free()
                                           drm_dev_put(drm)
                                             xe_device_destroy()
                                               ttm_device_fini()
                                                 drain_workqueue(bdev->wq)
                                                   <-- self-deadlock

Draining bdev->wq from inside a work item running on bdev->wq hangs
teardown permanently.  Flushing xe->ttm.wq after xe_migrate_fini() and
before devm_drm_dev_init_release() would prevent the final drm_device
reference from dropping on bdev->wq.

Separately, xe_vm_put(bo->vm) runs before locking
xe->mem_access.vram_userfault.lock, so on any path where it drops the
final drm_device reference, xe is freed before that mutex_lock()
(use-after-free).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-9-sashal@kernel.org?part=3D1
