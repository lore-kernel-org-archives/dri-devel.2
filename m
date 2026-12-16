Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D14606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8B1hVI3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0CA610ED8B;
	Wed, 16 Dec 2026 13:12:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DE041128A8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:12:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 058BC609F6;
 Wed, 16 Dec 2026 13:12:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAA31F00936;
 Wed, 16 Dec 2026 13:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426756;
 bh=KmdcrxYzXDO443Hwjr/t8odHkJT3An1Y9VdLNFXGv8c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c8B1hVI3TY7XX6RhKdxkeixB+N1sqXH3n9jbGnTTn2fvlrAy3whC2HMExWWe72g57
 cIsDTYNpzEe19MTrQOcWR+zg6E5batVbBXHV14twdknNmCBfK+OFXLwBLKhAPxbxed
 pqxXJVD2tyrLDcYMQAF97388ykNWUruCN9RzbTKy4HOR6Mh8cb82ELh4WhQLyEu/7U
 UHD2d/1b/HBawucwsVuNxrs3vxPcXuUjKs8scp4uekJSQWuQqPXQIxOiSxIrhoC9Tp
 UzrnRKnIM+XJoL0d59e+2EZ4yOFaIsC+MHI8VEF31JhGA+yNx2mQPYgMoA7XsXiqWP
 G3Y6MHEERKbNw==
Message-ID: <sashiko-outbox-273050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/4] drm/imagination: Make the MIPS firmware headers
 arch-independent
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-2-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
 <20261216-b4-simplify-mips-pte-defs-v7-2-b609c462ed84@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:12:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: missing EXPLICIT_INCLUDE guard in
  pvr_fw_mips_internal.h
--

commit 60a36f9fe1965c65c174f5655ae1ff1a0117200f
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Make the MIPS firmware headers arch-independent

This commit renames pvr_rogue_mips_internal.h and
pvr_rogue_mips_internal_check.h to arch-independent names and updates their
macros, structs, and callers in pvr_fw_mips.c and pvr_vm_mips.c to use PVR_
prefixes.

> diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/=
imagination/pvr_vm_mips.c
> index cb140582ff92d..a2759c85302d7 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
> @@ -3,10 +3,8 @@
> =20
>  #include "pvr_device.h"
>  #include "pvr_gem.h"
> +#include "pvr_fw_mips_internal.h"
>  #include "pvr_mmu.h"
> -#define PVR_ROGUE_MIPS_INTERNAL_H_EXPLICIT_INCLUDE
> -#include "pvr_rogue_mips_internal.h"
> -#undef PVR_ROGUE_MIPS_INTERNAL_H_EXPLICIT_INCLUDE
>  #include "pvr_vm.h"
>  #include "pvr_vm_mips.h"

[Severity: Low]
Should this keep and rename PVR_ROGUE_MIPS_INTERNAL_H_EXPLICIT_INCLUDE to
PVR_FW_MIPS_INTERNAL_H_EXPLICIT_INCLUDE rather than dropping it?

Both pvr_fw_meta_internal.h and pvr_fw_riscv_internal.h enforce an
explicit-include #error guard, with pvr_fw_meta.c and pvr_fw_riscv.c
defining and undefining the macro around the include.

Commit "drm/imagination: Limit access to the MIPS firmware interface" added
the wrapper here, and removing it while leaving pvr_fw_mips_internal.h
without a matching guard (and pvr_fw_mips.c without the wrapper) loses
compile-time protection against including it from other files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-simplif=
y-mips-pte-defs-v7-0-b609c462ed84@imgtec.com?part=3D2
