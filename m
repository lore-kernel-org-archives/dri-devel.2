Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D06606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx+1oPYz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAAC410EA7E;
	Mon, 28 Dec 2026 05:56:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1876110EA7E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:56:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E55F60F36;
 Mon, 28 Dec 2026 05:56:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841BB1F000D9;
 Mon, 28 Dec 2026 05:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437386;
 bh=nQiVhVc4Avy0SF7iZlWv+/ebDVcZdv2YxbadwdyMgL0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gx+1oPYzEz0BxVJeOWPfktnICOakm797M1/ibqf+IHyuFzT9nkl61PJQ7/vTO0N/r
 S0unOFFiwOwhi6P4RwJbE2gsIwZuWt8SscR8OFNbFRURvllPa/0jtYq6FD8d3zMNFM
 /oGH8+WCLGGv44D5t8YgID/IGj97KOffOY2Q/MUjyfm+0UzHS1h4NCJ/xmOjSsUE4x
 IlkhzSqZLqAydVFuo0J1M3rD8jdnGJhRxQB3tWAcV+L5ZCfjwy1uoZnn1Lr3+omd3i
 ARWYXk/9qJPqLYt4DJ20Il+Ze5sA09QV429v5l7xBlKFZFuAQaXrfBNbvE7Nj8FXsK
 15EfHFqUPNxgA==
Message-ID: <sashiko-outbox-290022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/26] accel/qda: Add invocation through the legacy
 FastRPC shim
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-14-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-14-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:56:26 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] accel/qda: legacy DMA handle IOMMU mappings torn down on invoke
  return
- [High] accel/qda: legacy non-fd buffer args rejected with -EINVAL in
  invoke path
- [High] accel/qda: premature drm_dev_put() and xa_destroy() UAF on
  legacy invoke
- [High] accel/qda: deferred DMA-BUF unmap in put_work corrupts
  non-coherent buffers
- [High] accel/qda: qda_shim_invoke() imports fd 0 and zero-length
  arguments
- [High] accel/qda: unplug TOCTOU UAF in qda_shim_invoke() and
  qda_rpmsg_remove()
- [High] accel/qda: undrained ctx->put_work UAF after qda_rpmsg_remove()
- [Medium] accel/qda: legacy DMA handle 0 args mishandled in invoke and
  resolve paths
- [Medium] accel/qda: calculate_vma_offset() omits vm_pgoff and
  truncates 64-bit ptr
- [Medium] accel/qda: qda_shim_invoke() silently ignores
  fastrpc_invoke_args.attr
- [Medium] accel/qda: qda_shim_invoke() serializes and remaps DMA-BUFs
  per invoke
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID on 32-bit
  dma_addr_t
- [Low] accel/qda: commit message contradicts bounds check in
  resolve_arg_buffer()
- [Low] accel/qda: per-argument mmap_read_lock() in
  calculate_vma_offset() loop
--

commit 4f6b2f691129f9ae41d80b4215513377f84098f6
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add invocation through the legacy FastRPC shim

This commit implements FASTRPC_IOCTL_INVOKE in the legacy FastRPC shim
and adds qda_fastrpc_invoke_legacy() to translate legacy user-pointer
and fd arguments into the core invocation path.

> the offset into the buffer is recovered from that mapping. Unlike
> handle-named arguments, these are not checked against the size of the
> buffer they name.

[Severity: Low]
Is this sentence accurate?  process_msg_buffer() translates the legacy
user pointer via calculate_vma_offset() and passes it to
resolve_arg_buffer(), which enforces the same offset and length bounds
check as for accel GEM handles (as does process_dma_handle()).

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index b460aa5c79852..cc7c02f6b5f3b 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c
> @@ -58,6 +58,27 @@ static void setup_pages_from_gem_obj(struct qda_gem_ob=
j *qda_gem_obj,
>  	pages->size =3D qda_gem_obj->size;
>  }
> =20
> +/*
> + * Translate an address in the caller's own mapping of a buffer into an =
offset
> + * within that buffer. The in-page bits are kept, since the DSP takes the
> + * in-page offset from the low bits of the address it is given.
> + */
> +static int calculate_vma_offset(u64 user_ptr, u64 *offset)
> +{
> +	struct vm_area_struct *vma;
> +	int ret =3D -EFAULT;
> +
> +	mmap_read_lock(current->mm);
> +	vma =3D vma_lookup(current->mm, user_ptr);
> +	if (vma) {
> +		*offset =3D user_ptr - vma->vm_start;
> +		ret =3D 0;
> +	}
> +	mmap_read_unlock(current->mm);
> +
> +	return ret;
> +}

[Severity: Medium]
Does calculate_vma_offset() omit vma->vm_pgoff when computing the buffer
offset?  If a DMA-BUF is mapped at a non-zero file offset or its VMA is
split by partial munmap() or mprotect(), dropping
((u64)vma->vm_pgoff << PAGE_SHIFT) shifts the offset backward within the
buffer, still passes resolve_arg_buffer(), and causes the DSP to read or
overwrite the wrong pages.

On 32-bit kernels, passing a u64 user_ptr above ULONG_MAX is also
silently truncated to unsigned long in vma_lookup(), which can match an
unrelated low VMA and fail later with -EINVAL instead of -EFAULT.
calculate_vma_offset() also does not verify that the VMA maps
ctx->gem_objs[i], so a pointer into an unrelated VMA silently derives an
offset into the buffer.

[ ... ]

> @@ -431,9 +463,21 @@ static int process_msg_buffer(struct qda_fastrpc_inv=
oke_ctx *ctx, int i,
>  	u64 len =3D ctx->args[i].length;
>  	struct qda_gem_obj *qda_gem_obj;
>  	u64 unaligned_addr;
> +	u64 offset;
>  	int err;
> =20
> -	err =3D resolve_arg_buffer(ctx, i, &qda_gem_obj);
> +	if (ctx->gem_objs[i]) {
> +		offset =3D 0;
> +		if (ctx->args[i].offset) {
> +			err =3D calculate_vma_offset(ctx->args[i].offset, &offset);
> +			if (err)
> +				return err;
> +		}

[Severity: Low]
Should mmap_read_lock(current->mm) be acquired once across the buffer
loop instead of per argument?  qda_fastrpc_get_args() calls
process_msg_buffer() up to 510 times per FASTRPC_IOCTL_INVOKE without
doing user copies or allocations inside the loop, so locking mm->mmap_lock
on every buffer adds avoidable rwsem contention in multi-threaded
workloads.

> +	} else {
> +		offset =3D ctx->args[i].offset;
> +	}
> +
> +	err =3D resolve_arg_buffer(ctx, i, offset, &qda_gem_obj);
>  	if (err)
>  		return err;

[Severity: High]
Does this reject legacy non-fd buffer arguments with -EINVAL?  Legacy
/dev/fastrpc-* callers pass ordinary user-memory in/out buffers with
fd < 0 and length > 0, which drivers/misc/fastrpc.c copies inline via
copy_from_user() and copy_to_user().  Here shim_import_fd() returns NULL
for fd < 0, qda_fastrpc_invoke_legacy() leaves ctx->gem_objs[i] NULL and
args[i].handle zero, and resolve_arg_buffer() returns -EINVAL whenever
both are zero.

[ ... ]

> -	unaligned_addr =3D qda_gem_dsp_addr(qda_gem_obj) + ctx->args[i].offset;
> +	unaligned_addr =3D qda_gem_dsp_addr(qda_gem_obj) + offset;

[Severity: Medium]
Does qda_gem_dsp_addr() truncate the stream ID when
CONFIG_ARCH_DMA_ADDR_T_64BIT is disabled?  qda_gem_dsp_addr() returns
dma_addr_t, which is u32 on 32-bit non-LPAE ARCH_QCOM builds permitted by
Kconfig, while default_soc_data and kaanapali_soc_data place the stream
ID at bit 32 or bit 56.  Narrowing to dma_addr_t strips the stream ID
before assigning unaligned_addr, causing the DSP to address context
bank 0 and trigger SMMU faults; returning u64 avoids the truncation.

[ ... ]

> +int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *=
session,
> +			      u32 handle, u32 sc, struct qda_legacy_invoke_arg *legacy_args)
> +{

[ ... ]

> +	/* Dropped by qda_fastrpc_context_free(), as for the accel UAPI path */
> +	qda_session_get(session);
> +	ctx->session =3D session;

[Severity: High]
Can this lead to a use-after-free on qdev and qdev->ctx_xa when an
interrupted legacy invocation outlives the open /dev/fastrpc-* file?
legacy_session_destroy() drops drm_dev_put() immediately on close instead
of waiting for qda_session_release(), so if a signal interrupts
wait_for_completion_interruptible() and the process exits during
qda_rpmsg_remove(), qdev can be freed before ctx->put_work runs:

CPU0 (ioctl / close)              CPU1 (rpmsg / remove)
qda_fastrpc_invoke_legacy()
  qda_session_get(session)
  qda_rpmsg_send_msg()
  (signal -> -ERESTARTSYS)
  kref_put(&ctx->refcount, ...)
legacy_session_destroy()
  qda_session_put(session)
  drm_dev_put(drm_dev)
                                  qda_rpmsg_cb()
                                    schedule_work(&ctx->put_work)
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_deinit_device()
                                    devm drm_dev_put()  (frees qdev)
                                  qda_fastrpc_context_put_wq()
                                    xa_erase(&ctx->qdev->ctx_xa, ...)
                                      <-- use-after-free

Even without closing the file, qda_rpmsg_remove() calls
qda_deinit_device() -> xa_destroy(&qdev->ctx_xa) immediately after
qda_fastrpc_flush_pending() wakes sleeping callers, so a woken thread
can run xa_erase() concurrently with or after xa_destroy().  Moving
drm_dev_put() into qda_session_release() and draining active contexts
before xa_destroy() would keep qdev and ctx_xa alive until the last
context finishes.

[ ... ]

> +		for (i =3D 0; i < nscalars; ++i) {
> +			args[i].offset =3D legacy_args[i].ptr;
> +			args[i].length =3D legacy_args[i].length;
> +			/* process_dma_handle() skips handle args whose handle is 0 */
> +			args[i].handle =3D (i >=3D ctx->nbufs && legacy_args[i].obj) ?
> +					 (u32)legacy_args[i].fd : 0;
> +			ctx->gem_objs[i] =3D legacy_args[i].obj;
> +		}

[Severity: Medium]
Does this mishandle both empty DMA handle arguments and valid DMA-BUFs
on fd 0?  When a handle argument (i >=3D ctx->nbufs) has fd < 0,
ctx->gem_objs[i] is NULL and args[i].handle is 0, but
qda_fastrpc_get_args() still calls process_dma_handle() unconditionally
(even when length =3D=3D 0) and resolve_arg_buffer() fails the invocation
with -EINVAL instead of skipping the slot.

Conversely, if a valid DMA-BUF is open on fd 0, ctx->gem_objs[i] is
non-NULL while args[i].handle is 0; resolve_arg_buffer() bypasses the
zero-handle check and process_dma_handle() writes reserved handle 0 (the
handlelist terminator sentinel) onto the DSP wire.

[ ... ]

> +	err =3D qda_fastrpc_invoke_common(qdev, ctx);
> +
> +	kref_put(&ctx->refcount, qda_fastrpc_context_free);

[Severity: High]
Does dropping ctx->gem_objs[i] here tear down legacy DMA handle IOMMU
mappings as soon as the invocation returns?  In drivers/misc/fastrpc.c,
DMA handle arguments (i >=3D ctx->nbufs) remain mapped for the session
until the DSP returns them in handlelist or the session closes.  Here
shim_import_fd() creates a refcount-1 GEM object for an external
DMA-BUF, qda_fastrpc_context_free() drops that sole reference on invoke
return and unmaps it via drm_prime_gem_destroy(), and
qda_fastrpc_cleanup_handlelist() skips legacy sessions because
ctx->session->file is NULL, so any DSP access to a retained handle
after the ioctl returns will hit an SMMU fault or stale IOVA.

> +
> +	return err;

[Severity: High]
Can returning 0 while ctx->put_work is still pending corrupt cached
external DMA-BUFs on non-coherent context banks?  qda_rpmsg_cb() calls
complete(&ctx->work) before schedule_work(&ctx->put_work), so the ioctl
can return to userspace before qda_fastrpc_context_free() unmaps the
per-invoke imported buffers:

CPU0 (ioctl / userspace)          CPU1 (rpmsg / kworker)
                                  qda_rpmsg_cb()
                                    complete(&ctx->work)
qda_fastrpc_invoke_legacy()
  kref_put(&ctx->refcount, ...)
  return 0
userspace writes to DMA-BUF
                                    schedule_work(&ctx->put_work)
                                  qda_fastrpc_context_put_wq()
                                    drm_prime_gem_destroy()
                                      dma_buf_unmap_sgt_unlocked()
                                        dcache_inval_poc_nosync()
                                          <-- discards user writes

On arm64 non-coherent context banks (such as SDM845),
dma_unmap_sgtable(..., DMA_BIDIRECTIONAL, 0) runs invalidate-only cache
maintenance in arch_sync_dma_for_cpu(), silently discarding dirty cache
lines written by userspace after FASTRPC_IOCTL_INVOKE returned.

[Severity: High]
Can an undrained ctx->put_work also cause a use-after-free in
qda_fastrpc_context_free() after qda_rpmsg_remove() even on normal
completion?  qda_rpmsg_cb() clears send_ref_held, wakes the caller,
schedules ctx->put_work on system_wq, and exits drm_dev_exit():

CPU0 (ioctl / close)              CPU1 (rpmsg / remove / kworker)
                                  qda_rpmsg_cb()
                                    qda_fastrpc_claim_response()
                                    complete(&ctx->work)
                                    schedule_work(&ctx->put_work)
                                    drm_dev_exit()
qda_fastrpc_invoke_legacy()
  kref_put(&ctx->refcount, ...)
legacy_session_destroy()
  drm_dev_put(drm_dev)
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_fastrpc_flush_pending()
                                    qda_deinit_device()
                                    devm drm_dev_put()  (frees qdev)
                                  qda_fastrpc_context_put_wq()
                                    xa_erase(&ctx->qdev->ctx_xa, ...)
                                      <-- use-after-free

Because send_ref_held is already false, qda_fastrpc_flush_pending()
skips ctx and qda_rpmsg_remove() never flushes ctx->put_work before
destroying ctx_xa and releasing qdev (or unloading the module).

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> index 61ced41107d8e..fde9dcf7940ba 100644
> --- a/drivers/accel/qda/qda_fastrpc_shim.c
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c

[ ... ]

> @@ -54,6 +56,25 @@ struct qda_shim_dev {
> =20
>  static const struct file_operations qda_shim_fops;
> =20
> +/* A negative @fd means the argument has no buffer, which is not an erro=
r */
> +static struct drm_gem_object *shim_import_fd(struct qda_session *session=
, s32 fd)
> +{
> +	struct drm_gem_object *obj;
> +	struct dma_buf *dmabuf;
> +
> +	if (fd < 0)
> +		return NULL;
> +
> +	dmabuf =3D dma_buf_get(fd);

[Severity: High]
Does shim_import_fd() break legacy invocations that pass fd =3D=3D 0 or
zero-length arguments?  In drivers/misc/fastrpc.c, fastrpc_create_maps()
skips DMA-BUF import when fd =3D=3D 0, fd =3D=3D -1, or length =3D=3D 0.  B=
ecause
shim_import_fd() only skips fd < 0 and qda_shim_invoke() calls it even
when uargs[i].length =3D=3D 0, a zero-initialized empty fastrpc_invoke_args
entry passes fd 0 (stdin) to dma_buf_get() and aborts the ioctl with
-EINVAL or -EBADF.

[ ... ]

> +	for (i =3D 0; i < nargs; ++i) {
> +		struct drm_gem_object *obj;
> +
> +		largs[i].ptr =3D uargs[i].ptr;
> +		largs[i].length =3D uargs[i].length;
> +		largs[i].fd =3D uargs[i].fd;

[Severity: Medium]
Should qda_shim_invoke() reject non-zero uargs[i].attr instead of
silently ignoring it?  A legacy caller setting FASTRPC_ATTR_SECUREMAP
expects physical addressing and stage-2 VMID assignment via
qcom_scm_assign_mem() as in drivers/misc/fastrpc.c, whereas this path
fails open and creates a normal non-secure IOMMU mapping.  Returning
-EOPNOTSUPP or -EINVAL when uargs[i].attr is non-zero avoids silently
dropping memory-protection attributes.

> +		obj =3D shim_import_fd(sf->session, uargs[i].fd);
> +		if (IS_ERR(obj)) {
> +			err =3D PTR_ERR(obj);
> +			goto err_put_objs;
> +		}
> +		largs[i].obj =3D obj;
> +	}

[Severity: Medium]
Will importing every argument fd on each invocation cause device-wide
lock contention and per-RPC IOMMU map/unmap churn?  Every call to
shim_import_fd() -> qda_prime_import_dmabuf() acquires two device-wide
mutexes (mem_mgr->assignment_lock and qdev->import_lock), and for
external DMA-BUFs performs dma_buf_attach() and
dma_buf_map_sgt_unlocked() under qdev->import_lock before unmapping and
detaching on invoke return.  Caching imported maps per session (as
drivers/misc/fastrpc.c does) and deduplicating repeated fds would avoid
stalling other sessions and remapping buffers on every call.

[ ... ]

>  static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd=
, void __user *argp)
>  {
>  	switch (cmd) {
>  	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
>  		return qda_shim_alloc_dma_buf(sf, argp);
> +	case FASTRPC_IOCTL_INVOKE:
> +		return qda_shim_invoke(sf, argp);

[Severity: High]
Can qda_shim_invoke() race with qda_rpmsg_remove() and use freed
iommu_mgr memory or destroyed locks?  qda_shim_ioctl() only checks
drm_dev_is_unplugged() without entering drm_dev_enter(), leaving a
window across copy_from_user(), shim_import_fd(), and
qda_fastrpc_invoke_legacy() while qda_rpmsg_remove() tears down the
device:

CPU0 (ioctl)                      CPU1 (rpmsg remove / SSR)
qda_shim_ioctl()
  drm_dev_is_unplugged() -> false
  qda_shim_invoke()
    copy_from_user()
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_cb_unpopulate()
                                    qda_deinit_device()
                                      kfree(mem_mgr->devices)
                                      mutex_destroy(&assignment_lock)
                                      xa_destroy(&qdev->ctx_xa)
                                    devres frees qdev->iommu_mgr
    shim_import_fd()
      qda_prime_import_dmabuf()
        mutex_lock(&assignment_lock)
          <-- use-after-free

Guarding the ioctl dispatch with drm_dev_enter()/drm_dev_exit() (or
tying iommu_mgr and ctx_xa teardown to drm_dev lifetime) would prevent
concurrent teardown while an invoke is running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D14
