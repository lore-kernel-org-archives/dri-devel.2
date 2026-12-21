Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF58606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSpu/KVx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9484C10E145;
	Mon, 21 Dec 2026 11:51:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D4EA10E842
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:51:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB48C4234E;
 Mon, 21 Dec 2026 11:50:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1AB1F000D9;
 Mon, 21 Dec 2026 11:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797853859;
 bh=NZMcVkaiPBKmWe7ejF+M1r/f0gb6p8W5n9EO9qg7NjU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nSpu/KVxs/kMGLjgzlZ/jcxjeQgwemSLBgYgcey02iIWPugUst0bBdVtE/Lo2etyc
 yQnp9DPEezaEXF5PskEXj0xvEr925FomrVKnsY8W/cJrS1J6U327KL8wRBQ+mFLFDL
 QDHhw1WlDiqDwzZclr74kL/Ev4Wiobwj7gQGSXTze1rrdBqUSHJSUtwQipMhgSrbap
 VmFQOz6aitygYDb5tAeI+WJxjUL/b0iDyljZxXu1sLktj/eSHs6/TtPvQQUwhJL06m
 d5ZiZJO9myiagRtrAVvyS4kOGUeZiIPK44QzOHj+NL+bPXJrp2lLbwnbxd9J/2S1Jn
 W/RsYC5FAaN0g==
Message-ID: <sashiko-outbox-281580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/4] drm/imagination: Simplify MIPS PTE definitions
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-b4-simplify-mips-pte-defs-v9-4-1545e94d077a@imgtec.com>
References: <20261221-b4-simplify-mips-pte-defs-v9-0-1545e94d077a@imgtec.com>
 <20261221-b4-simplify-mips-pte-defs-v9-4-1545e94d077a@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:50:59 +0000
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
- [Low] drm/imagination: missing direct linux/bitfield.h include in
  pvr_vm_mips.c
--

commit 33cc59a5acba541a0be37e066c79f1c38a5c5e84
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Simplify MIPS PTE definitions

This commit replaces the MIPS PTE shift and mask macros with BIT_U32() and
GENMASK_U32(), drops unused PTE definitions, and updates pvr_vm_mips.c to
use FIELD_PREP() and field_prep().

> diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/=
imagination/pvr_vm_mips.c
> index f1d1d01f3ce47..0ab1e32430dbe 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c

[ ... ]

> @@ -143,15 +145,15 @@ get_mips_pte_flags(bool read, bool write, u32 cache=
_policy)
>  	u32 flags =3D 0;
> =20
>  	if (read && write) /* Read/write. */
> -		flags |=3D PVR_MIPSFW_ENTRYLO_DIRTY_EN;
> +		flags |=3D PVR_MIPSFW_ENTRYLO_DIRTY;
>  	else if (write)    /* Write only. */
> -		flags |=3D PVR_MIPSFW_ENTRYLO_READ_INHIBIT_EN;
> +		flags |=3D PVR_MIPSFW_ENTRYLO_READ_INHIBIT;
>  	else
>  		WARN_ON(!read);
> =20
> -	flags |=3D cache_policy << PVR_MIPSFW_ENTRYLO_CACHE_POLICY_SHIFT;
> +	flags |=3D FIELD_PREP(PVR_MIPSFW_ENTRYLO_CACHE_POLICY, cache_policy);

[Severity: Low]
Should pvr_vm_mips.c include <linux/bitfield.h> directly now that it uses
FIELD_PREP() here and field_prep() in pvr_vm_mips_map()?  Right now it only
builds because pvr_gem.h includes <linux/bitfield.h> transitively without
using it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-simplif=
y-mips-pte-defs-v9-0-1545e94d077a@imgtec.com?part=3D4
