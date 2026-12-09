Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF1606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw9wB7N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07C5210FF28;
	Wed,  9 Dec 2026 06:48:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B174110FF99
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:48:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8487A41126;
 Wed,  9 Dec 2026 06:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D511F00A04;
 Wed,  9 Dec 2026 06:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798929;
 bh=Tco7vhbRgFnOZSwlPwKTnhdDpTKFAv8EHoufpPY1ccA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZHw9wB7Nt8YXMIPHZoqM5vTt/KUsjaoWecaTTwfsRXD25POe4zJzsh3kHWUf4ZASs
 rxD4EBImz1o1War1D81o9VLRa5BrI2x5MvtOUVHJ3xeRpOs4grexOfPLk3HWrDTeP/
 /TXSMzSfxtEhSa4/pV+s6jSo9jfjbCUErt4csIvTsUDkxPzWNMO/aFo7RdppeReXfU
 jrWBKrCOMozzcC9AOhVll9yzpQ12C0zLywB9ZQWQB2ACv90ecDAcAdC3GA3am/yoYT
 Sda0I8kmVvLyTtYdon19ZYR/SlGKnySD64pXA9LN9NroYOmH/4+H0HX4fAHauQrkzg
 2Kj32tkEnJOUQ==
Message-ID: <sashiko-outbox-258168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-b4-commonize-fw-segment-loading-v5-3-baa12b04ed20@imgtec.com>
References: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
 <20261209-b4-commonize-fw-segment-loading-v5-3-baa12b04ed20@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:48:48 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/imagination: undefined pvr_exp_fw_support in
  pvr_fw_load_version()
- [High] drm/imagination: metadata UAF in pvr_fw_info_get() during
  pvr_remove()
--

commit 43754f51dd4d7bcae731e4525fa01b679c97c4b1
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts firmware version and section layout metadata from the
firmware binary into a heap-allocated struct pvr_fw_metadata, moving firmwa=
re
header parsing into pvr_fw_info.c.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index cbde54c7291c7..2a5dcd9aeed71 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c

[ ... ]

> @@ -1549,8 +1387,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
>  	if (fw_info._padding_4)
>  		return -EINVAL;
> =20
> -	fw_info.major_version =3D pvr_dev->fw_version.major;
> -	fw_info.minor_version =3D pvr_dev->fw_version.minor;
> +	fw_info.major_version =3D pvr_dev->fw_dev.metadata->version.major;
> +	fw_info.minor_version =3D pvr_dev->fw_dev.metadata->version.minor;
> =20
>  	err =3D PVR_UOBJ_SET(args->pointer, args->size, fw_info);
>  	if (err < 0)

[Severity: High]
Can this dereference a freed or NULL pvr_dev->fw_dev.metadata if
DRM_IOCTL_PVR_DEV_QUERY races with device removal?

CPU0                            CPU1
pvr_ioctl_dev_query()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET()
                                pvr_remove()
                                  pvr_device_fini()
                                    ...
                                    kfree(pvr_dev->fw_dev.metadata)
                                    pvr_dev->fw_dev.metadata =3D NULL
    metadata->version.major
      <-- use-after-free
                                  drm_dev_unplug()

Previously pvr_fw_info_get() read inline fields in struct pvr_device, which
stayed alive until the final DRM device reference dropped.  Now pvr_remove()
calls pvr_device_fini() -> pvr_device_gpu_fini() ->
pvr_fw_free_metadata_and_device_info() before drm_dev_unplug() stops new
drm_dev_enter() callers and synchronizes active ioctls.

Because PVR_UOBJ_GET() can sleep between drm_dev_enter() and reading
pvr_dev->fw_dev.metadata, a concurrent unbind can trigger a use-after-free
(potentially copying freed slab memory to userspace) or a NULL pointer
dereference.  Managing metadata with drmm or freeing it after
drm_dev_unplug() would avoid this race.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> new file mode 100644
> index 0000000000000..6a177548594b7
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c

[ ... ]

> +static bool
> +pvr_fw_load_version(struct pvr_device *pvr_dev,
> +		    const struct pvr_fw_info_header *header,
> +		    struct pvr_fw_version *version_out)
> +{
> +	struct drm_device *drm_dev =3D from_pvr_device(pvr_dev);
> +	bool invalid =3D false;
> +
> +	struct pvr_fw_version version =3D {
> +		.major =3D header->fw_version_major,
> +		.minor =3D header->fw_version_minor,
> +		.build =3D header->fw_version_build,
> +		.open_source =3D header->flags & PVR_FW_FLAGS_OPEN_SOURCE,
> +	};
> +
> +	if (!version.open_source) {
> +		drm_err(drm_dev, "Firmware is not open-source compatible (found versio=
n " PVR_FW_VERSION_FMT ")\n",
> +			PVR_FW_VERSION_FMT_ARGS(&version));
> +		invalid =3D true;
> +	}
> +
> +	if (version.major =3D=3D 0 ||
> +	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_=
support) ||
> +	    (version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_f=
w_support)) {
> +		drm_err(drm_dev, "Firmware version is unsupported (known range is 1..%=
u inclusive, found "
> +				 PVR_FW_VERSION_FMT ")\n",
> +			PVR_FW_MAX_SUPPORTED_MAJOR_VERSION,
> +			PVR_FW_VERSION_FMT_ARGS(&version));
> +		invalid =3D true;
> +	}

[Severity: High]
As reported by kernel test robot on v1 [1], is pvr_exp_fw_support missing a
definition?  pvr_fw.h declares extern bool pvr_exp_fw_support, but it is
never defined anywhere in the tree, causing link or modpost failures whenev=
er
CONFIG_DRM_POWERVR is built.

In addition, when pvr_exp_fw_support is true, the version.major !=3D
PVR_FW_MAX_SUPPORTED_MAJOR_VERSION check still rejects every major version
other than 1 instead of allowing experimental major versions above
PVR_FW_MAX_SUPPORTED_MAJOR_VERSION.

[1] https://lore.kernel.org/r/20261126130340.K8Rznt4t-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-commoni=
ze-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com?part=3D3
