Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B12606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3aP0GfE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0877D10E586;
	Fri, 11 Dec 2026 07:30:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2F1E10E461;
 Fri, 11 Dec 2026 07:30:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F12D861249;
 Fri, 11 Dec 2026 07:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7DE1F0092B;
 Fri, 11 Dec 2026 07:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796974207;
 bh=H5Skw7jGF37E08m1a2WfAbIKnpoMbkY47rrgL62V13M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F3aP0GfE1wDfQYSs3BPa9I/fMdqZLvOCx/xNfuE0tf8ZhpHpAprJzXOwBmRNI5j5M
 IUjBPaASJIZuDqbMUerivRFqKd3b4gIqyIn26Hz39xLD2t8IUH9lw8w5oTEtctMZlA
 +QpilRriLHSyHTYl1+VEH1yKFTJ2I6eGn2lQD5/bzOcS+IAjeinVAeXTpaaL+np2J/
 NzV7F3gWLrIB2y1+ee2C9RJEl7rg0o9SNX4IvZu0HQAtlwk/dfRWwsSJUAmn8KYqNe
 gIKuhbcYApQvTIxu1D3Evi2zhOkm8JHukXTMQCXtLI7YGx+Rj8WBd3MjnMIkxa4yzH
 rD2zKcRmeT9qA==
Message-ID: <sashiko-outbox-262780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 26/29] drm/xe: Finalize defrag-IOVA copies with
 post-copy job
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-27-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-27-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:30:07 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: IOVA defrag finalize jobs lack RPM ref and
  suspend/FLR/shutdown drain
- [Low] drm/xe: stale kernel-doc header on __xe_bo_move_notify()
--

commit c4108707a140b49fcf0b3869ed949eca2996d255
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Finalize defrag-IOVA copies with post-copy job

This commit wires up end-to-end defragmentation for IOVA-mapped BOs by
copying changed pages into a temporary packed mapping and scheduling a
post-copy finalize job to transfer the old IOVA reservation and relink the
new pages.  It also updates xe_bo_trigger_rebind() to skip eviction marking
for dma-fence VMs on IOVA defrag and waits on kernel fences before
unmapping pinned BOs.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 0ed7bc97b25c0..b078fff32e44a 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1200,6 +1317,158 @@ static void xe_tt_iova_transfer(struct xe_device =
*xe,
>  	old_tt->use_iova =3D false;
>  }
> =20
> +static struct dma_fence *
> +xe_bo_defrag_iova_copy(struct xe_device *xe, struct xe_migrate *migrate,
> +		       struct xe_bo *bo, struct ttm_resource *old_mem,
> +		       struct ttm_resource *new_mem, struct ttm_tt *old_tt,
> +		       bool handle_system_ccs)
> +{

[ ... ]

> +	drm_sched_job_arm(&job->dep.drm);
> +	fence =3D dma_fence_get(&job->dep.drm.s_fence->finished);
> +	drm_sched_entity_push_job(&job->dep.drm);
> +
> +	dma_fence_put(copy_fence);
> +
> +	return fence;

[Severity: Medium]
Can xe_iova_defrag_job_run() execute IOMMU operations after the device
enters suspend, FLR, shutdown, or runtime D3?

xe_bo_defrag_suspend() only waits on xe_tile_migrate_wait() and returns
without waiting for queued finalize jobs or draining
xe->mem.defrag.iova_wq, which is created without WQ_FREEZABLE.  Signaling
copy_fence is what unblocks the finalize job, so xe_device_suspend() and
xe_device_shutdown() can proceed while xe_iova_defrag_job_run() is still
pending or running:

CPU0 (suspend / FLR)              kworker (xe-iova-defrag-wq)
xe_device_suspend()
  xe_bo_defrag_suspend()
    xe_tile_migrate_wait()
      /* copy_fence signals */
  ... /* enters D3 / FLR */
                                  xe_iova_defrag_job_run()
                                    dma_iova_destroy()  <-- device in D3/FLR

In addition, xe_bo_defrag_iova_copy() does not hold a runtime PM reference
for xe_iova_defrag_job across to xe_iova_defrag_job_free(), and
xe_bo_defrag() drops its reference immediately after submission.  Once
copy_fence completes, runtime suspend can move the device into D3hot/D3cold
while the finalize job is still queued.

On PCIe ATS-enabled IOMMUs, dma_iova_destroy() and dma_iova_unlink() issue
Device-TLB invalidations to a powered-off or resetting endpoint, causing
invalidation timeouts and CPU stalls; even without ATS, IOMMU page tables
are mutated after device quiescence.  Should xe_bo_defrag_iova_copy() take
a runtime PM reference released in xe_iova_defrag_job_free(), and
xe_bo_defrag_suspend() wait for pending finalize jobs and flush
xe->mem.defrag.iova_wq?

[ ... ]

> @@ -1698,8 +1996,9 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_obje=
ct *ttm_bo,
>   * Return: 0 on success, -EINTR or -ERESTARTSYS if interrupted in fault =
mode,
>   * negative error code on error.
>   */
> -static int xe_bo_move_notify(struct xe_bo *bo,
> -			     const struct ttm_operation_ctx *ctx)
> +static int __xe_bo_move_notify(struct xe_bo *bo,
> +			       const struct ttm_operation_ctx *ctx,
> +			       bool defrag_iova)

[Severity: Low]
The kernel-doc comment above __xe_bo_move_notify() still names
xe_bo_move_notify and omits @defrag_iova, which will trigger kernel-doc
warnings under W=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D26
