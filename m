Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A65606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrBIjNVX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE3DC10E4C5;
	Mon,  7 Dec 2026 09:40:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B7B010E4C5
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:40:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D68A944653;
 Mon,  7 Dec 2026 09:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74E31F00A14;
 Mon,  7 Dec 2026 09:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796636414;
 bh=fDJePNVgJ2Vo6xOIyO9QH8KMoc8h3MRNfBAK5kCpKrk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KrBIjNVXoxhPmI01GawDTkom73s6Rky8ZSd1W9UPaw7gzpgvS+pYyGIBo07JXgtE1
 mbSak9kxTIjifjPC/M9ovLNpZoIMrRsSAg8IAIBV0Lzr9Jm1iIZ7l0ahX9dZePwML1
 Bc1aDl0fSGNsVZO5ba/0shOc4IO3jvU1oendl1irFvSW0ot3/fok9XUeN52pbJ/Xev
 7mCCXPMRQJOM8cAQPW0SklJBtHc3HwoQ2qwIG0bFYsFimxmNhkFLmocp9JXyAq8eTS
 0BYOqzLec3NaGVjXLPoL+cg0Yvm+b1o01s/Ybg2u3GKs1RzjbyjRGr6Oy2n4WlIL/G
 Woj660K8p13Bw==
Message-ID: <sashiko-outbox-253716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-3-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
 <20261207-b4-commonize-fw-segment-loading-v4-3-54f2b4e114f2@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:40:14 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/imagination: undefined pvr_exp_fw_support in
  pvr_fw_load_version()
- [High] drm/imagination: metadata UAF in pvr_fw_info_get() during
  pvr_remove()
- [Low] drm/imagination: stray parenthesis in
  pvr_fw_info_header_validate() logs
--

commit fd01d813409d6d0d179b66f0ab1c3763d0e6effb
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts firmware version and section layout metadata from the
firmware header into a heap-allocated struct pvr_fw_metadata, replacing
direct references to the firmware header and layout table.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index cbde54c7291c7..2a5dcd9aeed71 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c

[ ... ]

> @@ -1549,8 +1387,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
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
pointer dereference of pvr_dev->fw_dev.metadata?

pvr_remove() calls pvr_device_fini() before drm_dev_unplug(), so
pvr_fw_free_metadata_and_device_info() frees and clears metadata while an
active DRM_IOCTL_PVR_DEV_QUERY ioctl is still inside drm_dev_enter():

CPU0                              CPU1
pvr_ioctl_dev_query()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET()
                                  pvr_remove()
                                    pvr_device_fini()
                                      ...
                                      kfree(pvr_dev->fw_dev.metadata)
                                      pvr_dev->fw_dev.metadata =3D NULL
    pvr_dev->fw_dev.metadata->...
      <-- use-after-free / NULL deref
                                    drm_dev_unplug()

Previously these fields lived inline in struct pvr_device and remained
valid until DRM device release.  Allocating metadata with drmm or freeing
it after drm_dev_unplug() would avoid the race.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> new file mode 100644
> index 0000000000000..b0f2dad91fc32
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c

[ ... ]

> +static bool
> +pvr_fw_load_version(struct pvr_device *pvr_dev,
> +		    const struct pvr_fw_info_header *header,
> +		    struct pvr_fw_version *version_out)

[ ... ]

> +	if (version.major =3D=3D 0 ||
> +	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_=
support) ||
> +	    (version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_f=
w_support)) {

[Severity: High]
As reported by kernel test robot on v1 [1], is pvr_exp_fw_support missing
a definition?  pvr_fw.h declares it extern and pvr_fw_load_version()
references it, but it is not defined anywhere, breaking builds with
CONFIG_DRM_POWERVR enabled at link or modpost time.

Also, even when pvr_exp_fw_support is true, the condition rejects every
version.major !=3D PVR_FW_MAX_SUPPORTED_MAJOR_VERSION, which still rejects
all major versions other than 1 instead of allowing experimental ones.

[ ... ]

> +	if (header->header_len !=3D sizeof(struct pvr_fw_info_header)) {
> +		drm_err(drm_dev, "Firmware header size mismatch (found=3D%u, expected=
=3D%zu)\n)",
> +			header->header_len, sizeof(struct pvr_fw_info_header));
> +		return -EINVAL;
> +	}
> +
> +	if (!header->layout_entry_num || !header->layout_entry_size) {
> +		drm_err(drm_dev, "Firmware layout table missing\n");
> +		invalid =3D true;
> +	} else if (header->layout_entry_size !=3D sizeof(struct pvr_fw_layout_e=
ntry)) {
> +		drm_err(drm_dev,
> +			"Firmware layout table entry size mismatch (found=3D%u, expected=3D%z=
u)\n)",
> +			header->layout_entry_size, sizeof(struct pvr_fw_layout_entry));
> +		invalid =3D true;
> +	} else if (header->layout_entry_num > PVR_FW_INFO_MAX_NUM_ENTRIES) {
> +		drm_err(drm_dev, "Firmware layout table is too large (found=3D%u, max=
=3D%u)\n)",
> +			header->layout_entry_num, PVR_FW_INFO_MAX_NUM_ENTRIES);
> +		invalid =3D true;

[Severity: Low]
These three drm_err() format strings have a stray closing parenthesis
after "\n", which emits an extra ")" on the next log line.

[1] https://lore.kernel.org/r/20261126130340.K8Rznt4t-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-commoni=
ze-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com?part=3D3
