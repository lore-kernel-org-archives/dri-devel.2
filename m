Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF5E606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiuyK2XO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 892C51130B2;
	Thu, 17 Dec 2026 14:07:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF32110EFF5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:05:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9356F436D2;
 Thu, 17 Dec 2026 14:05:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631441F01566;
 Thu, 17 Dec 2026 14:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797516310;
 bh=d8xvPenUIAc151VCDhFeMwwzxkXOuexrKmV/VBOtPlo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IiuyK2XOQtxjXWg7eJd2MYrhSG0LL43uN9ClV02tIxQhi4QYdkMggeh0KRZ46E18I
 at8f5FKrPlh41s/+Je9LNPSYVGq8muneRgKvxW0TLw1710MnqCyv/Xo0gj54aqQoH5
 fBWzMOx5Mswo6QIBEapaKY9bOGf4zfiGf70zFLkOytLcFV8HbWEplCgLCTyNOfdl4J
 W+fo5NjroA2b2q1gESPl0nQnJkyYLnRXhz5A/4kQDASe58Gy91M3ouV/pQICrgkxCM
 2h3eqWGfs4mVC6kraK9xDrstM8AcDoRNXEYgerBVRcUyE3JjauW1V43HUeptvVsyu4
 RWrr3am+vIhpA==
Message-ID: <sashiko-outbox-275433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/imagination: Validate GPU info query padding
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-dev_query_ioctl_fix-v4-1-95c7a9129c76@imgtec.com>
References: <20261217-dev_query_ioctl_fix-v4-1-95c7a9129c76@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:05:09 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/imagination: UAPI regression in
  pvr_dev_query_gpu_info_get()
- [Low] drm/imagination: inaccurate Returns kernel-doc in
  pvr_dev_query_gpu_info_get()
--

commit 5a22c5b9b6a4921aa790af1b9e3da332d9c70d93
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Validate GPU info query padding

This commit updates pvr_dev_query_gpu_info_get() to copy struct
drm_pvr_dev_query_gpu_info from userspace and reject non-zero _padding_c,
and updates PVR_UOBJ_MIN_SIZE() for that struct to include _padding_c.

> diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imag=
ination/pvr_drv.c
> index 2d522a8e46ad6..b61a15809f349 100644
> --- a/drivers/gpu/drm/imagination/pvr_drv.c
> +++ b/drivers/gpu/drm/imagination/pvr_drv.c
> @@ -349,6 +349,8 @@ rogue_get_cdm_max_local_mem_size_regs(struct pvr_devi=
ce *pvr_dev)
>   *
>   * Returns:
>   *  * 0 on success, or if size is requested using a NULL pointer, or
> + *  * -%EINVAL if args contained non-zero reserved fields or
> + *    if the input object is smaller than the minimum required, or
>   *  * -%E2BIG if the indicated length of the allocation is less than is
>   *    required to contain the copied data, or
>   *  * -%EFAULT if local memory could not be copied to userspace.

[Severity: Low]
Does the updated Returns comment contradict itself on undersized buffers?

The new -EINVAL bullet covers buffers smaller than the minimum required,
while the next bullet still attributes too-small allocations to -E2BIG.
With PVR_UOBJ_GET(), undersized buffers return -EINVAL, whereas -E2BIG
comes from args->size > sizeof(gpu_info) with non-zero trailing bytes.

The -EFAULT bullet also omits copy-from-user failures from PVR_UOBJ_GET().

> @@ -365,6 +367,12 @@ pvr_dev_query_gpu_info_get(struct pvr_device *pvr_de=
v,
>  		return 0;
>  	}
> =20
> +	err =3D PVR_UOBJ_GET(gpu_info, args->size, args->pointer);
> +	if (err < 0)
> +		return err;
> +	if (gpu_info._padding_c)
> +		return -EINVAL;
> +
>  	gpu_info.gpu_id =3D
>  		pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id);
>  	gpu_info.num_phantoms =3D rogue_get_num_phantoms(pvr_dev);
> diff --git a/drivers/gpu/drm/imagination/pvr_drv.h b/drivers/gpu/drm/imag=
ination/pvr_drv.h
> index 4e058a6fdd5ca..d28301bf8a9df 100644
> --- a/drivers/gpu/drm/imagination/pvr_drv.h
> +++ b/drivers/gpu/drm/imagination/pvr_drv.h
> @@ -61,7 +61,7 @@ int pvr_set_uobj_array(const struct drm_pvr_obj_array *=
out, u32 min_stride, u32
>  #define PVR_UOBJ_MIN_SIZE(_obj_name) _Generic(_obj_name \
>  	PVR_UOBJ_DECL(struct drm_pvr_job, hwrt) \
>  	PVR_UOBJ_DECL(struct drm_pvr_sync_op, value) \
> -	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, num_phantoms) \
> +	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, _padding_c) \
>  	PVR_UOBJ_DECL(struct drm_pvr_dev_query_runtime_info, cdm_max_local_mem_=
size_regs) \
>  	PVR_UOBJ_DECL(struct drm_pvr_dev_query_quirks, _padding_c) \
>  	PVR_UOBJ_DECL(struct drm_pvr_dev_query_enhancements, _padding_c) \

[Severity: High]
Can this break existing userspace callers of
DRM_PVR_DEV_QUERY_GPU_INFO_GET?

struct drm_pvr_dev_query_gpu_info has been UAPI since f99f5f3ea7ef
("drm/imagination: Add GPU ID parsing and firmware loading") and has only
output fields plus _padding_c.  Previously args->pointer was write-only,
so callers with an uninitialized buffer now fail with -EINVAL.

Raising PVR_UOBJ_MIN_SIZE() from num_phantoms (12 bytes) to _padding_c
(16 bytes) also rejects previously accepted args->size values of 12..15
with -EINVAL.  For args->size > sizeof(gpu_info), copy_struct_from_user()
now returns -E2BIG on non-zero trailing bytes that pvr_set_uobj() cleared.

With the Fixes: tag, this UAPI tightening would also be backported to
stable kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-dev_query_=
ioctl_fix-v4-1-95c7a9129c76@imgtec.com?part=3D1
