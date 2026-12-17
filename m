Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2B2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NluiFTr6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92700113087;
	Thu, 17 Dec 2026 13:46:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F639113084;
 Thu, 17 Dec 2026 13:46:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 23F4E45C8B;
 Thu, 17 Dec 2026 13:46:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5EF1F01564;
 Thu, 17 Dec 2026 13:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797515178;
 bh=7J5SahyRWoqjmRdLN1K4YU1OlsTx3TRPHLhpCnhWQ64=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NluiFTr6S0s+33xgUohAKIh7Zs2lZifZbE6P4qf0t9lzdfggpD/W+Qn5KDeKgQc1k
 EKGp9I94Php86jhCOlij8QeclFXK58WQ7wiDI2gPjQ2QJtKHPd2fBadHEkKZ7rHJLR
 YZoywP1UprE+/8pKZzbVVfmWbsdSq45IlcqqOFLIXs3rnfsBdptnxAZXlPXhUrmkjj
 xRWu13IRYz8XDNx/tC6/FqWzJAF/cnv+WRAFWIPMxoO4UNbmjezZkNu2tFfCm/Sntf
 lVqtN9Cetpxj38FoKJ0wjD7Z0KsZlavttauzeqgpT4b2EUMS1P0eTNlprhSPZtzQSk
 3g/ZpaOjKR8Rw==
Message-ID: <sashiko-outbox-275396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] drm/ttm: Don't mark backed-up shmem folios accessed
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217133735.39501-2-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-2-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:46:17 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ttm: missing Fixes trailer for ttm_backup_backup_folio()
  reclaim fix
--

commit dd925cd9c98f5eb4866373c086bbc3456d30cc18
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

> drm/ttm: Don't mark backed-up shmem folios accessed
>
> ttm_backup_backup_folio() unconditionally called folio_mark_accessed()
> on the freshly populated shmem folio before copying the BO's data into
> it. This path is only reached from a shrinker, i.e. precisely when the
> system has already decided it needs memory back, and the whole point
> of backing a page up into shmem is to let core mm reclaim it through
> the normal swap/writeback path instead of keeping it pinned as TTM
> memory.
>
> Marking the folio accessed works against that: it sets the referenced
> bit / promotes the folio on the LRU, so a later reclaim scan gives it
> a second chance (or skips it) instead of reclaiming it on sight. This
> is actively counter-productive even when the writeback backup flag is
> set to synchronously flush the folio's content via shmem_write_folio():
> writeback only clears the dirty bit, it does not free the page, so an
> accessed folio just sits there, clean and resident, protected from the
> very reclaim pass it was written back for.
>
> Drop the folio_mark_accessed() call so these folios decay through
> normal LRU aging and become immediate reclaim candidates once written
> back (or once picked up by the system's own asynchronous laundering),
> instead of being artificially kept warm.
>
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

[Severity: Low]
This looks like a bug fix for the shmem backup reclaim behavior
introduced in ttm_backup_backup_page() (later refactored into
ttm_backup_backup_folio()).  Should this include:

  Fixes: e7b5d23e5d47 ("drm/ttm: Provide a shmem backup implementation")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133735.3950=
1-1-thomas.hellstrom@linux.intel.com?part=3D1
