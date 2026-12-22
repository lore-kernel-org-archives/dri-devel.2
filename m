Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D73E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtjoHxpO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0551010E4F3;
	Tue, 22 Dec 2026 13:29:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3348010E4F3;
 Tue, 22 Dec 2026 13:29:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB4D861141;
 Tue, 22 Dec 2026 13:28:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458001F000D9;
 Tue, 22 Dec 2026 13:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946139;
 bh=CFLVTlU1xJ5dpB+qStQxiktDek0ghWG1veZpCsGFz00=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KtjoHxpOnMzW9IDNEs1O41DD4YYJ2sb8OmJ1s9zAx7SI41CN8gcANeuDk+rvbjLX6
 MC7bReSY+9AOuBrtp98EfYiUDr3gcyxNJbGJLcF2Q8kgUbpL7PG1Kof5iL2Qnaymqn
 boQecIRD0E68kzEjAtVaSvISfOaTzafPnYo0G8ESB3k6nwwpPWCK0OoeVFVfq+T2w3
 5tnySo1g8T7YU2LJSF76yrOA63wjJIE/EuquHzHbQmEU4NDBeRj63mUweazW3ybNkU
 MHXdsHTjFsPO0+ha3yKl9yCLM6+xj37lO7JHYvp3CWU0z2f+Qav0mFYCLzoYYI8bRk
 j358DjqY79pBg==
Message-ID: <sashiko-outbox-284393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] drm/ttm, drm/xe: Gate reserve-dipping backup on
 may_writeback
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222131633.187645-5-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-5-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:28:58 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ttm: missing Fixes trailer for unconditional reserve-dipping
  backup bug
--

commit c71e0468035e4aeda58841421d2f6ffae9900745
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

> drm/ttm, drm/xe: Gate reserve-dipping backup on may_writeback
>
> Backup of order-0 pages may dip into the kernel memory reserves,
> regardless of whether writeback is requested. Without writeback, that
> only exchanges TTM pages for dirty shmem pages, while shmem metadata
> memory usage may grow, rather than relieving the memory pressure that
> the shrinker is trying to relieve.
>
> Ensure that we only dip into the kernel reserves while requesting
> writeback of the dirty shmem pages. If the shrinker context is such
> that writeback is not allowed, don't dip into the kernel reserves.
>
> To that end, split the writeback flag into two:
> - may_writeback: Writeback is allowed, and backup may then dip into the
>   kernel reserves, but only with writeback.
> - force_writeback: The old writeback flag, renamed.
>
> The xe shrinker sets may_writeback whenever writeback is allowed, also
> in the early passes where force_writeback is cleared.
>
> v3:
> - Also gate __GFP_HIGH, which gives access to part of the kernel
>   reserves regardless of __GFP_NOMEMALLOC. (Sashiko)
> - With force_writeback, back up order-0 pages directly with reserve
>   access rather than first trying without. (Sashiko)
> - Document that writeout failures aren't detected, so backup keeps
>   using the reserves. (Sashiko)
>
> v2:
> - Only dip into the kernel reserves with writeback. (Sashiko, Natalie
>   Vock)
> - Only allow order-0 pages to use the kernel reserves. (Sashiko)
> - Set may_writeback also in the early xe shrinker passes, and drop the
>   allow_writeback parameter. (Sashiko)
> - Keep backing up the remaining sub-pages after a partial high-order
>   backup failure.
> - Use alloc_gfp rather than a separate bool. (Natalie Vock)
> - Rewrite the commit message.
>
> Signed-off-by: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

[Severity: Low]
This fixes unconditional dipping into kernel memory reserves during
ttm_pool_backup().  Should this include:

  Fixes: b63d715b8090 ("drm/ttm/pool, drm/ttm/tt: Provide a helper to shrin=
k pages")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131633.1876=
45-1-thomas.hellstrom@linux.intel.com?part=3D4
