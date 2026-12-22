Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C98E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+44P6ER
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B186410EFCF;
	Tue, 22 Dec 2026 13:10:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 537C810FAD6
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:09:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CEF5612F7;
 Tue, 22 Dec 2026 13:09:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9691F000DB;
 Tue, 22 Dec 2026 13:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944993;
 bh=fxmu6cOMpBXYCbBV+xIIE2/+BPGBifSGJY4eYyknZzw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F+44P6ERaSMfeZr07DwWE0x3D3DRv7GiteeHEVDHDqErK41JyE332CM3FcuXgLvGv
 Qm2zxlWLx5uG/C1cRBBnOv6WDjtRiH9CGj79lVGgE/mZsrWhraTp4qcoRUKvdl+Cjw
 3m2q1Adauj37mwq+AYm1EBuBpaICVFnMwbl2egHJePMpmbeQgiaigGyRLlZlLDmn86
 fcA/qGMgDES3Jm+n07LGbmI0umic6IBrPRf14PBEUF4WKZ11bP7Pl8R4pgZQVLwJkm
 xvnGDvqrnkovJIjzvBOh3adqQ3Zt0KtJXXUkEr2sTjYBIVM3R87p2DU6Z9lS29xp/v
 y87l2GD1pJyTA==
Message-ID: <sashiko-outbox-284359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-3-75e4b50c48e6@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
 <20261222-b4-commonize-fw-segment-loading-v10-3-75e4b50c48e6@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:09:52 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/imagination: UAF and NULL deref of metadata in
  pvr_fw_info_get()
- [Medium] drm/imagination: pvr_fw_segment_for_section_type() rejects
  NONE section type
- [Low] drm/imagination: misleading info_version mismatch error in
  pvr_fw_info.c
- [Low] drm/imagination: unused pvr_fw_info.h include left in
  pvr_fw_riscv.c
--

commit c5dc9174c529d081c3e5069ef07b3722eadfe88b
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts the firmware version and section layout into a
kernel-internal struct pvr_fw_metadata allocated in a new pvr_fw_info.c
file, and converts the rest of the driver to use it instead of the raw
firmware ABI structures.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index 5bed988817136..db31aeb563265 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c

[ ... ]

> @@ -1550,8 +1388,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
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
Can this race with device removal and trigger a use-after-free or NULL
pointer dereference on pvr_dev->fw_dev.metadata?

Previously fw_version was embedded in struct pvr_device, which stays
valid for the lifetime of the drm_device.  Now pvr_dev->fw_dev.metadata
is heap-allocated and freed in pvr_fw_free_metadata_and_device_info()
via pvr_device_fini(), which pvr_remove() calls before drm_dev_unplug():

CPU0                                CPU1
pvr_ioctl_dev_query()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET() /* sleeps */
                                    pvr_remove()
                                      pvr_device_fini()
                                        pvr_device_gpu_fini()
                                          kfree(pvr_dev->fw_dev.metadata)
                                          pvr_dev->fw_dev.metadata =3D NULL
    pvr_dev->fw_dev.metadata->version  <-- NULL deref / use-after-free
                                      drm_dev_unplug()

An in-flight ioctl that already loaded pvr_dev->fw_dev.metadata can read
freed slab memory and copy it to userspace, while one that reads the
pointer after it is cleared will oops.  Managing metadata with a drmm
action or freeing it after drm_dev_unplug() would keep it valid while
ioctl readers are active.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagi=
nation/pvr_fw.h
> index a24c6f0886c2a..3dd4893af3b2e 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.h
> +++ b/drivers/gpu/drm/imagination/pvr_fw.h

[ ... ]

> @@ -516,6 +584,14 @@ pvr_fw_obj_get_object_size(struct pvr_fw_object *fw_=
obj)
>  	return pvr_gem_object_size(fw_obj->gem);
>  }
> =20
> +/*
> + * Declared in pvr_fw_info.c, these functions represent the entire bridge
> + * between the types defined above (and in pvr_device_info.h) and the AB=
I types
> + * defined in pvr_fw_info.h.
> + */
> +int pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev);
> +void pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev);
> +
>  /* Util functions defined in pvr_fw_util.c. These are intended for use i=
n pvr_fw_<arch>.c files. */

[Severity: Low]
drivers/gpu/drm/imagination/pvr_fw_riscv.c still has an unused
#include "pvr_fw_info.h", leaving it as the only file outside
pvr_fw_info.c that includes the ABI header.  Should that include be
dropped here as well?

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> new file mode 100644
> index 0000000000000..30101a8e25b4b
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c

[ ... ]

> +static enum pvr_fw_segment_name
> +pvr_fw_segment_for_section_type(enum pvr_fw_section_type section_type)
> +{
> +	switch (section_type) {
> +	case FW_CODE:
> +		return PVR_FW_SEGMENT_CODE;
> +	case FW_DATA:
> +		return PVR_FW_SEGMENT_DATA;
> +	case FW_COREMEM_CODE:
> +		return PVR_FW_SEGMENT_CORE_CODE;
> +	case FW_COREMEM_DATA:
> +		return PVR_FW_SEGMENT_CORE_DATA;
> +	default:
> +		return PVR_FW_SEGMENT_INVALID;
> +	}
> +}

[Severity: Medium]
Does this regress firmware loading when a layout entry has section type
NONE?

enum pvr_fw_section_type defines NONE as 0, and previously
layout_get_sizes() explicitly ignored case NONE: without failing
validation.  Now pvr_fw_segment_for_section_type() maps NONE to
PVR_FW_SEGMENT_INVALID, which causes
pvr_fw_section_desc_for_layout_entry() to return -EINVAL and abort GPU
probe.

[ ... ]

> +static int
> +pvr_fw_info_header_validate(struct pvr_device *pvr_dev,
> +			    const struct pvr_fw_info_header *header,
> +			    struct pvr_fw_version *fw_version_out)
> +{
> +	struct drm_device *drm_dev =3D from_pvr_device(pvr_dev);
> +	bool invalid =3D false;
> +
> +	if (header->info_version !=3D PVR_FW_INFO_VERSION) {
> +		drm_err(drm_dev,
> +			"Firmware version is unsupported (known version is %u, found %u)\n",
> +			PVR_FW_INFO_VERSION, header->info_version);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this message say "Firmware info version" instead of "Firmware
version"?

pvr_fw_load_version() uses the same "Firmware version is unsupported"
wording for header->fw_version_major, whereas this check validates
header->info_version against PVR_FW_INFO_VERSION.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-commoni=
ze-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com?part=3D3
