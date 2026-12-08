Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D38B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gywpy1rh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9D9E10F6CB;
	Tue,  8 Dec 2026 07:30:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D58710F6CB
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:30:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 50B2040FC7;
 Tue,  8 Dec 2026 07:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21BEC1F0092B;
 Tue,  8 Dec 2026 07:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796715035;
 bh=VkS9ZQmpwtELayF8Yw3f/CniTEfpQTpm67hyYcEAQPQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Gywpy1rh6HBmWm4KcnB3+lHfxxzSqxZja075+GasEa/Lzy0o4xI4uDGpxRai67bRF
 P4ksgMVngb9Ilj3Q+O83U4Jjsnd1tht3h9sEXbaGyLdHYKVvHNJW/YXig/OrEcuEKP
 Fmwpap3nnF3YvrBD3QrYajPIM6eCWVwLLHh3kN7viriTai85bwE03qZ8kPLbwLmMe5
 noSedPWxDiTueEKSfHVbLzg0CrCu+QUkIaMGBGjtSE4iAcB/ZVk9uZHpdXyIBOPAs5
 O7k86/rfP3rZSfkYOzI15I1n5SmlFj5YnNBnfDFCyUUQGFJRfQMpCB3PWq8QmoSvSp
 QDxOX1J6u41/A==
Message-ID: <sashiko-outbox-255923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/imagination: Add padding field check for GPU
 info query
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-dev_query_ioctl_fix-v2-2-7a878323c189@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
 <20261208-dev_query_ioctl_fix-v2-2-7a878323c189@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:30:34 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/imagination: UAPI regression in
  pvr_dev_query_gpu_info_get()
- [Low] drm/imagination: stale Returns kernel-doc in
  pvr_dev_query_gpu_info_get()
--

commit 6284e3cd33b49b105535ff22de6fdddbca28632d
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Add padding field check for GPU info query

This commit reads the userspace struct drm_pvr_dev_query_gpu_info buffer
in pvr_dev_query_gpu_info_get() and rejects non-zero values in _padding_c
with -EINVAL.

> diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imag=
ination/pvr_drv.c
> index 2d522a8e46ad6..566d5d3738622 100644
> --- a/drivers/gpu/drm/imagination/pvr_drv.c
> +++ b/drivers/gpu/drm/imagination/pvr_drv.c
> @@ -365,6 +365,12 @@ pvr_dev_query_gpu_info_get(struct pvr_device *pvr_de=
v,
>  		return 0;
>  	}
> =20
> +	err =3D PVR_UOBJ_GET(gpu_info, args->size, args->pointer);
> +	if (err < 0)
> +		return err;
> +	if (gpu_info._padding_c)
> +		return -EINVAL;

[Severity: High]
Can reading args->pointer here break existing userspace callers of
DRM_PVR_DEV_QUERY_GPU_INFO_GET?

struct drm_pvr_dev_query_gpu_info has only output fields, and since commit
f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading"),
pvr_dev_query_gpu_info_get() never read from the userspace buffer before
overwriting it with PVR_UOBJ_SET().  Callers passing an uninitialized
buffer with non-zero _padding_c will now fail with -EINVAL.

In addition, PVR_UOBJ_GET() calls pvr_get_uobj() -> copy_struct_from_user(),
which rejects non-zero trailing bytes with -E2BIG when args->size exceeds
sizeof(gpu_info).  Previously, pvr_set_uobj() cleared those trailing bytes
via clear_user().

[Severity: Low]
Should the kernel-doc Returns section for pvr_dev_query_gpu_info_get() be
updated to match these new error paths?

It currently omits -EINVAL (now returned for non-zero _padding_c or an
undersized args->size) and documents -E2BIG as an undersized-buffer error,
whereas PVR_UOBJ_GET() returns -E2BIG when args->size > sizeof(gpu_info)
has non-zero trailing bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dev_query_=
ioctl_fix-v2-0-7a878323c189@imgtec.com?part=3D2
