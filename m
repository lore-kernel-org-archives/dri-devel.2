Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32BD606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdQNZ/Ay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 148EE113812;
	Fri, 18 Dec 2026 15:36:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26BD111382C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:36:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D623643E9A;
 Fri, 18 Dec 2026 15:35:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A624E1F000DB;
 Fri, 18 Dec 2026 15:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608159;
 bh=hHxxTqIE1jdEigkbyJKywqUxyQuL5CNR1nizMlUczGE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OdQNZ/AycUwUdZ7L57L3QfjGQFFp90kmC3t8RsTjO6+cVJRJN0CSLIqQSDbJ1w7GI
 gNKa1E1R3HQCjY/MJ/EMlN2cHFgflqQSkz7dhb+DO3MaT6EAxdALEmG08tOAnwQSH9
 Ywipfk4DVBvkGe9FT1AkXBqeXuOU6hPluSqlulz2KzIY99mPWZ+msVUKtAIpYJ0kCO
 Rwe0t4Nj9Nlv/ISmazzaXhDmtYMH4DktnUdIeGnVVR7oFqx6jPiHjF/A2dQc6GvKuK
 yPCWdhxsPBjAsYXJLCXfWed8yw3p01RKs+C91r7eSot8F8u5gWVx4TZVOiDhsPDvzw
 zkfON8PdmAe4w==
Message-ID: <sashiko-outbox-278056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] drm/imagination: Save metadata from firmware
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-3-bbb8791b2dfb@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
 <20261218-b4-commonize-fw-segment-loading-v8-3-bbb8791b2dfb@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:35:59 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/imagination: metadata UAF and NULL deref in
  pvr_fw_info_get()
- [Low] drm/imagination: cast discards const qualifier in
  pvr_fw_get_device_info()
- [Low] drm/imagination: unused pvr_fw_info.h include left in
  pvr_fw_meta.c
--

commit 751128d5cb13fcac837a02201e12f549bfedc81d
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: Save metadata from firmware

This commit extracts firmware version and section layout metadata into a
dynamically allocated kernel-internal structure in pvr_fw_info.c, and
updates the driver to use it instead of keeping pointers into the raw
firmware image.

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
Can pvr_fw_info_get() race with device removal and hit a use-after-free
or NULL pointer dereference on pvr_dev->fw_dev.metadata?

Previously, pvr_fw_info_get() read pvr_dev->fw_version inline from struct
pvr_device.  Now it dereferences pvr_dev->fw_dev.metadata, which
pvr_device_gpu_fini() frees before pvr_remove() calls drm_dev_unplug(), so
drm_dev_enter() in pvr_ioctl_dev_query() does not guard against it:

CPU0                                CPU1
pvr_ioctl_dev_query()
  drm_dev_enter()
  pvr_fw_info_get()
    PVR_UOBJ_GET()
                                    pvr_remove()
                                      pvr_device_fini()
                                        ...
                                        kfree(pvr_dev->fw_dev.metadata)
    pvr_dev->fw_dev.metadata->version
      <-- use-after-free
                                        pvr_dev->fw_dev.metadata =3D NULL
                                      drm_dev_unplug()

If metadata is already cleared before CPU0 reads it, CPU0 hits a NULL
pointer dereference instead; otherwise it can copy freed slab memory to
userspace.  Keeping the metadata alive until drm_dev_unplug() completes
(for example via a drmm release action) would avoid this race.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/=
imagination/pvr_fw_info.c
> new file mode 100644
> index 0000000000000..176e27a53101b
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
Should this cast be (const u64 *)(header + 1)?  Casting header + 1 to
(u64 *) discards the const qualifier and triggers -Wcast-qual warnings.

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
Can the #include "pvr_fw_info.h" at the top of pvr_fw_meta.c be removed
now?  With configure_seg_mmu() migrated to the internal section
descriptors, pvr_fw_meta.c no longer uses anything from pvr_fw_info.h,
matching the cleanup done in pvr_fw.c and pvr_fw_riscv.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-commoni=
ze-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com?part=3D3
