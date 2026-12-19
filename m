Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9434606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWWC23AT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABC2810E821;
	Sat, 19 Dec 2026 18:46:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E601A10E821
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:46:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF4A2601C0;
 Sat, 19 Dec 2026 18:46:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914A81F000D9;
 Sat, 19 Dec 2026 18:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797705997;
 bh=hUXnqxbu7jWAlNuQIJ2PidJcECeLU7lvxWZYkAekjNI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EWWC23ATl8rz7oV72uRZ5cVkA/mghgqEkOn2YIVYd1CwqeZAASQ2zPr+nWVxUvFb1
 77GkwQ6jS0HlXHlZtztFDDKJigCnapddYpCswEFbU4fzqp2bWrc8o6/2Bixm27paIm
 k2RP97qf4hBf3Z8w64ndjPZC7NlEkM5+h3gslzY/wpQbR1RSsdwjLJzZ9/p7/43OaB
 lBDHTmXOOFz2xwYefseiHj3br8ZjkLAiJH+UwI2yvNiJRmuTyId1slUFhJqAOlfNnY
 m6elO9o5PY+OyIfl6Y5H3HPK7Kj8rZK7kogi/5pDPrdFMUNWOGsUxKGH8DLTUwomLO
 TjQwiA9sAbQeg==
Message-ID: <sashiko-outbox-279771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] accel/ivpu: Fix WARN on mmap of userptr BOs
To: "Daksh Sahni" <swizzguy76@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219183015.155097-2-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
 <20261219183015.155097-2-swizzguy76@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:46:37 +0000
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
- [Medium] accel/ivpu: racy unlocked obj->dma_buf check in
  ivpu_gem_is_mmappable()
--

commit 3d80db8e4e7abc6633f08d3432c876c5abd35bad
Author: Daksh Sahni <swizzguy76@gmail.com>

accel/ivpu: Fix WARN on mmap of userptr BOs

This commit adds ivpu_gem_is_mmappable() and ivpu_gem_mmap() to reject
mmap() on imported buffer objects without obj->dma_buf and to report
mmap_offset as 0 for them in DRM_IOCTL_IVPU_BO_INFO.

> diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
> index c521a53f89bb6..b62c9dd005045 100644
> --- a/drivers/accel/ivpu/ivpu_gem.c
> +++ b/drivers/accel/ivpu/ivpu_gem.c
> @@ -344,6 +344,26 @@ static enum drm_gem_object_status ivpu_gem_status(st=
ruct drm_gem_object *obj)
>  	return status;
>  }
> =20
> +static bool ivpu_gem_is_mmappable(struct drm_gem_object *obj)
> +{
> +	/*
> +	 * Imported BOs are mapped through obj->dma_buf. Userptr BOs are import=
ed
> +	 * without one, so there is nothing to forward the mapping to.
> +	 */
> +	if (drm_gem_is_imported(obj))
> +		return obj->dma_buf;
> +
> +	return true;
> +}
> +
> +static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_stru=
ct *vma)
> +{
> +	if (!ivpu_gem_is_mmappable(obj))
> +		return -EINVAL;
> +
> +	return drm_gem_shmem_object_mmap(obj, vma);
> +}

[Severity: Medium]
Can reading obj->dma_buf without dev->object_name_lock race with closing
the last handle?

obj->dma_buf is protected by dev->object_name_lock and cleared to NULL by
drm_gem_object_exported_dma_buf_free() when obj->handle_count drops to
zero.  Neither ivpu_gem_mmap() nor ivpu_bo_info_ioctl() holds
dev->object_name_lock, so both introduce a data race on obj->dma_buf.

CPU0                              CPU1
mmap()
  drm_gem_mmap()
    ... /* pins obj->refcount */
    ivpu_gem_mmap()
      ivpu_gem_is_mmappable()
        /* obj->dma_buf !=3D NULL */
                                  DRM_IOCTL_GEM_CLOSE
                                    ...
                                    lock(&dev->object_name_lock)
                                    drm_gem_object_exported_dma_buf_free()
                                      obj->dma_buf =3D NULL
                                    unlock(&dev->object_name_lock)
      drm_gem_shmem_object_mmap()
        drm_gem_shmem_mmap()
          dma_buf_mmap(NULL, ...) <-- WARN_ON(!dmabuf || !vma)

Because drm_gem_mmap() only pins obj->refcount, an unprivileged user
racing mmap() against DRM_IOCTL_GEM_CLOSE on an imported buffer object
can still reach dma_buf_mmap(NULL, ...) and trigger
WARN_ON(!dmabuf || !vma), panicking systems with panic_on_warn.

Since obj->import_attach->dmabuf is immutable and pinned for the lifetime
of obj, using it in drm_gem_shmem_mmap() and checking
obj->import_attach->dmabuf->ops->mmap in ivpu_gem_is_mmappable() would
avoid obj->dma_buf and close both the userptr warning and this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219183015.1550=
97-1-swizzguy76@gmail.com?part=3D1
