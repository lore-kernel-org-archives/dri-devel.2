Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54380606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwWa53RD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC4ED10E50E;
	Mon,  7 Dec 2026 09:52:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AC1B10E50E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:52:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 20B5C4043D;
 Mon,  7 Dec 2026 09:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62FF1F0093B;
 Mon,  7 Dec 2026 09:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796637165;
 bh=7bCPlovEfKXFNcz3b6gpiQUOx+Ws43tSwgJVi1Z8ivg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QwWa53RDwV6r4elc1tv7Tt0ijBkDCjnrAsv7Z50nSjHaCVAlDtXml1klJ3JfUexfO
 OHjHSmxqVgsfk/054zH4rIdReouAHD2fzwMvPLZDa4lJMw4JJ91B5MwTbGtiPph04z
 kEEiwZF+OOEliXYmToNVN153ru/HNaGqRQM7zTMbLXK+uaezIYjT8bDLu/7oO1elmZ
 UihBneqOKOk16xc0p8VfGS8La+B9NN6eNapiamwkWR6T9LZEjSneL6SnGH6cqY/vit
 ptAMiPJj1C/HdmOvxtZkL6Qy6Eak6TNEDwcTog/Cmj0v/YrN+HkQPNG9m8JUPV1OJr
 uAiHyLCd42Oug==
Message-ID: <sashiko-outbox-253738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-4-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
 <20261207-b4-commonize-fw-segment-loading-v4-4-54f2b4e114f2@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:52:44 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/imagination: UAF/NULL deref on metadata in
  pvr_fw_info_get()
--

commit f23814b1513145f0b93f754a76f71deb426fbff3
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit drops the cached firmware pointer from struct pvr_fw_device,
passes it directly to the firmware initialization helpers, and releases it
at the end of pvr_device_gpu_init().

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

Commit "drm/imagination: Save metadata from firmware" moved the firmware
version into the heap-allocated pvr_dev->fw_dev.metadata, freed in
pvr_device_gpu_fini().  Because pvr_remove() calls pvr_device_fini()
before drm_dev_unplug(), a concurrent DRM_IOCTL_PVR_DEV_QUERY can race:

CPU0                              CPU1
pvr_remove()
                                  pvr_ioctl_dev_query()
                                    drm_dev_enter()
  pvr_device_fini()
    pvr_device_gpu_fini()
      pvr_fw_free_metadata_and_device_info()
        kfree(metadata)
        metadata =3D NULL
                                    pvr_fw_info_get()
                                      pvr_dev->fw_dev.metadata->version
                                        <-- use-after-free / NULL deref
  drm_dev_unplug()

A local user querying firmware info while the device is unbound can trigger
a kernel oops.  Calling drm_dev_unplug() before pvr_device_fini() in
pvr_remove() would drain active drm_dev_enter() readers before metadata is
freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-commoni=
ze-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com?part=3D4
