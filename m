Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3183606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dej2XZWa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 083AB10E322;
	Thu, 31 Dec 2026 13:43:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4585310E314
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 13:43:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D62360A4D;
 Thu, 31 Dec 2026 13:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF0B1F000DB;
 Thu, 31 Dec 2026 13:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798724617;
 bh=Zq+dDNo/+zUTQ+bX4LDnyNFfO8em5OC55Y5TA51n7f4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dej2XZWa+1u50Ik+RZnhQxEQYWpoO3WAwME72h2dGiSZ0fcYw6Iw1ptuwbQFjcPAo
 Gflrql5euY54SFVmu+TMd3KEF34GhZXtgvlfRuflySWIoJngJSG44AcyjeqkFYpKvQ
 Awa17kJ8dQ2B0TsEw35pQIbNSkvfmJas5to5/gjNRDkI5KA1NEJm0Qc5D3YkqCjZt9
 4Kaf/NRY0w2OoZIbflHDG5RDRjjZw/Vf1oob0PMqKFd9bs9RDI1iAZrVkC14dBpSbw
 CIodHJnoTt6jDKXzC6ytD/bUin3f/lYRCvWQkrAhujm0DYini24o1bqbCH+mNtiw9K
 6GuzC/GjaycVA==
Message-ID: <sashiko-outbox-293984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] accel/qaic: cap the number of entries in count-based
 ioctls
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <b0e0e066c57645f191f63cff4d3738f3.v2.15515732093@163.com>
References: <b0e0e066c57645f191f63cff4d3738f3.v2.15515732093@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:43:36 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] accel/qaic: SZ_1M cap with kvmalloc amplifies memory and slice
  allocations
- [Medium] accel/qaic: commit message states false memdup WARN and
  overflow claims
- [Medium] accel/qaic: 72 MiB copy and 1M slice loop stall SRCU in
  attach-slice ioctl
- [Low] accel/qaic: tautological SZ_1M check on u16 count in
  qaic_perf_stats_bo_ioctl()
- [Low] accel/qaic: open-coded kvmalloc drops vmemdup_*_user(),
  user_buckets, GFP_USER
--

commit 22ee04aed9bf8f0c9607261d4be1326976eb094e
Author: Hao Liu <15515732093@163.com>

accel/qaic: cap the number of entries in count-based ioctls

This commit caps hdr.count at SZ_1M in the attach-slice, execute, and
perf-stats ioctls and replaces their memdup_user()/memdup_array_user()
calls with kvmalloc*(), copy_from_user(), and kvfree().

> The attach-slice, execute/partial-execute and perf-stats ioctls take a
> user-controlled hdr.count and use it, unbounded, to size a
> memdup_user()/memdup_array_user() allocation and to drive loops over
> the copied array. memdup_*() is kmalloc-backed, so a count that asks
> for more than KMALLOC_MAX_SIZE triggers the allocator's WARN and a
> huge-allocation failure path instead of a clean error; the loops also
> iterate with a signed int against the unsigned count. A local user
> with access to the accel device can trigger the WARN at will, e.g.
> QAIC_EXECUTE with count =3D 0xffffffff.

[Severity: Medium]
Are the WARN and overflow claims in the commit message accurate?

memdup_user() and memdup_array_user() allocate with GFP_USER | __GFP_NOWARN,
and ___kmalloc_large_node() uses WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE,
flags).  Oversized counts therefore already fail silently with -ENOMEM on
64-bit (or -EOVERFLOW on 32-bit) without emitting a WARN.

The signed int loop cannot overflow either, because even an 8-byte
qaic_execute_entry needs over 16 GiB for count > INT_MAX and fails before
any loop runs.  In addition, struct qaic_perf_stats_hdr defines count as
__u16 (max 65535), so perf-stats is already bounded well below both
KMALLOC_MAX_SIZE and 1M.

> diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_dat=
a.c
> index 9ae0a822db3c0..3a751b7b3405f 100644
> --- a/drivers/accel/qaic/qaic_data.c
> +++ b/drivers/accel/qaic/qaic_data.c
> @@ -17,11 +17,13 @@
>  #include <linux/moduleparam.h>
>  #include <linux/overflow.h>
>  #include <linux/scatterlist.h>
> +#include <linux/sizes.h>
>  #include <linux/spinlock.h>
>  #include <linux/srcu.h>
>  #include <linux/string.h>
>  #include <linux/types.h>
>  #include <linux/uaccess.h>
> +#include <linux/vmalloc.h>
>  #include <linux/wait.h>
>  #include <drm/drm_file.h>
>  #include <drm/drm_gem.h>
> @@ -990,6 +992,14 @@ static int qaic_attach_slicing_bo(struct qaic_device=
 *qdev, struct qaic_bo *bo,
>  	return 0;
>  }
> =20
> +/*
> + * Upper bound on the number of entries a single count-based ioctl
> + * (attach slice, execute, perf stats) may carry. Matches the 1M cap
> + * drm/syncobj applies to its user handle arrays; keeps the copied
> + * array allocation and the signed-int loops over it bounded.
> + */
> +#define QAIC_MAX_IOCTL_ENTRIES	SZ_1M

[Severity: High]
Does raising the effective ceiling to SZ_1M with kvmalloc() let an
unprivileged /dev/accel user amplify unaccounted kernel memory and CPU usag=
e?

Previously memdup_*() failed above KMALLOC_MAX_SIZE (4 MiB on 4 KiB-page
systems).  With SZ_1M and GFP_KERNEL kvmalloc(), attach-slice allocates up =
to
72 MiB before BO lookup and DBC ownership checks, and execute/partial-execu=
te
allocates up to 16 MiB before checking device state or DBC ownership.

More importantly, qaic_attach_slicing_bo() calls qaic_map_one_slice() for a=
ll
hdr->count entries before checking bo->total_slice_nents > bo->dbc->nelem.
Because qaic_validate_req() allows overlapping slices and every valid slice
adds at least one nent while scanning bo->sgt and allocating four kernel
objects, passing SZ_1M slices burns hundreds of MiB to tens of GiB of
unaccounted memory and O(count * nents) CPU time before failing with -ENOSP=
C.

Bounding count against dbc->nelem (or a much smaller limit) and checking
bo->total_slice_nents > bo->dbc->nelem inside the loop would prevent this
amplification.

[ ... ]

> @@ -1039,12 +1050,17 @@ int qaic_attach_slice_bo_ioctl(struct drm_device =
*dev, void *data, struct drm_fi
> =20
>  	user_data =3D u64_to_user_ptr(args->data);
> =20
> -	slice_ent =3D memdup_user(user_data, arg_size);
> -	if (IS_ERR(slice_ent)) {
> -		ret =3D PTR_ERR(slice_ent);
> +	slice_ent =3D kvmalloc(arg_size, GFP_KERNEL);
> +	if (!slice_ent) {
> +		ret =3D -ENOMEM;
>  		goto unlock_dev_srcu;
>  	}
> =20
> +	if (copy_from_user(slice_ent, user_data, arg_size)) {
> +		ret =3D -EFAULT;
> +		goto free_slice_ent;
> +	}

[Severity: Medium]
Can allocating and copying up to 72 MiB from userspace here stall concurrent
synchronize_srcu() callers?

Unlike __qaic_execute_bo_ioctl(), qaic_attach_slice_bo_ioctl() holds
usr->qddev_lock and qdev->dev_lock SRCU read locks across the 72 MiB copy,
then holds bo->lock and dbc->ch_lock across the uninterruptible 1M-slice
loop in qaic_attach_slicing_bo().

This amplifies the SRCU hold time by 18x, blocking device reset in
qaic_notify_reset(), DRM teardown in qaic_destroy_drm_device(), and DBC
disable/SSR paths.

[ ... ]

> @@ -1371,12 +1387,19 @@ static int __qaic_execute_bo_ioctl(struct drm_dev=
ice *dev, void *data, struct dr
>  	received_ts =3D ktime_get_ns();
> =20
>  	size =3D is_partial ? sizeof(struct qaic_partial_execute_entry) : sizeo=
f(*exec);
> -	if (args->hdr.count =3D=3D 0)
> +	if (args->hdr.count =3D=3D 0 ||
> +	    args->hdr.count > QAIC_MAX_IOCTL_ENTRIES)
>  		return -EINVAL;
> =20
> -	exec =3D memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count=
, size);
> -	if (IS_ERR(exec))
> -		return PTR_ERR(exec);
> +	exec =3D kvmalloc_array(args->hdr.count, size, GFP_KERNEL);
> +	if (!exec)
> +		return -ENOMEM;
> +
> +	if (copy_from_user(exec, u64_to_user_ptr(args->data),
> +			   args->hdr.count * size)) {
> +		kvfree(exec);
> +		return -EFAULT;
> +	}

[Severity: Low]
Could all three ioctls use vmemdup_user() and vmemdup_array_user() instead =
of
open-coding kvmalloc(), kvmalloc_array(), and kvmalloc_objs() with
copy_from_user()?

Using raw kvmalloc*() with GFP_KERNEL drops the user_buckets slab isolation
(CONFIG_SLAB_BUCKETS) and GFP_USER cpuset enforcement that memdup_*_user()
provided, routing slab-sized user payloads back to generic kmalloc-* caches.

vmemdup_user() and vmemdup_array_user() in linux/string.h preserve both whi=
le
supporting kvfree().  The new linux/vmalloc.h include is also unnecessary
since kvmalloc*()/kvfree() are declared in linux/slab.h.

[ ... ]

> @@ -1843,12 +1866,23 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *d=
ev, void *data, struct drm_file
>  		goto unlock_dev_srcu;
>  	}
> =20
> -	ent =3D memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count,=
 sizeof(*ent));
> -	if (IS_ERR(ent)) {
> -		ret =3D PTR_ERR(ent);
> +	if (args->hdr.count > QAIC_MAX_IOCTL_ENTRIES) {
> +		ret =3D -EINVAL;
>  		goto unlock_dev_srcu;
>  	}

[Severity: Low]
Is this QAIC_MAX_IOCTL_ENTRIES check in qaic_perf_stats_bo_ioctl() dead cod=
e?

struct qaic_perf_stats_hdr defines count as __u16 (maximum 65535), so
comparing it against SZ_1M is always false and triggers
-Wtautological-constant-out-of-range-compare on Clang W=3D1 builds.  Unlike=
 the
other two ioctls, the check also runs after taking usr->qddev_lock and
qdev->dev_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/b0e0e066c57645f191f=
63cff4d3738f3.v2.15515732093@163.com?part=3D1
