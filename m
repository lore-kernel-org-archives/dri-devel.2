Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FC8606A696
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElYSnENm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00DFD10F1F3;
	Fri, 18 Dec 2026 15:23:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D328A10F1F3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:23:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2D0044E32;
 Fri, 18 Dec 2026 15:23:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819701F000DB;
 Fri, 18 Dec 2026 15:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797607405;
 bh=60YuiPn5jIpBa+LMlhnjml2M9uoGMQ8+Cu8CwbCi9yI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ElYSnENmThJ/8q0J+cfopxBhEKdhFL6fQ0bFSIKb8c0ImvRgeSh2iax+a2ta6BUcK
 3pdfMp8xWGTsgZMdMnEhYI6Q2kHpfCzSlSIYdSuBF/Nz/xySrDb6l1LNDkLGWhY8bt
 RObsSroGN+hxEGrn8s1ZEuk2L8hcHD0q+5l6paOEMp23tJkx5JkNWilU7UDr2bzHdl
 dP9r+BuRYFzAvLMft9yrV8MZcjTXCsfDg9A1K7lZ9qMM5WdA5UPUYQoYDkY9PvNbNb
 coULEI/pDj72NEo089/FDkIeTvsUPA1KFCqewzOesS8GDYybJvVnEDtNezccqoo/qs
 TGr9TAckIhVOA==
Message-ID: <sashiko-outbox-278005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] drm/imagination: Simplify MIPS PTE definitions
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-simplify-mips-pte-defs-v8-4-bd5a1860a5f1@imgtec.com>
References: <20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com>
 <20261218-b4-simplify-mips-pte-defs-v8-4-bd5a1860a5f1@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:23:25 +0000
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
- [Low] drm/imagination: misplaced linux/bitfield.h include in
  pvr_fw_mips.c
--

commit 8cd8c7ebf4a95e3fffc94eff3cebfdfa9376bde8
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Simplify MIPS PTE definitions

This commit converts the MIPS EntryLo/PTE definitions to use BIT_U32() and
GENMASK_U32(), converts the cache policy constants to an enum, and switches
pvr_vm_mips.c to use FIELD_PREP() and field_prep().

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
Should this #include <linux/bitfield.h> be in pvr_vm_mips.c instead?

pvr_fw_mips.c does not use anything from linux/bitfield.h, while this patch
adds FIELD_PREP() in get_mips_pte_flags() and field_prep() in
pvr_vm_mips_map() inside pvr_vm_mips.c.  pvr_vm_mips.c currently builds only
because pvr_gem.h happens to include linux/bitfield.h transitively.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-simplif=
y-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com?part=3D4
