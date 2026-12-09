Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CA8606A339
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8TGcNk0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE6461120D3;
	Wed,  9 Dec 2026 09:21:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB1941120D3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:21:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6962640EAA;
 Wed,  9 Dec 2026 09:21:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39F401F00936;
 Wed,  9 Dec 2026 09:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796808097;
 bh=1XYfC6adQhAZr6sGsKR7H0OTfeQ8lkT3lmS+kqxkkXI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E8TGcNk0Pfok97m1hrBW1Br73Naq6/KDsBgR4hboBX0e/MA9PLBqFD6PuJYoRphFK
 C8YAxlQ06u41Xxwmf/jGHcasT4h5juKE6Br1KUNvrmoemTwuJoS1WXmY+fIvUFuETX
 O+0rdCY+FBH06sLKbKVxW97AbOqrfL2ePMRCKLT+v+bvgh62TN04vJBk5T8LekbkX1
 QZFHpyEzlKdTtDa6D0WLdsDQdgDTi0MVW/Dg+j96+xZkL2mf+66ijefuP9TSUwH3vP
 jUF8eznF4CGABtm18uYSkFHZpZ9Ly6Ih1ihLaghD239ShJIqMP3Z3zyMVwgu6COsAA
 T54zuHVk1txMw==
Message-ID: <sashiko-outbox-258381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/imagination: Drop remaining Rogue prefixes from
 firmware defines
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-5-29dcdbe2042b@imgtec.com>
References: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
 <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-5-29dcdbe2042b@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:21:36 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: PVR_ROGUE_FW_MAIN_HEAP_BASE retains ROGUE
  prefix in pvr_fw.c
--

commit bdd9da35ba9e36aef7e8565c3b883bb8b2c6de74
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Drop remaining Rogue prefixes from firmware defines

This commit renames architecture-independent firmware defines in the
PowerVR driver to drop the ROGUE prefix in favor of PVR.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index 212b96e043cab..91972d08cd194 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -30,20 +30,20 @@
>  #define FW_BOOT_TIMEOUT_USEC 5000000
> =20
>  /* Config heap occupies top 192k of the firmware heap. */
> -#define PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY SZ_64K
> -#define PVR_ROGUE_FW_CONFIG_HEAP_SIZE (3 * PVR_ROGUE_FW_CONFIG_HEAP_GRAN=
ULARITY)
> +#define PVR_FW_CONFIG_HEAP_GRANULARITY SZ_64K
> +#define PVR_FW_CONFIG_HEAP_SIZE (3 * PVR_FW_CONFIG_HEAP_GRANULARITY)
> =20
>  /* Main firmware allocations should come from the remainder of the heap.=
 */
> -#define PVR_ROGUE_FW_MAIN_HEAP_BASE ROGUE_FW_HEAP_BASE
> +#define PVR_ROGUE_FW_MAIN_HEAP_BASE PVR_FW_HEAP_BASE

[Severity: Low]
Should PVR_ROGUE_FW_MAIN_HEAP_BASE also be renamed to drop the ROGUE
prefix?  It aliases PVR_FW_HEAP_BASE and its sole user is
pvr_fw_heap_info_init(), which is architecture-independent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-prep-ddkop=
src-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com?part=3D5
