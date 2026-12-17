Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B31C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFb3jDgY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E273112F6F;
	Thu, 17 Dec 2026 11:59:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09650112F90
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:59:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2ADFE60D71;
 Thu, 17 Dec 2026 11:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A571F01565;
 Thu, 17 Dec 2026 11:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797508753;
 bh=WsMWnOcsxU8KpFtNqMuv5aiJ8WQQXoTJlE92ZJIksuI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RFb3jDgYMLUS+Ep845qEinUvt92e6SX6BSIy0XIiM+LDFesPjOlZjMjEQzWJyT7o3
 T0CEUC2tiavEev8vhbO2qb/+KCfLEZ2spsslhFDSt1KAKPUkIlvPMemSnHGu7YyUD8
 zieIFAoV1vV00jDZnPiRNFuKiKHbn5hUZbsG+WNJFjem0c0imTxe5LcYMtmzLOrU5J
 hoQ5eEs2VfAVoRMNyaZd0dEmW+Y2qNQlSeQPd/pPb36WLoFhGajUTPRqjJjwzHzR0e
 0jiJGc1goxy3m5EK96h/6IdU1kiHIK0GokqNWHbwZT5EtsPM6FGjdDG6nJtpn2bI3j
 KfBOyZwHS9Gyg==
Message-ID: <sashiko-outbox-275182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] drm/imagination: Move and rename non-register
 hardware defines
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-6-41c2905cd75c@imgtec.com>
References: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
 <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-6-41c2905cd75c@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:59:13 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/imagination: duplicate comment and redundant |=3D in
  configure_seg_mmu()
- [Low] drm/imagination: undisclosed unused defines added in pvr_defs.h
--

commit ed139df4907c37a9af2616f45f538203a587be14
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Move and rename non-register hardware defines

This commit renames pvr_rogue_defs.h to pvr_defs.h, prefixes shared
hardware defines with PVR_, and removes unused defines.

> diff --git a/drivers/gpu/drm/imagination/pvr_defs.h b/drivers/gpu/drm/ima=
gination/pvr_defs.h
> new file mode 100644
> index 0000000000000..05a33eade87ec
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_defs.h
> @@ -0,0 +1,108 @@

[ ... ]

> +/* MList entry stride in bytes */
> +#define PVR_MLIST_ENTRY_STRIDE 4U
> +
> +/* VCE, TE and Alist */
> +#define PVR_NUM_PM_ADDRESS_SPACES 3U

[Severity: Low]
Are PVR_MLIST_ENTRY_STRIDE and PVR_NUM_PM_ADDRESS_SPACES meant to be added
here?  Neither existed in pvr_rogue_defs.h and neither has any users in
this series, while the commit message says this patch only moves, renames,
and removes unused defines.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/=
imagination/pvr_fw_meta.c
> index 41f5e9ddc7f0e..77e2b6b63a425 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c

[ ... ]

> @@ -369,10 +369,16 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 *=
*boot_conf_ptr)
>  {
>  	const struct pvr_fw_layout_entry *layout_entries =3D pvr_dev->fw_dev.la=
yout_entries;
>  	u32 num_layout_entries =3D pvr_dev->fw_dev.header->layout_entry_num;
> -	u64 seg_out_addr_top;
> +	u64 seg_out_addr_top =3D 0ULL;
> =20
> -	seg_out_addr_top =3D
> -		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
> +	/*
> +	 * FW code is using the bootloader segment which is already configured =
on boot.
> +	 * FW coremem code and data don't use the segment MMU. Only the FW data=
 segment
> +	 * needs to be configured.
> +	 */
> +
> +	seg_out_addr_top |=3D
> +		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(PVR_MMU_CONTEXT_MAPPING_FWPRIV,
>  					      PVR_FW_SEGMMU_META_BIFDM_ID);
> =20
>  	for (u32 i =3D 0; i < num_layout_entries; i++) {

[Severity: Low]
Is this comment and the change from plain assignment to zero-initialization
plus |=3D a rebase artifact?  The same comment already appears inside the f=
or
loop right above the FW_DATA check in configure_seg_mmu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-prep-ddkop=
src-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com?part=3D6
