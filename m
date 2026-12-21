Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFB1606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CohAkHFY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB54710E14A;
	Mon, 21 Dec 2026 13:10:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3966110E14A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:10:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DE67D44E3D;
 Mon, 21 Dec 2026 13:10:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEE251F00AE9;
 Mon, 21 Dec 2026 13:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797858637;
 bh=sBjRfyeBbNXQ59oS2qGvUoBymQKdcs9aIX4vd8We+tM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CohAkHFYO4wTtPfVzi9eRIMzx3TRgOuZpchQeE7EZDlYBYFQaN2Q9M+wcTj3EcXhx
 02oTPFCOPdh6tHCUYZBOBbRq9SAjRZB4CD1EoZ+g5IHpOUsnT8lvRIQQ0iI/2rsGUC
 7d55XmK5+rMWxVLuFPq9J2jqbwHCJ3+MexnW6nZIYJ0yGqBVAwR+xOFp8nhYgs2LSB
 qOko0OkRf+OH5Od0MT21V8ie2A1Lj5W/uym0V3i7OPuZN4Mz8yLIw3PR9Jcej4mQrL
 hAt4cMbkkTaeEttSgkg+/zZwOl+fR2pbC4pI+gyE8il+OX9umygy9+Ht53EaB5qPet
 6O8eJIXKI2RBA==
Message-ID: <sashiko-outbox-281660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/4] drm/imagination: Simplify MIPS PTE definitions
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-b4-simplify-mips-pte-defs-v10-4-7fd15127641c@imgtec.com>
References: <20261221-b4-simplify-mips-pte-defs-v10-0-7fd15127641c@imgtec.com>
 <20261221-b4-simplify-mips-pte-defs-v10-4-7fd15127641c@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:10:37 +0000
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
- [Low] drm/imagination: unused linux/bitfield.h include in
  pvr_fw_mips.c
--

commit 543914d753b15d4aac7f64a8b020190cc6538825
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Simplify MIPS PTE definitions

This commit converts the MIPS EntryLo/PTE bit definitions to use BIT_U32()
and GENMASK_U32(), replaces the cache policy macros with an enum, and
switches pvr_vm_mips.c to use FIELD_PREP() and field_prep().

> diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/=
imagination/pvr_fw_mips.c
> index 1d79163b716fa..c5a6ae0266e45 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
> @@ -9,6 +9,7 @@
> =20
>  #include <drm/drm_managed.h>
> =20
> +#include <linux/bitfield.h>
>  #include <linux/err.h>
>  #include <linux/types.h>

[Severity: Low]
Is this <linux/bitfield.h> include needed in pvr_fw_mips.c?  None of the
bitfield helpers are used in this file (only pvr_vm_mips.c uses
FIELD_PREP() and field_prep()), so this hunk can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-simplif=
y-mips-pte-defs-v10-0-7fd15127641c@imgtec.com?part=3D4
