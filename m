Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A201606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfrsavSw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD35810EAB7;
	Tue, 22 Dec 2026 09:41:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2D510EAB7;
 Tue, 22 Dec 2026 09:41:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3103B41B22;
 Tue, 22 Dec 2026 09:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0A81F000D9;
 Tue, 22 Dec 2026 09:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797932485;
 bh=phgOnFn2p1trW4nJYZF9N1FQo3Bw1M/E0t3SEbsosgs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XfrsavSwU2xWplK9+rIM+Mw2PW2OFGZaCIwUjfn6deS+K81DqjA49Yd1rGhN4Ev8T
 BkanNlSW1w/bHKIP7n0rzR7+LlqoBiqL+9xC6omEwxdT0R9JLMUUNe4JMZ9C0aVSRR
 eXcDKVR28bvatE0gFLdI2s/+NNPAD9KmAgjWB7zZqMU+hUQ64QDMXi8zwkn55aJX3q
 bGaOl3NjQSA/Q6OhUn6l1NMGYoLoi7/dONnJ2fz9C7xuCNrlZ8mgYxOCCgTsex1WIi
 04FrWSW9jbdqtN6Iz6S7NbPmrroA6kArwxtdZz/gicbElTl7FPw5ZdYxA8eP5b1YCJ
 DfwG0LDaMXrLA==
Message-ID: <sashiko-outbox-284080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/svm: Wait for unbind fence before unmapping pages
To: "Li Sheng" <wirsbf@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222092808.2602344-1-wirsbf@gmail.com>
References: <20261222092808.2602344-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 09:41:23 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: unconditional dma_fence_wait() stalls SVM unmap
  garbage collection
--

commit 24fcda1569399fc37bcef2226ecbc05e869d99b5
Author: Li Sheng <wirsbf@gmail.com>

drm/xe/svm: Wait for unbind fence before unmapping pages

This commit adds a dma_fence_wait() call in __xe_svm_garbage_collector()
on the fence returned by xe_vm_range_unbind() before calling
drm_gpusvm_unmap_pages().

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847f16b..34c84e9e264fb 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -327,6 +327,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *v=
m,
>  			drm_gpusvm_range_put(&range->base);
>  			return PTR_ERR(fence);
>  		}
> +		dma_fence_wait(fence, false);
>  		dma_fence_put(fence);
> =20
>  		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,

[Severity: Medium]
Does waiting unconditionally on the unbind fence serialize garbage
collection on the MMU_NOTIFY_UNMAP path?

On MMU_NOTIFY_UNMAP, xe_svm_invalidate() already waits for TLB
invalidation and unmaps the DMA pages, so drm_gpusvm_unmap_pages() is a
no-op.  Because xe_svm_range_notifier_event_begin() leaves
range->tile_present set, xe_vm_range_unbind() does not return a stub fence.

Instead, xe_vm_range_unbind() submits on the shared cpu_bind queue, and
ops_execute() includes the last TLB invalidation fence of every GT on
that queue in the returned fence.

xe_svm_garbage_collector() loops over all queued ranges under
vm->svm.garbage_collector.lock and down_read(&vm->lock), and runs
synchronously in __xe_svm_handle_pagefault().  Waiting here turns N
pipelined unbinds into N serialized stalls on concurrent GPU page faults.

Could the wait be limited to ranges that still have active DMA mappings,
such as those coming from xe_svm_unmap_address_range()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092808.2602=
344-1-wirsbf@gmail.com?part=3D1
