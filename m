Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53758606A329
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k84r7Zab
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EFBF10E85A;
	Wed,  9 Dec 2026 20:59:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FBB810E85A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:59:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4E1245788;
 Wed,  9 Dec 2026 20:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8241F00A17;
 Wed,  9 Dec 2026 20:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796849989;
 bh=n2AbJvh1f4gyPo5an9nxaY3IMWqJwnv85w8LciJwLLE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k84r7ZabwuD7T4eScnyYto3fMZDyyx/esH40AlgXiVtq7hkrXiSo4q1pUB5DSywzo
 wyEUS+jZauHoLfgkaR5daxvxaFIRHSE6ZG4eHvjnxKwkPoPa1JfzbjykV0U02WsGW7
 dvbKKeyDJW1qH4MD3ujqv2hw4IJvUnl7UPJlYGcfUS6elO8YXN4EXBD3x5o4/JEXjR
 hHLtAiWszV2fAd6fU1/lvS+wEPUtFAGubNdCda7Wa1SypDqHLIpajtrk+U/PuIBkgP
 MyaF6JfPfXOTuZ5Hap98TTJRB6k69zfo+RK5vd+wwwvio9gCr36XhRK3kGBi/xgoeO
 negtw5aIo0JhQ==
Message-ID: <sashiko-outbox-259678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
References: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:59:49 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm: missing has_cached_coherent check in
  msm_ioctl_gem_info()
- [Medium] drm/msm: list_empty check in msm_ioctl_gem_info() misses
  async unmaps
- [Medium] drm/msm: unvalidated args->value for
  MSM_INFO_SET_CACHED_COHERENT
- [Medium] drm/msm: msm_ioctl_gem_info() forces IOMMU_CACHE without
  exporter check
- [Low] drm/msm: inner msm_obj shadows outer variable in
  msm_ioctl_gem_info()
- [Low] drm/msm: data race on msm_obj->flags in msm_ioctl_gem_info()
- [Low] drm/msm: unfinished 'see commit msg' placeholder in UAPI header
--

commit e038d7465b5a0638eb531a5ddeee9f70f3e57003
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/msm: Add MSM_INFO_SET_CACHED_COHERENT

This commit adds the MSM_INFO_SET_CACHED_COHERENT subcommand to
DRM_IOCTL_MSM_GEM_INFO so userspace can mark unmapped imported dma-buf
objects as MSM_BO_CACHED_COHERENT.

> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
> index 42cf102e9fd5b..e5ec0fc8d4755 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -661,6 +661,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev,=
 void *data,
>  	case MSM_INFO_GET_IOVA:
>  	case MSM_INFO_SET_IOVA:
>  	case MSM_INFO_GET_FLAGS:
> +	case MSM_INFO_SET_CACHED_COHERENT:
>  		/* value returned as immediate, not pointer, so len=3D=3D0: */
>  		if (args->len)
>  			return -EINVAL;

[Severity: Medium]
Should args->value be validated for MSM_INFO_SET_CACHED_COHERENT?

Right now args->value is ignored, so callers passing uninitialized stack
data succeed and block future use of args->value without ABI breakage.
Callers passing 0 expecting a disable also silently enable
MSM_BO_CACHED_COHERENT; validating args->value avoids this.

> @@ -741,6 +742,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev=
, void *data,
>  		ret =3D msm_ioctl_gem_info_get_metadata(
>  			obj, u64_to_user_ptr(args->value), &args->len);
>  		break;
> +	case MSM_INFO_SET_CACHED_COHERENT:
> +		if (!drm_gem_is_imported(obj)) {
> +			ret =3D UERR(EINVAL, dev, "only allowed on imported buffers");
> +			break;
> +		}

[Severity: High]
Is a priv->has_cached_coherent check missing here?

Unlike msm_gem_new_impl(), this path sets MSM_BO_CACHED_COHERENT without
checking priv->has_cached_coherent.  On non-coherent Adreno GPUs (such
as a2xx-a5xx) or GPU-less KMS devices, msm_gem_prot() then programs
IOMMU_CACHE on hardware that cannot snoop CPU caches, leading to
coherency data corruption or SMMU errors.

[Severity: Medium]
Can an unprivileged render-node client force IOMMU_CACHE on a dma-buf
whose exporter maintains write-combine or non-cacheable mappings?

Exporters such as drm_gem_dma_create() and videobuf2-dma-contig back
exported pages with write-combine mappings.  Mapping them with
IOMMU_CACHE in arm_lpae_prot_to_pte() creates mismatched ARM64 memory
attributes and silent coherency corruption.

msm_gem_prot() also applies MSM_BO_CACHED_COHERENT to KMS scanout
mappings via msm_framebuffer_prepare(), propagating IOMMU_CACHE to
non-coherent display hardware.

> +		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_objec=
t_get/put()
> +		// for that to work
> +		scoped_guard (gem_lock, obj) {
> +			if (!list_empty(&obj->gpuva.list)) {
> +				ret =3D UERR(EBUSY, dev, "not allowed on mapped objects");
> +				break;
> +			}

[Severity: Medium]
Does checking list_empty(&obj->gpuva.list) miss pending asynchronous
VM_BIND unmaps?

msm_gem_vm_sm_step_unmap() queues an MSM_VM_OP_UNMAP job and immediately
unlinks the VMA from obj->gpuva.list via msm_gem_vma_close() before the
SMMU page tables are actually unmapped:

CPU0                              CPU1
msm_ioctl_vm_bind()
  msm_gem_vm_sm_step_unmap()
    vm_op_enqueue(UNMAP)
    msm_gem_vma_close(vma)
  vm_bind_job_attach_fences()
                                  msm_ioctl_gem_info()
                                    list_empty(&obj->gpuva.list) =3D=3D true
                                    msm_obj->flags |=3D CACHED_COHERENT
                                      <-- old non-cached PTEs still live

A new mapping created before msm_vma_job_run() finishes the unmap can
then alias the live non-cached PTEs with IOMMU_CACHE PTEs.  Pending
unmaps are tracked by DMA_RESV_USAGE_KERNEL fences on obj->resv, so
checking dma_resv_test_signaled() under gem_lock would prevent this.

> +			struct msm_gem_object *msm_obj =3D to_msm_bo(obj);

[Severity: Low]
This redeclares and shadows the outer msm_obj variable already
initialized to to_msm_bo(obj) earlier in msm_ioctl_gem_info(), which
triggers a -Wshadow warning.

> +			msm_obj->flags =3D (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
> +					 MSM_BO_CACHED_COHERENT;
> +		}
> +		break;

[Severity: Low]
Does mutating msm_obj->flags here introduce a data race with
msm_framebuffer_init()?

Prior to this patch msm_obj->flags was immutable after publication, so
msm_framebuffer_init() reads to_msm_bo(bos[i])->flags without taking
gem_lock:

CPU0                              CPU1
msm_ioctl_gem_info()              msm_framebuffer_create()
  scoped_guard(gem_lock, obj)       msm_framebuffer_init()
    msm_obj->flags =3D ...              to_msm_bo(bos[i])->flags
                                        <-- KCSAN data race

Although the two paths touch disjoint bits (MSM_BO_CACHE_MASK vs
MSM_BO_NO_SHARE), concurrent plain read and write on the same word
triggers KCSAN reports; using WRITE_ONCE() here and READ_ONCE() in
msm_framebuffer_init() avoids the race.

> diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> index 3d363f12f66a1..9de5561d051b1 100644
> --- a/include/uapi/drm/msm_drm.h
> +++ b/include/uapi/drm/msm_drm.h
> @@ -187,6 +187,7 @@ struct drm_msm_gem_new {
>  #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
>  #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
>  #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
> +#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */

[Severity: Low]
Could this comment document the ioctl semantics instead of pointing to
the commit message?

Installed UAPI headers and userspace copies do not carry git commit
messages, leaving the constraints (imported buffers only, unmapped
objects only, len =3D=3D 0, and args->value handling) undocumented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209204253.1158=
898-1-robin.clark@oss.qualcomm.com?part=3D1
