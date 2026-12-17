Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D15606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fh02eMRG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3680310E1F1;
	Thu, 17 Dec 2026 05:37:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0387710E1F1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:37:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE30D42DC7;
 Thu, 17 Dec 2026 05:37:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0711F00936;
 Thu, 17 Dec 2026 05:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797485868;
 bh=WdbERy1/1TRxG7ZvLJpZ0VsOhRoyKEkI5lR/Cr4qiMM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fh02eMRGXAJ4GExm32GDW14H2/Y/0Df/+v8BiMez6MzEfo7r1Efm80gDxnjBmZ8tT
 nbSemZBr3Qqr1EQ5FqJDpkKe/HAW6dnfmztrUMvvD7hZUUB6FXiA9eyenM7ZpBNPTu
 yMNMLqFN0+nRpm0cw2jn1G7L/GKIqapd3SqI1V3wSO4GptHxbiKj0B45nPGVpEXBdB
 BWGe7673JYbrpt8HEQoPbULcMmJUiJMcKI1gxATzqeYirSZ3pVHPCSbBDRkzX85NyT
 gkNGNztLoQRg/EukR9jitrDhtcCoQbTAHF6rODkifaaxyc1RCMQaIsdPUFrUZi72lU
 KFGhj/y8NDN4g==
Message-ID: <sashiko-outbox-274517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-6-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
 <20261217-b4-commonize-fw-segment-loading-v7-6-c114f4b61724@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:37:48 +0000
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
- [Low] drm/imagination: configure_seg_mmu() pairs section and segment
  without check
--

commit a4f1115775a76701467a8e4f1e66e4592af665d6
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Avoid loop in configure_seg_mmu()

This commit replaces the section descriptor loop in configure_seg_mmu() wit=
h a
direct lookup of PVR_FW_SECTION_PRIVATE_DATA via pvr_fw_get_section_desc().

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

[Severity: Low]
Can this pair PVR_FW_SECTION_PRIVATE_DATA with segments[PVR_FW_SEGMENT_DATA]
when data->segment is not PVR_FW_SEGMENT_DATA?

pvr_fw_section_desc_for_layout_entry() decodes entry->id and entry->type
independently, and pvr_fw_process() only checks that private_data is non-NU=
LL.
Previously, configure_seg_mmu() matched desc->segment =3D=3D PVR_FW_SEGMENT=
_DATA.

On a malformed firmware image where META_PRIVATE_DATA has a non-FW_DATA type
alongside another FW_DATA entry, this programs PVR_FW_SEGMMU_DATA_ID with t=
he
GPU address of segments[PVR_FW_SEGMENT_DATA].obj combined with alloc_offset,
base_addr, and size from another segment, breaking META firmware boot.

Checking private_data->segment =3D=3D PVR_FW_SEGMENT_DATA in pvr_fw_process=
()
would prevent the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-commoni=
ze-fw-segment-loading-v7-0-c114f4b61724@imgtec.com?part=3D6
