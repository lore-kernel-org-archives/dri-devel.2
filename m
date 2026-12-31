Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D41606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNRu4NQS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 823FE10E40B;
	Thu, 31 Dec 2026 15:05:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA8AF10E40B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:05:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B42CC60DDF;
 Thu, 31 Dec 2026 15:05:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7FA1F000C4;
 Thu, 31 Dec 2026 15:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798729521;
 bh=lGAXLBATqS/0U/MyjgqTMoPsyHdyJ4QAHKENCckLlcY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UNRu4NQSotG9qWe0RakyNvIfLKRHBtGBmR8aU+nr1t4vUiJyGWmEKvEBEhWBhlNLC
 zOFiVvquTf8WciP+C64Vc+24qASBM0kDLDywb3p1HUnZ8VrqvD9WRKZmljUTHpnKLQ
 1XhPAqAZfJYPTJxhre78dO/POTtuVUuX1+xwwxIPQAok1SJ676Z5PF8q4itcDNV6HP
 dN4NevuY3MuBX+bj1934FMpm5fU+1IXTuk8NLGFyPYaA+U7Zb3IT6gfds2++I8p7Ht
 ODm7FvidyDVxmCmcjhGW6tOlBWle+Z07VZxjulYPo6vCFvCoGngOPfEfm+kL9A3baP
 X1TGGym0gYuIQ==
Message-ID: <sashiko-outbox-294045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] accel/qaic: bound attach-slice entry processing
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <590cb0382c2a4c2bbcab2c46f9c66b0a.v3.15515732093@163.com>
References: <590cb0382c2a4c2bbcab2c46f9c66b0a.v3.15515732093@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 15:05:20 +0000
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
- [Critical] accel/qaic: leak slice_ent on early errors in
  qaic_attach_slice_bo_ioctl()
- [High] accel/qaic: hardcoded 4096 slice limit breaks large DBC queues
- [High] accel/qaic: missing Signed-off-by trailer in commit message
- [Medium] accel/qaic: redundant double SG walk per slice in
  qaic_attach_slicing_bo()
- [Low] accel/qaic: missing Fixes trailer for attach-slice bug fixes
- [Low] accel/qaic: commit message has diffstat/changelog and
  contradicts diff
- [Low] accel/qaic: missing Fixes trailer for attach-slice datapath bug
  fixes
--

commit ccecfb87db8d9e939fa93137517d77a89ff380c6
Author: Hao Liu <15515732093@163.com>

> accel/qaic: bound attach-slice entry processing
>
>  drivers/accel/qaic/qaic_data.c |  155 ++++++++++++++++++++++++----------=
------
>  1 file changed, 92 insertions(+), 63 deletions(-)
>
> v3: Narrow the patch to attach-slice bounds after Sashiko review. Share
> SG range traversal between precheck and cloning, add overflow-safe range
> validation and capacity early-stop, and document the 4096-entry budget as
> an intentional per-ioctl processing limit rather than a hardware bound.
> The clone change is limited to using the shared locator and skipping
> zero-length SG entries while copying the selected range.
> v2 to v3: The SG locator skips zero-length SG entries consistently in
> precheck and cloning, with capacity early-stop at remaining DBC entries.

[Severity: High]
This commit message is missing a Signed-off-by trailer, which is required
for kernel patches.

[Severity: Low]
The commit message body contains only a diffstat and revision changelog
notes, which belong below the --- separator instead of in the permanent
commit log.  It also states that the patch documents the 4096-entry budget
as a per-ioctl processing limit, but the diff adds
QAIC_MAX_ATTACH_SLICE_ENTRIES with no comment or documentation.

[Severity: Low]
This fixes attach-slice range overflow, zero-length SG handling, and
deferred capacity checks introduced in the original datapath.  Should this
include:

  Fixes: ff13be830333 ("accel/qaic: Add datapath")

> diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_dat=
a.c
> index 9ae0a822db3c0..f3aadefede4af 100644
> --- a/drivers/accel/qaic/qaic_data.c
> +++ b/drivers/accel/qaic/qaic_data.c

[ ... ]

> @@ -220,24 +244,27 @@ static int clone_range_of_sgt_for_slice(struct qaic=
_device *qdev, struct sg_tabl
>  		goto out;
>  	}
> =20
> -	ret =3D sg_alloc_table(sgt, nents, GFP_KERNEL);
> +	ret =3D sg_alloc_table(sgt, range.nents, GFP_KERNEL);
>  	if (ret)
>  		goto free_sgt;
> =20
>  	/* copy relevant sg node and fix page and length */
> -	sgn =3D sgf;
> +	sgn =3D range.first;
>  	for_each_sgtable_dma_sg(sgt, sg, j) {
> +		while (!sg_dma_len(sgn))
> +			sgn =3D sg_next(sgn);
>  		memcpy(sg, sgn, sizeof(*sg));

[Severity: Low]
This fixes the zero-length DMA SG skipping mismatch in
clone_range_of_sgt_for_slice() and the unbounded slice allocation before
checking bo->dbc->nelem in qaic_attach_slicing_bo(), both introduced by
commit ff13be830333 ("accel/qaic: Add datapath").  Should a Fixes tag for
that commit be added?

[ ... ]

> @@ -972,22 +999,37 @@ static int qaic_attach_slicing_bo(struct qaic_devic=
e *qdev, struct qaic_bo *bo,
>  				  struct qaic_attach_slice_hdr *hdr,
>  				  struct qaic_attach_slice_entry *slice_ent)
>  {
> +	struct qaic_sg_range range;
>  	int ret, i;
> =20
>  	for (i =3D 0; i < hdr->count; i++) {
> -		ret =3D qaic_map_one_slice(qdev, bo, &slice_ent[i]);
> -		if (ret) {
> -			qaic_free_slices_bo(bo);
> -			return ret;
> +		if (bo->total_slice_nents > bo->dbc->nelem) {
> +			ret =3D -ENOSPC;
> +			goto free_slices;
>  		}
> +
> +		ret =3D qaic_walk_sg_range(bo->sgt, slice_ent[i].size,
> +					 slice_ent[i].offset,
> +					 bo->dbc->nelem - bo->total_slice_nents,
> +					 &range);
> +		if (ret)
> +			goto free_slices;
> +
> +		ret =3D qaic_map_one_slice(qdev, bo, &slice_ent[i]);
> +		if (ret)
> +			goto free_slices;
>  	}

[Severity: Medium]
Does this walk bo->sgt twice from entry 0 for every slice?

qaic_attach_slicing_bo() computes range via qaic_walk_sg_range(), discards
it unused, and then calls qaic_map_one_slice() ->
clone_range_of_sgt_for_slice(), which runs qaic_walk_sg_range() again on
the same slice.  On fragmented large BOs with many SG entries, this
doubles the linear traversal work while holding bo->lock and three SRCU
read locks.

Passing the computed range (or the remaining nelem limit) into
qaic_map_one_slice() and clone_range_of_sgt_for_slice() would avoid the
duplicate walk.

[ ... ]

> @@ -998,18 +1040,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *=
dev, void *data, struct drm_fi
>  	struct dma_bridge_chan	*dbc;
>  	struct drm_gem_object *obj;
>  	struct qaic_device *qdev;
> -	unsigned long arg_size;
>  	struct qaic_user *usr;
> -	u8 __user *user_data;
>  	struct qaic_bo *bo;
>  	int ret;
> =20
> -	if (args->hdr.count =3D=3D 0)
> -		return -EINVAL;
> -
> -	if (check_mul_overflow((unsigned long)args->hdr.count,
> -			       (unsigned long)sizeof(*slice_ent),
> -			       &arg_size))
> +	if (args->hdr.count =3D=3D 0 || args->hdr.count > QAIC_MAX_ATTACH_SLICE=
_ENTRIES)
>  		return -EINVAL;

[Severity: High]
Does capping args->hdr.count at 4096 (QAIC_MAX_ATTACH_SLICE_ENTRIES) break
UAPI backwards compatibility for workloads with large DBC queues?

encode_activate() sets dbc->nelem directly from user-supplied queue_size
without a 4096 limit, and DRM_IOCTL_QAIC_ATTACH_SLICE_BO previously
accepted any count whose total SG entries fit within dbc->nelem.  Because
each slice consumes at least one SG entry, validating args->hdr.count
against dbc->nelem after locating the DBC and before vmemdup_array_user()
would bound the allocation without rejecting valid large-queue requests.

> @@ -1018,6 +1053,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *=
dev, void *data, struct drm_fi
>  	if (args->data =3D=3D 0)
>  		return -EINVAL;
> =20
> +	slice_ent =3D vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr=
.count,
> +				       sizeof(*slice_ent));
> +	if (IS_ERR(slice_ent))
> +		return PTR_ERR(slice_ent);
> +
>  	usr =3D file_priv->driver_priv;
>  	usr_rcu_id =3D srcu_read_lock(&usr->qddev_lock);
>  	if (!usr->qddev) {
> @@ -1037,18 +1077,10 @@ int qaic_attach_slice_bo_ioctl(struct drm_device =
*dev, void *data, struct drm_fi
>  		goto unlock_dev_srcu;
>  	}
> =20
> -	user_data =3D u64_to_user_ptr(args->data);
> -
> -	slice_ent =3D memdup_user(user_data, arg_size);
> -	if (IS_ERR(slice_ent)) {
> -		ret =3D PTR_ERR(slice_ent);
> -		goto unlock_dev_srcu;
> -	}
> -
>  	obj =3D drm_gem_object_lookup(file_priv, args->hdr.handle);
>  	if (!obj) {
>  		ret =3D -ENOENT;
> -		goto free_slice_ent;
> +		goto unlock_dev_srcu;
>  	}

[ ... ]

> @@ -1092,11 +1124,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *=
dev, void *data, struct drm_fi
>  	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
>  	srcu_read_unlock(&dbc->ch_lock, rcu_id);
>  	mutex_unlock(&bo->lock);
> -	kfree(slice_ent);
> -	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
> -	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
> -
> -	return 0;
> +	ret =3D 0;
> +	goto free_slice_ent;
> =20
>  unprepare_bo:
>  	qaic_unprepare_bo(qdev, bo);
> @@ -1107,7 +1136,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *d=
ev, void *data, struct drm_fi
>  put_bo:
>  	drm_gem_object_put(obj);
>  free_slice_ent:
> -	kfree(slice_ent);
> +	kvfree(slice_ent);
>  unlock_dev_srcu:
>  	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
>  unlock_usr_srcu:

[Severity: Critical]
Does moving vmemdup_array_user() above the SRCU locks leak slice_ent on
early error paths?

The free_slice_ent label still sits above unlock_dev_srcu and
unlock_usr_srcu, so every error exit between allocation and GEM lookup
(such as an invalid GEM handle or dbc_id) jumps past kvfree(slice_ent).
An unprivileged local user with access to the accel device can repeatedly
call DRM_IOCTL_QAIC_ATTACH_SLICE_BO with an invalid GEM handle to leak up
to ~288 KiB per ioctl until the system hits OOM.

Moving free_slice_ent after unlock_usr_srcu and jumping to unlock_dev_srcu
on the success path would restore reverse-order cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/590cb0382c2a4c2bbca=
b2c46f9c66b0a.v3.15515732093@163.com?part=3D1
