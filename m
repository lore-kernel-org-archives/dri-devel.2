Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EADB606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3RwpJZ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD40B10F21D;
	Fri, 18 Dec 2026 15:24:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D51AB10F21D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:24:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 904EF400C1;
 Fri, 18 Dec 2026 15:24:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 618E01F000DB;
 Fri, 18 Dec 2026 15:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797607480;
 bh=Az7OW9K6L5g9TLpB6BwKiQWJIxswbLJzkL/mfOQhJ3k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H3RwpJZ8ObYL1qyDiJd7d4gFNytjlZnQ1PEbTZ+6adglcpXzvOjWifX/ZRZMoGRKv
 +9wZuNOoYhxP6/l2DK0a8wL0ne+u+z6hbj8gXZdS5NpTK/mPsAh/v0JWWrmBlejq/K
 tizK6ahX9jQIaUmRuPyiUTFLoV+lDFa8krLEdnH+jTPJRzLe5ce2wnxBtgH0LbKli2
 N26vJXFTX2+PhmI4YGHmVgNhOIeecTB136qLsta5m9R0ip3S5TvWiLZBrhMt9LgWmp
 cB3ZqnTJqBHVgxDutfSCIxJoACiP0l1BHSRXSmd7kJnCFaQ7WVgSgqRr1rtLLMj6hO
 KlQN9/f+Sg4lg==
Message-ID: <sashiko-outbox-278008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] drm/imagination: Limit access to the MIPS
 firmware interface
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-simplify-mips-pte-defs-v8-1-bd5a1860a5f1@imgtec.com>
References: <20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com>
 <20261218-b4-simplify-mips-pte-defs-v8-1-bd5a1860a5f1@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:24:39 +0000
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
- [Low] drm/imagination: pvr_rogue_mips_internal.h lacks
  explicit-include guard
--

commit 345ff6dd4d8d3278860e222d9d9575d55e8ca43b
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Limit access to the MIPS firmware interface

This commit splits struct pvr_fw_mips_data into separate internal structures
for the MIPS firmware and VM logic, removes pvr_fw_mips.h, adds
pvr_vm_mips_get_pt_phys_addrs(), and renames the MIPS processor headers with
an _internal suffix.

> diff --git a/drivers/gpu/drm/imagination/pvr_rogue_mips.h b/drivers/gpu/d=
rm/imagination/pvr_rogue_mips_internal.h
> similarity index 98%
> rename from drivers/gpu/drm/imagination/pvr_rogue_mips.h
> rename to drivers/gpu/drm/imagination/pvr_rogue_mips_internal.h
> index 41ed618fda3f9..83cdc57812d70 100644
> --- a/drivers/gpu/drm/imagination/pvr_rogue_mips.h
> +++ b/drivers/gpu/drm/imagination/pvr_rogue_mips_internal.h
> @@ -1,8 +1,8 @@
>  /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
>  /* Copyright (c) 2023 Imagination Technologies Ltd. */
> =20
> -#ifndef PVR_ROGUE_MIPS_H
> -#define PVR_ROGUE_MIPS_H
> +#ifndef PVR_ROGUE_MIPS_INTERNAL_H
> +#define PVR_ROGUE_MIPS_INTERNAL_H
> =20
>  #include <linux/bits.h>
>  #include <linux/types.h>

[Severity: Low]
Should pvr_rogue_mips_internal.h include an explicit-include guard like the
other firmware internal headers?

Commits 2f42457ad97a ("drm/imagination: Limit access to the RISC-V firmware
interface") and 780a9c551157 ("drm/imagination: Limit access to the META
firmware interface") added an #ifndef *_EXPLICIT_INCLUDE / #error guard to
their renamed headers, with matching #define/#undef in the processor files.

Without that guard here (and #define/#undef in pvr_fw_mips.c and
pvr_vm_mips.c), non-MIPS files can still include pvr_rogue_mips_internal.h
without triggering a build error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-simplif=
y-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com?part=3D1
