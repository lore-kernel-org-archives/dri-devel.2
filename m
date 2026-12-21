Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C868606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7ff65qv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97B4310F69B;
	Mon, 21 Dec 2026 14:09:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96DBC10F69C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:09:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB699615C4;
 Mon, 21 Dec 2026 14:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501FE1F000D9;
 Mon, 21 Dec 2026 14:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862152;
 bh=Hlx6+vRHz6u1So6A2PcoB/fYzV0Qj1C9FfneVOTeMkw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i7ff65qvdv9ObFt75ktQBT4txk6WjJ0L7CRc2vcANy9Kb3bwk2eQKqdL/4K9xZC6n
 iYmgz//AqgMeyj5czhN09zO2jSjhvqJQD1BrOQN8bYwJW4FRknLmbFfOyR+42FoEaH
 1UZ+86WjdOEaIWXmzoYkKKhm0AXPjtgvwWNalW9Wb/M6BZOOfPq1LFqI3ZSRvPUDKc
 vFZ5aqDlkInvnrWTvkQXpebtXL4xCpUnAA6NQElvG4JQGEhFuT4APvMcVMs6Vh7gBS
 KwcIaroJgxuKbh73fZE0Ue76Ll2KPntXLyxgcVTpOwxN3Z40YbyMIGTfetZDskJk+E
 jsyvdgGpq0/sA==
Message-ID: <sashiko-outbox-281777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-3-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
 <20261221-b4-commonize-fw-segment-loading-v9-3-814d2f42b8a7@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:09:11 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/imagination: UAF and NULL deref of metadata in
  pvr_fw_info_get()
--

commit 1796bfcd70542f5fde37fbd6b16d2fce0c3863c6
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts the firmware version and section layout from the
firmware header into a dynamically allocated struct pvr_fw_metadata, and
updates the driver to read firmware metadata from it instead of directly
from the firmware image and struct pvr_device.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index d620141b5df03..29b84e72488b1 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c

[ ... ]

> @@ -1548,8 +1386,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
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
Can pvr_dev->fw_dev.metadata be freed or cleared while pvr_fw_info_get() is
reading it?

Previously, pvr_fw_info_get() read pvr_dev->fw_version embedded in struct
pvr_device, which remained valid for the lifetime of struct drm_device.
Now pvr_fw_free_metadata_and_device_info() frees and clears
pvr_dev->fw_dev.metadata from pvr_device_fini(), which pvr_remove() calls
before drm_dev_unplug().

Because pvr_ioctl_dev_query() only synchronizes with device removal via
drm_dev_enter()/drm_dev_exit(), an in-flight DRM_IOCTL_PVR_DEV_QUERY
(DRM_PVR_DEV_QUERY_FW_INFO_GET) ioctl can race with pvr_remove(), with the
sleepable PVR_UOBJ_GET() widening the window:

CPU0                                CPU1
pvr_ioctl_dev_query()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET()
                                    pvr_remove()
                                      pvr_device_fini()
                                        ...
                                          kfree(pvr_dev->fw_dev.metadata)
                                          pvr_dev->fw_dev.metadata =3D NULL
    metadata->version.major  <-- NULL pointer dereference
                                      drm_dev_unplug()

If CPU0 loads the metadata pointer before CPU1 frees it, this becomes a
use-after-free read whose result is copied to userspace via PVR_UOBJ_SET();
otherwise, any ioctl entering pvr_fw_info_get() before drm_dev_unplug()
hits a NULL pointer dereference.

Freeing pvr_dev->fw_dev.metadata only after drm_dev_unplug() (or managing
its lifetime with drmm) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-commoni=
ze-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com?part=3D3
