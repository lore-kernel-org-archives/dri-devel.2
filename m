Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813C6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEKDPT6t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC6F710E2EA;
	Thu, 17 Dec 2026 05:38:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CD5110E2EA
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:38:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8359960615;
 Thu, 17 Dec 2026 05:38:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28AF31F00936;
 Thu, 17 Dec 2026 05:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797485904;
 bh=UHymhWJG2Hl8TlPmWufWwskTWwFAMVmH4RwW5iR1Bi8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dEKDPT6tUqK8jDCiMSCWiArl8tZNHdw04WT1gL38MKZnQw3OsEdU+pKyyrAuQYsv9
 4Ei4Tv7gg32djaf6npMaPeDld9YcY3B+suJ1ncrMooBCjLxlGx/2b6O26R+lopXDkc
 4yzLYM6GNGC6UHsoNKPuV0G02qsMgNxpH9yB+X5z3DVQX//wJzFE/sCfo42PWgVqcQ
 0qjq1rO7DZQ9az/W4T2lyfJ1kGIxa9m+YQJgqPIh+w7kRfdZ5jaXIE0XpW2t2Q7vzI
 mkvr0i9x0iSa8xRxzpDV56ZyzBUwVYsV80jBZqoe+SnvP75d/fWybnELfGAn4GT9Y9
 N6lzIaqVLugmQ==
Message-ID: <sashiko-outbox-274519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-4-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
 <20261217-b4-commonize-fw-segment-loading-v7-4-c114f4b61724@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:38:23 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 254a39457b647c5984a100723a790d8ee2d39461
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit stops keeping a struct firmware pointer on pvr_dev->fw_dev,
passing it into firmware initialization and releasing it at the end of
pvr_device_gpu_init().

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

In pvr_remove(), pvr_device_fini() frees and clears pvr_dev->fw_dev.metadata
via pvr_device_gpu_fini() -> pvr_fw_free_metadata_and_device_info() before
drm_dev_unplug() runs.  Because commit "drm/imagination: Save metadata from
firmware" moved firmware version fields into that heap allocation, a
concurrent DRM_IOCTL_PVR_DEV_QUERY (DRM_PVR_DEV_QUERY_FW_INFO_GET) ioctl can
still pass drm_dev_enter() and dereference the freed or cleared pointer:

CPU0                                    CPU1
pvr_remove()
  pvr_device_fini()
    pvr_device_gpu_fini()
      pvr_fw_free_metadata_and_device_info()
        kfree(fw_dev->metadata)
                                        pvr_ioctl_dev_query()
                                          drm_dev_enter()
                                          pvr_fw_info_get()
                                            fw_dev->metadata->version
                                              <-- use-after-free
        fw_dev->metadata =3D NULL
  drm_dev_unplug()

If CPU1 reads fw_dev->metadata after the NULL assignment and before
drm_dev_unplug(), it hits a NULL pointer dereference instead.  Freeing
metadata after drm_dev_unplug() (or managing it via drmm) would keep it
valid for any ioctl still inside drm_dev_enter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-commoni=
ze-fw-segment-loading-v7-0-c114f4b61724@imgtec.com?part=3D4
