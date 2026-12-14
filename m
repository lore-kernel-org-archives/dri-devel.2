Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD16606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezet8OB8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7808F10E0D1;
	Mon, 14 Dec 2026 06:25:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 297AC10E0D1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:25:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D1B77446D8;
 Mon, 14 Dec 2026 06:25:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E191F00936;
 Mon, 14 Dec 2026 06:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797229528;
 bh=80B9uk9yGyR3Z03Lt/6TIYv6sb+TChlRsdkQYDNfu7Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ezet8OB8oofnbYdPu3MSGPHFngHudZihgu1UkyAsO6dyB08fCMQHRJXItG3M3L2IF
 WE41qvj67Ps4pw1Xp7rYRkcUFNbzKTcG/haT0/jYZnwd2lU5miPtZ/6nuIz/aDCy/c
 YhByGT2Bix7lPeyl9rL7EEGYv0Q9H6nSJvJIDdgGC81Da1wRhXb4e9h8GGYgRBBncl
 o/9Z29eFZHu0Gh93LYOqkdpLTdIQTG1Y84P6gglNm9rrIbgYWD1YiBGlpdhONavihQ
 H05kCyAnvrlbBGZRlACCP3TbH5aLKEbT2GvHflS69GN8bfvXJi7JXTtF4OfdH9M2EG
 6UwYztby+spXg==
Message-ID: <sashiko-outbox-267902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] misc: fastrpc: enable SID pooling on the CDSP
To: "Abhinav Parihar" <abhinav.parihar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-sid-pooling-development-v1-3-e2d93fe7640f@oss.qualcomm.com>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-3-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:25:28 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] misc: fastrpc: fastrpc_client_init_failed() frees live
  client_id and sctx
- [High] misc: fastrpc: INIT rollback races concurrent non-init ioctls
  on fl->sctx
- [High] misc: fastrpc: UAF and race in fastrpc_fl_dev() and
  fastrpc_fl_next_cb()
- [High] misc: fastrpc: non-secure dmabuf alloc exhausts reserved
  dedicated CBs
- [Medium] misc: fastrpc: repeated page alloc/zero/reclaim in
  fastrpc_buf_alloc()
- [Medium] misc: fastrpc: first-fit CB pool contention and rcache
  thrashing
- [Low] misc: fastrpc: private dma-map-ops.h and dev_is_dma_coherent()
  used
- [Low] misc: fastrpc: NULL fl->sctx->dev logged in
  fastrpc_internal_invoke()
--

commit ad5234001a49cd1baf780ab0b32e4a20d60b9a15
Author: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

misc: fastrpc: enable SID pooling on the CDSP

This commit adds fastrpc_pool_setup() to enable CDSP SID pooling before
device nodes are registered when the DSP reports ROOTPD_RPC_HEAP_SUPPORT
and enough CBs are available.  It reserves the first three CBs sorted by
SID for root and signed PDs and pools the remaining CBs for unsigned PDs.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 92971f7d02e1e..f2fb78512b343 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> +static void fastrpc_pool_setup(struct fastrpc_channel_ctx *cctx, struct =
device *rdev)
> +{

[ ... ]

> +	for (i =3D nreserved + 1; i < cctx->sesscount; i++) {
> +		if (dev_is_dma_coherent(cctx->session[i].dev) !=3D
> +		    dev_is_dma_coherent(cctx->session[nreserved].dev)) {
> +			dev_info(rdev, "SID pooling not enabled: the pooled CBs differ in dma=
-coherent\n");
> +			goto unlock;
> +		}
> +	}

[Severity: Low]
Should this driver avoid including linux/dma-map-ops.h and calling
dev_is_dma_coherent()?  That header is documented as internal to
dma_map_ops implementations rather than regular DMA API callers.

Since the CB devices are configured with of_dma_configure(), using
of_dma_is_coherent() or device_get_dma_attr() would avoid reaching into
DMA-core internals.

> +
> +	for (i =3D 0; i < cctx->sesscount; i++) {
> +		sess =3D &cctx->session[i];
> +
> +		if (i < nreserved)
> +			sess->role =3D FASTRPC_CB_DEDICATED;
> +		else
> +			sess->role =3D FASTRPC_CB_POOLED;
> +	}

[Severity: High]
Can unprivileged callers on /dev/fastrpc-cdsp exhaust all three
FASTRPC_RESERVED_CBS dedicated CBs via FASTRPC_IOCTL_ALLOC_DMA_BUFF?

fastrpc_dmabuf_alloc() unconditionally calls fastrpc_session_bind(fl,
false), taking a FASTRPC_CB_DEDICATED CB even on non-secure fds where
is_session_rejected() disallows signed PDs.  If fastrpc_buf_alloc() or
export then fails, it returns without calling fastrpc_session_unbind(fl),
leaving that dedicated CB pinned until close.

Three open() + FASTRPC_IOCTL_ALLOC_DMA_BUFF calls on /dev/fastrpc-cdsp
(even with an unallocatable size) starve all signed PDs, root PD attaches,
and cold-cache capability queries on /dev/fastrpc-cdsp-secure with -EBUSY.

> +
> +	cctx->pool_sess.valid =3D true;
> +	cctx->sid_pooling_active =3D true;

[Severity: High]
Can a failing second or retried INIT_* ioctl free a live client_id and
unbind fl->sctx via fastrpc_client_init_failed()?

fastrpc_client_init() returns 0 when fl->client_id is already non-zero
(either a live PD or one retained after -ETIMEDOUT/-ERESTARTSYS) without
recording that it was pre-existing.  If that call fails in
fastrpc_map_create() (e.g. an invalid filefd) or fastrpc_buf_alloc(),
fastrpc_client_init_failed() -> fastrpc_client_exit() frees fl->client_id
to cctx->client_ida, zeroes it, and unbinds fl->sctx when !fl->sess_adopted.

Another process, including a signed or root PD on
/dev/fastrpc-cdsp-secure, can immediately reuse the live client_id, and
closing the original fd skips fastrpc_release_current_dsp_process(),
leaking the DSP PD.

Unbinding fl->sctx to NULL while pooled-CB mappings remain on fl also lets
a later signed INIT_CREATE bypass the fastrpc_fl_pooled(fl) -EACCES
isolation check, and on dedicated CBs lets another process claim a CB that
still has buffers mapped.

[Severity: High]
Can a failing INIT_* rollback race concurrent non-init ioctls on the same
fd and dereference a NULL fl->sctx->dev?

Only INIT_* ioctls take fl->mutex; FASTRPC_IOCTL_MMAP,
FASTRPC_IOCTL_ALLOC_DMA_BUFF, and other ioctls do not.  Because
fastrpc_client_init() publishes fl->sctx before blocking steps and
fastrpc_client_exit() clears it on error:

CPU0 (INIT_CREATE)                CPU1 (FASTRPC_IOCTL_MMAP)
fastrpc_client_init()
  WRITE_ONCE(fl->sctx, sess)
                                  fastrpc_internal_invoke()
                                    if (!fl->sctx) /* non-NULL */
                                    fastrpc_wait_for_completion()
fastrpc_map_create() -> err
fastrpc_client_init_failed()
  fastrpc_session_unbind()
    WRITE_ONCE(fl->sctx, NULL)
                                    /* returns -ETIMEDOUT */
                                    dev_warn(fl->sctx->dev, ...)
                                      <-- NULL pointer dereference

The same race with a concurrent FASTRPC_IOCTL_ALLOC_DMA_BUFF lets
fastrpc_client_exit() release a dedicated CB while an exported dmabuf is
still mapped in it, or export a pooled-CB dmabuf before fl->sctx is
cleared so a subsequent signed or root PD on fl bypasses
fastrpc_fl_pooled(fl).

[Severity: High]
Can enabling SID pooling trigger use-after-free of rpdev->dev in
fastrpc_fl_dev() and of CB devices in fastrpc_fl_next_cb() during SSR or
channel removal?

Because pool_sess.dev is NULL, fastrpc_fl_dev() falls back to
READ_ONCE(fl->cctx->rpdev) and returns &rpdev->dev without get_device().
Callers such as fastrpc_req_mmap() cache that pointer across blocking
invokes:

CPU0 (fastrpc_req_mmap)           CPU1 (fastrpc_rpmsg_remove)
dev =3D fastrpc_fl_dev(fl)
  /* &rpdev->dev, unpinned */
fastrpc_internal_invoke()
  /* blocks waiting for DSP */
                                  cctx->rpdev =3D NULL
                                  fastrpc_notify_users() /* -EPIPE */
                                  /* returns; rpmsg frees rpdev */
dev_err(dev, ...)
  <-- use-after-free

In addition, fastrpc_fl_next_cb() reads sess->valid without cctx->lock
(racing fastrpc_cb_devices_destroy()) and returns sess without pinning
sess->dev.  Because misc_deregister() does not drain open fds,
fastrpc_cb_devices_destroy() can destroy the CB platform_devices while
concurrent fastrpc_buf_alloc() or fastrpc_map_attach() calls still pass
sess->dev to dma_alloc_coherent() or dma_buf_attach().

[Severity: Medium]
Will fastrpc_buf_alloc() now repeatedly allocate, zero, and free physical
pages across every full pooled CB when SID pooling is active?

fastrpc_buf_alloc() restarts from the first pooled CB and retries
dma_alloc_coherent(..., GFP_KERNEL) on any error.  Because
__iommu_dma_alloc_noncontiguous() allocates and zeroes all backing pages
before attempting iommu_dma_alloc_iova(), each full CB wastes full page
allocation and zeroing before failing with -ENOMEM, and physical OOM
repeats blocking GFP_KERNEL reclaim across every pooled CB.

[Severity: Medium]
Does strict first-fit CB selection in fastrpc_fl_next_cb() introduce
contention and IOVA rcache thrashing across concurrent unsigned PDs?

Because fastrpc_fl_next_cb() always scans from the first pooled CB with no
distribution or full-CB skipping, all concurrent unsigned PDs contend on
the first CB's iova_domain instead of spreading across the pool.  Once
earlier CBs fill up, every fastrpc_map_attach() probes them again and
failed alloc_iova_fast() calls flush every online CPU's IOVA rcache on
those CBs, degrading concurrent per-RPC fastrpc_get_args() allocations.

[Severity: Low]
Should the remaining dev_dbg() and dev_warn() calls in
fastrpc_internal_invoke() use fastrpc_fl_dev(fl) instead of fl->sctx->dev?

With pool_sess.dev set to NULL, the send-error dev_dbg(), timeout
dev_warn(), and signal-interruption dev_dbg() paths log a NULL device
pointer for pooled unsigned PDs instead of the CDSP rpmsg device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sid-poolin=
g-development-v1-0-e2d93fe7640f@oss.qualcomm.com?part=3D3
