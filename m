Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383F6606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAeERkbS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9380C10E112;
	Mon, 14 Dec 2026 06:27:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DFE210E112
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:27:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5946560609;
 Mon, 14 Dec 2026 06:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75F31F01566;
 Mon, 14 Dec 2026 06:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797229652;
 bh=bX9tK/JODUvPh6HJWVNmoW4O/CecKCylppJl5TG0ZE0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FAeERkbSG8gpdXC/5OD4wNuSmnDttNayTITrV8/kxbMjMgJez2C9xsuBvAh97WKTI
 I/SBzQ2TKvY2rf5OYL4ubeMNekMVmuWHASN5rxn1dMAIfqavYP6fruTMsgQ/fEv7Ab
 w2ziNTHGWe+Skj+RwoAdAMX0kavNk7wAih+4XU5/Y3UWKiuB/mL2+xF5f0yD70DhDP
 UDgFfLdfrsCKDxGKiXSGeukSg/Jt73aaM1ZLVcfzYbrODH02TJtJfWj6wJBPHwVvUC
 qH5V2JxhriLM7qQpIxMjHfTWIk1UDYZeD1sWeAs82xe1tdbDnydk2RAQ+S9yU0aQD+
 NYAfm3YN17TCA==
Message-ID: <sashiko-outbox-267904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] misc: fastrpc: add the pooled session
To: "Abhinav Parihar" <abhinav.parihar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-sid-pooling-development-v1-2-e2d93fe7640f@oss.qualcomm.com>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-2-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:27:31 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Critical] misc: fastrpc: failing second INIT tears down active
  client_id and session
- [High] misc: fastrpc: missing fl->mutex lets failing INIT unbind
  active CB
- [High] misc: fastrpc: failing INIT races with invoke causing NULL
  deref
- [High] misc: fastrpc: fastrpc_fl_next_cb() returns unpinned sess->dev
  racing remove
- [Medium] misc: fastrpc: fastrpc_create_maps() masks -ENOSPC with
  -EINVAL
- [Medium] misc: fastrpc: fastrpc_dmabuf_alloc() leaks dedicated CB on
  error paths
- [Medium] misc: fastrpc: fastrpc_query_dsp_attributes() frees CB on
  -ETIMEDOUT
- [Medium] misc: fastrpc: fastrpc_buf_alloc() repeats page alloc and
  reclaim per CB
- [Medium] misc: fastrpc: fastrpc_fl_next_cb() repeats map/sync and
  hot-spots CB 0
- [Medium] misc: fastrpc: direct fl->sctx->dev access in
  fastrpc_internal_invoke()
- [Low] misc: fastrpc: fastrpc_init_create_process() mutates
  is_unsigned_pd early
- [Low] misc: fastrpc: fastrpc_buf_alloc() retries slab OOM and returns
  -ENOSPC
--

commit 5af9ff7a56c9ae042016abf2b50b04e5559e96b6
Author: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

misc: fastrpc: add the pooled session

This commit adds context bank roles (dedicated vs pooled), a per-channel
pooled session for unsigned PDs, and CB fallback iteration for buffer
allocations and dma-buf mappings without activating pooling yet.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 9b0a96384e77c..92971f7d02e1e 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -422,13 +440,13 @@ static int fastrpc_session_required(struct fastrpc_=
user *fl)
>   * session, and read here without it, so each helper reads it once.
>   */
> =20
> -/* Device to name in messages about @fl, which may have no session */
> +/* Device to name in messages about @fl, which may have no session or a =
pooled one */
>  static struct device *fastrpc_fl_dev(struct fastrpc_user *fl)
>  {
>  	struct fastrpc_session_ctx *sctx =3D READ_ONCE(fl->sctx);
>  	struct rpmsg_device *rpdev;
> =20
> -	if (sctx)
> +	if (sctx && sctx->dev)
>  		return sctx->dev;
> =20
>  	rpdev =3D READ_ONCE(fl->cctx->rpdev);

[Severity: Medium]
Should the three remaining direct fl->sctx->dev accesses in
fastrpc_internal_invoke() also be converted to fastrpc_fl_dev(fl)?

fastrpc_internal_invoke() still passes fl->sctx->dev to dev_warn() on
-ETIMEDOUT and to dev_dbg() on send failure or -ERESTARTSYS.  For a file
bound to pool_sess, sctx->dev is NULL, so those messages emit
"(NULL device *)" instead of falling back to &rpdev->dev.  If a
concurrent failing init ioctl clears fl->sctx via fastrpc_session_unbind(),
evaluating fl->sctx->dev is also a NULL pointer dereference.

> @@ -436,12 +454,56 @@ static struct device *fastrpc_fl_dev(struct fastrpc=
_user *fl)
>  	return rpdev ? &rpdev->dev : NULL;
>  }
> =20
> +/* True if @fl is on the pooled session */
> +static bool fastrpc_fl_pooled(struct fastrpc_user *fl)
> +{
> +	struct fastrpc_session_ctx *sctx =3D READ_ONCE(fl->sctx);
> +
> +	return sctx =3D=3D &fl->cctx->pool_sess;
> +}
> +
>  /* True if buffers of @fl are mapped through an SMMU CB that has a SID */
>  static bool fastrpc_fl_has_sid(struct fastrpc_user *fl)
>  {
>  	struct fastrpc_session_ctx *sctx =3D READ_ONCE(fl->sctx);
> =20
> -	return sctx && sctx->sid;
> +	return sctx && (sctx =3D=3D &fl->cctx->pool_sess || sctx->sid);
> +}
> +
> +/*
> + * Walk the CBs that may serve a request of @fl. @pos is the cursor and =
starts
> + * at 0.
> + *
> + * A file with a CB of its own has exactly one candidate. A file on the =
pooled
> + * session gets every pooled CB, starting from the first one of the pool=
, in
> + * index order, whatever the size of the request.
> + *
> + * Returns NULL when there is no further candidate.
> + */
> +static struct fastrpc_session_ctx *fastrpc_fl_next_cb(struct fastrpc_use=
r *fl,
> +						      unsigned int *pos)
> +{
> +	struct fastrpc_channel_ctx *cctx =3D fl->cctx;
> +	struct fastrpc_session_ctx *sctx =3D READ_ONCE(fl->sctx);
> +	unsigned int i;
> +
> +	if (!sctx)
> +		return NULL;
> +
> +	if (sctx !=3D &cctx->pool_sess)
> +		return (*pos)++ ? NULL : sctx;
> +
> +	for (i =3D *pos; i < cctx->sesscount; i++) {
> +		struct fastrpc_session_ctx *sess =3D &cctx->session[i];
> +
> +		if (sess->role =3D=3D FASTRPC_CB_POOLED && sess->valid) {
> +			*pos =3D i + 1;
> +			return sess;
> +		}
> +	}
> +	*pos =3D cctx->sesscount;
> +
> +	return NULL;
>  }

[Severity: High]
Can fastrpc_fl_next_cb() return a sess->dev that is freed concurrently by
fastrpc_cb_devices_destroy()?

fastrpc_fl_next_cb() reads sess->valid without cctx->lock and returns sess
without taking a get_device(sess->dev) reference.  During DSP SSR,
fastrpc_rpmsg_remove() deregisters the misc device (which does not wait
for active ioctls on already-open fds) and destroys all CB platform
devices:

CPU0                              CPU1
                                  fastrpc_buf_alloc()
                                    fastrpc_fl_next_cb()
                                      reads sess->valid =3D=3D true
                                      returns sess
fastrpc_rpmsg_remove()
  fastrpc_cb_devices_destroy()
    sess->valid =3D false
    of_platform_device_destroy()
      platform_device_unregister()
                                    dma_alloc_coherent(sess->dev, ...)
                                      <-- use-after-free

The same race applies to dma_buf_attach(map->buf, sess->dev) in
fastrpc_map_attach().

> @@ -575,22 +637,34 @@ static int __fastrpc_buf_alloc(struct fastrpc_user =
*fl, struct device *dev,
>  	return 0;
>  }
> =20
> -static int fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
> -			     u64 size, struct fastrpc_buf **obuf)
> +/*
> + * Allocate a buffer that the DSP reaches through an SMMU CB. The CB com=
es from
> + * the file's session: its own CB, or the pooled CBs, tried one by one f=
rom the
> + * first pooled CB until one can place the request. If none can, the req=
uest
> + * fails with -ENOSPC.
> + */
> +static int fastrpc_buf_alloc(struct fastrpc_user *fl, u64 size,
> +			     struct fastrpc_buf **obuf)
>  {
> -	int ret;
> -	struct fastrpc_buf *buf;
> +	struct fastrpc_session_ctx *sess;
> +	unsigned int pos =3D 0;
> +	int ret =3D -EINVAL;
> =20
> -	ret =3D __fastrpc_buf_alloc(fl, dev, size, obuf);
> -	if (ret)
> -		return ret;
> +	while ((sess =3D fastrpc_fl_next_cb(fl, &pos))) {
> +		ret =3D __fastrpc_buf_alloc(fl, sess->dev, size, obuf);
> +		if (ret)
> +			continue;
> =20
> -	buf =3D *obuf;
> +		if (sess->sid)
> +			(*obuf)->dma_addr +=3D fastrpc_sid_offset(fl->cctx, sess);
> =20
> -	if (fl->sctx && fl->sctx->sid)
> -		buf->dma_addr +=3D fastrpc_sid_offset(fl->cctx, fl->sctx);
> +		return 0;
> +	}
> =20
> -	return 0;
> +	if (ret =3D=3D -ENOMEM && fastrpc_fl_pooled(fl))
> +		ret =3D -ENOSPC;
> +
> +	return ret;
>  }

[Severity: Medium]
Does retrying __fastrpc_buf_alloc() from pos 0 across every pooled CB
repeat physical page allocation and GFP_KERNEL reclaim stalls?

__iommu_dma_alloc_noncontiguous() allocates and zeroes all physical pages
before iommu_dma_alloc_iova() checks whether the CB has free IOVA space.
Once early pooled CBs fill up, every allocation on the invoke path
(fastrpc_get_args()) allocates, zeroes, and frees all pages for each full
CB before reaching a CB with space.

Because __fastrpc_buf_alloc() returns -ENOMEM for both physical OOM and
IOVA exhaustion, genuine physical OOM also repeats blocking GFP_KERNEL
reclaim across every pooled CB and then reports -ENOSPC instead of
-ENOMEM.

[Severity: Low]
Under host slab OOM, does calling __fastrpc_buf_alloc() inside the CB loop
redundantly retry kzalloc_obj(*buf) for every pooled CB and then rewrite
-ENOMEM to -ENOSPC?

Unlike fastrpc_map_attach(), which allocates struct fastrpc_map once
before the loop, __fastrpc_buf_alloc() allocates struct fastrpc_buf on
every iteration.  Allocating buf once before the loop avoids redundant OOM
retries and preserves -ENOMEM on slab failure.

[ ... ]

> @@ -1039,24 +1105,47 @@ static int fastrpc_map_attach(struct fastrpc_user=
 *fl, int fd,
>  		goto get_err;
>  	}
> =20
> -	map->attach =3D dma_buf_attach(map->buf, sess->dev);
> -	if (IS_ERR(map->attach)) {
> -		dev_err(sess->dev, "Failed to attach dmabuf\n");
> -		err =3D PTR_ERR(map->attach);
> -		goto attach_err;
> -	}
> +	/*
> +	 * Map through the file's CB. A file on the pooled session may have
> +	 * several candidate CBs: if one has no room (-ENOMEM) the next pooled
> +	 * CB is tried, and when none can place the buffer the request fails
> +	 * with -ENOSPC.
> +	 */
> +	while ((sess =3D fastrpc_fl_next_cb(fl, &pos))) {
> +		map->attach =3D dma_buf_attach(map->buf, sess->dev);
> +		/*
> +		 * A failed attach says nothing about room in this CB, so it ends
> +		 * the search. Only -ENOMEM from the mapping below, which is what a
> +		 * full CB returns, moves on to the next CB.
> +		 */
> +		if (IS_ERR(map->attach)) {
> +			dev_err(sess->dev, "Failed to attach dmabuf\n");
> +			err =3D PTR_ERR(map->attach);
> +			goto attach_err;
> +		}
> +
> +		table =3D dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
> +		if (!IS_ERR(table))
> +			break;
> =20
> -	table =3D dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
> -	if (IS_ERR(table)) {
>  		err =3D PTR_ERR(table);
> -		goto map_err;
> +		dma_buf_detach(map->buf, map->attach);
> +		if (err !=3D -ENOMEM)
> +			goto attach_err;
> +	}

[Severity: Medium]
Does always starting the scan at index 0 hot-spot the first pooled CB and
repeat expensive map/sync work for every full CB?

All concurrent unsigned PDs funnel their per-invoke allocations and
mappings onto the first pooled CB's IOMMU domain locks while the other
pooled CBs stay idle.  Once early CBs fill with large buffers, every new
fastrpc_map_attach() repeats dma_buf_attach() (duplicating the sg_table),
dma_buf_map_sgt_unlocked(), and dma_buf_detach() for each full CB; on
non-coherent CDSP CBs (such as sm8450), iommu_dma_map_sg() runs
full-buffer CPU cache maintenance before iommu_dma_alloc_iova() fails.

> +
> +	if (!sess) {
> +		if (err =3D=3D -ENOMEM && fastrpc_fl_pooled(fl))
> +			err =3D -ENOSPC;
> +		goto attach_err;
>  	}

[Severity: Medium]
Does fastrpc_create_maps() mask this -ENOSPC with -EINVAL on the
FASTRPC_IOCTL_INVOKE path?

drivers/misc/fastrpc.c:fastrpc_create_maps() {
	...
		err =3D fastrpc_map_create(ctx->fl, ctx->args[i].fd, ctx->args[i].length,
					 ctx->args[i].attr, &ctx->maps[i], take_ref, mflags);
		if (err) {
			dev_err(dev, "Error Creating map %d\n", err);
			return -EINVAL;
		}
	...
}

When all pooled CBs run out of IOVA space while mapping a dmabuf argument
during an invoke, userspace receives -EINVAL instead of -ENOSPC, breaking
the error contract used by fastrpc_map_attach() and the other map/alloc
ioctls.

[ ... ]

> @@ -1649,16 +1738,17 @@ static void fastrpc_session_free(struct fastrpc_c=
hannel_ctx *cctx,
>  }

[Severity: Medium]
Can fastrpc_query_dsp_attributes() call fastrpc_session_free() while a
timed-out capability query still has ctx->buf mapped in that CB?

On -ETIMEDOUT, fastrpc_query_dsp_attributes() keeps tmp linked on
cctx->users because ctx and ctx->buf remain live on tmp->sctx->dev for a
late DSP reply or SSR, yet it still unconditionally calls
fastrpc_session_free(cctx, tmp->sctx).  That marks the dedicated CB unused
so another process can claim it concurrently with the in-flight DSP DMA
and later fastrpc_buf_free().

> =20
>  /*
> - * Give @fl its session, the first free CB, if it has none. A file that =
has a
> - * session keeps it; a session is allocated once and never moved.
> + * Give @fl its session if it has none: the pooled session when @pooled,=
 else
> + * the first free CB. A file that has a session keeps it; a session is
> + * allocated once and never moved.
>   *
>   * Returns 0 if it bound a session now, 1 if the file already had one, a=
nd
> - * -EBUSY if every CB is taken.
> + * -EBUSY if no suitable session is available.
>   */
> -static int fastrpc_session_bind(struct fastrpc_user *fl)
> +static int fastrpc_session_bind(struct fastrpc_user *fl, bool pooled)
>  {
>  	struct fastrpc_channel_ctx *cctx =3D fl->cctx;
> -	struct fastrpc_session_ctx *session;
> +	struct fastrpc_session_ctx *session =3D NULL;
>  	unsigned long flags;
>  	int err =3D 0;
> =20
> @@ -1668,7 +1758,13 @@ static int fastrpc_session_bind(struct fastrpc_use=
r *fl)
>  		goto unlock;
>  	}
> =20
> -	session =3D __fastrpc_session_alloc(cctx);
> +	if (pooled) {
> +		if (cctx->sid_pooling_active)
> +			session =3D &cctx->pool_sess;
> +	} else {
> +		session =3D __fastrpc_session_alloc(cctx);
> +	}
> +
>  	if (!session) {
>  		err =3D -EBUSY;
>  		goto unlock;

[Severity: High]
Can a failing init ioctl unbind a CB while a concurrent
fastrpc_dmabuf_alloc() has already allocated persistent buffers in it?

Only the init ioctls take fl->mutex via fastrpc_init_ioctl().
fastrpc_dmabuf_alloc() runs without fl->mutex and calls
fastrpc_session_bind(fl, false), which returns 1 for any non-NULL fl->sctx
(including pool_sess) without setting fl->sess_adopted:

CPU0                              CPU1
fastrpc_init_create_process()
  fastrpc_client_init()
    fastrpc_session_bind()
    fl->sess_adopted =3D false
                                  fastrpc_dmabuf_alloc()
                                    fastrpc_session_bind(fl, false)
                                      sees fl->sctx !=3D NULL, returns 1
                                    fastrpc_buf_alloc()
                                      maps dma-buf into CB
  ... fails ...
  fastrpc_client_exit()
    if (!fl->sess_adopted)
      fastrpc_session_unbind(fl)  <-- CB freed while buffer stays mapped

For a dedicated CB, session->used is cleared so another process can reuse
the CB while the buffer remains mapped.  For a failing unsigned create on
pool_sess, fastrpc_session_unbind() clears fl->sctx to NULL so a later
signed FASTRPC_IOCTL_INIT_CREATE bypasses the -EACCES check while
pooled-CB mappings remain on the file.

> @@ -1692,7 +1788,8 @@ static void fastrpc_session_unbind(struct fastrpc_u=
ser *fl)
>  	spin_lock_irqsave(&cctx->lock, flags);
>  	session =3D fl->sctx;
>  	if (session) {
> -		session->used =3D false;
> +		if (session !=3D &cctx->pool_sess)
> +			session->used =3D false;
>  		WRITE_ONCE(fl->sctx, NULL);
>  	}
>  	spin_unlock_irqrestore(&cctx->lock, flags);

[Severity: High]
Can fastrpc_session_unbind() clear fl->sctx to NULL while a concurrent
fastrpc_internal_invoke() is using it?

Non-init ioctls enter fastrpc_internal_invoke() without fl->mutex and
check if (!fl->sctx) once at entry:

CPU0                              CPU1
fastrpc_init_create_process()
  fastrpc_client_init()
    binds fl->sctx, fl->client_id
                                  fastrpc_internal_invoke()
                                    if (!fl->sctx) -> passes
  ... fails ...
  fastrpc_client_exit()
    ida_free(..., fl->client_id)
    fastrpc_session_unbind(fl)
      fl->sctx =3D NULL
                                    dev_warn(fl->sctx->dev, ...)
                                      <-- NULL pointer dereference

If CPU1 is in fastrpc_get_args() instead, fastrpc_fl_has_sid() sees NULL
and silently falls back to fastrpc_remote_heap_alloc() without a SID.
Freeing fl->client_id concurrently also lets another PD reuse the same
client_id while CPU1's RPC is still in flight on the DSP.

> @@ -1712,16 +1809,20 @@ static void fastrpc_session_unbind(struct fastrpc=
_user *fl)
>   * The caller holds fl->mutex: attach and create decide the session and =
the
>   * client_id of the file, so two of them on one file must not overlap.
>   */
> -static int fastrpc_client_init(struct fastrpc_user *fl)
> +static int fastrpc_client_init(struct fastrpc_user *fl, bool pooled)
>  {
>  	int id, err;
> =20
>  	lockdep_assert_held(&fl->mutex);
> =20
> +	/* A call that needs a CB of its own must not find the pool */
> +	if (!pooled && fastrpc_fl_pooled(fl))
> +		return -EACCES;
> +
>  	if (fl->client_id)
>  		return 0;
> =20
> -	err =3D fastrpc_session_bind(fl);
> +	err =3D fastrpc_session_bind(fl, pooled);
>  	if (err < 0)
>  		return err;

[Severity: Critical]
If a second init ioctl fails on an already-initialized file, does
fastrpc_client_exit() tear down the active client_id and session?

After a successful FASTRPC_IOCTL_INIT_CREATE (leaving fl->sess_adopted
false), a second FASTRPC_IOCTL_INIT_CREATE on the same fd with non-zero
init.filelen and an invalid init.filefd passes fastrpc_client_init()
(because fl->client_id is already set) and then fails in
fastrpc_map_create(), jumping to fastrpc_client_init_failed() ->
fastrpc_client_exit().

fastrpc_client_exit() frees the live PD's client_id back into client_ida
and zeroes fl->client_id, so fastrpc_device_release() skips releasing the
DSP PD on close while fastrpc_user_free() frees its DMA buffers (DSP DMA
use-after-free).  It also calls fastrpc_session_unbind(fl), marking a
dedicated CB unused while buffers remain mapped, or clearing pool_sess so
a third signed FASTRPC_IOCTL_INIT_CREATE bypasses the -EACCES guard while
pooled-CB mappings remain in fl->maps.

[ ... ]

> @@ -1941,7 +2043,26 @@ static int fastrpc_init_create_process(struct fast=
rpc_user *fl,
>  		goto err;
>  	}
> =20
> -	err =3D fastrpc_client_init(fl);
> +	/*
> +	 * The unsigned attribute decides the session: an unsigned PD uses the
> +	 * pooled CBs when pooling is active, a signed PD takes a CB of its own.
> +	 * Without pooling both take the first free CB, as before.
> +	 */
> +	fl->is_unsigned_pd =3D unsigned_module;
> +
> +	/*
> +	 * A signed PD must never run on the pooled session. Nothing binds the
> +	 * pool before the PD type is known, so this should not happen; fail the
> +	 * call instead of trying to move the file, as the buffers it may alrea=
dy
> +	 * hold are mapped in a pooled CB.
> +	 */
> +	if (!fl->is_unsigned_pd && fastrpc_fl_pooled(fl)) {
> +		err =3D -EACCES;
> +		goto err;
> +	}
> +
> +	err =3D fastrpc_client_init(fl, fl->cctx->sid_pooling_active &&
> +				  fl->is_unsigned_pd);
>  	if (err)
>  		goto err;

[Severity: Low]
Can assigning fl->is_unsigned_pd before validation leave stale state on
rejected or failed calls?

A signed FASTRPC_IOCTL_INIT_CREATE on a file already bound to pool_sess
overwrites fl->is_unsigned_pd to false before returning -EACCES, and a
failed unsigned create leaves fl->is_unsigned_pd set to true because
fastrpc_client_exit() does not clear it.  The fastrpc_fl_pooled(fl) check
here also duplicates the -EACCES check in fastrpc_client_init(); passing
unsigned_module directly to fastrpc_client_init() and setting
fl->is_unsigned_pd only after initialization succeeds avoids both.

[ ... ]

> @@ -2166,15 +2286,18 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_us=
er *fl, char __user *argp)
> =20
>  	/*
>  	 * This call can run on a file that has not attached or created a PD
> -	 * (the library's rpcmem does it when no DMA heap is available), so
> -	 * the file may have no session yet: give it one. It keeps it for
> -	 * attach or create.
> +	 * (the library's rpcmem does it when no DMA heap is available). The
> +	 * type of the PD is not known yet, and a buffer allocated here stays
> +	 * mapped in its CB until it is freed, so it must never land on the
> +	 * pooled CBs, which unsigned PDs share: the file gets a CB of its own.
> +	 * If all of them are taken this fails with -EBUSY, which is deliberate:
> +	 * failing is safer than exposing the buffer.
>  	 */
> -	err =3D fastrpc_session_bind(fl);
> +	err =3D fastrpc_session_bind(fl, false);
>  	if (err < 0)
>  		return err;
> =20
> -	err =3D fastrpc_buf_alloc(fl, fl->sctx->dev, bp.size, &buf);
> +	err =3D fastrpc_buf_alloc(fl, bp.size, &buf);
>  	if (err)
>  		return err;

[Severity: Medium]
Does fastrpc_dmabuf_alloc() leak a newly bound dedicated CB when
fastrpc_buf_alloc() or dma-buf export fails?

fastrpc_session_bind(fl, false) returns 0 when it newly binds a CB and 1
when the file already had one, but the return value is discarded.  If
fastrpc_buf_alloc(), dma_buf_export(), get_unused_fd_flags(), or
copy_to_user() fails, the newly bound dedicated CB is never unbound via
fastrpc_session_unbind(fl) and stays pinned until the fd is closed, also
causing a later unsigned PD create on that fd to adopt the dedicated CB
instead of pool_sess.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sid-poolin=
g-development-v1-0-e2d93fe7640f@oss.qualcomm.com?part=3D2
