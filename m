Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A853B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeoJId6i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 064DA1128B3;
	Wed, 16 Dec 2026 13:13:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45C89112896
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:13:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78280609F6;
 Wed, 16 Dec 2026 13:13:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1C21F01562;
 Wed, 16 Dec 2026 13:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426788;
 bh=LgIfo1iyE//6HGV8Byr30znF5Uh0SN2skG8B5R7WSVQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EeoJId6ibN1gagyFbVzX2dvMmOZNAJdcu4Iv7M7EWGGY2k2/ggKaIbII8HkBtR4h5
 abcOQ9IKBQZDi4H7wv/INief3cHmH7rVSV9zaUINbIirF1SMcjG3aZwwvfXeJ5+D7L
 /mST0TbhRfYR179W10b+3zuXRvNdR8it/UqrRXLwCA1lRGdRBXhl2ywEeILr8u0hSS
 taElJS1L6w3Ie6hxUcrIflji1pB2ApmwkHackbuEqY0NqTcMbCFZjw8HFWmrzonlVV
 SvGczSMyil9DzavHYX/6ZNpOQHmgRe3yP53rTv+BkhwzYwDuzrHQmqBDlobd9XlfO4
 IwYVO/tLHpCUA==
Message-ID: <sashiko-outbox-273051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/4] drm/imagination: Simplify MIPS PTE definitions
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-4-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
 <20261216-b4-simplify-mips-pte-defs-v7-4-b609c462ed84@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:13:07 +0000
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
- [Low] drm/imagination: missing linux/bitfield.h include in
  pvr_vm_mips.c
--

commit 0aefb36069240ac60dbb9bfa2745ae29ca638413
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Simplify MIPS PTE definitions

This commit converts the MIPS PTE format definitions to use BIT_U32(),
GENMASK_U32(), and an enum for cache policies, removes unused macros, and
updates pvr_vm_mips.c to use FIELD_PREP() and field_prep().

> diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/=
imagination/pvr_vm_mips.c
> index 9bc24693ba18a..f7756b1647a3a 100644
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
Should pvr_vm_mips.c include linux/bitfield.h directly?  This patch adds
FIELD_PREP() here and field_prep() in pvr_vm_mips_map(), and the file
currently compiles only because pvr_gem.h includes linux/bitfield.h
transitively.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-simplif=
y-mips-pte-defs-v7-0-b609c462ed84@imgtec.com?part=3D4
