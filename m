Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF7606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kM+Tlbps
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8C2510E3B0;
	Fri,  1 Jan 2027 14:16:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FD4A10E4F3
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 14:16:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3332140867;
 Fri,  1 Jan 2027 14:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043731F000C4;
 Fri,  1 Jan 2027 14:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798813006;
 bh=NRJj1qQ5IFiK72gBxwI0PWd5QoSZ8XljSk5SIllbpeY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kM+TlbpsGNT/CNhERbbwKm6SPfrv7roVeQi2xDnuCMtsmPTWbNoDCwkOdRR5IdasH
 sFsimTQXmlMfYO2rJiyLxfDWSlfEUcG2PYmMfA7BpH8UotxaJ1a+wT09w1nqwZOxA+
 VDKZhY3bqG6MzSOLfjyM06O3TRi/RkP4nYqMZW+D0E9foj1AXRALB+nyiavu1seNkJ
 tePrC41aEp+X41xWkm8sq00+PVj1NuriK/3KYqG7blYdPsTQuWAT72JhsJztDy8fHn
 X9yPBPwwFSAKr2QC9QZuHZihwC66eLTSL7gQeKDQaKuogkmBUfNTKAiDk1EturBzjo
 dkspX11vHGIgw==
Message-ID: <sashiko-outbox-294762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/etnaviv: flush the texture TLB on MMUv1
To: "Sam Ravnborg" <sam@ravnborg.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101134641.GA383686@ravnborg.org>
References: <20270101134641.GA383686@ravnborg.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 14:16:45 +0000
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
- [High] drm/etnaviv: out-of-band CPU MMIO TX TLB flush races with
  in-flight GPU jobs
--

commit d8e07f4fa1df170678b58b5509bf951e7291dcfa
Author: Sam Ravnborg <sam@ravnborg.org>

drm/etnaviv: flush the texture TLB on MMUv1

This commit adds etnaviv_iommuv1_flush_tx() to rewrite the
VIVS_MC_MMU_TX_PAGE_TABLE register via MMIO whenever etnaviv_buffer_queue()
emits an MMUv1 flush in the command stream.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c b/drivers/gpu/drm/e=
tnaviv/etnaviv_buffer.c
> index 99c91a9eecf1f..051a75bc2e783 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
> @@ -352,6 +352,7 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u3=
2 exec_state,
>  					       VIVS_GL_FLUSH_MMU_FLUSH_UNK2 |
>  					       VIVS_GL_FLUSH_MMU_FLUSH_PEMMU |
>  					       VIVS_GL_FLUSH_MMU_FLUSH_UNK4);
> +				etnaviv_iommuv1_flush_tx(gpu);
>  			} else {
>  				u32 flush =3D VIVS_MMUv2_CONFIGURATION_MODE_MASK |
>  					    VIVS_MMUv2_CONFIGURATION_FLUSH_FLUSH;
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_iommu.c b/drivers/gpu/drm/et=
naviv/etnaviv_iommu.c
> index 38377b2065b7e..fc166a16dd503 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_iommu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_iommu.c
> @@ -113,6 +113,18 @@ static void etnaviv_iommuv1_restore(struct etnaviv_g=
pu *gpu,
>  	gpu_write(gpu, VIVS_MC_MMU_RA_PAGE_TABLE, pgtable);
>  }
> =20
> +/*
> + * The MMU flush in the command stream does not always reach the TLB of =
the
> + * texture unit. Writing the page table address does flush it.
> + * The address stays the same, so this is fine while the GPU is busy with
> + * an earlier job.
> + */
> +void etnaviv_iommuv1_flush_tx(struct etnaviv_gpu *gpu)
> +{
> +	u32 pgtable =3D (u32)to_v1_context(gpu->mmu_context)->pgtable_dma;
> +
> +	gpu_write(gpu, VIVS_MC_MMU_TX_PAGE_TABLE, pgtable);
> +}

[Severity: High]
Is it safe to write VIVS_MC_MMU_TX_PAGE_TABLE via MMIO in
etnaviv_buffer_queue() while earlier jobs are still executing on the GPU?

Because etnaviv_hw_jobs_limit defaults to 4, etnaviv_buffer_queue() runs on
the CPU while up to 3 earlier jobs are still queued or active on the GPU,
and before etnaviv_buffer_replace_wait() links the new job into the ring:

CPU                               GPU
---                               ---
etnaviv_buffer_queue(job N)
  CMD_LOAD_STATE(FLUSH_MMU)
  etnaviv_iommuv1_flush_tx()
    gpu_write(TX_PAGE_TABLE)      job N-1 TX active  <-- out-of-order flush
  etnaviv_buffer_replace_wait()
                                  job N-1 refills TX TLB
                                  job N starts

Previously, VIVS_MC_MMU_*_PAGE_TABLE registers were written only in
etnaviv_iommuv1_restore() while the front-end was stopped, and
etnaviv_iommuv1_context_alloc() notes that MMUv1 page-table updates require
a stop-the-world operation.

Triggering an asynchronous TX TLB invalidation over MMIO while an earlier
job's texture unit is active risks translation faults or hangs on untested
MMUv1 revisions (etnaviv_gpu_enable_mlcg() disables TX clock gating on
GC2000 r5108, while most other MMUv1 GPUs leave it enabled).

Even when the hardware tolerates the mid-flight write, flushing at CPU
enqueue time causes mid-render TX TLB misses on the running job and allows
it to refill stale TX TLB entries before job N begins.

etnaviv_iommuv1_flush_tx() also runs unconditionally on 2D-only and VG-only
MMUv1 cores without a TX unit and on ETNA_PIPE_2D submissions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101134641.GA38=
3686@ravnborg.org?part=3D1
