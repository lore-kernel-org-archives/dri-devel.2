Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B61606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt+WWyQb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82CE310E646;
	Tue,  8 Dec 2026 13:49:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 831F910E646;
 Tue,  8 Dec 2026 13:49:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF0E66020A;
 Tue,  8 Dec 2026 13:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C43B1F0092B;
 Tue,  8 Dec 2026 13:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737761;
 bh=YewM6gN2/NdHrUO9xkctwvrmDooxVZmsGzs7STMCdLQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Bt+WWyQbeVR1xdiES/B5bc9ppk8UX+gRooW5dGKAXwtiXVpNRNAMI+d1NpFqlJP9B
 lxJxaExjj3lGiLxs0n2pvWLF23Sh+X7kH8Vw1QsBx4jNcaMnyrlhLKoolb36VxoN4k
 5nis5gZ79Z37zPfHMsqvlzcf1M1Ay6ctL5UQ73ktzvIlnI83+ucB0NcpCENx9ixUhv
 RB9fHPjl9otC2VlAy3polVuEPN64ObF3LdgvSDtXaCR1rBY8qm4JM4KcoupI+uI91U
 03srZgrTYe+V0WimOobKeUIHFij9q2bgkWq8Gfh7Yj0/EScJfi0D29Nz11odTow+y/
 iveXN7kNNG3wA==
Message-ID: <sashiko-outbox-256670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915: fix slab UAF when unloading the module
To: "GuangFei Luo" <luogf2025@163.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208095737.1872-1-luogf2025@163.com>
References: <20261208095737.1872-1-luogf2025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:49:21 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: redundant rcu_barrier() in i915_vma_module_exit()
- [Low] drm/i915: invalid Fixes tag and comment contradicting
  i915_vma_free()
--

commit 02bcd065920625e96659390ec2d5d13eaf8b6fbe
Author: GuangFei Luo <luogf2025@163.com>

> drm/i915: fix slab UAF when unloading the module
>
> i915_vma_free() releases the vma with kfree_rcu(), so the release is
> deferred to an RCU callback.  i915_vma_module_exit() destroys the cache
> the vma was allocated from without waiting for those callbacks, so a
> pending callback can still free a vma into a cache which no longer
> exists.
>
> kmem_cache_destroy() does not cover this: it only waits for kvfree_rcu()
> objects and, under CONFIG_SLUB_RCU_DEBUG, for SLAB_TYPESAFE_BY_RCU
> slabs.  slab_vmas is neither, so the rcu_barrier() in
> kmem_cache_destroy() is never reached for it.
>
> The device release path does not reliably cover this either:
> i915_gem_drain_freed_objects() only calls rcu_barrier() while
> i915->mm.free_count is non-zero, so the grace period is not waited for
> when no object happens to be on the deferred free list.
>
> Wait for the pending RCU callbacks before destroying the cache.
>
> Fixes: 4cd3c5bdf167 ("i915/vma: use kfree_rcu to make sure vma are freed =
after a rcu grace period")
> Signed-off-by: GuangFei Luo <luogf2025@163.com>

[Severity: Low]
Does the commit message and Fixes tag match this tree?

Commit 4cd3c5bdf167 ("i915/vma: use kfree_rcu to make sure vma are freed
after a rcu grace period") is not an ancestor here, and i915_vma_free()
still frees VMAs synchronously with kmem_cache_free().  The new comment in
i915_vma_module_exit() also contradicts i915_vma_free() in the same file.

The device release path also does not skip the grace period when
i915->mm.free_count is zero: i915_driver_release() unconditionally calls
rcu_barrier() via i915_gem_drain_workqueue() and
intel_gt_driver_late_release_all().

> diff --git a/drivers/gpu/drm/i915/i915_vma.c b/drivers/gpu/drm/i915/i915_=
vma.c
> index 16782d8579a85..90721a951c879 100644
> --- a/drivers/gpu/drm/i915/i915_vma.c
> +++ b/drivers/gpu/drm/i915/i915_vma.c
> @@ -2309,6 +2309,14 @@ void i915_vma_make_purgeable(struct i915_vma *vma)
> =20
>  void i915_vma_module_exit(void)
>  {
> +	/*
> +	 * i915_vma_free() releases the vma from an RCU callback, which may
> +	 * still be pending when we get here.  kmem_cache_destroy() only knows
> +	 * about kvfree_rcu() and about SLAB_TYPESAFE_BY_RCU slabs, so it would
> +	 * free the cache while the callback still has to release the vma into
> +	 * it.  Wait for the pending callbacks to complete first.
> +	 */
> +	rcu_barrier();
>  	kmem_cache_destroy(slab_vmas);
>  }

[Severity: Medium]
Is this rcu_barrier() needed at all?

In include/linux/rcupdate.h, kfree_rcu() and kvfree_rcu() are identical
aliases expanding to kvfree_rcu_arg_2().  kmem_cache_destroy() already
calls kvfree_rcu_barrier_on_cache(s) unconditionally before shutting down
the cache:

mm/slab_common.c:kvfree_rcu_barrier_on_cache() {
	...
	if (cache_has_sheaves(s)) {
		cpus_read_lock();
		flush_rcu_sheaves_on_cache(s);
		cpus_read_unlock();
	}

	rcu_barrier();
	__kvfree_rcu_barrier();
}

Even if i915_vma_free() used kfree_rcu(), kmem_cache_destroy() already
drains pending callbacks for slab_vmas (and a standalone rcu_barrier()
would not flush RCU sheaves or batched queues on its own).

Adding rcu_barrier() here only forces a duplicate global RCU barrier on
module unload and documents the wrong slab/RCU contract, so this patch
can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208095737.1872=
-1-luogf2025@163.com?part=3D1
