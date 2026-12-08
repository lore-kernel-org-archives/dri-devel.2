Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C5A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZKjZw1T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B6B110E05B;
	Tue,  8 Dec 2026 07:45:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BB0D10E470
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:45:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78E3661349;
 Tue,  8 Dec 2026 07:45:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2201F0092B;
 Tue,  8 Dec 2026 07:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796715923;
 bh=SxDIdp5WZgc1AUMWdAAmvcF/XclMTwQWjpb9oUbqjts=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JZKjZw1TLGz60r8fKUqBs29dss4UXjw5A8F2Rv+Bf9IKS22ZZK2dRO36J6Vuxn4CW
 1nInDkHqaSCNeu0h3BlgRCyO64rNt9gdaysOk96aVC4zz7NB+8tJEJusthN/PzAPaf
 Rg/lO4xOXfCt3T/7jLIh/IPgs8eAosRiHDMT3Tj4aQvWraTUMxn6GdLQ7dqILL04R9
 dTTKQTwom+AKgMzzC60oafgutajkILTcXNRlnUEl0OoIW5tcMoV0fEIlbSOi4n0wwL
 lkw5x5nN40TF18aMfjbaUG+TTwNanrutimV9No0UCXKM93QvzMczfDdY1P8OUhBHeg
 e/WuBQyUICTDA==
Message-ID: <sashiko-outbox-255937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/imagination: Add padding field check for GPU
 info query
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-dev_query_ioctl_fix-v3-2-faf5c5fa4cde@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
 <20261208-dev_query_ioctl_fix-v3-2-faf5c5fa4cde@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:45:22 +0000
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

commit 8bf064e31499a7d9d3c09c4f31bd867187b2492b
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Add padding field check for GPU info query

This commit updates pvr_dev_query_gpu_info_get() to copy the userspace
struct drm_pvr_dev_query_gpu_info with PVR_UOBJ_GET() and return -EINVAL
if _padding_c is non-zero.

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
Can this break existing userspace callers of DRM_PVR_DEV_QUERY_GPU_INFO_GET?

Since commit f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware
loading"), pvr_dev_query_gpu_info_get() treated args->pointer as output-onl=
y.
Existing userspace passing an uninitialized struct drm_pvr_dev_query_gpu_in=
fo
now fails with -EINVAL whenever _padding_c happens to be non-zero.

PVR_UOBJ_GET() also calls pvr_get_uobj() -> copy_struct_from_user(), so
callers passing args->size > sizeof(gpu_info) with non-zero trailing bytes
now fail with -E2BIG instead of having pvr_set_uobj() clear those bytes.

[Severity: Low]
Should the Returns kernel-doc above pvr_dev_query_gpu_info_get() be updated
to match?  It does not mention -EINVAL for non-zero _padding_c or undersized
args->size, describes -E2BIG backwards relative to copy_struct_from_user(),
and only mentions copying to userspace for -EFAULT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dev_query_=
ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com?part=3D2
