Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CFE606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYiP4FEk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 200A110E5C0;
	Tue, 22 Dec 2026 13:08:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B10C510E5C0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:07:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BCBB4115F;
 Tue, 22 Dec 2026 13:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26E1F000D9;
 Tue, 22 Dec 2026 13:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944876;
 bh=Hi4Z95qFluGXZk248q7q+WqzZMd2C2qP6WKSjfXbTBg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eYiP4FEkia79yjDE+ogvcUTPkIg0gghSlm9sEmZZhJkoF/FzBIUNdvqKjwJakIR0g
 mFDeTfQF+oVzOMijwzoXlNrqUzWe+/YPvPfvtUqFzSN6OMeBvVLI5tBX118C2Yf92Y
 +bYhxv+VyiTjMz/SmNSR02Y7wUCkVYQNRtP+6uWcMJmbx7DQsnTXJX0FaFHPHzWWTJ
 4zyC9VrzfLrT3miXr1sItrVu9vNExRYRWlr+IAmXuUSrKxRma76GZkxHYyjAP/JGFw
 r2uKZZYHFXA4lNRBLJVqFCqheWVAEyGNEKty2vseP8Wjdp2CgitBoE9jkZl1u3utZg
 H4M2GUNHlu7rQ==
Message-ID: <sashiko-outbox-284352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-4-75e4b50c48e6@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
 <20261222-b4-commonize-fw-segment-loading-v10-4-75e4b50c48e6@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:07:55 +0000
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
- [Medium] drm/imagination: metadata UAF/NULL deref in pvr_fw_info_get()
  on remove
--

commit c4b8befe144fb11b585978734b9a5ad331dc629a
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit releases the struct firmware instance at the end of
pvr_device_gpu_init() instead of keeping it until device teardown, passing
the firmware pointer explicitly to metadata loading and firmware processing.

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index d1e41d40440f6..e0718503b0c84 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c

[ ... ]

> @@ -704,40 +694,55 @@ pvr_device_info_validate(struct pvr_device *pvr_dev)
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
Can pvr_fw_free_metadata_and_device_info() race with pvr_fw_info_get() duri=
ng
device removal and cause a use-after-free or NULL pointer dereference on
pvr_dev->fw_dev.metadata?

Commit "drm/imagination: Save metadata from firmware" moved the firmware
version into heap-allocated pvr_dev->fw_dev.metadata, which
pvr_device_gpu_fini() frees during pvr_device_fini().

Because pvr_remove() calls pvr_device_fini() before drm_dev_unplug(), a
concurrent DRM_IOCTL_PVR_DEV_QUERY ioctl can still be inside drm_dev_enter()
when pvr_dev->fw_dev.metadata is freed and set to NULL:

CPU0                                CPU1
pvr_remove()                        pvr_ioctl_dev_query()
  pvr_device_fini()                   drm_dev_enter()
    pvr_device_gpu_fini()               pvr_fw_info_get()
      ...
        kfree(fw_dev.metadata)
                                          fw_dev.metadata->version.major
                                            <-- use-after-free
        fw_dev.metadata =3D NULL
  drm_dev_unplug()

If CPU1 reads fw_dev.metadata after it is cleared, it triggers a NULL point=
er
dereference instead.  Freeing pvr_dev->fw_dev.metadata after drm_dev_unplug=
()
(or allocating it with drmm) would keep it valid for active ioctl readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-commoni=
ze-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com?part=3D4
