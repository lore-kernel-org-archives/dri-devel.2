Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7B6606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifbzhgRH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C63B310EB28;
	Mon, 14 Dec 2026 06:28:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B344810EB28
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:28:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 82CE7409C7;
 Mon, 14 Dec 2026 06:28:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABD11F01565;
 Mon, 14 Dec 2026 06:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797229728;
 bh=tmUDkrhj+I3k4EP/6pN1XTfkV2rTkxnIwY6wR11KJp0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ifbzhgRHqhsl5yigHBA9zV9QxKgCTrNFNlXSYrdqdxupagl/N1Oyc6//t8zdG0N54
 8J3HwnS5K0SNcjs21Er7uQ1ctGMSSXNf+C5sOsNOCI2KLpwNlcCIQGo8mwHdtmOXAO
 5n/gwtiwotdtj/OaIzu5VhVCgX4R96isLIQM+Zn7FS1QnE8kOj+Z0ueGzVed7VkUQm
 5kvMeTtn/0szVOVUUSzn3wIDckP9L0/5W4Yvd+AjQClY+FHHrfQX/8gk4SvEWtEckk
 hbcySG4yZsM84PvBWv/Ef9NQbNTQRfMju1uRqXlkGrKZTn1coB642Uc3etM34tJYiO
 73mwXfBLZixbA==
Message-ID: <sashiko-outbox-267906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] misc: fastrpc: allocate the session at attach and
 create, not at open
To: "Abhinav Parihar" <abhinav.parihar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:28:47 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] misc: fastrpc: session-only gating lets unattached fd send
  client_id 0 to DSP
- [High] misc: fastrpc: failed retry or second INIT frees active
  client_id and session
- [High] misc: fastrpc: concurrent fastrpc_session_unbind() races with
  active ioctls
- [High] misc: fastrpc: fl->sctx published before client_id and pd races
  with ioctls
- [Medium] misc: fastrpc: fastrpc_dmabuf_alloc() leaks newly bound
  session on error
- [Medium] misc: fastrpc: fastrpc_query_dsp_attributes() frees CB while
  invoke in flight
- [Medium] misc: fastrpc: fastrpc_fl_dev() returns unpinned rpdev->dev
  racing remove
- [Medium] misc: fastrpc: fastrpc_dmabuf_alloc() takes cctx->lock when
  session bound
- [Medium] misc: fastrpc: unbounded cctx->users walk under IRQ-off lock
  in remove
- [Low] fastrpc: fastrpc_query_dsp_attributes() duplicates
  fastrpc_cap_query_work()
--

commit 9262bd8f3d6abac3b0cf12e1ef341eb0131d4f36
Author: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

misc: fastrpc: allocate the session at attach and create, not at open

This commit defers SMMU session allocation from fastrpc_device_open() to
the INIT attach/create ioctls (or FASTRPC_IOCTL_ALLOC_DMA_BUFF) and
allocates client_id values from a per-channel IDA starting at 1.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index db4da8d954e96..9b0a96384e77c 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -403,6 +408,42 @@ static inline u64 fastrpc_sid_offset(struct fastrpc_=
channel_ctx *cctx,
>  	return (u64)sctx->sid << cctx->soc_data->sid_pos;
>  }
> =20
> +/*
> + * A file has no session until it attaches or creates a PD, or until an
> + * allocation through the device fd binds one.
> + */
> +static int fastrpc_session_required(struct fastrpc_user *fl)
> +{
> +	return READ_ONCE(fl->sctx) ? 0 : -EINVAL;
> +}

[Severity: High]
Should fastrpc_session_required() (and fastrpc_internal_invoke() for
non-kernel calls) check fl->client_id instead of only fl->sctx?

Calling FASTRPC_IOCTL_ALLOC_DMA_BUFF on a fresh fd binds fl->sctx via
fastrpc_session_bind() while leaving fl->client_id at 0 and fl->pd at
ROOT_PD, without calling is_session_rejected().  Subsequent INVOKE, MMAP,
and MEM_MAP ioctls then pass the guard and send user RPCs or mapping
requests to the DSP with the kernel-reserved client_id 0.

On close(), fastrpc_device_release() skips
fastrpc_release_current_dsp_process() because fl->client_id is 0, leaving
release_err at 0 and freeing interrupted invoke buffers and maps while the
DSP may still be accessing them.

[ ... ]

> +/* Device to name in messages about @fl, which may have no session */
> +static struct device *fastrpc_fl_dev(struct fastrpc_user *fl)
> +{
> +	struct fastrpc_session_ctx *sctx =3D READ_ONCE(fl->sctx);
> +	struct rpmsg_device *rpdev;
> +
> +	if (sctx)
> +		return sctx->dev;
> +
> +	rpdev =3D READ_ONCE(fl->cctx->rpdev);
> +
> +	return rpdev ? &rpdev->dev : NULL;
> +}

[Severity: Medium]
Can fastrpc_fl_dev() return a &rpdev->dev pointer that is freed before the
caller logs with it?

CPU0                              CPU1
fastrpc_req_mmap()
  dev =3D fastrpc_fl_dev(fl)
    /* returns &rpdev->dev */
  fastrpc_internal_invoke()       fastrpc_rpmsg_remove()
                                    cctx->rpdev =3D NULL
                                    fastrpc_notify_users()
                                    misc_deregister()
                                  device_unregister(&rpdev->dev)
                                    /* rpdev freed */
  dev_err(dev, ...)  <-- use-after-free

fastrpc_fl_dev() does not pin &rpdev->dev with get_device(), and
fastrpc_rpmsg_remove() returns without waiting for open fds or active
ioctls to drain.  Callers such as fastrpc_req_mmap() cache dev across
fastrpc_internal_invoke() and log with it immediately after remove wakes
them up.

[ ... ]

> +static int fastrpc_session_bind(struct fastrpc_user *fl)
> +{
> +	struct fastrpc_channel_ctx *cctx =3D fl->cctx;
> +	struct fastrpc_session_ctx *session;
> +	unsigned long flags;
> +	int err =3D 0;
> +
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	if (fl->sctx) {
> +		err =3D 1;
> +		goto unlock;
> +	}

[Severity: Medium]
Could fastrpc_session_bind() check READ_ONCE(fl->sctx) before taking
cctx->lock?

fastrpc_dmabuf_alloc() calls fastrpc_session_bind() on every
FASTRPC_IOCTL_ALLOC_DMA_BUFF ioctl, so even after a session is already
bound it now disables local IRQs and contends on the channel-wide
cctx->lock used by fastrpc_rpmsg_callback() in hard-IRQ context and by RPC
context allocation and freeing.

[ ... ]

> +/* Drop the file's session, if it has one */
> +static void fastrpc_session_unbind(struct fastrpc_user *fl)
> +{
> +	struct fastrpc_channel_ctx *cctx =3D fl->cctx;
> +	struct fastrpc_session_ctx *session;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	session =3D fl->sctx;
> +	if (session) {
> +		session->used =3D false;
> +		WRITE_ONCE(fl->sctx, NULL);
> +	}
> +	spin_unlock_irqrestore(&cctx->lock, flags);
> +}

[Severity: High]
Can a failing INIT ioctl calling fastrpc_session_unbind() crash a
concurrent ioctl on the same fd or return an in-use SMMU context bank to
the free pool?

CPU0                              CPU1
fastrpc_init_ioctl()
  mutex_lock(&fl->mutex)
  fastrpc_session_bind(fl)
  /* blocks in map/invoke */      fastrpc_invoke()
                                    fastrpc_internal_invoke()
                                      fastrpc_wait_for_completion()
  fastrpc_client_exit(fl)
    fastrpc_session_unbind(fl)
      session->used =3D false
      fl->sctx =3D NULL
                                      /* wakes with -ETIMEDOUT */
                                      dev_warn(fl->sctx->dev, ...)
                                        <-- NULL pointer dereference

Non-INIT ioctls on the same fd do not acquire fl->mutex or pin fl->sctx.
In fastrpc_internal_invoke(), the log statements after
fastrpc_invoke_send() and fastrpc_wait_for_completion() still dereference
fl->sctx->dev directly instead of using fastrpc_fl_dev().

Similarly, if CPU1 calls fastrpc_dmabuf_alloc() while CPU0 is inside a
failing INIT ioctl, fastrpc_session_unbind() marks the context bank unused
while CPU1's exported dma-buf is still mapped in it, allowing another
process to claim the same context bank.

[ ... ]

> +static int fastrpc_client_init(struct fastrpc_user *fl)
> +{
> +	int id, err;
> +
> +	lockdep_assert_held(&fl->mutex);
> +
> +	if (fl->client_id)
> +		return 0;
> +
> +	err =3D fastrpc_session_bind(fl);
> +	if (err < 0)
> +		return err;
> +
> +	id =3D ida_alloc_min(&fl->cctx->client_ida, 1, GFP_KERNEL);
> +	if (id < 0) {
> +		/* err is 1 if the file had the session already, and then it stays */
> +		if (!err)
> +			fastrpc_session_unbind(fl);
> +		return id;
> +	}
> +
> +	fl->client_id =3D id;
> +	fl->sess_adopted =3D err;
> +
> +	return 0;
> +}

[Severity: High]
Can concurrent ioctls on the same fd observe fl->sctx before fl->client_id
and fl->pd are initialized, or use a client_id that a failing INIT ioctl is
about to recycle?

CPU0                              CPU1
fastrpc_init_create_process()
  fastrpc_client_init(fl)
    fastrpc_session_bind(fl)
      WRITE_ONCE(fl->sctx, s)
    ida_alloc_min(..., GFP_KERNEL)
                                  fastrpc_invoke()
                                    if (!fl->sctx)  /* passes */
                                    fastrpc_invoke_send()
                                      msg->client_id =3D fl->client_id
                                        <-- sends 0 and ROOT_PD
    fl->client_id =3D id

fl->client_id and fl->pd are written under fl->mutex, while
fastrpc_invoke_send() and the mmap/mem_map ioctls read them locklessly with
no acquire/release ordering.

Once fl->client_id is stored, a concurrent thread can also read it and send
an RPC to the DSP right before the INIT ioctl fails and
fastrpc_client_exit() returns the id to cctx->client_ida, letting another
fd reuse the same client_id while the first RPC is still in flight.

> +/*
> + * Undo fastrpc_client_init(): the file goes back to what it had before.=
 A
> + * session it adopted stays, one that was bound for it is dropped.
> + */
> +static void fastrpc_client_exit(struct fastrpc_user *fl)
> +{
> +	if (fl->client_id) {
> +		ida_free(&fl->cctx->client_ida, fl->client_id);
> +		fl->client_id =3D 0;
> +	}
> +	if (!fl->sess_adopted)
> +		fastrpc_session_unbind(fl);
> +	fl->sess_adopted =3D false;
> +}
> +
> +/*
> + * The DSP may still be creating the PD when attach or create is interru=
pted or
> + * times out, so the client_id and the session must stay: release sends =
the DSP
> + * release call for that id, and a retry carries on with it. Any other e=
rror
> + * undoes fastrpc_client_init().
> + */
> +static void fastrpc_client_init_failed(struct fastrpc_user *fl, int err)
> +{
> +	if (err !=3D -ERESTARTSYS && err !=3D -ETIMEDOUT)
> +		fastrpc_client_exit(fl);
> +}

[Severity: High]
Does a failing retry or second INIT ioctl on an already-initialized fd free
the active client_id and SMMU session?

When fl->client_id is already non-zero (from a live PD or an earlier
-ETIMEDOUT/-ERESTARTSYS), fastrpc_client_init() returns 0 without recording
that this call did not acquire the client_id or session.  If that call then
fails with any other error (such as -EBADF in fastrpc_map_create() or a DSP
error), fastrpc_client_init_failed() still calls fastrpc_client_exit().

That returns the live client_id to cctx->client_ida, clears fl->client_id
so close() skips releasing the PD on the DSP, and unbinds fl->sctx while
fl->init_mem and existing mappings still use that context bank.

[ ... ]

> @@ -1922,14 +2127,10 @@ static int fastrpc_device_open(struct inode *inod=
e, struct file *filp)
>  	fl->cctx =3D cctx;
>  	fl->is_secure_dev =3D fdevice->secure;
> =20
> -	fl->sctx =3D fastrpc_session_alloc(fl);
> -	if (!fl->sctx) {
> -		dev_err_ratelimited(&rpdev->dev, "No session available\n");
> -		mutex_destroy(&fl->mutex);
> -		kfree(fl);
> -		fastrpc_channel_ctx_put(cctx);
> -		return -EBUSY;
> -	}
> +	/*
> +	 * No session yet: it is allocated when the process attaches or
> +	 * creates a PD.
> +	 */

[Severity: Medium]
Can removing the session cap in open() make fastrpc_rpmsg_remove() hold
cctx->lock with IRQs disabled for an unbounded walk over cctx->users?

Previously, fastrpc_session_alloc() capped cctx->users at
FASTRPC_MAX_SESSIONS.  Now every open fd is still linked onto cctx->users
even when unbound, so during SSR or driver removal fastrpc_rpmsg_remove()
iterates over every open fd under spin_lock_irqsave(&cctx->lock, flags) and
takes user->lock in fastrpc_notify_users() for each idle fd.

Linking fl onto cctx->users only when a session is bound (re-checking
cctx->rpdev under cctx->lock) would keep unbound fds off that IRQ-disabled
teardown walk.

[ ... ]

> @@ -1964,6 +2164,16 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_use=
r *fl, char __user *argp)
>  	if (copy_from_user(&bp, argp, sizeof(bp)))
>  		return -EFAULT;
> =20
> +	/*
> +	 * This call can run on a file that has not attached or created a PD
> +	 * (the library's rpcmem does it when no DMA heap is available), so
> +	 * the file may have no session yet: give it one. It keeps it for
> +	 * attach or create.
> +	 */
> +	err =3D fastrpc_session_bind(fl);
> +	if (err < 0)
> +		return err;
> +
>  	err =3D fastrpc_buf_alloc(fl, fl->sctx->dev, bp.size, &buf);
>  	if (err)
>  		return err;

[Severity: Medium]
Does fastrpc_dmabuf_alloc() leak a newly bound SMMU session when a later
step fails?

fastrpc_session_bind() returns 0 when it newly binds a session, but that
value is discarded.  If fastrpc_buf_alloc(), dma_buf_export(),
get_unused_fd_flags(), or copy_to_user() fails, the context bank stays
pinned on the fd until close() and subsequent INIT calls treat it as
pre-adopted.

[ ... ]

> @@ -2065,6 +2285,78 @@ static int fastrpc_get_info_from_dsp(struct fastrp=
c_user *fl, uint32_t *dsp_attr
>  				       FASTRPC_SCALARS(0, 1, 1), args);
>  }
> =20
> +/*
> + * Ask the DSP for its capabilities on behalf of @fl, for the case that =
the
> + * capabilities were not cached at probe time.
> + *
> + * A file that has a session asks through it. A file that has none yet (=
it did
> + * not attach or create, and did not allocate through the device fd) is =
not
> + * given one: the query goes through the first free CB, as the probe-tim=
e query
> + * does, on a user of its own, and the file stays unbound.
> + */
> +static int fastrpc_query_dsp_attributes(struct fastrpc_user *fl,
> +					uint32_t *dsp_attributes)
> +{
> +	struct fastrpc_channel_ctx *cctx =3D fl->cctx;
> +	struct fastrpc_user *tmp;
> +	unsigned long flags;
> +	int err;
> +
> +	if (READ_ONCE(fl->sctx))
> +		return fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_A=
TTRIBUTES);
> +
> +	tmp =3D kzalloc_obj(*tmp);
> +	if (!tmp)
> +		return -ENOMEM;
> +
> +	spin_lock_init(&tmp->lock);
> +	mutex_init(&tmp->mutex);
> +	INIT_LIST_HEAD(&tmp->pending);
> +	INIT_LIST_HEAD(&tmp->interrupted);
> +	INIT_LIST_HEAD(&tmp->maps);
> +	INIT_LIST_HEAD(&tmp->mmaps);
> +	INIT_LIST_HEAD(&tmp->user);
> +	tmp->cctx =3D cctx;
> +	tmp->pd =3D ROOT_PD;
> +	kref_init(&tmp->refcount);
> +	/* Keep cctx alive for the duration of this user context */
> +	fastrpc_channel_ctx_get(cctx);
> +
> +	tmp->sctx =3D fastrpc_session_alloc(tmp);
> +	if (!tmp->sctx) {
> +		fastrpc_user_put(tmp);
> +		return -EBUSY;
> +	}
> +
> +	/* Linked, so that fastrpc_rpmsg_remove() can abort the query */
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	list_add_tail(&tmp->user, &cctx->users);
> +	spin_unlock_irqrestore(&cctx->lock, flags);
> +
> +	err =3D fastrpc_get_info_from_dsp(tmp, dsp_attributes, FASTRPC_MAX_DSP_=
ATTRIBUTES);

[Severity: Low]
Could the temporary fastrpc_user setup, query, and teardown here be
factored into a helper shared with fastrpc_cap_query_work()?

This duplicates the temporary-user capability query lifecycle from
fastrpc_cap_query_work(), and the two copies have already diverged:
fastrpc_query_dsp_attributes() omits the cctx->rpdev check under cctx->lock
before adding tmp to cctx->users.

[ ... ]

> +	if (err !=3D -ETIMEDOUT) {
> +		spin_lock_irqsave(&cctx->lock, flags);
> +		list_del_init(&tmp->user);
> +		spin_unlock_irqrestore(&cctx->lock, flags);
> +	}
> +
> +	fastrpc_session_free(cctx, tmp->sctx);
> +	tmp->sctx =3D NULL;
> +	fastrpc_user_put(tmp);
> +
> +	return err;
> +}

[Severity: Medium]
Does this free the SMMU context bank while the timed-out capability query
is still in flight on the DSP?

On -ETIMEDOUT, fastrpc_internal_invoke() leaves the invoke context and its
coherent DMA buffer (allocated on tmp->sctx->dev) parked on tmp->pending
awaiting a late response or SSR.  Calling fastrpc_session_free()
unconditionally marks that context bank unused so another process can
immediately reuse it while the DSP still has access to the timed-out query
buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sid-poolin=
g-development-v1-0-e2d93fe7640f@oss.qualcomm.com?part=3D1
