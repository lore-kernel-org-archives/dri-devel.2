Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8347C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIU064A2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7FFD10E2EF;
	Wed, 16 Dec 2026 05:40:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3D4010E2EF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:40:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C6EB449C5;
 Wed, 16 Dec 2026 05:40:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6471F01562;
 Wed, 16 Dec 2026 05:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399626;
 bh=06qBmD7iY6ofkBpVHARNF1h5hU6eLsx8yLqG7G9gQII=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UIU064A2Unvpy746wNs9ShXkT3wYa+GRQjNprAfbhiXgKI29Zw4Du0BZX0M71fq+1
 mB+4PgJROQ/haiqRTNIXBqEfWqDSYRRcGCe37KiMbdbNz0rUMyzC7xDkIE/dHG8MM+
 IoXRAY+zakAem4hEri6/jJUNRLxGmYmPzh82ejVTqb8+IWTWypeToAw1p34PzQ5M6v
 B0/ZSEnJYtTqMZ42SgvQGI2yoRhDK6aNQ4nVMpnP+otKIP0GLbh6PbHnVqIEZuV6Fd
 PXO2Zf6zFiog+E9D432n3m9XYkKb/+k84HkgwwfMWLX8TscAuZy50jDKGWr4+8jt6e
 JLdUd282DwznA==
Message-ID: <sashiko-outbox-272187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise
 DRIVER_SYNCOBJ_TIMELINE
To: "Dracen W" <dracen1111@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216052702.79263-3-dracen1111@gmail.com>
References: <20261216052702.79263-1-dracen1111@gmail.com>
 <20261216052702.79263-3-dracen1111@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:40:26 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/panfrost: unbounded sync_op_count triggers kvmalloc
  WARN_ON_ONCE and OOM
- [High] drm/panfrost: unbounded sync_op_count causes CPU soft lockup
  and O(N^2) walk
- [Medium] drm/panfrost: leaked iter.chain dma_fence ref in
  panfrost_add_sync_deps()
--

commit 8ff26cc3607c5389b23dfb2840807a4b33c7f76a
Author: Dracen W <dracen1111@gmail.com>

drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE

This commit adds the DRM_IOCTL_PANFROST_SUBMIT2 ioctl with binary and
timeline syncobj support, bumps the driver minor version to 1.8, and
advertises DRIVER_SYNCOBJ_TIMELINE.

> diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/pa=
nfrost/panfrost_drv.c
> index 8ea0e6aa7bc8e..406ba2da663c5 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_drv.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_drv.c

[ ... ]

> @@ -399,6 +413,334 @@ static int panfrost_ioctl_submit(struct drm_device =
*dev, void *data,

[ ... ]

> +static struct drm_panfrost_sync_op *
> +panfrost_copy_sync_ops(u64 user_ptr, u32 count, u32 stride)
> +{
> +	struct drm_panfrost_sync_op *ops;
> +	u8 __user *in_ptr;
> +	size_t total_user_bytes;
> +	int ret =3D 0;
> +
> +	if (!count)
> +		return NULL;
> +
> +	if (stride < sizeof(*ops) || stride > SZ_4K)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (check_mul_overflow((size_t)count, (size_t)stride,
> +			       &total_user_bytes))
> +		return ERR_PTR(-EFAULT);
> +
> +	if (stride !=3D sizeof(*ops)) {
> +		uintptr_t end;
> +
> +		if (check_add_overflow((uintptr_t)user_ptr, total_user_bytes,
> +				       &end))
> +			return ERR_PTR(-EFAULT);
> +	}
> +
> +	ops =3D kvmalloc_objs(*ops, count);
> +	if (!ops)
> +		return ERR_PTR(-ENOMEM);

[Severity: High]
Can an unprivileged user trigger the INT_MAX WARN_ON_ONCE in
__kvmalloc_node_noprof() or exhaust kernel memory via sync_op_count?

sync_op_count has no upper bound and kvmalloc_objs() omits __GFP_NOWARN
and __GFP_ACCOUNT.  Passing sync_op_count =3D 0x08000000 with stride 16
requests 2 GiB before copy_from_user() runs, hitting WARN_ON_ONCE in
__kvmalloc_node_noprof() (crashing panic_on_warn=3D1 systems).

A smaller count still allocates nearly 2 GiB of unaccounted memory for
ops, and panfrost_prepare_sync_signals() does the same for 24-byte
panfrost_sync_signal entries (which can exceed INT_MAX on their own)
plus up to sig_count dma_fence_chain_alloc() objects, risking OOM.

Should sync_op_count be capped to a limit like DRM_SYNCOBJ_MAX_HANDLES?

[ ... ]

> +static int panfrost_add_sync_deps(struct drm_file *file,
> +				  struct panfrost_job *job,
> +				  const struct drm_panfrost_sync_op *ops,
> +				  u32 op_count)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < op_count; i++) {
> +		struct dma_fence_unwrap iter;
> +		struct dma_fence *fence, *f;
> +		int ret;
> +
> +		if (panfrost_sync_op_is_signal(&ops[i]))
> +			continue;
> +
> +		ret =3D drm_syncobj_find_fence(file, ops[i].handle,
> +					     ops[i].timeline_value, 0, &fence);
> +		if (ret)
> +			return ret;
> +
> +		/*
> +		 * Unwrap container fences (chains/arrays) so drm_sched sees
> +		 * the underlying scheduler fences for deduplication and
> +		 * pipelining.
> +		 */
> +		dma_fence_unwrap_for_each(f, &iter, fence) {
> +			if (dma_fence_is_signaled(f))
> +				continue;
> +
> +			ret =3D drm_sched_job_add_dependency(&job->base,
> +							   dma_fence_get(f));
> +			if (ret) {
> +				dma_fence_put(fence);
> +				return ret;
> +			}
> +		}

[Severity: Medium]
Does returning here leak the dma_fence reference held in iter.chain?

dma_fence_unwrap_first() takes a reference on head in iter.chain that is
normally released only when dma_fence_unwrap_next() finishes the loop.
If drm_sched_job_add_dependency() fails (e.g. -ENOMEM), returning early
drops only fence and leaks iter.chain, pinning the chain in memory.

[ ... ]

> +static void panfrost_push_sync_signals(struct panfrost_sync_signal *sign=
als,
> +				       u32 count, struct dma_fence *fence)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < count; i++) {
> +		if (signals[i].chain) {
> +			drm_syncobj_add_point(signals[i].syncobj,
> +					      signals[i].chain,
> +					      fence, signals[i].point);
> +			/* Chain ownership transferred to syncobj. */
> +			signals[i].chain =3D NULL;
> +		} else {
> +			drm_syncobj_replace_fence(signals[i].syncobj, fence);
> +		}
> +	}
> +}

[Severity: High]
Can a single ioctl cause a CPU soft lockup or RCU stall in this loop?

With no cap on sync_op_count, an unprivileged user can pass N ascending
timeline points for one syncobj.  Each drm_syncobj_add_point() walks the
unsignaled chain via dma_fence_chain_for_each() without yielding, giving
O(N^2) uninterruptible steps (around 20 billion for 200,000 points).

panfrost_prepare_sync_signals() also calls non-yielding sort() instead
of sort_nonatomic() on the unbounded signals array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216052702.7926=
3-1-dracen1111@gmail.com?part=3D2
