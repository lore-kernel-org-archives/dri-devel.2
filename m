Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7BF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBzodNUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 458FC10E562;
	Tue,  8 Dec 2026 09:07:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 156B010E562
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:07:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2169C612AD;
 Tue,  8 Dec 2026 09:07:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2A61F0092B;
 Tue,  8 Dec 2026 09:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796720834;
 bh=wcFSZM00Xn77xgy8EZUFeUYmEHm2ae68bPAM5tviICQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LBzodNUI7K0Zbq0AuachIppFYzr3g+lQqZiK4yjKMTEhkQnp5pcGZq7AsXyvEDpTQ
 /FiLEODHt6IT9ptr+LfoyBVlUTE/p1O9D8Rf1x3TWVhpJT4fCUaNnKGPg/MwpVhNG5
 NfDjW5DVtDYSSFPVWFLv0Lzy+lOuZolZ7iTPZNVrL19sble8eav+C6yRjkM7AjUQUS
 +lj7GUTTUiAYJz4DK4xxZqf1ucVV4vgUHlOPpMpwJb9nAjSx+/WtsWNuUQUju6uIgG
 TBySnQwut5+irM2Md49aJ7qk7d3enJ8Ah+KkCtSloRiKK8Z2qe5nEbrt4Vi/9dVA6s
 cB1/OUyxwWQ9A==
Message-ID: <sashiko-outbox-256039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/lima: fix integer overflow in error task dump
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208085104.2881023-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:07:14 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/lima: NULL/invalid ctx dereference in err_overflow of error
  task dump
- [Low] drm/lima: commit message falsely claims lima_gem_submit() allows
  duplicate BOs
--

commit 343f4f6f1edf29a8d489ad6f680e67dd6615f55b
Author: Li Sheng <wirsbf@gmail.com>

drm/lima: fix integer overflow in error task dump

This commit checks u32 size additions with check_add_overflow() in
lima_sched_build_error_task_list() and skips saving the error task when
any addition overflows.

> lima_sched_build_error_task_list() accumulates the error dump buffer size
> (size, task_size, and mem_size) using u32 arithmetic. Because
> lima_gem_submit() allows large BOs and duplicate BO handles in
> submit->bos[], the u32 accumulation can wrap around before kvmalloc(),

[Severity: Low]
Does lima_gem_submit() actually allow duplicate BO handles in
submit->bos[]?

lima_gem_submit() passes the full bos array to
drm_gem_lock_reservations(), which locks each object's reservation under
one ww_acquire_ctx.  A duplicate handle causes __mutex_lock_common() to
return -EALREADY, rejecting the submission.

The overflow is still reachable with distinct large BOs or multiple saved
error tasks, so the commit message should describe those triggers instead.

> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index fee595b9629a4..3ddfcd2a424ca 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c

[ ... ]

> @@ -391,11 +397,16 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>  	}
> =20
>  	list_add(&et->list, &dev->error_task_list);
> -	dev->dump.size +=3D et->size;
> +	dev->dump.size =3D total_size;
>  	dev->dump.num_tasks++;
> =20
>  	dev_info(dev->dev, "save error task state success\n");
> +	goto out;
> =20
> +err_overflow:
> +	dev_err(dev->dev,
> +		"fail to save task state from %s pid %d: dump size overflow\n",
> +		ctx->pname, ctx->pid);
>  out:
>  	mutex_unlock(&dev->error_task_list_lock);
>  }

[Severity: High]
Does err_overflow dereference an invalid ctx pointer when logging
ctx->pname and ctx->pid?

lima_sched_build_error_task_list() derives ctx via container_of() from
task->base.entity, which drm_sched_entity_pop_job() clears to NULL before
dispatch (since commit 96c7c2f4d5bd ("drm/scheduler: set entity to NULL in
drm_sched_entity_pop_job()")).

That makes ctx a negative offset from NULL, so hitting err_overflow when
lima.max_error_tasks > 0 deterministically oopses instead of skipping the
dump.

On pre-6.4 stable kernels where sched_job->entity is not cleared, this
path can instead hit a use-after-free because lima_ioctl_gem_submit()
drops its kref on ctx after queuing and drm_sched_run_job_work() signals
entity_idle right after run_job(), letting ctx be freed while running.

Dropping ctx->pname and ctx->pid from the dev_err() message avoids the
crash on this error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208085104.2881=
023-1-wirsbf@gmail.com?part=3D1
