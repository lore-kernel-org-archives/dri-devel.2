Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668F2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ7dvHB8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB59C10EFD8;
	Thu, 17 Dec 2026 11:53:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0B2D10EFC2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:53:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 24B6C60DEF;
 Thu, 17 Dec 2026 11:53:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB6D1F00936;
 Thu, 17 Dec 2026 11:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797508384;
 bh=fL3Iq8zUBz0lny+55izv2eVp3KuRNwiXQF44VqQOB2I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VQ7dvHB8P5B212wHy638qf76bOb+3QMsdcXeMDVmnhOr1C4mPj5oQpSX5grK/u3Eb
 2sudxTFya7KSTKbPlb6fz57dZhi99zV56GbuWFGPDf+U4MyOtmgwtsnI7G75GPC1xm
 We+LtH2fAcIdYfZFdjyCDOcXpjENa6y8Yuw/GUy+eehu+x5ExZs16z6SHjq2EeTgLt
 hn/+p1EcGUM9yJRhjafxSiKFXpyXV8GEAvDVd9j4J3ORj8ynQnMxYZTYkjS44PADL/
 TIsDzeFnIUwIP7lbtPc071klRSoPhknFzmBn0tvtxwvr3mTcb4OKay4ErFcwGq1BDB
 6paTihwyW/Kfg==
Message-ID: <sashiko-outbox-275168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] drm/imagination: Drop remaining Rogue prefixes
 from firmware defines
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-5-41c2905cd75c@imgtec.com>
References: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
 <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-5-41c2905cd75c@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:53:04 +0000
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
- [Low] drm/imagination: PVR_ROGUE_FW_MAIN_HEAP_BASE retains ROGUE
  prefix in pvr_fw.c
--

commit 514bc01d8a2279c40c07905b1ca3e98a7edd7749
Author: Alessio Belle <alessio.belle@imgtec.com>

drm/imagination: Drop remaining Rogue prefixes from firmware defines

This commit removes the Rogue prefix from architecture-independent firmware
defines across the imagination driver.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index c70dd5087e59f..5a3dc0acd7f94 100644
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
Should PVR_ROGUE_FW_MAIN_HEAP_BASE also drop the Rogue prefix here and in
its sole user, pvr_fw_heap_info_init()?  The other macros in this block are
renamed and pvr_fw_heap_info_init() is architecture-independent, so using
PVR_FW_MAIN_HEAP_BASE (or PVR_FW_HEAP_BASE directly) would finish the clean=
up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-prep-ddkop=
src-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com?part=3D5
