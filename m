Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0DC606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bszo10jH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB9110E30A;
	Thu, 17 Dec 2026 05:40:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECC9810E30A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:40:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C7DA43D3E;
 Thu, 17 Dec 2026 05:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6941F00936;
 Thu, 17 Dec 2026 05:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486007;
 bh=tmKN8+fSJUyIqiKCVqhbDOmmyB68HSNBECE1av1/V1A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bszo10jHOIX1n8i6LnzP7+SGZt7nIr/Y3fHx9RYAxi87IyLrvUZe8x6XCiKDDyso9
 WlJOw8IfHzOM++lcJKuu3nO0Xr2qzTIqg8YSZUQ54+as1pw9+urI7Rc/tNlsP2Iqpm
 MhAoY6o7JJm2z6wd5cVFom9d6JIcis4byfANsL95XHFDG0NuHedveelbK1DLlT0v+h
 NM4iDsx8wp/fIOaT1s4msVIFYdP63oKb0eJY1A5mxRwDISGem8cUUX58dR8m/vYkpi
 mh444aLcyd+3OkEjJMt8n+ogCpftwjL79JwsJJpmRJkkT/HWKA88kNWgYtdUNfF6Jf
 Uc/DrqLoyYfPQ==
Message-ID: <sashiko-outbox-274520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-3-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
 <20261217-b4-commonize-fw-segment-loading-v7-3-c114f4b61724@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:40:07 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/imagination: metadata UAF in pvr_fw_info_get() during
  pvr_remove()
- [Low] drm/imagination: cast discards const qualifier in
  pvr_fw_get_device_info()
- [Low] drm/imagination: unused pvr_fw_info.h include left in
  pvr_fw_meta.c
--

commit 093c6b5841e7e9cd08dcc028edc9cd77a04d2371
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts firmware version and section layout metadata into a
kernel-internal struct pvr_fw_metadata allocated during device init,
isolating parsing of the firmware ABI headers in pvr_fw_info.c.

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
Can pvr_fw_info_get() race with device removal and dereference a freed or
NULL pvr_dev->fw_dev.metadata?

Before this patch, fw_version was embedded directly in struct pvr_device.
Now metadata is heap-allocated and freed by
pvr_fw_free_metadata_and_device_info() during pvr_device_fini(), which
pvr_remove() calls before drm_dev_unplug():

CPU0                                CPU1
pvr_ioctl_dev_query()               pvr_remove()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET()
                                      pvr_device_fini()
                                        ...
                                          kfree(metadata)
    metadata->version.major  <-- use-after-free
                                          metadata =3D NULL
                                      drm_dev_unplug()

Because drm_dev_unplug() has not run yet, drm_dev_enter() does not block
the ioctl or wait for it to finish.  Depending on timing, pvr_fw_info_get()
either hits a use-after-free (copying freed slab data to userspace) or a
NULL pointer dereference.  Freeing metadata after drm_dev_unplug() or via
a drmm managed action would keep it valid for in-flight ioctls.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> new file mode 100644
> index 0000000000000..b920cf29bac79
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c

[ ... ]

> +static int
> +pvr_fw_get_device_info(struct pvr_device *pvr_dev, const void *device_in=
fo_ptr)
> +{
> +	const struct pvr_fw_device_info_header *header =3D device_info_ptr;
> +	const u64 *dev_info =3D (u64 *)(header + 1);

[Severity: Low]
Does the cast (u64 *)(header + 1) discard the const qualifier from header?
Casting to (const u64 *)(header + 1) avoids -Wcast-qual warnings on extra
warning builds.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/=
imagination/pvr_fw_meta.c
> index 7b29c2f4257ed..7d2396dfc8fdb 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
> @@ -359,32 +359,26 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u3=
2 seg_limit, u32 seg_id,
>  static void
>  configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
>  {
> -	const struct pvr_fw_layout_entry *layout_entries =3D pvr_dev->fw_dev.la=
yout_entries;
> -	u32 num_layout_entries =3D pvr_dev->fw_dev.header->layout_entry_num;
> -	u64 seg_out_addr_top;
> -
> -	seg_out_addr_top =3D
> +	u64 seg_out_addr_top =3D
>  		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
>  					      PVR_FW_SEGMMU_META_BIFDM_ID);
> =20
> -	for (u32 i =3D 0; i < num_layout_entries; i++) {
> +	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
>  		/*
>  		 * FW code is using the bootloader segment which is already
>  		 * configured on boot. FW coremem code and data don't use the
>  		 * segment MMU. Only the FW data segment needs to be configured.
>  		 */
> -		if (layout_entries[i].type =3D=3D FW_DATA) {
> +		if (desc->segment =3D=3D PVR_FW_SEGMENT_DATA) {

[Severity: Low]
Can #include "pvr_fw_info.h" at the top of pvr_fw_meta.c be removed now
that configure_seg_mmu() no longer uses pvr_fw_layout_entry or FW_DATA?
The comment in pvr_fw.h notes that pvr_fw_info.c is the sole bridge to the
ABI types in pvr_fw_info.h, and pvr_fw_meta.c no longer references anything
from it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-commoni=
ze-fw-segment-loading-v7-0-c114f4b61724@imgtec.com?part=3D3
