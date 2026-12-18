Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778DA606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IP3b/blJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9B6C113800;
	Fri, 18 Dec 2026 15:35:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B62E11365D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:35:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EFEB061853;
 Fri, 18 Dec 2026 15:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960701F000DD;
 Fri, 18 Dec 2026 15:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608103;
 bh=uXRC39E0YE9NJaXpONCEp+LIhxkaSIf84Y+W/h4nB5w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IP3b/blJhperetnSEjgJJrbnf6X/u8bo9bJY0UQM83AXIwcm53WlblhTvQ0Qv6250
 dSZndLfkFhXma5TzMRpF10PsPgKCsjZ5IT0AgeQWfwoiQRuBODxvCOr4l+B9nee9vw
 Gg0Aef8AsnfQvrVHUovh/vYhvAvzq2LVwIWUMMu5gmBanSNRY237ETUWtAUMbdoKBB
 xYpUFUYWgUOS6iV6p27iML60cvY9pc+7NGn0DECN+mglAB957R1wVO5TjANxJ7YYFv
 MOpOhpXGZNDplR1jVy5oKhpErhkvSnPbqvqz1Y5WjIY/o6RFW0+eb7XZkQ1NlfmO1A
 RFZQMNQ7f6Hkg==
Message-ID: <sashiko-outbox-278048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-6-bbb8791b2dfb@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
 <20261218-b4-commonize-fw-segment-loading-v8-6-bbb8791b2dfb@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:35:03 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: configure_seg_mmu() pairs section and segment
  without check
--

commit 9af9c14355d6f16660bf54c5a5a0e7e8ff072613
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Avoid loop in configure_seg_mmu()

This commit replaces the metadata loop in configure_seg_mmu() with a
direct lookup for PVR_FW_SECTION_PRIVATE_DATA via
pvr_fw_get_section_desc().

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/=
imagination/pvr_fw_meta.c
> index a914560783313..68973ea53b025 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
> @@ -353,32 +353,30 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u3=
2 seg_limit, u32 seg_id,
>  static void
>  configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
>  {
> -	u64 data_seg_gpu_addr =3D
> -		pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DA=
TA].obj);
> -	u64 seg_out_addr_top =3D
> -		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
> -					      PVR_FW_SEGMMU_META_BIFDM_ID);
> +	const struct pvr_fw_section_desc *data =3D
> +		pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
> +	struct pvr_fw_object *data_obj =3D
> +		pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj;
> +	u64 data_gpu_addr =3D pvr_fw_obj_get_gpu_addr(data_obj);
> +	u64 seg_out_addr =3D data_gpu_addr + data->alloc_offset;
> +	u32 data_base_addr =3D data->base_addr;
> +	u32 data_size =3D data->size;
> =20
> -	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
> -		/*
> -		 * FW code is using the bootloader segment which is already
> -		 * configured on boot. FW coremem code and data don't use the
> -		 * segment MMU. Only the FW data segment needs to be configured.
> -		 */
> -		if (desc->segment =3D=3D PVR_FW_SEGMENT_DATA) {
> -			u32 seg_id =3D PVR_FW_SEGMMU_DATA_ID;
> -			u64 seg_out_addr =3D data_seg_gpu_addr;
> -
> -			seg_out_addr +=3D desc->alloc_offset;
> -			seg_out_addr |=3D seg_out_addr_top;
> +	/*
> +	 * FW code is using the bootloader segment which is already configured =
on boot.
> +	 * FW coremem code and data don't use the segment MMU. Only the FW data=
 segment
> +	 * needs to be configured.
> +	 */
> =20
> -			/* Write the sequence to the bootldr. */
> -			configure_seg_id(seg_out_addr, desc->base_addr,
> -					 desc->size, seg_id, boot_conf_ptr);
> +	seg_out_addr |=3D PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWP=
RIV,
> +						      PVR_FW_SEGMMU_META_BIFDM_ID);
> =20
> -			break;
> -		}
> -	}
> +	/* Write the sequence to the bootloader. */
> +	configure_seg_id(seg_out_addr,
> +			 data_base_addr,
> +			 data_size,
> +			 PVR_FW_SEGMMU_DATA_ID,
> +			 boot_conf_ptr);
>  }

[Severity: Low]
Can configure_seg_mmu() now pair PVR_FW_SECTION_PRIVATE_DATA with a
different segment's object?

pvr_fw_get_section_desc() matches only desc->name, and neither
pvr_fw_section_desc_for_layout_entry() nor pvr_fw_process() checks that
PVR_FW_SECTION_PRIVATE_DATA belongs to PVR_FW_SEGMENT_DATA.

With a malformed firmware image whose private data entry uses another
section type while a different entry uses the data type, this combines
segments[PVR_FW_SEGMENT_DATA].obj with metadata from another segment and
misprograms PVR_FW_SEGMMU_DATA_ID, breaking firmware boot or translation.

Validating private_data->segment =3D=3D PVR_FW_SEGMENT_DATA in
pvr_fw_process() would prevent this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-commoni=
ze-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com?part=3D6
