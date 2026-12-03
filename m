Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB7F606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CYZTFbV+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CE6911225B;
	Thu,  3 Dec 2026 09:43:25 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FC42112192
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796290994;
 bh=rTxiDC/FGWyDGvbvgZoyLSOyo7f8Iu9LRMy2GdyQm5w=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=CYZTFbV+FV7/MWtRR0+JtLUziwW2ra9Rqi0hI7Inec2J8jAFfvfVDKFNFdof1c+4P
 h1Fko9e6P8UBzuqFCV5kFK33H94sU2+XZ7mJWWk2IBilulJnMRI3WeLRdqz3ZAT0uA
 eWduU6aJURH8CQJ4vg4f8ul2AlOqOv9sNyCx3HxsO8+CJ9MWFka7kVsN4DzdM6umr1
 IWPGRkgvnJpGWJkul7jo9w5FN+iyVIhIG4lDWekaO/alqqWwOCl79RV3egiCZaU0qo
 bTOBy0+pLZrUMdsrKKp/JruHFRVV0sJ8/TqpVH+jkyELQU6yZ9HurQrJReh3pxRMzC
 A2H+kjGFxhVAg==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 541CC17E052D;
 Thu, 03 Dec 2026 10:43:13 +0100 (CET)
Date: Thu, 3 Dec 2026 10:43:10 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 =?UTF-8?B?QWRyacOhbg==?= Larumbe <adrian.larumbe@collabora.com>, Akash Goel
 <akash.goel@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Dominik
 Maier <dmnk@google.com>
Subject: Re: [PATCH v2 0/5] drm/panthor: Fix partial unmaps, again
Message-ID: <20261203104310.2e8af851@fedora1.home>
In-Reply-To: <20260924-panthor-fix-partial-unmap-v2-0-59a68a1f9e14@collabora.com>
References: <20260924-panthor-fix-partial-unmap-v2-0-59a68a1f9e14@collabora.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Dominik who sent a slightly different fix for the same bug.

On Thu, 24 Sep 2026 13:04:37 +0200
Boris Brezillon <boris.brezillon@collabora.com> wrote:

> The first patch is just a theoretical perf improvement to avoid
> unnecessary unmap+map caused by false positive returned by
> iova_mapped_as_huge_page(). The second patch is a fix for a real
> bug when iova_mapped_as_huge_page() is called on an imported BO.
> The last 2 patches are just consolidating the logic to make things
> clearer.
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> ---
> Changes in v2:
> - Add a commit dropping a redundant panthor_fix_sparse_map_offset() call
> - Collect R-bs
> - Link to v1: https://patch.msgid.link/20260917-panthor-fix-partial-unmap-v1-0-c7008f15fea3@collabora.com
> 
> ---
> Boris Brezillon (5):
>       drm/panthor: Avoid false positives in iova_mapped_as_huge_page()
>       drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs
>       drm/panthor: Consolidate the is-huge-page-mapping test
>       drm/panthor: Actually check huge-page mapping on sparse regions
>       drm/panthor: Remove redundant panthor_fix_sparse_map_offset() call

Oops, looks like another one of those fell through the cracks. Queued to
drm-misc-fixes now.

> 
>  drivers/gpu/drm/panthor/panthor_mmu.c | 112 +++++++++++++++++++++++-----------
>  1 file changed, 77 insertions(+), 35 deletions(-)
> ---
> base-commit: 45585c3aa285854face65293acc95eff73063d6d
> change-id: 20260916-panthor-fix-partial-unmap-a52034f21184
> 
> Best regards,
> --  
> Boris Brezillon <boris.brezillon@collabora.com>
> 

