Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09535606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FWwda1CM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C4C21125C3;
	Wed, 16 Dec 2026 09:00:02 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ADDF1125C3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797411594;
 bh=G9SwD4rItPeRHnckEDP2w+ZLYgY+aa7ofzTXoXPj+/Y=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=FWwda1CMr3NqyljP29fw4J+WduzZqUFMtM4cNxlLZRTjQFdl/c1gXJu430q1CwK2R
 Z6U/Awp3ldJX7Sp+sC95OD+ig3R5ZhwLBaQxnDRCOXueCn20cpMmPj/krnGJMlVZGm
 sBybz+Mexvjph3ArpBtGkzrMqppMIaOHUkOExPl1LMSj3BQGuaMlVDiu7chKoy+vg4
 mB/R4oNS9naRfxtWl09/ZGD0XIjCYlAV3owcGITgb/you0iXQMMBNAAdeieGo3eepX
 JZJkRi+eY9NlzY6U1XoawlLiEBEo5i35t1EGPAix8chkbHv1qcn14zoWlHJU3F0G2O
 Haz3MmB5/vj3g==
Received: from fedora-25.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C92DE17E0223;
 Wed, 16 Dec 2026 09:59:53 +0100 (CET)
Date: Wed, 16 Dec 2026 09:59:48 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Dracen W <dracen1111@gmail.com>
Cc: Steven Price <steven.price@arm.com>, =?UTF-8?B?QWRyacOhbg==?= Larumbe
 <adrian.larumbe@collabora.com>, Rob Herring <robh@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline
 syncobj support
Message-ID: <20261216095948.2df4d8e0@fedora-25.home>
In-Reply-To: <20261216052702.79263-1-dracen1111@gmail.com>
References: <20261216052702.79263-1-dracen1111@gmail.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dracen,

First of all, thanks for this contribution.

On Wed, 16 Dec 2026 13:27:00 +0800
Dracen W <dracen1111@gmail.com> wrote:

> Panfrost's existing DRM_IOCTL_PANFROST_SUBMIT interface only takes an
> array of binary wait syncobj handles and a single binary out_sync
> handle, so userspace cannot submit jobs with 64-bit timeline syncobj
> wait or signal points directly.  As a result, panfrost has remained
> without DRIVER_SYNCOBJ_TIMELINE and Mesa panvk on JM GPUs (arch < 10)
> currently masks out VK_SYNC_FEATURE_TIMELINE and emulates timeline
> semaphores in userspace, while Wayland explicit sync
> (wp_linux_drm_syncobj_v1) also benefits from native kernel timeline
> syncobj support.
> 
> This RFC proposes a minimal, incremental DRM_IOCTL_PANFROST_SUBMIT2
> UAPI modeled after drm/panthor's extensible sync_op design:
> 
> - Patch 1 factors out BO lookup (panfrost_lookup_bos()) and job
>   allocation/initialization (panfrost_job_create()) from
>   panfrost_ioctl_submit() with no functional change to legacy SUBMIT.
> - Patch 2 adds DRM_IOCTL_PANFROST_SUBMIT2 (0x0e), struct
>   drm_panfrost_sync_op (16 bytes, stride-extensible via
>   copy_struct_from_user()), and struct drm_panfrost_submit2 (48 bytes,
>   reusing panfrost 1.5's jm_ctx_handle), unwraps container wait fences
>   via dma_fence_unwrap_for_each() to preserve drm_sched deduplication
>   and pipelining, pre-allocates dma_fence_chain nodes before
>   panfrost_job_push(), bumps driver minor 1.7 -> 1.8, and advertises
>   DRIVER_SYNCOBJ_TIMELINE.

Unfortunately, timeline syncobj is just one of the KMD features we'd
need to make panvk(JM) on par with panvk(CSF). To achieve that, Adrian
has recently been working on a panfrost 2.0 uAPI [1] (still WIP) that
would resemble the panthor uAPI with:

- VM_BIND support so userspace can manage VAs
- [not implemented yet] async VM_BIND to support vkQueueBindSparse()
- a new submit ioctl embracing the explicit sync model that recent
  drivers have adopted. That is, no more BO passing, and any number of
  sync out/in objects
- [not implemented yet] a submit ioctl allowing us to submit multiple
  jobs across the fragment/vertex-compute queues so we don't need a
  gazillion SUBMITs on a single vkQueueSubmit()
- [not implemented yet] long term, we also probably want transparent
  reclaim to replace MADVISE [not]

The reason it's taken us so long is that we want to make sure contexts
using the 1.x uAPI can cohabit with contexts using the 2.x one, and for
this to be possible, we need some sort of glue to express some of the
1.x features/submission-model in term of 2.x.

Also, another long term goal we have is to somehow consolidate some
aspects of the code into a common lib that panthor/panfrost would use.
VM and BO handling seems like perfect candidate for instance. The way
we prepare a batch submission in panfrost 2.x and panthor is also
to look similar, some we can provide helpers to simplify things.

> 
> Relationship to the 2021 batch-submit series & RFC questions
> ------------------------------------------------------------
> 
> This builds on the motivation of Boris Brezillon's earlier 2021 series
> [1], where submit queues (4/7) have since been superseded upstream by
> panfrost 1.5's JM_CTX_{CREATE,DESTROY} ioctls.  Rather than bundling
> multiple large UAPI changes at once, this RFC intentionally keeps the
> scope focused on timeline syncobj submission while keeping the struct
> extensible (sync_op_stride + reserved flags).
> 
> Before sending a non-RFC v1, feedback on two UAPI questions would be
> very welcome:
> 
> 1. Is a minimal single-job SUBMIT2 ioctl (reusing jm_ctx_handle and
>    panfrost's existing BO handle list) preferred for JM panfrost, or
>    would maintainers prefer per-BO access flags (READ / WRITE /
>    NO_IMPLICIT_SYNC) and/or multi-job batching folded into SUBMIT2 so
>    we do not need another submit ioctl later?
> 2. Is bumping minor 1.7 -> 1.8 and gating Mesa panvk native timeline
>    support on driver version >= 1.8 the preferred discovery mechanism?
>    (Note: if another pending series claims 1.8 first, this can rebase
>    to 1.9.)

I realize that the scope of this patchset is smaller than what Adrian
is working on, which in some way is good, and if is wasn't introducing
a SUBMIT2 ioctl, I guess I wouldn't be opposed to the idea. But adding a
SUBMIT2 that only partially covers our final goal means we'd need to
introduce SUBMIT3 later on while still maintaining support for SUBMIT2,
and that just feels unnecessary maintenance burden if we all agree that
the panthor submission/VM model is what we want to aim for.

Maybe you and Adrian can team up to finish/stabilize the panthor 2.0
thing he's been working on instead.

Regards,

Boris

[1]https://gitlab.collabora.com/alarumbe/drm-misc/-/commits/panfrost-vmbind-heaps
