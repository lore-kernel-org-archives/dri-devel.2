Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7069B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNcRr3P1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D61A510E842;
	Fri, 11 Dec 2026 11:00:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B8BB113320
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:00:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A4B5362949;
 Fri, 11 Dec 2026 11:00:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48EDD1F0093B;
 Fri, 11 Dec 2026 11:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796986850;
 bh=uoxCf1tVS6Kbn7DuG9ODF2mGaJtZApJ3oeMPWqJyP3s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FNcRr3P1HvoUKICn1gB7b+mDozJ23ZIsIZxJDd1sYWcdebexIqkTMnhScEWdOppu6
 hefrHdXFBcc5HcGtShCL54UAQuduh4X41Sio0W5ENM7ZazEgoRHAjAVDniIrcFoq7s
 rDRkNHId4qFTu7otNQ6MQ9H0mpI98fHJJm8NIIAIix+oXx+axv1rMt1yhXNe606Z5D
 cuiS1Kf9t5iJowvXPJvgJI18a69dBQhRg8Z7/spg0J6u4ztr68DIMH+X4V2hsRycpk
 2H0kmSTGFeOBXm+qApy7KZE/a5rv4FcxCowTuseFnrsRIaB9RLsbxIixxkeOha/HXL
 wgGfNH1PVjeLw==
Message-ID: <sashiko-outbox-263197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] drm/msm: Destroy the VM_BIND entity when its
 queue is closed
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211092939.789-4-arpe1618@gmail.com>
References: <20261211092939.789-1-arpe1618@gmail.com>
 <20261211092939.789-4-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:00:49 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] drm/msm: cancelled VM_BIND job signals fence before SMMU
  unmap
- [High] drm/msm: unbounded unfreezable wait in msm_submitqueue_remove()
- [High] drm/msm: uninterruptible mutex_lock() in
  msm_submitqueue_close_vm_bind()
--

commit 35e48f52ee91985c098d316aa3c60fa8f9b7c2aa
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Destroy the VM_BIND entity when its queue is closed

This commit moves VM_BIND entity destruction from submitqueue final put
to queue close, both on file close and in DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE,
and rejects new VM_BIND ioctls once a queue is marked closed.

> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/=
msm_submitqueue.c
> index cdfc7a6c6848c..83c76c7732b58 100644
> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c

[ ... ]

> @@ -117,6 +114,25 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(stru=
ct msm_context *ctx,
>  	return NULL;
>  }
> =20
> +/*
> + * The VM_BIND scheduler is torn down by msm_gem_vm_close() when the fil=
e is
> + * closed, but a VM_BIND queue can outlive that, as long as a job still =
holds
> + * a reference to it.  So destroy the VM_BIND entity here, when userspace
> + * closes the queue, rather than on the final put.  Both ways a queue is=
 taken
> + * off ctx->submitqueues come through here.
> + */
> +static void msm_submitqueue_close_vm_bind(struct msm_gpu_submitqueue *qu=
eue)
> +{
> +	if (queue->entity !=3D &queue->_vm_bind_entity[0])
> +		return;
> +
> +	mutex_lock(&queue->lock);
> +	queue->vm_bind_closed =3D true;
> +	mutex_unlock(&queue->lock);

[Severity: High]
Can this uninterruptible mutex_lock() on queue->lock leave a caller of
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE stuck in unkillable sleep?

msm_ioctl_vm_bind() holds queue->lock across vm_bind_prealloc_count(),
which blocks in wait_event_interruptible() on vm->prealloc_throttle.wait
whenever more than 1024 preallocated page-table pages are in flight on
jobs waiting for an unsignaled fence.  If another process sharing the
DRM fd is parked there while this task calls
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE, the close ioctl ignores SIGKILL and can
trigger hung-task warnings or stall suspend freezing.

> +
> +	drm_sched_entity_destroy(queue->entity);
> +}

[Severity: Critical]
Can cancelling a queued VM_BIND unmap job here cause a physical page
use-after-free via live GPU DMA?

Calling drm_sched_entity_destroy() from msm_submitqueue_remove() lets a
fatal signal cancel queued VM_BIND jobs while the DRM file and VM are
still live.  For an unmap op, vm_bind_job_pin_objects() does not pin
op->obj and vm_bind_job_prepare() has already closed and unlinked its
VMA, so job->fence in op->obj->resv is the only thing keeping the GEM
shrinker from purging or evicting op->obj before its SMMU mappings are
removed.

When the job is cancelled, drm_sched_entity_kill_jobs_work() signals
job->s_fence->finished before calling msm_vma_job_free():

kworker (entity kill)             shrinker
drm_sched_entity_kill_jobs_work()
  drm_sched_fence_finished(...)
                                  msm_gem_shrinker_scan()
                                    purge(op->obj)
                                      msm_gem_active(op->obj) -> false
                                      msm_gem_purge(op->obj)  <-- frees pag=
es
  msm_vma_job_free()
    vm_bind_job_apply_ops(...)
      mutex_lock(&vm->mmu_lock)
      vm_unmap_op()  <-- too late

Because the VMA is already unlinked, put_iova_spaces() in msm_gem_purge()
does not unmap it, and another VM_BIND queue holding vm->mmu_lock can
widen the window while GPU shaders continue accessing the freed physical
pages through the stale SMMU mapping.

[ ... ]

> @@ -348,16 +363,23 @@ int msm_submitqueue_remove(struct msm_context *ctx,=
 u32 id)
>  	if (!id)
>  		return -ENOENT;
> =20
> -	guard(rwsem_write)(&ctx->ctxlock);
> -
> -	list_for_each_entry(entry, &ctx->submitqueues, node) {
> -		if (entry->id =3D=3D id) {
> -			list_del(&entry->node);
> -			msm_submitqueue_put(entry);
> -			return 0;
> +	scoped_guard(rwsem_write, &ctx->ctxlock) {
> +		list_for_each_entry(entry, &ctx->submitqueues, node) {
> +			if (entry->id =3D=3D id) {
> +				list_del(&entry->node);
> +				queue =3D entry;
> +				break;
> +			}
>  		}
>  	}
> =20
> -	return -ENOENT;
> +	if (!queue)
> +		return -ENOENT;
> +
> +	/* Not under ctxlock: destroying the entity can wait for its jobs */
> +	msm_submitqueue_close_vm_bind(queue);
> +	msm_submitqueue_put(queue);
> +
> +	return 0;
>  }

[Severity: High]
Does calling msm_submitqueue_close_vm_bind() in msm_submitqueue_remove()
introduce an unbounded, unfreezable wait into
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE?

Because an ioctl caller does not have PF_EXITING set,
drm_sched_entity_destroy() -> drm_sched_entity_flush() ignores its
timeout and sleeps in wait_event_killable() until the entity drains or
receives a fatal signal.  If a queued VM_BIND job is waiting on an
unsignaled in-fence, DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE blocks indefinitely
in TASK_KILLABLE, which stalls pm_freeze_processes() and causes system
suspend to fail; it can also self-deadlock userspace that closes a queue
handle before signaling a dependent syncobj.

Deferring VM_BIND entity teardown for removed queues to
msm_submitqueue_close() before msm_gem_vm_close() would avoid blocking in
the ioctl while still destroying entities before drm_sched_fini().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092939.789-=
1-arpe1618@gmail.com?part=3D3
