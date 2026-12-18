Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24717606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5Cu2dst
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8244E10F219;
	Fri, 18 Dec 2026 15:35:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66F7810F219
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:34:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8ED5C605E7;
 Fri, 18 Dec 2026 15:34:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3591E1F000DB;
 Fri, 18 Dec 2026 15:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608094;
 bh=FyPrbUqbHbOS6aoJiE+G5FBvf6upXDBs5aUDqSorKyg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l5Cu2dst0dcHyiBY7QrjWvCLYuC7WCmXlg45RxFl1trqV7BgNVS99TQPJt8DGj9Fi
 g7vWz6ziMMh3cU3t0ahop74HWvl7pKqE8OgKd6pkOm79D4a6/S6HQkU7d1qYtp+Z0r
 Gb8dEF3XP3xC31CvQrHbmbHjTFuU8aub7VO8e4/Ij4Hs4Z4YEDvDOsQ/Qwu1AjK3Js
 FEtv0hKANClmTzV8PB1zsTq9Q7LhIRVxOBDdLEGyAe2GRfeFJboctsmJbmfI47xz2x
 HeQbPFxVGbZH+FFLnLOTK5iitdNhpz7VLSaD16Ww4zoZMUDUuOuT98St05naFuFYu+
 VZgfqbwrgB0gw==
Message-ID: <sashiko-outbox-278046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-4-bbb8791b2dfb@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
 <20261218-b4-commonize-fw-segment-loading-v8-4-bbb8791b2dfb@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:34:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/imagination: metadata UAF/NULL deref in pvr_fw_info_get()
  on remove
--

commit f7aa9a33c103f5fa0692b46ec87aabbdcfe0881c
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit passes the loaded struct firmware directly to the firmware
initialization helpers and releases it at the end of pvr_device_gpu_init()
instead of keeping it in struct pvr_fw_device until device teardown.

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 0c4832d2cce1b..aa9a117c0038b 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c

[ ... ]

> @@ -701,40 +691,55 @@ pvr_device_info_validate(struct pvr_device *pvr_dev)
>  static int
>  pvr_device_gpu_init(struct pvr_device *pvr_dev)
>  {

[ ... ]

> +out_release_firmware:
> +	if (err)
> +		pvr_fw_free_metadata_and_device_info(pvr_dev);
> +
> +	release_firmware(firmware);
> =20
> -	return pvr_fw_init(pvr_dev);
> +	return err;
>  }

[Severity: Medium]
Can pvr_fw_info_get() hit a use-after-free or NULL pointer dereference on
pvr_dev->fw_dev.metadata during device removal?

In pvr_remove(), pvr_device_fini() runs before drm_dev_unplug().  That calls
pvr_device_gpu_fini() -> pvr_fw_free_metadata_and_device_info(), which frees
pvr_dev->fw_dev.metadata and clears the pointer while concurrent
DRM_IOCTL_PVR_DEV_QUERY ioctls can still execute inside drm_dev_enter().
Since commit "drm/imagination: Save metadata from firmware", pvr_fw_info_ge=
t()
unconditionally dereferences pvr_dev->fw_dev.metadata->version:

CPU0                                   CPU1
                                       pvr_ioctl_dev_query()
                                         drm_dev_enter()
pvr_remove()
  pvr_device_fini()
    pvr_device_gpu_fini()
      pvr_fw_free_metadata_and_device_info()
        kfree(fw_dev.metadata)
                                         pvr_fw_info_get()
                                           fw_dev.metadata->version
                                             <-- use-after-free
        fw_dev.metadata =3D NULL
  drm_dev_unplug()

If CPU1 reads fw_dev.metadata after it is cleared to NULL, it hits a NULL
pointer dereference instead, resulting in a kernel oops when a user with
render-node access queries firmware info during device unbind.

Calling drm_dev_unplug() before pvr_device_fini() in pvr_remove() would wait
for active ioctl readers to finish before freeing the firmware metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-commoni=
ze-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com?part=3D4
