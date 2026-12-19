Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FD1606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 17:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmpaCWc9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E68E10EC35;
	Sat, 19 Dec 2026 17:55:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D107610EB7E
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 17:55:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9B9160D3A;
 Sat, 19 Dec 2026 17:55:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B71E1F000D9;
 Sat, 19 Dec 2026 17:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797702912;
 bh=Fmqu+fHxM5yPkp5nFY4VJ9m+7IwVLdhbTIJTZSR8ZFU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lmpaCWc9BcJPpOnfO5kMmompkV/B3s/8IT50Mdq3QbBmqT/aLfCe4WJWlGb0720WU
 saR1QG8dbfZeO3WGoctQlLYgpxCvf3gCR8VmgpDbQG4ekUZmdND9AT0utHKAeDdX7Q
 zA7mwn5GRaCvrFOtvghr+/JRQT1jboB40WosLtUe23Prfo8FEXdM3b62svAGZTbfxO
 D2pxnJCyduzTT4oNzmVixahP4mY/+qdiwd7VxnszNaverNQScFF63No5P8OtTR8xOL
 fEVoi1W6VjV3I4PZXUBv88J4NQgoND3CQ70nn/TKr0eHQs41VSiFW/OahKr5hNgIKQ
 QmAPn6XypoYvA==
Message-ID: <sashiko-outbox-279720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/ivpu: Enforce DRM_IVPU_BO_MAPPABLE on mmap and
 preemption buffers
To: "Daksh Sahni" <swizzguy76@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219174047.135371-1-swizzguy76@gmail.com>
References: <20261219174047.135371-1-swizzguy76@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 17:55:12 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/ivpu: ivpu_bo_info_ioctl() returns non-zero offset on
  non-mappable BOs
--

commit b9b02465239578076a8339d1bb8337bdfb10d470
Author: Daksh Sahni <swizzguy76@gmail.com>

accel/ivpu: Enforce DRM_IVPU_BO_MAPPABLE on mmap and preemption buffers

This commit rejects mmap() on native ivpu BOs that were not created with
DRM_IVPU_BO_MAPPABLE, and rejects imported (including userptr) BOs as
preemption buffers.

> diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
> index c521a53f89bb6..bdba23c3cc6bf 100644
> --- a/drivers/accel/ivpu/ivpu_gem.c
> +++ b/drivers/accel/ivpu/ivpu_gem.c
> @@ -344,6 +344,19 @@ static enum drm_gem_object_status ivpu_gem_status(st=
ruct drm_gem_object *obj)
>  	return status;
>  }
> =20
> +static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_stru=
ct *vma)
> +{
> +	struct ivpu_bo *bo =3D to_ivpu_bo(obj);
> +
> +	/* Imported BOs are mapped through the exporter, which owns CPU access =
policy */
> +	if (!drm_gem_is_imported(obj) && !ivpu_bo_is_mappable(bo)) {
> +		ivpu_dbg(ivpu_bo_to_vdev(bo), IOCTL, "BO %pe is not mappable\n", bo);
> +		return -EINVAL;
> +	}
> +
> +	return drm_gem_shmem_object_mmap(obj, vma);
> +}

[Severity: Medium]
Should ivpu_bo_info_ioctl() also be updated to report mmap_offset as 0 for
non-mappable BOs?

struct drm_ivpu_bo_info documents mmap_offset as 0 when a BO is not
mappable, yet __drm_gem_shmem_init() allocates a vma_node offset for every
BO and ivpu_bo_info_ioctl() returns it unconditionally.  Userspace relying
on mmap_offset !=3D 0 will now call mmap() on such BOs and fail with -EINVA=
L.

Returning 0 in args->mmap_offset for native BOs without
DRM_IVPU_BO_MAPPABLE (and imported BOs without obj->dma_buf, such as
userptr BOs) would keep DRM_IOCTL_IVPU_BO_INFO consistent with the UAPI
contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219174047.1353=
71-1-swizzguy76@gmail.com?part=3D1
