Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015B1606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIJgFU8B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5633710ED04;
	Mon, 28 Dec 2026 06:09:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6E8C10ED04
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:09:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A80B600EE;
 Mon, 28 Dec 2026 06:09:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3C31F000DA;
 Mon, 28 Dec 2026 06:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798438190;
 bh=1Cm6ADyJ3geGu9v5X7hfHI8iHPlqwcuiw6na7kgmaSY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DIJgFU8BDTQ5jgdtSjQ+a/0spGUPobaJk4mPDvKrm7GPzgt+if6w08hOYMTZgiuwy
 5JXNec0lE7EcRcMPfsDBOBvJ0PLSTAm4nGWNJC3xZNPBojk0y35L2j9kRU6KlqA71h
 uniIBim9BTQkm49b0eayT6Rozpt5URvEqgVo0LMUVujp/hodCnxiuDIAVracXz3t4W
 iDDwdhwDIEfc0qL5HJAMXBN2JbqPrkZIAnnWN86TFLsQqNV7bPv4SzE/0756TC+92h
 JO5oCv25fJgHz6jK6DSidUtYRsvAAJytDmziAKpAPqg/u89UOQqFA1wAyLT7uR8fxk
 U1Jw0rcSBw60A==
Message-ID: <sashiko-outbox-290047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/26] accel/qda: Add remote session attach to the
 legacy shim
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-22-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-22-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:09:50 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] accel/qda: use-after-free in qda_rpmsg_remove() and
  qda_deinit_device()
- [High] accel/qda: use-after-free of qdev in unpinned ctx->put_work on
  remove
- [Medium] accel/qda: qda_shim_init_create_static() truncates non-NUL PD
  names
- [Medium] accel/qda: legacy INIT_CREATE_STATIC namelen capped at 64
  instead of 128
- [Medium] accel/qda: unserialized attach and init_create race on
  session->pd
- [Medium] accel/qda: signal interruption leaks DSP attach and resends
  remote heap
- [Medium] accel/qda: uninterruptible remote_heap_lock wait across
  unbounded DSP RPC
--

commit a361634dd954111e30359b680226a66b5ab79e31
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add remote session attach to the legacy shim

This commit wires FASTRPC_IOCTL_INIT_ATTACH, FASTRPC_IOCTL_INIT_ATTACH_SNS
and FASTRPC_IOCTL_INIT_CREATE_STATIC into the legacy FastRPC shim and moves
the shared attach logic into qda_session_attach().

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> index 8323843250617..9c2fd9722fa97 100644
> --- a/drivers/accel/qda/qda_fastrpc_shim.c
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c

[ ... ]

> @@ -314,6 +315,37 @@ static long qda_shim_init_create(struct qda_shim_fil=
e *sf, void __user *argp)
>  	return err;
>  }
> =20
> +static long qda_shim_attach(struct qda_shim_file *sf, u32 pd_type)
> +{
> +	return qda_legacy_ops_table.attach(sf->session, pd_type, NULL, 0);
> +}
> +
> +/* memlen is ignored: the Audio PD heap size comes from the devicetree */
> +static long qda_shim_init_create_static(struct qda_shim_file *sf, void _=
_user *argp)
> +{
> +	char name[sizeof_field(struct drm_qda_remote_attach, name)];
> +	struct fastrpc_init_create_static args;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	if (!args.namelen || args.namelen > sizeof(name))
> +		return -EINVAL;

[Severity: Medium]
Should FASTRPC_IOCTL_INIT_CREATE_STATIC still accept names up to 128 bytes
for legacy compatibility?

drivers/misc/fastrpc.c allows static PD names up to INIT_FILE_NAMELEN_MAX
(128 bytes), whereas both qda_shim_init_create_static() and
qda_attach_static_pd() cap namelen at 64 bytes from struct
drm_qda_remote_attach.  Because qda_fastrpc_prepare_args_create_static()
sizes the wire message dynamically, this narrows the legacy ABI and rejects
valid 65 to 128 byte names with -EINVAL.

> +
> +	if (copy_from_user(name, u64_to_user_ptr(args.name), args.namelen))
> +		return -EFAULT;
> +
> +	/*
> +	 * The core takes @name as a NUL-terminated kernel string, so the
> +	 * terminator has to be there before it is handed over rather than
> +	 * being checked afterwards by reading past @namelen.
> +	 */
> +	name[args.namelen - 1] =3D '\0';
> +
> +	return qda_legacy_ops_table.attach(sf->session, QDA_ATTACH_AUDIO_PD, na=
me,
> +					   args.namelen);
> +}

[Severity: Medium]
Does overwriting name[args.namelen - 1] with NUL silently truncate legacy
PD names?

drivers/misc/fastrpc.c copies and forwards all init.namelen bytes verbatim,
so a legacy caller passing namelen =3D strlen(name) without a trailing NUL
will have its last character overwritten and send the wrong name to the DSP.

Conversely, if a trailing NUL is required inside namelen,
qda_attach_static_pd() already validates it with strnlen(name, namelen) !=3D
namelen - 1 without reading past namelen.  Forcing the final byte to NUL
defeats that check and accepts malformed unterminated inputs instead of
returning -EINVAL.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index ccb7dfc34aa61..9775f2d724a6c 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -247,27 +247,24 @@ bool qda_session_needs_release(struct qda_session *=
session)
>  }
> =20
>  /*
> - * Attach to a static PD named by @args->name. The DSP expects the remot=
e heap
> - * with the first attach after it booted and never again, so the heap is=
 sent
> - * only until one attach has succeeded; the lock keeps two concurrent fi=
rst
> + * Attach to a static PD named by @name. The DSP expects the remote heap=
 with
> + * the first attach after it booted and never again, so the heap is sent=
 only
> + * until one attach has succeeded; the lock keeps two concurrent first
>   * attaches from both sending it.
>   */
> -static int qda_attach_static_pd(struct qda_session *session,
> -				const struct drm_qda_remote_attach *args)
> +static int qda_attach_static_pd(struct qda_session *session, const char =
*name, u32 namelen)
>  {
>  	struct qda_dev *qdev =3D session->qda_dev;
>  	struct qda_static_pd_args sargs =3D {
> -		.name =3D (const char *)args->name,
> -		.namelen =3D args->namelen,
> +		.name =3D name,
> +		.namelen =3D namelen,
>  	};
>  	int err;
> =20
>  	/* @namelen counts the NUL, which must be the only one in the name */
> -	if (!args->namelen || args->namelen > sizeof(args->name))
> +	if (!namelen || namelen > sizeof_field(struct drm_qda_remote_attach, na=
me))
>  		return -EINVAL;
> -	if (strnlen(sargs.name, args->namelen) !=3D args->namelen - 1)
> -		return -EINVAL;
> -	if (!mem_is_zero(args->name + args->namelen, sizeof(args->name) - args-=
>namelen))
> +	if (strnlen(name, namelen) !=3D namelen - 1)
>  		return -EINVAL;
> =20
>  	/* A session reaches one domain, so it may neither own a process nor at=
tach twice */

[Severity: High]
Can qda_rpmsg_remove() free qdev->iommu_mgr and destroy qdev locks while
attached sessions or in-flight attach ioctls still use them?

qda_init_device() allocates qdev->iommu_mgr with devm_kzalloc(qdev->dev),
tying it to rpmsg unbind rather than the drm_device lifetime, and
qda_rpmsg_remove() -> qda_deinit_device() immediately tears down iommu_mgr,
ctx_xa, and remote_heap_lock.

CPU0 (remove / SSR)               CPU1 (attach ioctl / close)
qda_rpmsg_remove()                qda_attach_static_pd()
  drm_dev_unplug()                  guard(mutex)(&qdev->remote_heap_lock)
  qda_fastrpc_flush_pending()       qda_fastrpc_invoke() (sleeping)
  qda_deinit_device()
    mutex_destroy(remote_heap_lock) <-- destroys held mutex
    xa_destroy(&qdev->ctx_xa)
    qda_memory_manager_exit()
  return -> devm frees iommu_mgr
                                  qda_shim_release() -> legacy_release()
                                    qda_release_dsp_process()
                                      qda_memory_manager_alloc(iommu_mgr)
                                        <-- use-after-free

Closing any attached session after DSP subsystem restart hits the
use-after-free deterministically because legacy_release() and
qda_postclose() still invoke qda_release_dsp_process() without checking
unplug.  Allocating iommu_mgr with drmm_kzalloc(), holding drm_dev_enter()
across ioctls, and deferring teardown to drmm release would avoid this.

[Severity: Medium]
Can qda_attach_static_pd() leave concurrent callers unkillable if the DSP
stalls during an Audio PD attach?

qda_attach_static_pd() acquires qdev->remote_heap_lock uninterruptibly via
guard(mutex) and holds it across qda_fastrpc_invoke(), which has no timeout
and relies on wait_for_completion_interruptible().  If the lock holder
blocks on an unresponsive DSP, a second caller trying to attach sleeps in
TASK_UNINTERRUPTIBLE and ignores SIGKILL; using mutex_lock_interruptible()
would avoid unkillable waiters.

[ ... ]

> @@ -339,6 +338,30 @@ int qda_ioctl_attach(struct drm_device *dev, void *d=
ata, struct drm_file *file_p
>  	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_ATTACH, &pd, session);
>  }

[Severity: Medium]
Can concurrent attach and init_create ioctls on the same fd race on
session->pd and release the wrong protection domain on close?

qda_session_attach(), qda_attach_static_pd(), and qda_session_init_create()
check qda_session_needs_release() or session->attached with no per-session
lock, and qda_fastrpc_invoke_obj() only publishes session->pd and
session->attached after the blocking RPMsg wait completes.

CPU0 (INIT_CREATE)                CPU1 (INIT_ATTACH)
qda_session_init_create()         qda_session_attach()
  !session->attached                !qda_session_needs_release()
  qda_fastrpc_invoke()              qda_fastrpc_invoke()
  session->init_mem_gem_obj =3D ...
  session->pd =3D QDA_USER_PD
                                    session->pd =3D QDA_ROOT_PD <-- overwri=
te
                                    session->attached =3D true

On close, qda_release_dsp_process() then sends INIT_RELEASE to QDA_ROOT_PD
instead of the running User PD before qda_session_release() drops
init_mem_gem_obj and releases the IOMMU context bank, risking DSP DMA
use-after-free.  Two concurrent attaches on the same session can likewise
both pass the check and leak a domain attachment.

[Severity: Medium]
What happens if a signal interrupts qda_fastrpc_invoke() during an attach
after the request has already been sent to the DSP?

qda_rpmsg_wait_for_rsp() uses wait_for_completion_interruptible() for
INIT_ATTACH and INIT_CREATE_STATIC, returning -ERESTARTSYS while the RPC is
already in flight.  Because qda_fastrpc_invoke_obj() only sets
session->attached on !err, file close sees qda_session_needs_release() as
false and skips INIT_RELEASE, leaking the DSP-side session.

For Audio PD attaches, qda_attach_static_pd() also leaves
qdev->audio_init_mem false on -ERESTARTSYS, so a restarted or subsequent
attach sends the remote heap to the DSP a second time.

[ ... ]

> diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_l=
egacy_ops.c
> index 1727d7df4dcdb..7865f16dfc500 100644
> --- a/drivers/accel/qda/qda_legacy_ops.c
> +++ b/drivers/accel/qda/qda_legacy_ops.c
> @@ -196,6 +196,7 @@ const struct qda_legacy_ops qda_legacy_ops_table =3D {
>  	.session_create =3D legacy_session_create,
>  	.session_destroy =3D legacy_session_destroy,
>  	.init_create =3D legacy_init_create,
> +	.attach =3D qda_session_attach,
>  	.release =3D legacy_release,

[Severity: High]
Can an interrupted invocation cause qda_fastrpc_context_free() to
use-after-free qdev after the fd closes and the rpmsg device is removed?

When an interruptible ioctl returns -ERESTARTSYS, ctx stays alive with a
reference on session, but legacy_session_destroy() immediately calls
drm_dev_put() on file close without pinning drm_dev to ctx's lifetime.
qda_rpmsg_cb() then schedules ctx->put_work and exits drm_dev_enter(), and
qda_rpmsg_remove() never flushes put_work before destroying ctx_xa and
releasing qdev.

CPU0 (client / remove)            CPU1 (rpmsg cb / kworker)
ioctl() -> -ERESTARTSYS
legacy_session_destroy()
  qda_session_put(session)
  drm_dev_put(drm_dev)
                                  qda_rpmsg_cb()
                                    schedule_work(&ctx->put_work)
                                    drm_dev_exit()
qda_rpmsg_remove()
  drm_dev_unplug()
  qda_deinit_device()
    xa_destroy(&qdev->ctx_xa)
  return -> devm frees qdev
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&ctx->qdev->ctx_xa, ...)
                                        <-- use-after-free

Holding a drm_dev_get() reference on ctx (or flushing pending put_work in
qda_rpmsg_remove()) would keep qdev and ctx_xa alive until context teardown
completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D22
