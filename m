Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C5C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtbPUxVu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84BE210E93B;
	Fri, 11 Dec 2026 11:54:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F6FB10E93B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:54:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9A46A628CF;
 Fri, 11 Dec 2026 11:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC651F0092B;
 Fri, 11 Dec 2026 11:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796990063;
 bh=0WBcvkKJYmxMayuQ90SaAtaBca2AaEvJXWUAZdhsUxs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jtbPUxVuXfI/EOSZf7HezWITZ3/e6rhQkp9zI+ZHqv258eEItm9rMDirnJcSwmnfv
 MB4KrDB+hivFv+8qc3ZWC90h8w8xdR33tLn2CFTZu7XpmvDgkXMeyvcAq03huBoL4P
 y4GG8casacWyZRuvoS1ETm/BVBB52c9TCVPJeevmPnBJ/ADlEv3a5uIw3g+Xl4FLwP
 /XpZrrqarGvwwKz0OoX2T83zx0ElZ4gyptZerU33x9jJ2PVNDN5YKWJnNBwOyN6FVz
 FyboA3F3rX9Mb2paH1iNDA7b0AT3rvcdRkB6i90IOSTPqK9PgsJ8H6HLHzLFrbmXPV
 Gj8sy+nRetcLQ==
Message-ID: <sashiko-outbox-263312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm: fix kernel-doc issues in include/drm
To: "Jani Nikula" <jani.nikula@intel.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261211114837.236296-1-jani.nikula@intel.com>
References: <20261211114837.236296-1-jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:54:22 +0000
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
- [Low] drm: duplicate @peers kernel-doc in struct
  drm_pagemap_owner_list
--

commit 90f561b57602855648c18287fd3eb1d770dccd04
Author: Jani Nikula <jani.nikula@intel.com>

drm: fix kernel-doc issues in include/drm

This commit fixes kernel-doc member name mismatches across three headers in
include/drm.

> diff --git a/include/drm/drm_pagemap_util.h b/include/drm/drm_pagemap_uti=
l.h
> index 19169b42b8912..d12bbcb85b347 100644
> --- a/include/drm/drm_pagemap_util.h
> +++ b/include/drm/drm_pagemap_util.h
> @@ -32,7 +32,7 @@ struct drm_pagemap_peer {
> =20
>  /**
>   * struct drm_pagemap_owner_list - Keeping track of peers and owners
> - * @peer: List of peers.
> + * @peers: List of peers.
>   *
>   * The owner list defines the scope where we identify peers having fast =
interconnects
>   * and a common owner. Typically a driver has a single global owner list=
 to

[Severity: Low]
Should this @peer entry be removed instead of renamed to @peers?

struct drm_pagemap_owner_list already documents both @lock and @peers inline
in the struct body.  Because kernel-doc overwrites earlier member
descriptions with later ones, keeping @peers in the header docblock leaves
dead documentation whose future edits would be silently ignored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211114837.2362=
96-1-jani.nikula@intel.com?part=3D1
