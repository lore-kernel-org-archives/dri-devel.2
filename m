Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE021606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5mkv0nc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C35B710E082;
	Fri, 11 Dec 2026 05:06:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47FA510E082
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:06:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E48D94351A;
 Fri, 11 Dec 2026 05:06:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D101F0092B;
 Fri, 11 Dec 2026 05:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796965600;
 bh=+oHPvJgGcm3dzwlMpMNdzqsBlJGqJKr5zK1h2UmPWn8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W5mkv0ncxtLlrX4Kb3L7ngGcNRQPA75CzJHrSAz0LwNZm3+Vd4XbEWcyNjBEuohdk
 /TObWG3fEjw9gmSZN2+j3JWTL8wB/9dFi4X7ag3LBC053kdB9Q+8zgULjfT7vba87X
 GJzqdJX3HX16m/nFHdPuMEeUMgCHVKcTuCerZ33R/7/+5WXPm//jD9sLOLRvYTNwCh
 dZLojOc4TjA01thT38Ok7TrD3FToPBL8W51eCfbcLxVNvubk262XREw/tElIgwYoiB
 7imafS+JmNMRMhnqEGtOsv84fSSu11yyenqLFoBRBkv1rLyy9BPlQ7G/I2Icp5jijh
 Y80sC2UD6X/ww==
Message-ID: <sashiko-outbox-262593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping
 same-job OP_UNMAP
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
References: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 05:06:39 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/nouveau/uvmm: O(N^2) prefix scan in
  bind_validate_map_sparse()
--

commit 300c3b55da420131be7d84769c59b38d96c60ac2
Author: Peiyang He <peiyang_he@smail.nju.edu.cn>

drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping same-job OP_UNMAP

This commit checks preceding operations in the current VM_BIND job during
bind_validate_map_sparse() and returns -EINVAL if an OP_MAP_SPARSE
overlaps an earlier OP_UNMAP in the same job.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nou=
veau/nouveau_uvmm.c
> index 2026fe6b48c69..760a73bb2ee3b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> @@ -1081,13 +1081,33 @@ bind_validate_op(struct nouveau_job *job,
>  	return nouveau_uvmm_validate_range(uvmm, op->va.addr, op->va.range);
>  }
> =20
> -static void
> -bind_validate_map_sparse(struct nouveau_job *job, u64 addr, u64 range)
> +static int
> +bind_validate_map_sparse(struct nouveau_job *job, struct bind_job_op *cu=
r_op)
>  {
> +	struct nouveau_uvmm_bind_job *cur_job =3D to_uvmm_bind_job(job);
>  	struct nouveau_sched *sched =3D job->sched;
>  	struct nouveau_job *__job;
>  	struct bind_job_op *op;
> -	u64 end =3D addr + range;
> +	u64 addr =3D cur_op->va.addr;
> +	u64 end =3D addr + cur_op->va.range;
> +
> +	/* Reject creating a sparse region overlapping a preceding OP_UNMAP in
> +	 * the same job: OP_UNMAP defers raw page table teardown to run() and
> +	 * cleanup(), while OP_MAP_SPARSE synchronously marks PDEs/PTEs sparse
> +	 * during submit().
> +	 */
> +	list_for_each_op(op, &cur_job->ops) {
> +		if (op =3D=3D cur_op)
> +			break;
> +
> +		if (op->op =3D=3D OP_UNMAP) {
> +			u64 op_addr =3D op->va.addr;
> +			u64 op_end =3D op_addr + op->va.range;
> +
> +			if (!(end <=3D op_addr || addr >=3D op_end))
> +				return -EINVAL;
> +		}
> +	}

[Severity: High]
Can this prefix walk turn bind_validate_region() into an O(N^2) loop over
cur_job->ops?

bind_validate_region() calls bind_validate_map_sparse() for every
OP_MAP_SPARSE op, and nouveau_uvmm_vm_bind_ucopy() copies req->op_count
ops via u_memcpya() with no upper cap.  Even with no OP_UNMAP ops in the
job, a large batch of OP_MAP_SPARSE ops walks the prefix on every op.

Because the loop runs under sched->mutex (held by nouveau_job_submit())
without cond_resched() or a signal check, an unprivileged render-node user
can trigger a prolonged unkillable CPU stall blocking VM_BIND submissions
on the client, or a soft lockup on CONFIG_PREEMPT_NONE kernels.

Tracking whether an OP_UNMAP has been seen avoids the scan for pure sparse
batches, and indexing preceding OP_UNMAP ranges in a temporary maple or
interval tree would avoid quadratic scaling when both op types are mixed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/9AFF213AF8BB1CEC+20=
261211045137.2865420-1-peiyang_he@smail.nju.edu.cn?part=3D1
