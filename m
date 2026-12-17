Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7547606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIbkh9Nz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04CA510EE9D;
	Thu, 17 Dec 2026 11:52:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3831910EE9D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:52:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CEBAB60D62;
 Thu, 17 Dec 2026 11:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7283C1F00936;
 Thu, 17 Dec 2026 11:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797508328;
 bh=B/L1qjeTHXXoWW6DCvBihcgqHIDE+Y142Cb/kZy0+Mo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GIbkh9NzlfKtl1s3KV7dYW2oiA88Q7Vg4s1lk1ezfEHQ5/xFJEnHDhxbo/Oxhnhx2
 DZKX77JEMF6YoF4jjZ2KzSw/m6DTrJTPeqCAerN/sdgP7uYOoN9g/25qd/RsZgI/+Y
 qDgDHj3PC1Q9JwsuFChRLj+HLSfpWVjm0Ifej4IH0HGwF8rYFTVp66QMCrewx5/fDA
 3KNgBqHAAN9zVFcwhxz3tP/nCkMvt801HUs0qTM+ByaFOkLupzvnumRgg+2wHvA2SK
 S92bahhL3fpDQW9uea7MdcAhQ5ftvkVb/sqxQKw9xBm3BFDBas5hNPq1qBRbenBhiG
 XlVFLieUb4veA==
Message-ID: <sashiko-outbox-275165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] drm/imagination: pvr_rogue_fwif_dev_info.h
 rename to be more generic
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-1-41c2905cd75c@imgtec.com>
References: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
 <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-1-41c2905cd75c@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:52:08 +0000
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
- [Low] drm/imagination: unused include of pvr_fwif_dev_info.h added to
  pvr_fw.c
--

commit d47fc91f6000018f6aaec89d1df0cd9c2760f560
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

drm/imagination: pvr_rogue_fwif_dev_info.h rename to be more generic

This commit renames pvr_rogue_fwif_dev_info.h to pvr_fwif_dev_info.h and
updates its include guards and includes to prepare for multiple GPU
architectures.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index d620141b5df03..c70dd5087e59f 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -9,6 +9,7 @@
>  #include "pvr_fw_info.h"
>  #include "pvr_fw_startstop.h"
>  #include "pvr_fw_trace.h"
> +#include "pvr_fwif_dev_info.h"
>  #include "pvr_gem.h"
>  #include "pvr_heap_config.h"
>  #include "pvr_power.h"

[Severity: Low]
Is this include needed in pvr_fw.c?  Commit 78739294551c ("drm/imagination:
Prepare heap config header for multi-arch support") removed the unused
pvr_rogue_fwif_dev_info.h include from this file, and pvr_fw.c does not use
any symbols from pvr_fwif_dev_info.h, so this hunk can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-prep-ddkop=
src-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com?part=3D1
