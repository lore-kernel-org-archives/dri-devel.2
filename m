Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D803606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEJJRKB6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AFF810E16E;
	Wed, 23 Dec 2026 06:43:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24D5810E16E;
 Wed, 23 Dec 2026 06:43:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2ED4F60202;
 Wed, 23 Dec 2026 06:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7E121F000D9;
 Wed, 23 Dec 2026 06:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798008179;
 bh=W5PiceIKWDfqqx2XBEn8U0qZEcisu+jlslzdPx8cO14=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LEJJRKB6Jx5f4V8vgQPMuOyHizyLaJdlWiVcx4U59Byj6GnhXl1A+72ylNuOsgPiP
 R/Ux7YvsIk8HjC8B57I171ZYtMUFAuTJ6+pNtC7UYo8Qk5NzTWFniK/7PL4On7fhLA
 jWfe043kWesWGcKDRyLHQlqjLbVOay2Fgm3baq7ooN3buw+M3a84GXyAWM22X+Kq3R
 Ka55m+uDvpkKA9ASP2sTlXV7SXBFAliWPrcvyaVVbs7/04DfxZzi5OP+oVt2ne7ckY
 QoOrwS6VKdaHc9J4axnIMUJwy87P27zMkgwWh6pNYfv0nvGRLDuevJa6QHgL0p9qZy
 o33dQDUKZLLBQ==
Message-ID: <sashiko-outbox-285657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
References: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:42:59 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: redundant xe_vm_invalidate_vma() after deferred TLB wait
--

commit 8c1af4dacdff6d1c14c594f8fa50971641c308f7
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

drm/xe/userptr: Wait for the deferred TLB invalidation before unmapping

This commit updates the concurrent fallback path in
xe_vma_userptr_do_inval() to wait for an in-flight deferred TLB
invalidation batch before unmapping the userptr pages.

> diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_user=
ptr.c
> index 39806ca9f54a7..f99e90a98578a 100644
> --- a/drivers/gpu/drm/xe/xe_userptr.c
> +++ b/drivers/gpu/drm/xe/xe_userptr.c
> @@ -166,6 +166,16 @@ xe_vma_userptr_do_inval(struct xe_vm *vm, struct xe_=
userptr_vma *uvma, bool is_d
>  			XE_WARN_ON(err);
>  			return &userptr->finish;
>  		}
> +		/*
> +		 * A concurrent invalidation owns userptr->finish. If it
> +		 * deferred its TLB wait, its PTE zap already marked the
> +		 * tiles invalidated, so xe_vm_invalidate_vma() below zaps
> +		 * nothing and submits no TLB invalidation. Wait for the
> +		 * deferred one here, or the pages would be unmapped while
> +		 * the GPU may still reach them through stale TLB entries.
> +		 */
> +		if (userptr->tlb_inval_submitted)
> +			xe_tlb_inval_batch_wait(&userptr->inval_batch);
>  		err =3D xe_vm_invalidate_vma(vma);
>  		XE_WARN_ON(err);
>  	}

[Severity: Low]
Should xe_vm_invalidate_vma(vma) be in an else branch when
userptr->tlb_inval_submitted is set?

When userptr->tlb_inval_submitted is true, the finish owner has already
zapped the PTEs and no userptr rebind can commit until its finish pass
completes, so xe_vm_invalidate_vma(vma) has nothing to zap.

Falling through after xe_tlb_inval_batch_wait() also widens a window for a
spurious WARN_ON_ONCE() under CONFIG_PROVE_LOCKING.  While the wait blocks
without xe_vm_resv(vm) held, a concurrent BO bind or unbind on the same VM
can run without notifier_lock and add an unsignaled fence:

CPU0                              CPU1
xe_vma_userptr_do_inval()
  dma_resv_wait_timeout(...)
  xe_tlb_inval_batch_wait(...)
                                  xe_pt_update_ops_run()
                                    dma_resv_add_fence(xe_vm_resv(vm), ...)
  xe_vm_invalidate_vma()
    xe_vm_invalidate_vma_submit()
      WARN_ON_ONCE(...)  <-- unsignaled BOOKKEEP fence

Guarding xe_vm_invalidate_vma(vma) with an else branch avoids both the
redundant invalidation call and this warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-userptr-tl=
b-wait-v1-1-57cd101144d6@gmail.com?part=3D1
