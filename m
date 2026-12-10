Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F02606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojapoqZK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51D74112B96;
	Thu, 10 Dec 2026 14:48:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFECF112B97
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:48:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DE3AC62C88;
 Thu, 10 Dec 2026 14:48:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF0A1F0092B;
 Thu, 10 Dec 2026 14:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796914104;
 bh=noYo2xOBCAOteQVBXV4dFYVPjaDX9b8VSP/obpndqv8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ojapoqZKcWEyZqrz9e4Z5i7ldAt7NI6q8nGTn/XabZjcLBPWXnsnh+ML0UsQJ4Q8V
 rtG6YvGLkaU0xCtdwi98CaydexiVV6hgalXyAu9np1LnXDK4WsfAbk/T1AaowuuLny
 XFab40LFxv5SPWncSVUndBhcma1/n4lsl4Ld+9ZcKzO8OcWZRidePOmPIpz2L/hA6P
 xKBOwYx08OQ8WAs00+OEIUcezGNEUmXwg2JMRgThQHerDyPLP3ekNLSOTlm6luRdfr
 NwW4Dq7k+o0mJD8f96RBx3WFfqN+nAAuvBNUGUWyZenxSCMPNI3QkUbcl/eDj5qftn
 +O4eRZeBb2Fbw==
Message-ID: <sashiko-outbox-261347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-b4-commonize-fw-segment-loading-v6-4-0fa295634bfc@imgtec.com>
References: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
 <20261210-b4-commonize-fw-segment-loading-v6-4-0fa295634bfc@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:48:24 +0000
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
- [Medium] drm/imagination: metadata UAF/NULL deref in pvr_fw_info_get()
  on remove
- [Medium] drm/imagination: undefined symbol pvr_exp_fw_support in
  pvr_fw_load_version()
--

commit 4e657e40f8d2aaf3e0308b0e0a028f8f71b489d6
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit removes the struct firmware pointer from struct pvr_fw_device
and releases the firmware at the end of pvr_device_gpu_init() after passing
it through the metadata and firmware initialization paths.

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

> +	err =3D pvr_fw_init(pvr_dev, firmware);
> +	if (err)
> +		goto out_release_firmware;
> +
> +	err =3D 0;
> +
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
Can pvr_fw_info_get() hit a use-after-free or NULL pointer dereference when
device removal races with DRM_IOCTL_PVR_DEV_QUERY?

Commit "drm/imagination: Save metadata from firmware" moved the firmware
version into the heap-allocated pvr_dev->fw_dev.metadata and frees it in
pvr_device_gpu_fini().  In pvr_remove(), pvr_device_fini() runs before
drm_dev_unplug(), so an ioctl can still pass drm_dev_enter() while metadata
is being freed:

CPU0                                CPU1
pvr_remove()
                                    pvr_ioctl_dev_query()
                                      drm_dev_enter()
  pvr_device_fini()
    pvr_device_gpu_fini()
      pvr_fw_free_metadata_and_device_info()
        kfree(fw_dev.metadata)
        fw_dev.metadata =3D NULL
                                      pvr_fw_info_get()
                                        fw_dev.metadata->version.major
                                          <-- NULL dereference
  drm_dev_unplug()

If CPU1 loads fw_dev.metadata before the NULL store, it hits a
use-after-free instead.  Calling drm_dev_unplug() before pvr_device_fini()
in pvr_remove() would drain active ioctl readers before freeing the
firmware metadata.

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

[Severity: Medium]
Does pvr_fw_load_version() break the build with an undefined reference to
pvr_exp_fw_support?

Commit "drm/imagination: Save metadata from firmware" declares
extern bool pvr_exp_fw_support in pvr_fw.h and references it in
pvr_fw_load_version(), but never defines the symbol:

drivers/gpu/drm/imagination/pvr_fw_info.c:pvr_fw_load_version() {
    ...
	if (version.major =3D=3D 0 ||
	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_sup=
port) ||
	    (version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_fw_s=
upport)) {
    ...
}

Because PVR_FW_MAX_SUPPORTED_MAJOR_VERSION is 1, this condition reduces to
version.major !=3D 1 regardless of pvr_exp_fw_support, so the flag has no
effect and default -O2 builds optimize the load away.  Under CONFIG_KCOV,
CONFIG_GCOV_KERNEL, or lower optimization levels, the load remains and
CONFIG_DRM_POWERVR fails at link or modpost time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-commoni=
ze-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com?part=3D4
