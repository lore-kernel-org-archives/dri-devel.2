Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34119606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg8SVYWu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 767FF10F69A;
	Mon, 21 Dec 2026 14:10:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC22710F69A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:09:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3D97642B93;
 Mon, 21 Dec 2026 14:09:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CA6F1F000D9;
 Mon, 21 Dec 2026 14:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862194;
 bh=l7OXIS9S/ZbFQhXfjPpqwmlijvJOi8tE2fjOp2ed0cE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kg8SVYWuZ6Ril4DDHI6PUn6vHDcDy+Ov5kPDy5MGD/Ds3SUP66197BQTAFizxiGJf
 ZbZJPhQfLUBRlwss/bpLBb56bjSeyuJJJzjedWYH5DjdojD16J/bRO9jWBKC515VXu
 7nx1gr5y7B37Fi/Tr+/eb91DtJzSEu9vI7jl1rEE+d4C1gA2IF9YdkqcBHzIO2v+qY
 tH0cCrxCatYyzMu/0DQ2LLIXiaMt8AY9AKBXpegjJnfvs9ScjK9f2rrSVCa+EFOwZh
 +XeChx0CcgAbMLQwztWOoyl0ZohXERuUuIu4jhRSDkovEtL/7oyV4wpBb/oWdzgacx
 SjQ1TQt+Ena4A==
Message-ID: <sashiko-outbox-281780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/6] drm/imagination: Release firmware after init
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-4-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
 <20261221-b4-commonize-fw-segment-loading-v9-4-814d2f42b8a7@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:09:53 +0000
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
- [Medium] drm/imagination: metadata UAF/NULL deref in pvr_fw_info_get()
  on remove
--

commit d7bfb9f1c73799f8e396f17583433f697c9a0a87
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Release firmware after init

This commit stops storing the struct firmware pointer in pvr_fw_device
and passes it directly through initialization so it can be released once
pvr_device_gpu_init() completes.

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

In pvr_remove(), pvr_device_fini() calls pvr_device_gpu_fini() ->
pvr_fw_free_metadata_and_device_info() to kfree() and clear
pvr_dev->fw_dev.metadata before drm_dev_unplug() runs.  Until
drm_dev_unplug() completes, concurrent DRM_IOCTL_PVR_DEV_QUERY
(DRM_PVR_DEV_QUERY_FW_INFO_GET) ioctls can still pass drm_dev_enter()
and dereference pvr_dev->fw_dev.metadata in pvr_fw_info_get().

CPU0                              CPU1
pvr_remove()
                                  pvr_ioctl_dev_query()
                                    drm_dev_enter()
  pvr_device_fini()
    ...
      kfree(fw_dev.metadata)
                                    pvr_fw_info_get()
                                      fw_dev.metadata->version.major
                                      <-- use-after-free
      fw_dev.metadata =3D NULL
  drm_dev_unplug()

If CPU1 reaches pvr_fw_info_get() after fw_dev.metadata is cleared, it
triggers a NULL pointer dereference instead.  This regression was
introduced in commit "drm/imagination: Save metadata from firmware",
which moved the firmware version fields from inline members into the
heap-allocated metadata struct.  Deferring the metadata free until after
drm_dev_unplug() (or managing it via drmm) would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-commoni=
ze-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com?part=3D4
