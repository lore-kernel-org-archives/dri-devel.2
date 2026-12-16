Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463DA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmR4RznJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B44A010F695;
	Wed, 16 Dec 2026 06:04:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9723210F695;
 Wed, 16 Dec 2026 06:04:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1CE72601D4;
 Wed, 16 Dec 2026 06:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5041F00936;
 Wed, 16 Dec 2026 06:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401065;
 bh=7twOi2WDY/NDp4KINq4Qg0ITxFrnCI5CzBs7UH7VBNU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VmR4RznJtxc3+zhnn03MfR+A8oddjaNtiPvuRXtR7WzZPsy4DBPcoBAkOi/O2oSW7
 lBIju3gd1oQUJ/gvH++iOLaycwfWHdBb5CnGlCMid/m2TVCnlEUZ/Srmv82+MMDtH2
 4MsAguVWVWqCebCLIA8CwkHS4bDguTOISpTalrMIrwoS2H51qUzoPPFehYicFek8Pp
 OUeWrTugSsCYHYMe8kdRDkoKs0QZq1+S+w9UY/1+KaH5YKDHHtAChBsGxCC9RJNF2z
 82Lrwm6rmHNgkLOHbdA05er8GAkeHzp6k1jmKkEzToPQmcphnsqnu6ovDTKMqtYZZx
 J69CrKUy/kf/g==
Message-ID: <sashiko-outbox-272242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/29] drm/xe: Add xe_migrate_copy_defrag() for
 on-GPU defrag copies
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-13-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-13-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:04:25 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: inaccurate kernel-doc for XE_MIGRATE_COPY_VRAM_RESOLVE
--

commit 2ddb7642a591e4950b1e8b9ef1f1ac4aa137f359
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies

This commit replaces the boolean copy-mode arguments to __xe_migrate_copy()
with enum xe_migrate_copy_mode and adds xe_migrate_copy_defrag() for two-pa=
ss
on-GPU defragmentation copies of data pages and CCS aux state.

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index 45096d3db817c..fd3fa50a88380 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c
> @@ -1340,15 +1340,50 @@ static bool is_devmem(struct xe_bo *bo, struct tt=
m_resource *res)
>  	return true;
>  }
> =20
> +/**
> + * enum xe_migrate_copy_mode - Mode for __xe_migrate_copy()
> + * @XE_MIGRATE_COPY_NORMAL: Regular copy of data (and CCS aux state if n=
eeded).
> + * @XE_MIGRATE_COPY_CCS_ONLY: Only copy the CCS aux state, aliasing the
> + * destination data mapping to the source (used when the data pages are =
shared
> + * between src/dst).
> + * @XE_MIGRATE_COPY_VRAM_RESOLVE: Decompression (VRAM -> system) resolve;
> + * always uses the compression PAT index for the data copy.

[Severity: Low]
Should this say an in-place VRAM -> VRAM resolve rather than VRAM -> system?
xe_migrate_resolve() passes the same VRAM resource as both src and dst (and
xe_bo_decompress() skips non-VRAM buffers), while VRAM -> system
decompression goes through xe_migrate_copy() with XE_MIGRATE_COPY_NORMAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D12
