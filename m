Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936BB606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJJ8ca1A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04B2810E599;
	Sat, 19 Dec 2026 05:45:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2155910E599
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:45:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 01F52600FD;
 Sat, 19 Dec 2026 05:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984771F000D9;
 Sat, 19 Dec 2026 05:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797659133;
 bh=S1JSLLywVgDXYxxLc4eL+GJ8oBqdtnBD9Av/N0gYBsw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QJJ8ca1AZSvU/sYQvArCZ9AZxYu28dbhtFKsT9BnTSaOTSmTpOyFfSrndTuRI+ZwF
 BeqKz402h7k4uzC47EVx0plwhC1OG5Rgxvce4NvSCCqf+sVU8+BFXW1ckJai6uOPel
 6+FdVe8GQPmMY0tQPH2H1hDq179J4W6QWyAo4jBQAnVlbXwYvxmx4h+z6E7mQUnqmN
 XhNQWWhkvtf/2Upiac8DqqhfM+2doZXjt1LEQDI/XG1u0wWvIMXEgT+KzZ2kJ7VfW+
 Q19q/XIBErCldRLJh3lrEMjOwezk7TFAkRbGWEUO5tjGkTKGc6IMGr28a9Wi/O7EWO
 uc554HRl1xvHg==
Message-ID: <sashiko-outbox-279061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] drm/imagination: Release jobs and free lists
 from a work item
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:45:33 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/imagination: pvr_remove() flush_workqueue() races teardown
  with releases
- [High] drm/imagination: drmm LIFO and post-remove UAF/NULL deref on
  late job release
- [Medium] drm/imagination: sched_wq amplification in unconditional
  pvr_job_release()
- [Medium] drm/imagination: drain_workqueue() drops concurrent late job
  releases
- [Medium] drm/imagination: drain_workqueue() in pvr_queue_device_fini()
  drops work
- [Low] drm/imagination: missing Fixes trailer for IRQ-thread free list
  release
--

commit a668d6c2771fedc3e452940177d28f5468744666
Author: Ryan Brue <ryanbrue.dev@gmail.com>

> drm/imagination: Release jobs and free lists from a work item
>
> Releasing a job or a free list takes reset_sem and waits for a firmware
> reply. Neither works in the IRQ thread, and a job can also be released
> with reset_sem held. Use a work item on sched_wq instead, and keep that
> workqueue until the DRM device is released, as jobs can live that long.
>
> Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and sched=
uling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

[Severity: Low]
This patch also fixes IRQ-thread free list releases in
pvr_free_list_process_grow_req() and pvr_free_list_reconstruct().  Should
this also include:

  Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT creat=
e and destroy ioctls")

> diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imag=
ination/pvr_drv.c
> index 5c965ef0274ff..9d5696a7b536a 100644
> --- a/drivers/gpu/drm/imagination/pvr_drv.c
> +++ b/drivers/gpu/drm/imagination/pvr_drv.c
> @@ -1469,6 +1469,9 @@ static void pvr_remove(struct platform_device *plat=
_dev)
>  	struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
>  	struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> =20
> +	/* Let finished jobs be released. */
> +	flush_workqueue(pvr_dev->sched_wq);
> +
>  	WARN_ON(!xa_empty(&pvr_dev->job_ids));
>  	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));

[Severity: High]
Can deferred release workers still run after flush_workqueue() returns and
race with pvr_remove() teardown?

flush_workqueue() does not wait for chained work items queued onto sched_wq
by already-running workers, and it runs before pvr_device_fini() frees the
IRQ and before drm_dev_unplug() blocks new userspace entries.

CPU0                              kworker (sched_wq)
pvr_remove()
  flush_workqueue(sched_wq)
                                  drm_sched_free_job_work()
                                    pvr_queue_free_job()
                                      pvr_job_put()
                                        queue_work(sched_wq, &release_work)
  xa_destroy(&pvr_dev->job_ids)
  pvr_device_fini()
    pvr_fw_fini()                 /* tears down fw_mm, nulls kernel_vm_ctx =
*/
                                  pvr_job_release_worker()
                                    xa_erase(&pvr_dev->job_ids, ...)
                                    pvr_context_put()
                                      pvr_fw_object_destroy()  <-- NULL der=
ef

In addition to spurious WARN_ON(!xa_empty()) splats and xa_erase() racing
xa_destroy(), a late pvr_fw_object_destroy() -> pvr_fw_object_fw_unmap() can
hit a NULL pointer dereference or use-after-free once pvr_fw_fini() tears
down fw_mm and clears kernel_vm_ctx or mips_data.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_job.c b/drivers/gpu/drm/imag=
ination/pvr_job.c
> index b8a58d817009b..f7fda0be3b462 100644
> --- a/drivers/gpu/drm/imagination/pvr_job.c
> +++ b/drivers/gpu/drm/imagination/pvr_job.c

[ ... ]

> +/*
> + * Releasing a job takes reset_sem and waits for the FW. The IRQ thread =
can't
> + * do that, nor can anyone holding reset_sem, so leave it to a work item.
> + */
> +static void pvr_job_release(struct kref *kref)
> +{
> +	struct pvr_job *job =3D container_of(kref, struct pvr_job, ref_count);
> +
> +	INIT_WORK(&job->release_work, pvr_job_release_worker);
> +	queue_work(job->pvr_dev->sched_wq, &job->release_work);
> +}

[Severity: Medium]
Does unconditionally queueing job->release_work onto pvr_dev->sched_wq add
unnecessary workqueue overhead on the normal job completion path?

drm_sched_free_job_work() already runs in a batched worker loop on sched_wq
without reset_sem held, and pvr_queue_free_job() drops both job->paired_job
and job.  Queueing a separate WQ_UNBOUND work item per job de-batches
completion and competes for sched_wq slots with submission, timeouts, and t=
he
watchdog.

Deferring only IRQ/reset-path puts (as pvr_free_list.c does) or only the
final context/HWRT teardown would avoid this per-job overhead.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/im=
agination/pvr_queue.c
> index 24a8645aa9130..15eb42326fd57 100644
> --- a/drivers/gpu/drm/imagination/pvr_queue.c
> +++ b/drivers/gpu/drm/imagination/pvr_queue.c

[ ... ]

> @@ -1497,7 +1502,9 @@ int pvr_queue_device_init(struct pvr_device *pvr_de=
v)
>  	if (!pvr_dev->sched_wq)
>  		return -ENOMEM;
> =20
> -	return 0;
> +	/* Jobs can be released until the last file is closed. */
> +	return drmm_add_action_or_reset(from_pvr_device(pvr_dev), pvr_queue_des=
troy_wq,
> +					pvr_dev->sched_wq);
>  }

[Severity: High]
Can a late job release on last file close hit use-after-destroy and a NULL
pointer dereference here?

In pvr_probe(), pvr_queue_device_init() registers pvr_queue_destroy_wq()
before pvr_device_init() -> pvr_fw_init() registers drmm_mutex_init() for
fw_dev->fw_objs.lock and pvr_ccb->lock and drmm_kzalloc() for mips_data.
Because drm_managed_release() runs in LIFO order, those mutexes are destroy=
ed
and mips_data is freed before pvr_queue_destroy_wq() drains sched_wq.

Also, if pvr_remove() already ran while a DRM file remained open, it
destroyed job_ids and ran pvr_fw_fini(), which clears pvr_dev->kernel_vm_ctx
(or mips_data).  When the last file closes via pvr_drm_driver_postclose() ->
pvr_destroy_contexts_for_file() -> pvr_job_put(), pvr_job_release_worker()
will lock the destroyed fw_objs.lock and dereference NULL kernel_vm_ctx in
pvr_vm_unmap_obj() (or NULL mips_data in pvr_vm_mips_unmap()).

> @@ -1508,5 +1515,5 @@ int pvr_queue_device_init(struct pvr_device *pvr_de=
v)
>   */
>  void pvr_queue_device_fini(struct pvr_device *pvr_dev)
>  {
> -	destroy_workqueue(pvr_dev->sched_wq);
> +	drain_workqueue(pvr_dev->sched_wq);
>  }

[Severity: Medium]
Can drain_workqueue() silently drop concurrent job releases from a closing
DRM file?

drain_workqueue() sets __WQ_DRAINING on pvr_dev->sched_wq.  If an open DRM
file closes concurrently via pvr_drm_driver_postclose() ->
pvr_destroy_contexts_for_file() -> pvr_queue_free_job() -> pvr_job_put(),
the non-worker caller hits WARN_ONCE in __queue_work() and job->release_work
is dropped, permanently leaking the pvr_job and its references.  Using
flush_workqueue() avoids setting __WQ_DRAINING.

[Severity: Medium]
Can drain_workqueue() also drop external pvr_queue_fence releases queued
while __WQ_DRAINING is set?

If an external holder of an exported sync_file or drm_syncobj calls
dma_fence_put() -> pvr_queue_fence_release() -> queue_work(pvr_dev->sched_w=
q,
&fence->release_work) during pvr_queue_device_fini(), __queue_work() rejects
the non-chained work with WARN_ONCE and drops it, leaking the pvr_queue_fen=
ce
and its pvr_context reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rbrue-suez=
-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com?part=3D1
