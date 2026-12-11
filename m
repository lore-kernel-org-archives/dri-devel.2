Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE9E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzmQ3dMm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A02DA10EE00;
	Fri, 11 Dec 2026 02:15:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1C07113175;
 Fri, 11 Dec 2026 02:15:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5893161103;
 Fri, 11 Dec 2026 02:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CFD1F0092B;
 Fri, 11 Dec 2026 02:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955318;
 bh=WKNOwz3jTHtez2I+42v6rLAxkU0em4FXIAEcsb7Fm6o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LzmQ3dMmBfmo5KFW4C6ZqUtnyUVJrTd3bge9WeKVey57C5o2yalCl1NKWqLaPyVqF
 thoUb4NhJPPlVUoxXZwHqObfzThuWdzCqkAKNwwE9wL1cr4b7QvPBuMvthMHvRFKLE
 PzDLLo02KfgFGwAyQ1F0lX89HfSEcsrmMA6w472+GiGX73ygoFrdx+6n+0mBpOdmRz
 TNB6L4AVTXAwp0EuijlbWxjmBj5hbVDWc5oZXzzaTKaKpgjQcOTXAayRgz3JcglDkn
 zFlMhcMgQ13CzsO3DSfLUXH2zZvbL4NYU3jar5D6A1RGya4sm/89w2Ua/aHHPalnBj
 nR+I/uvtKdQpQ==
Message-ID: <sashiko-outbox-262352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/30] drm/xe: Add tracepoint for xe_gem_create_ioctl
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-20-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-20-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:15:17 +0000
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
- [Medium] drm/xe: lock_ns counts unlocked retry wait in
  xe_gem_create_ioctl()
- [Medium] drm/xe: unconditional ktime_get() overhead in
  xe_gem_create_ioctl()
- [Low] drm/xe: xe_gem_create_ioctl() tracepoint omits err on failure
  paths
--

commit d5ce76f024c090afbba3bdbce612b9b29e9b9f5e
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add tracepoint for xe_gem_create_ioctl

This commit adds the xe_gem_create_ioctl tracepoint to profile GEM buffer
object creation, recording total ioctl time alongside time spent in the
xe_validation_guard() region.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 6782ee379d5c8..216d6c8fad1fe 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -4529,6 +4529,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, vo=
id *data,
>  	struct xe_bo *bo;
>  	unsigned int bo_flags;
>  	u32 handle;
> +	ktime_t ioctl_start =3D ktime_get();
> +	ktime_t lock_start =3D ktime_set(0, 0);
> +	u64 lock_ns =3D 0;
> +	u32 asid =3D 0;
>  	int err;

[Severity: Medium]
Should the ktime_get() calls be guarded with
trace_xe_gem_create_ioctl_enabled()?

As written, every DRM_IOCTL_XE_GEM_CREATE call unconditionally runs up to
four ktime_get() reads even when the tracepoint is disabled, including one
evaluated as a trace_xe_gem_create_ioctl() argument before its static
branch.

Caching trace_xe_gem_create_ioctl_enabled() at entry avoids that overhead
when tracing is off and prevents bogus deltas if enabled mid-ioctl.

[ ... ]

> @@ -4618,6 +4623,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, vo=
id *data,
>  			if (err)
>  				break;
>  		}
> +
> +		if (lock_start =3D=3D ktime_set(0, 0))
> +			lock_start =3D ktime_get();
> +
>  		bo =3D xe_bo_create_user(xe, vm, args->size, args->cpu_caching,
>  				       bo_flags, &exec);
>  		drm_exec_retry_on_contention(&exec);
> @@ -4627,6 +4636,8 @@ int xe_gem_create_ioctl(struct drm_device *dev, voi=
d *data,
>  			break;
>  		}
>  	}
> +	if (lock_start !=3D ktime_set(0, 0))
> +		lock_ns =3D ktime_to_ns(ktime_sub(ktime_get(), lock_start));
>  	if (err)
>  		goto out_vm;

[Severity: Medium]
Does lock_ns count unlocked wait time when the validation loop retries?

lock_start is latched once on the first pass and never stopped across
retries.  On ww_mutex contention, drm_exec_retry_on_contention() ->
drm_exec_cleanup() calls drm_exec_unlock_all() before the next pass sleeps
waiting for locks (and xe_validation_retry_on_oom() does the same).

That folds unlocked wait time into lock_us under the exact contention
workloads this tracepoint is meant to profile.  Timing each attempt around
xe_bo_create_user() and accumulating into lock_ns before a retry drops the
locks would measure only the held duration.

> @@ -4657,6 +4668,11 @@ int xe_gem_create_ioctl(struct drm_device *dev, vo=
id *data,
>  	if (vm)
>  		xe_vm_put(vm);
> =20
> +	trace_xe_gem_create_ioctl(xe, args->size, args->placement,
> +				  args->cpu_caching, asid,
> +				  ktime_us_delta(ktime_get(), ioctl_start),
> +				  div_u64(lock_ns, 1000));
> +
>  	return err;
>  }

[Severity: Low]
Should trace_xe_gem_create_ioctl() either record err or skip emitting when
err is non-zero?

Both out_bulk and out_vm fall through here, so a post-VM-lookup failure
such as -EINTR or -ENOMEM emits an event that looks identical to a
successful BO creation and skews latency profiles (unlike xe_bo_defrag_one,
which records ret).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D19
