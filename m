Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81093606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8zHvVsU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3D2610ECFB;
	Mon, 28 Dec 2026 06:06:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C35EA10ECFB
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:06:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5F8C4052E;
 Mon, 28 Dec 2026 06:06:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE1B1F000D9;
 Mon, 28 Dec 2026 06:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437995;
 bh=Hb7I9+xYgoCVlsyBXz5ySsFUlRuoAjsnKyq6gh7U//s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S8zHvVsU9OCC9xn2M/3nmNrYDTRLFH97TMm9HMxZqM1T/k4iN29XBYx7fv7UeeHSF
 luznr6ymzM3WVaaESw3PhYUTZRppWju/6/HQg2EMGJ1yesfbz7iD8gLrtvN0DH75Kp
 7000tpbYldDXjdKru7SeBFYEpi8kzbUJ78ntZemOW8MdI8mwUa7R2SqcichXM9w8xi
 cuBrROafVahkGWP+u2GBQF/qJUAFdbVWrQmQbjW/MEdmMBsNlnEV7WOxzrMNidSTUU
 KcdFnwTwpGMFFIPiObHL4MpIjXsYIvo1oswXXTwzAdDhyI22ZhSSMClDw24ND3JZuo
 rWw4BMXqkyxuA==
Message-ID: <sashiko-outbox-290039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 19/26] accel/qda: Add remote memory map and unmap to
 the legacy shim
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-19-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-19-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:06:34 +0000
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

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [Critical] accel/qda: UAF write in qda_session_mapping_add() before
  setting mapping->obj
- [High] accel/qda: size 0 map records length 0 for DSP unmap and shim
  munmap
- [High] accel/qda: missing offset bounds check in setup_mmap_pages()
  for MEM_MAP
- [High] accel/qda: interruptible map wait can free ctx->map_obj while
  mapped on DSP
- [High] accel/qda: duplicate-key rollback in shim map paths unmaps live
  DSP mapping
- [High] accel/qda: qda_shim_mmap() treats fd 0 as DMA-BUF instead of
  heap alloc
- [High] accel/qda: map ioctls target root PD before INIT_CREATE and
  skip release
- [High] accel/qda: qda_shim_ioctl() races qda_rpmsg_remove() causing
  UAF
- [High] accel/qda: XArray handle reuse overwrite in
  qda_session_mem_unmap()
- [Medium] accel/qda: unmap error unwind drops GEM ref while DSP still
  holds mapping
- [Medium] accel/qda: unvalidated flags and vaddrin forwarded to DSP
  INIT handle
- [Medium] accel/qda: fd-only keying in qda_shim_mem_map() breaks fd
  reuse after close
- [Medium] accel/qda: qda_shim_mem_unmap() rejects legacy negative fd
  wildcard
- [Medium] accel/qda: copy_to_user() rollback in shim map detaches wrong
  mapping
- [Medium] accel/qda: qda_shim_mem_map() sends duplicate fd map to DSP
  before check
- [Medium] accel/qda: shim unmap detaches early and re-attaches
  duplicate keys
- [Medium] accel/qda: DMA UAF when orphan unmap fails in
  qda_session_mem_map()
- [Medium] accel/qda: DMA UAF on xa_store() failure in
  qda_session_mem_unmap()
- [Medium] accel/qda: attrs parameter silently ignored in MEM_MAP paths
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID on 32-bit
  dma_addr_t
--

commit 5b91301f9823c465cdd07410e46dbd183b03a5ac
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add remote memory map and unmap to the legacy shim

This commit adds support for the legacy FastRPC memory map and unmap ioctls
(MMAP, MUNMAP, MEM_MAP, and MEM_UNMAP) to the qda compatibility shim, shari=
ng
the core session mapping path with the native accel UAPI.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 636448d9cee66..2c83904ed29ad 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c
[ ... ]
> @@ -1126,19 +1126,33 @@ static int qda_fastrpc_prepare_args_init_create(s=
truct qda_fastrpc_invoke_ctx *c
>   * buffer is held by the context until the request is done, so that clos=
ing its
>   * handle meanwhile cannot free memory the DSP is being told to map. The
>   * region must fit in the buffer, as the DSP would otherwise map past it=
s end.
> + *
> + * A caller with no handle table supplies the buffer already imported. I=
t is
> + * checked as a buffer named by handle would be: an fd can name a buffer=
 that
> + * another session exported, which resolves to the original object, still
> + * mapped in that session's context bank.
>   */
> -static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct d=
rm_qda_mem_map *margs,
> +static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct q=
da_mem_map_args *args,
>  			    struct qda_phy_page *pages)
>  {
> +	struct drm_qda_mem_map *margs =3D &args->map;
>  	struct qda_gem_obj *qda_gem_obj;
>  	int err;
> =20
> -	if (!margs->handle)
> -		return -EINVAL;
> +	if (args->obj) {
> +		if (to_qda_gem_obj(args->obj)->iommu_dev !=3D ctx->session->assigned_i=
ommu_dev)
> +			return -EACCES;
> =20
> -	err =3D get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
> -	if (err)
> -		return err;
> +		drm_gem_object_get(args->obj);
> +		ctx->map_obj =3D args->obj;
> +	} else {
> +		if (!margs->handle)
> +			return -EINVAL;
> +
> +		err =3D get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
> +		if (err)
> +			return err;
> +	}
> =20
>  	qda_gem_obj =3D to_qda_gem_obj(ctx->map_obj);
>  	if (margs->size > qda_gem_obj->size)

[Severity: High]
Does setup_mmap_pages() validate margs->offset against qda_gem_obj->size?

qda_fastrpc_prepare_args_mem_map() only checks margs->offset > S32_MAX and
relies on setup_mmap_pages() to bound the offset against the buffer size,
while qda_shim_mem_map() only rejects negative offsets.  setup_mmap_pages()
only checks margs->size > qda_gem_obj->size, so a caller can pass an offset=
 up
to S32_MAX on a small buffer (or an offset plus mapped size that exceeds
qda_gem_obj->size) and ask the DSP to map past the end of the buffer.

[Severity: Medium]
Can qda_gem_dsp_addr() truncate the SMMU stream ID when setup_mmap_pages()
populates pages->addr on 32-bit dma_addr_t kernels?

DRM_ACCEL_QDA depends on ARCH_QCOM || COMPILE_TEST without requiring 64-bit
dma_addr_t, and default_soc_data places the stream ID at bit 32 (56 on
kaanapali_soc_data).  qda_gem_dsp_addr() returns dma_addr_t instead of u64,
which drops the upper stream ID bits before assigning to pages->addr and
causes DSP SMMU translation faults.

> @@ -1159,7 +1173,8 @@ static int setup_mmap_pages(struct qda_fastrpc_invo=
ke_ctx *ctx, struct drm_qda_m
>   */
>  static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *c=
tx, void *argp)
>  {
> -	struct drm_qda_mem_map *margs =3D argp;
> +	struct qda_mem_map_args *map_args =3D argp;
> +	struct drm_qda_mem_map *margs =3D &map_args->map;
>  	struct qda_fastrpc_map_req_msg *req;
>  	struct qda_gem_obj *kernel_gem;
>  	u8 *gv;
> @@ -1188,7 +1203,7 @@ static int qda_fastrpc_prepare_args_map(struct qda_=
fastrpc_invoke_ctx *ctx, void
>  	req->vaddr =3D margs->vaddrin;
>  	req->num =3D sizeof(struct qda_phy_page);
> =20
> -	err =3D setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_p=
ages));
> +	err =3D setup_mmap_pages(ctx, map_args, (struct qda_phy_page *)(gv + of=
f_pages));
>  	if (err)
>  		goto out_put;

[Severity: Medium]
Should req->flags and req->vaddr be validated before forwarding them to
QDA_FASTRPC_INIT_HANDLE?

Legacy drivers/misc/fastrpc.c:fastrpc_req_mmap() rejects any flags other th=
an
ADSP_MMAP_ADD_PAGES and any non-zero vaddrin with -EINVAL.  Both
qda_fastrpc_prepare_args_map() and qda_fastrpc_prepare_args_mem_map() copy
unvalidated userspace flags and vaddrin directly into the request sent to
QDA_FASTRPC_INIT_HANDLE, exposing internal DSP mapping modes such as
ADSP_MMAP_HEAP_ADDR to unprivileged callers.

[ ... ]

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> index 18f2c63437ae1..8323843250617 100644
> --- a/drivers/accel/qda/qda_fastrpc_shim.c
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c
[ ... ]
> @@ -114,8 +228,10 @@ static int qda_shim_release(struct inode *inode, str=
uct file *file)
>  {
>  	struct qda_shim_file *sf =3D file->private_data;
> =20
> +	shim_mappings_release(sf);
>  	qda_legacy_ops_table.release(sf->session);
>  	qda_legacy_ops_table.session_destroy(sf->session);
> +	mutex_destroy(&sf->maps_lock);
>  	kfree(sf);
> =20
>  	return 0;

[Severity: High]
What happens if userspace calls FASTRPC_IOCTL_MMAP or FASTRPC_IOCTL_MEM_MAP
(or the native DRM_IOCTL_QDA_REMOTE_MMAP) on a newly opened file before
calling INIT_CREATE, and then closes the file?

A new session starts with session->pd set to QDA_ROOT_PD and
session->init_mem_gem_obj NULL, and none of the map paths require an
initialized session or CAP_SYS_ADMIN.  On close, legacy_release() (and nati=
ve
qda_postclose()) skips qda_release_dsp_process() when init_mem_gem_obj is
NULL, and qda_session_mappings_destroy() then drops every mapping's GEM
reference and releases the context bank without unmapping the buffers on the
DSP.

> @@ -198,6 +314,175 @@ static long qda_shim_init_create(struct qda_shim_fi=
le *sf, void __user *argp)
>  	return err;
>  }
> =20
> +static long qda_shim_mmap(struct qda_shim_file *sf, void __user *argp)
> +{
> +	struct fastrpc_req_mmap args;
> +	struct drm_gem_object *obj;
> +	u32 map_handle;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	/*
> +	 * A request that names no file descriptor asks for memory to be added
> +	 * to the DSP's heap, so the buffer is allocated here rather than
> +	 * supplied by the caller. The mapping keeps it alive afterwards.
> +	 */
> +	obj =3D shim_import_fd(sf->session, args.fd);
> +	if (IS_ERR(obj))
> +		return PTR_ERR(obj);
> +	if (!obj) {
> +		obj =3D qda_legacy_ops_table.alloc_obj(sf->session, args.size);
> +		if (IS_ERR(obj))
> +			return PTR_ERR(obj);
> +	}

[Severity: High]
Does qda_shim_mmap() break legacy callers that zero-initialize struct
fastrpc_req_mmap and leave args.fd as 0?

shim_import_fd() only treats fd < 0 as absent, so args.fd =3D=3D 0 calls
dma_buf_get(0) on stdin and fails with -EINVAL/-EBADF instead of falling ba=
ck
to alloc_obj().  In drivers/misc/fastrpc.c, fastrpc_req_mmap() ignores req.=
fd
and always allocates a buffer.

> +
> +	/* The mapping takes its own reference on the buffer */
> +	err =3D qda_legacy_ops_table.mmap(sf->session, obj, args.vaddrin, args.=
size, args.flags,
> +					&args.vaddrout, &map_handle);
> +	drm_gem_object_put(obj);
> +	if (err)
> +		return err;

[Severity: Medium]
Can this drm_gem_object_put(obj) free a buffer still mapped on the DSP when
qda_session_mem_map() hits its orphan unmap error path?

If qda_session_mapping_add() fails (for example with -ENOMEM),
qda_session_mem_map() calls qda_session_unmap(session, &orphan) without
checking its return value and unconditionally puts map_obj.  For an
internally allocated alloc_obj() buffer, this drm_gem_object_put(obj) then
drops the final reference and frees the DMA buffer even if the orphan unmap
failed and the DSP still maps it.

> +
> +	err =3D shim_mapping_add(sf, &sf->mmap_list, args.vaddrout, args.vaddro=
ut, args.size,
> +			       map_handle);
> +	if (err)
> +		goto err_unmap;
> +
> +	if (copy_to_user(argp, &args, sizeof(args))) {
> +		struct qda_shim_mapping *m;
> +
> +		/*
> +		 * The caller never learns the address, so the mapping would
> +		 * be unreachable through the legacy ABI: take it down rather
> +		 * than leave it until close.
> +		 */
> +		m =3D shim_mapping_detach(sf, &sf->mmap_list, args.vaddrout, args.vadd=
rout);
> +		if (m) {
> +			qda_legacy_ops_table.unmap(sf->session, m->map_handle);
> +			kfree(m);
> +		}
> +		return -EFAULT;
> +	}

[Severity: Medium]
Can the copy_to_user() failure rollback in qda_shim_mmap() (and
qda_shim_mem_map()) detach and unmap a different thread's active mapping?

Because shim_mapping_detach() matches only (key, vaddr) without checking
map_handle, a concurrent unmap and remap reusing the same address hits an A=
BA
race:

CPU0                              CPU1
qda_shim_mmap()
  shim_mapping_add(..., H1)
  copy_to_user() -> -EFAULT
                                  qda_shim_munmap() -> unmaps H1
                                  qda_shim_mmap() -> adds H2 (same vaddr)
  shim_mapping_detach(vaddr)      <-- detaches H2 instead of H1
  unmap(H2)                       <-- tears down CPU1's active mapping

Additionally, if qda_legacy_ops_table.unmap() fails here, m is freed anyway
even though qda_session_mem_unmap() restored the mapping in session->mappin=
gs,
leaving the shim list out of sync.

> +
> +	return 0;
> +
> +err_unmap:
> +	qda_legacy_ops_table.unmap(sf->session, map_handle);
> +
> +	return err;
> +}

[Severity: High]
When shim_mapping_add() returns -EEXIST, does err_unmap tear down the
already-live DSP mapping that caused the collision?

Both qda_shim_mmap() and qda_shim_mem_map() issue the DSP map RPC before
checking key uniqueness in sf->mmap_list / sf->mem_map_list.  On -EEXIST,
err_unmap sends INIT_MUNMAP for the colliding vaddrout (or INIT_MEM_UNMAP f=
or
the colliding fd), tearing down the pre-existing active DSP mapping while
leaving the original entry recorded in the shim list and session->mappings.

> +
> +static long qda_shim_munmap(struct qda_shim_file *sf, void __user *argp)
> +{
> +	struct fastrpc_req_munmap args;
> +	struct qda_shim_mapping *m;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	m =3D shim_mapping_detach(sf, &sf->mmap_list, args.vaddrout, args.vaddr=
out);
> +	if (!m)
> +		return -ENOENT;
> +
> +	/* The recorded length is what the DSP is told, so it has to agree */
> +	if (m->size !=3D args.size) {
> +		shim_mapping_attach(sf, &sf->mmap_list, m);
> +		return -EINVAL;
> +	}
> +
> +	err =3D qda_legacy_ops_table.unmap(sf->session, m->map_handle);
> +	if (err) {
> +		shim_mapping_attach(sf, &sf->mmap_list, m);
> +		return err;
> +	}
> +
> +	kfree(m);
> +
> +	return 0;
> +}

[Severity: Medium]
Can detaching m before the size check and blocking unmap cause spurious
-ENOENT errors and duplicate keys on sf->mmap_list and sf->mem_map_list?

Checking m->size !=3D args.size after releasing sf->maps_lock lets a concur=
rent
valid qda_shim_munmap() fail with -ENOENT.  In both qda_shim_munmap() and
qda_shim_mem_unmap(), detaching before the DSP unmap also lets a concurrent
map insert a new entry with the same key before shim_mapping_attach()
unconditionally re-adds the old one:

CPU0                              CPU1
qda_shim_mem_unmap(fd)
  shim_mapping_detach(M1)
  unmap(M1) -> blocks on DSP
                                  qda_shim_mem_map(fd)
                                    shim_mapping_add(M2) -> succeeds
  unmap(M1) fails
  shim_mapping_attach(M1)         <-- duplicate key on mem_map_list

> +
> +static long qda_shim_mem_map(struct qda_shim_file *sf, void __user *argp)
> +{
> +	struct fastrpc_mem_map args;
> +	struct drm_gem_object *obj;
> +	u32 map_handle;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	if (args.offset < 0)
> +		return -EINVAL;
> +
> +	obj =3D shim_import_fd(sf->session, args.fd);
> +	if (IS_ERR(obj))
> +		return PTR_ERR(obj);
> +	if (!obj)
> +		return -EINVAL;
> +
> +	err =3D qda_legacy_ops_table.mem_map(sf->session, obj, args.flags, args=
.attrs, args.offset,
> +					   args.vaddrin, args.length, args.fd, &args.vaddrout,
> +					   &map_handle);
> +	drm_gem_object_put(obj);
> +	if (err)
> +		return err;
> +
> +	/*
> +	 * Keyed by fd, which is the identifier the DSP tracks the buffer by,
> +	 * so the same fd cannot be mapped twice: the DSP could not tell the
> +	 * two apart on unmap.
> +	 */
> +	err =3D shim_mapping_add(sf, &sf->mem_map_list, args.fd, args.vaddrout,=
 args.length,
> +			       map_handle);
> +	if (err)
> +		goto err_unmap;

[Severity: Medium]
Does keying sf->mem_map_list solely by args.fd break fd number reuse after
userspace closes a mapped DMA-BUF fd?

A mapping keeps its own GEM reference so userspace may close the DMA-BUF fd
while keeping the DSP mapping active.  When Linux reuses that fd number for=
 a
newly allocated DMA-BUF (for example via qda_shim_alloc_dma_buf()),
shim_mapping_add() rejects it with -EEXIST, unlike drivers/misc/fastrpc.c
which distinguishes mappings by (fd, dma_buf) and matches unmaps by (fd,
raddr).

> +
> +	if (copy_to_user(argp, &args, sizeof(args))) {
> +		struct qda_shim_mapping *m;
> +
> +		m =3D shim_mapping_detach(sf, &sf->mem_map_list, args.fd, args.vaddrou=
t);
> +		if (m) {
> +			qda_legacy_ops_table.unmap(sf->session, m->map_handle);
> +			kfree(m);
> +		}
> +		return -EFAULT;
> +	}
> +
> +	return 0;
> +
> +err_unmap:
> +	qda_legacy_ops_table.unmap(sf->session, map_handle);
> +
> +	return err;
> +}

[Severity: Medium]
Should qda_shim_mem_map() check sf->mem_map_list for a duplicate args.fd
before sending QDA_FASTRPC_RMID_INIT_MEM_MAP to the DSP?

Calling qda_legacy_ops_table.mem_map() first sends a duplicate map RPC with
dsp_handle =3D args.fd to the DSP, and err_unmap then sends INIT_MEM_UNMAP =
with
that same fd, which can tear down or corrupt the existing live DSP mapping
for that fd.

> +
> +static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *ar=
gp)
> +{
> +	struct fastrpc_mem_unmap args;
> +	struct qda_shim_mapping *m;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	m =3D shim_mapping_detach(sf, &sf->mem_map_list, args.fd, args.vaddr);
> +	if (!m)
> +		return -ENOENT;

[Severity: Medium]
Does qda_shim_mem_unmap() break legacy callers that pass a negative fd
wildcard to unmap by DSP virtual address?

In drivers/misc/fastrpc.c, fastrpc_req_mem_unmap_impl() matches
(req->fd < 0 || iter->fd =3D=3D req->fd) && iter->raddr =3D=3D req->vaddr. =
 Here,
negative args.fd sign-extends to u64 and never matches any non-negative
m->key, so wildcard unmaps always fail with -ENOENT.

[ ... ]

> @@ -269,6 +554,14 @@ static long qda_shim_dispatch(struct qda_shim_file *=
sf, unsigned int cmd, void _
>  		return qda_shim_alloc_dma_buf(sf, argp);
>  	case FASTRPC_IOCTL_INIT_CREATE:
>  		return qda_shim_init_create(sf, argp);
> +	case FASTRPC_IOCTL_MMAP:
> +		return qda_shim_mmap(sf, argp);
> +	case FASTRPC_IOCTL_MUNMAP:
> +		return qda_shim_munmap(sf, argp);
> +	case FASTRPC_IOCTL_MEM_MAP:
> +		return qda_shim_mem_map(sf, argp);
> +	case FASTRPC_IOCTL_MEM_UNMAP:
> +		return qda_shim_mem_unmap(sf, argp);
>  	case FASTRPC_IOCTL_INVOKE:
>  		return qda_shim_invoke(sf, argp);
>  	default:

[Severity: High]
Can the new shim map/unmap ioctls race with qda_rpmsg_remove() and trigger a
use-after-free on qdev->iommu_mgr?

qda_shim_ioctl() only performs a lockless drm_dev_is_unplugged() check
without calling drm_dev_enter(), so drm_dev_unplug() in qda_rpmsg_remove()
does not drain in-flight shim ioctls before qda_deinit_device() tears down
iommu_mgr, ctx_xa, and import_lock and devres frees devm_kzalloc-allocated
qdev->iommu_mgr:

CPU0                              CPU1
qda_shim_ioctl()
  drm_dev_is_unplugged() -> false
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_deinit_device()
                                      qda_memory_manager_exit(iommu_mgr)
                                    devres_release_all() -> frees iommu_mgr
  qda_shim_mmap()
    alloc_obj()
      qda_memory_manager_alloc(iommu_mgr)  <-- use-after-free

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index db646c2ebad87..4dbc05fbe9809 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
[ ... ]
> @@ -252,7 +283,7 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data=
, struct drm_file *file_pri
>  		return -EINVAL;
>  	}
> =20
> -	err =3D qda_fastrpc_invoke_obj(type, data, session, &map_obj);
> +	err =3D qda_fastrpc_invoke_obj(type, args, session, &map_obj);
>  	if (err)
>  		return err;

[Severity: High]
Can a signal during the map RPC free the DMA buffer while the DSP has it
mapped?

qda_fastrpc_prepare_args() leaves ctx->is_teardown false for INIT_MMAP and
INIT_MEM_MAP, so qda_rpmsg_wait_for_rsp() uses
wait_for_completion_interruptible().  If a signal interrupts the wait after
the RPC is sent, qda_fastrpc_invoke_obj() returns -ERESTARTSYS without
returning map_obj, so the mapping is never recorded:

CPU0                              kworker
qda_session_mem_map()
  qda_fastrpc_invoke_obj()
    qda_rpmsg_send_msg()
    wait_for_completion_interruptible()
      -> -ERESTARTSYS (signal)
  return -ERESTARTSYS
qda_shim_mmap()
  drm_gem_object_put(obj)
                                  qda_fastrpc_context_free()
                                    drm_gem_object_put(ctx->map_obj)
                                      <-- frees DMA buffer mapped on DSP

Once the DSP replies and put_work frees ctx, the buffer is freed and
IOMMU-unmapped while the DSP holds an active mapping to it.

> @@ -260,13 +291,12 @@ int qda_ioctl_mmap(struct drm_device *dev, void *da=
ta, struct drm_file *file_pri
>  		return -EINVAL;
> =20
>  	/*
> -	 * Record the mapping now that the DSP has made it, so that the unmap
> -	 * can name it by handle and the buffer it maps stays referenced for as
> -	 * long as the DSP has it. qda_fastrpc_invoke() resolved the buffer and
> -	 * left it in @map_obj for exactly this.
> +	 * The request resolved the buffer and left it in @map_obj for exactly
> +	 * this: the mapping takes its own reference, so the buffer outlives
> +	 * the handle or fd it was named by.
>  	 */
> -	err =3D qda_session_mapping_add(session, map_obj, map_req->request, map=
_req->dsp_handle,
> -				      map_req->vaddrout, map_req->size, &map_req->map_handle);
> +	err =3D qda_session_mapping_add(session, map_obj, args->map.request, ar=
gs->map.dsp_handle,
> +				      args->map.vaddrout, args->map.size, &args->map.map_handle);

[Severity: Critical]
Can qda_session_mapping_add() suffer a use-after-free write to mapping->obj
and leak a GEM reference if a concurrent unmap races with xa_alloc()?

In drivers/accel/qda/qda_drv.c:qda_session_mapping_add(), mapping is
published in session->mappings before taking the GEM reference and setting
mapping->obj:

drivers/accel/qda/qda_drv.c:qda_session_mapping_add() {
    ...
	ret =3D xa_alloc(&session->mappings, &id, mapping, xa_limit_32b, GFP_KERNE=
L);
	if (ret) {
		kfree(mapping);
		return ret;
	}

	drm_gem_object_get(obj);
	mapping->obj =3D obj;
    ...
}

Because handles are allocated sequentially from 1 via XA_FLAGS_ALLOC1, a
concurrent thread can guess the handle and unmap it before mapping->obj is
initialized:

CPU0                              CPU1
qda_session_mapping_add()
  mapping =3D kzalloc_obj(*mapping)
  xa_alloc(&session->mappings, &id, mapping, ...)
                                  qda_session_mem_unmap(session, id)
                                    xa_erase(&session->mappings, id)
                                    qda_session_unmap(session, mapping)
                                    qda_session_mapping_free(mapping)
                                      drm_gem_object_put(NULL)
                                      kfree(mapping)
  drm_gem_object_get(obj)         <-- leaked reference
  mapping->obj =3D obj;             <-- use-after-free write

Taking the GEM reference and setting mapping->obj before xa_alloc() (and
putting obj if xa_alloc() fails) avoids this race.

[Severity: High]
When userspace requests a whole-buffer mapping with size 0, does recording
args->map.size break later unmaps?

setup_mmap_pages() substitutes qda_gem_obj->size in pages->size when
margs->size is 0, without updating args->map.size.  qda_session_mapping_add=
()
and the orphan rollback path then record size 0, so
qda_fastrpc_prepare_args_munmap() and qda_fastrpc_prepare_args_mem_unmap()
send length 0 to the DSP (either failing the unmap or freeing the buffer
after a no-op unmap).  In the legacy shim, qda_shim_mmap() also records
args.size (0) on sf->mmap_list, causing a subsequent FASTRPC_IOCTL_MUNMAP
passing the actual buffer size to fail with -EINVAL.

>  	if (err) {
>  		/*
>  		 * The mapping cannot be named, so it would be unreachable:
>  		 * take it down again rather than leave the DSP holding a
>  		 * mapping nothing can remove.
>  		 */
>  		struct qda_mapping orphan =3D {
> -			.request =3D map_req->request,
> -			.dsp_handle =3D map_req->dsp_handle,
> -			.vaddr =3D map_req->vaddrout,
> -			.size =3D map_req->size,
> +			.request =3D args->map.request,
> +			.dsp_handle =3D args->map.dsp_handle,
> +			.vaddr =3D args->map.vaddrout,
> +			.size =3D args->map.size,
>  		};
> =20
>  		qda_session_unmap(session, &orphan);
>  	}
> =20
>  	drm_gem_object_put(map_obj);

[Severity: Medium]
Can the error-unwind paths in qda_session_mem_map() and
qda_session_mem_unmap() drop the GEM buffer reference while the DSP still
holds the mapping?

Here, qda_session_mem_map() ignores the return value of
qda_session_unmap(session, &orphan) and unconditionally drops map_obj.
Similarly, in qda_session_mem_unmap(), if qda_session_unmap() fails and the
recovery xa_store() fails with -ENOMEM, qda_session_mapping_free() drops
mapping->obj even though the DSP still has the buffer mapped.

[ ... ]

> @@ -340,8 +387,7 @@ int qda_ioctl_munmap(struct drm_device *dev, void *da=
ta, struct drm_file *file_p
>  		 * The DSP still has the mapping, so put it back for the unmap
>  		 * to be retried, rather than dropping the buffer it holds.
>  		 */
> -		if (xa_err(xa_store(&session->mappings, unmap_req->map_handle,
> -				    mapping, GFP_KERNEL)))
> +		if (xa_err(xa_store(&session->mappings, map_handle, mapping, GFP_KERNE=
L)))
>  			qda_session_mapping_free(mapping);
> =20
>  		return err;

[Severity: Medium]
If xa_store() fails with -ENOMEM after qda_session_unmap() failed, does
calling qda_session_mapping_free(mapping) cause a DMA use-after-free?

Because qda_session_unmap() returned an error, the DSP still holds the
mapping, so dropping mapping->obj in qda_session_mapping_free() violates the
buffer-lifetime invariant and allows dma_free_coherent() to free memory the
DSP is still accessing.

[Severity: High]
Can this recovery xa_store() overwrite and leak a newly allocated mapping
that reused map_handle while qda_session_unmap() was in flight?

session->mappings uses XA_FLAGS_ALLOC1, so xa_erase() in
qda_session_mapping_take() immediately makes map_handle available for reuse
by xa_alloc().  On unmap failure, xa_store() unconditionally overwrites any
new entry and returns the old pointer, for which xa_err() is 0:

CPU0                              CPU1
qda_session_mem_unmap(H)
  xa_erase(&session->mappings, H)
  qda_session_unmap(mapping1)
    (blocks on DSP)
                                  qda_session_mem_map()
                                    xa_alloc() -> reuses handle H
                                    stores mapping2 at H
  qda_session_unmap() fails
  xa_store(&session->mappings, H, mapping1)
                                  <-- overwrites and leaks mapping2

mapping2, its GEM object, and its context-bank buffer_count reference are
permanently leaked, and a later unmap of handle H tears down mapping1 inste=
ad
of mapping2.

[ ... ]

> diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_l=
egacy_ops.h
> index 05bd1f806c9a6..288623b21ad7f 100644
> --- a/drivers/accel/qda/qda_legacy_ops.h
> +++ b/drivers/accel/qda/qda_legacy_ops.h
> @@ -35,6 +35,29 @@ struct qda_legacy_ops {
>  			   u32 filelen, u32 attrs, u32 siglen);
>  	/** @release: Release the session's DSP process, if it has one */
>  	int (*release)(struct qda_session *session);
> +	/**
> +	 * @mmap: Map a buffer into the DSP's address space. Returns the
> +	 * address the DSP mapped it at and the handle naming the mapping,
> +	 * which @unmap takes.
> +	 */
> +	int (*mmap)(struct qda_session *session, struct drm_gem_object *obj, u6=
4 vaddrin,
> +		    u64 size, u32 flags, u64 *vaddrout, u32 *map_handle);
> +	/** @mem_map: As @mmap, for a region of a buffer with explicit SMMU att=
ributes */
> +	int (*mem_map)(struct qda_session *session, struct drm_gem_object *obj,=
 u32 flags,
> +		       u32 attrs, u64 offset, u64 vaddrin, u64 size, s32 dsp_handle,
> +		       u64 *vaddrout, u32 *map_handle);

[Severity: Medium]
Is the attrs parameter ever read, validated, or applied in the MEM_MAP path?

qda_legacy_ops.mem_map and struct drm_qda_mem_map both document attrs as
caller-chosen SMMU/mapping attributes, and legacy_mem_map() copies it into
args.map.attrs, but nothing in qda_fastrpc_prepare_args_mem_map() or the re=
st
of drivers/accel/qda/ ever uses it.  On the native DRM_IOCTL_QDA_REMOTE_MMAP
UAPI, accepting arbitrary non-zero values in an unused attrs field also ris=
ks
ABI lock-in if meaning is assigned to it later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D19
