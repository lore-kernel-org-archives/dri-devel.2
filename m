Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FFD606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP07BowU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1188610FF6B;
	Wed,  9 Dec 2026 06:45:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AE4010FF6B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:44:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8034343869;
 Wed,  9 Dec 2026 06:44:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518241F0092B;
 Wed,  9 Dec 2026 06:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798698;
 bh=Xfi2AG8kUg/VHwIQtDKU9toL8nAurIuNdVfiloOtdto=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NP07BowUiP5nZO8kMCy8yLraU9qlVwfSl6BS0EJWVl3vRPpvkq6C7ni/4rI4DOxyl
 2bLF0+wD0/e06x2LEoWU/kyrr0OoU6kNCMCQ/2qoni9YS6djlXCTcbKqstJKYZL1Xz
 GfA0fEWaa7JzXSRBYkcvRERMlWnjx6oG5j6Vf95fjVjxazKcxBAy98+0B8udvwPjQ/
 870HQdH+p1Q4vp6QVFQ8cGcXyjDH0J1rV0tFluQg2OPk1A9cRuYquLogeF+3u4ac/8
 JvDM6tGQWCwFpPdSkK2u6mw19WU2W1waPy0C5D8RIAB74NuSuUU9IaNmklIXJjHSUE
 u1NwsJD+K336w==
Message-ID: <sashiko-outbox-258157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-b4-commonize-fw-segment-loading-v5-4-baa12b04ed20@imgtec.com>
References: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
 <20261209-b4-commonize-fw-segment-loading-v5-4-baa12b04ed20@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:44:56 +0000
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
- [Medium] drm/imagination: undefined symbol pvr_exp_fw_support in
  pvr_fw_load_version()
- [Medium] drm/imagination: metadata UAF/NULL deref in pvr_fw_info_get()
  on remove
--

commit 4eb257d2e0292c1b1f6226d1437c17bbc575f137
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit stops retaining the struct firmware handle in pvr_dev->fw_dev
after initialization, passing it through metadata loading and firmware
processing and releasing it at the end of pvr_device_gpu_init().

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 0c4832d2cce1b..aa9a117c0038b 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c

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

In commit "drm/imagination: Save metadata from firmware", firmware version
queries moved from inline fields on pvr_dev to the heap-allocated
pvr_dev->fw_dev.metadata, which is freed in pvr_device_gpu_fini().
However, pvr_remove() calls pvr_device_fini() before drm_dev_unplug(), so
concurrent DRM_IOCTL_PVR_DEV_QUERY ioctls can still pass drm_dev_enter()
while metadata is being torn down:

CPU0                                CPU1
pvr_remove()
  pvr_device_fini()
    ...
    pvr_fw_free_metadata_and_device_info()
      kfree(fw_dev.metadata)
                                    pvr_ioctl_dev_query()
                                      drm_dev_enter()
                                      pvr_fw_info_get()
                                        fw_dev.metadata->version
                                          <-- use-after-free
      fw_dev.metadata =3D NULL
  drm_dev_unplug()

If CPU1 enters after fw_dev.metadata is cleared, it dereferences NULL
instead, causing a kernel oops.  Freeing the metadata after
drm_dev_unplug() (or moving drm_dev_unplug() ahead of pvr_device_fini())
would ensure active ioctl readers have drained first.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> index 6a177548594b7..06a9a8b781533 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_info.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c
> @@ -232,9 +232,9 @@ pvr_fw_info_header_validate(struct pvr_device *pvr_de=
v,
>  }
> =20
>  static const struct pvr_fw_metadata *
> -pvr_fw_load_metadata(struct pvr_device *pvr_dev, size_t *device_info_off=
set_out)
> +pvr_fw_load_metadata(struct pvr_device *pvr_dev, const struct firmware *=
firmware,
> +		     size_t *device_info_offset_out)
>  {
> -	const struct firmware *firmware =3D pvr_dev->fw_dev.firmware;
>  	struct drm_device *drm_dev =3D from_pvr_device(pvr_dev);

[Severity: Medium]
Is pvr_exp_fw_support missing a definition?

Commit "drm/imagination: Save metadata from firmware" added an extern
declaration for pvr_exp_fw_support in pvr_fw.h and referenced it in
pvr_fw_load_version() (reached from pvr_fw_load_metadata() ->
pvr_fw_info_header_validate()), but never defined the symbol anywhere in
the tree:

drivers/gpu/drm/imagination/pvr_fw_info.c:pvr_fw_load_version() {
    ...
	if (version.major =3D=3D 0 ||
	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_sup=
port) ||
	    (version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_fw_s=
upport)) {
    ...
}

With PVR_FW_MAX_SUPPORTED_MAJOR_VERSION set to 1, the condition simplifies
to version.major !=3D 1 regardless of pvr_exp_fw_support, so plain -O2
builds can fold away the load and hide the missing symbol while also
making pvr_exp_fw_support ineffective.  When dead-load elimination does
not remove the reference (for example under CONFIG_KCOV or
CONFIG_GCOV_KERNEL), linking or modpost fails with an undefined symbol
error for pvr_exp_fw_support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-commoni=
ze-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com?part=3D4
