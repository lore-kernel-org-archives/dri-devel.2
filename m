Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F09606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1H3UJfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89872112B67;
	Thu, 10 Dec 2026 14:40:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 663D4112B67
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:40:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A0F2462BFD;
 Thu, 10 Dec 2026 14:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF711F00A04;
 Thu, 10 Dec 2026 14:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913615;
 bh=UrdT3+4NpbUvcq8zMkU/kaVnOGNUqdrMtJ3MrKF47+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b1H3UJfmxQjcbY53tEkGxjG7LHRRq7pRP7QZfairBYTFG4nfAE+uVW90jWq+iIgb9
 Rz1MQTLT1l8MyMj2UKkSR1ElOvwA55qMtZJtmsOlo8G17o7ZguVjN5T2o4jBtdni//
 ixLPQGVmYEFXRgfJAmaJNoay4e3W27OHMtLkfCY4zqMQaps9lTKzFY9HJvT9r7Ts+P
 4Z8Jh6uxxQpNQYmKG6i6H6hnS2ca+R+C0BttQ0DwS5STqZz0f/tcaUcXZhaVJ9mJjd
 EpEqjaZX96TmljIpMZBMczBA7NQRIdmYf242oCGTuQZg+/DS+qaeadGC0DcD/iVlhC
 UTbXjjaMGPOAA==
Message-ID: <sashiko-outbox-261327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-b4-commonize-fw-segment-loading-v6-3-0fa295634bfc@imgtec.com>
References: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
 <20261210-b4-commonize-fw-segment-loading-v6-3-0fa295634bfc@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:40:14 +0000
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

commit 5f83e77dbf894f2ef93c5b4aa3bf497450e8f88c
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts firmware version and section layout metadata from
firmware headers into a heap-allocated struct pvr_fw_metadata and moves
header parsing into pvr_fw_info.c.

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

[Severity: High]
Can this dereference freed or NULL pvr_dev->fw_dev.metadata if a
DRM_IOCTL_PVR_DEV_QUERY (DRM_PVR_DEV_QUERY_FW_INFO_GET) ioctl races with
device removal?

Previously, pvr_fw_info_get() read inline fields from struct pvr_device.
With metadata allocated on the heap and freed in pvr_device_gpu_fini(),
pvr_remove() calls pvr_device_fini() before drm_dev_unplug(), while
pvr_ioctl_dev_query() only guards access with drm_dev_enter():

CPU0                                      CPU1
pvr_remove()                              pvr_ioctl_dev_query()
                                            drm_dev_enter()
                                            pvr_fw_info_get()
                                              PVR_UOBJ_GET()
  pvr_device_fini()
    pvr_device_gpu_fini()
      pvr_fw_free_metadata_and_device_info()
        kfree(pvr_dev->fw_dev.metadata)
        pvr_dev->fw_dev.metadata =3D NULL
                                              pvr_dev->fw_dev.metadata->ver=
sion
                                                <-- use-after-free / NULL d=
eref
  drm_dev_unplug()

This can cause a use-after-free or NULL pointer dereference when a render
client queries firmware info during driver unbind.  Managing metadata with
drmm or freeing it after drm_dev_unplug() would avoid the race.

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
[ ... ]
> +	if (version.major =3D=3D 0 ||
> +	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_=
support) ||
> +	    (version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_f=
w_support)) {

[Severity: High]
As reported by kernel test robot on v1 [1], is pvr_exp_fw_support missing
a definition?  It is declared extern in pvr_fw.h and referenced here, but
never defined anywhere in the tree, breaking link/modpost when
CONFIG_DRM_POWERVR is enabled.

Even if pvr_exp_fw_support were defined and enabled, the second check
(version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_fw_suppor=
t)
rejects every major version other than 1 instead of allowing higher
experimental major versions.

[1] https://lore.kernel.org/r/20261126130340.K8Rznt4t-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-commoni=
ze-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com?part=3D3
