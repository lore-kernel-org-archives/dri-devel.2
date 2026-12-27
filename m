Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73487606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=A03qzCfb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F23110EA91;
	Sun, 27 Dec 2026 17:20:11 +0000 (UTC)
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 308A010E4EC
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 13:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv; 
 s=mail;
 h=Sender:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dZasEoHayMRyCBZYcC9yY6llyxVT64QwjDFobgor810=; b=A03qzCfb9DiZan5NyeyVqhGjeW
 ve5wvmGXhBT3JFh4dp06GpI3Penw+30RmSWi4sZiw38lbpAQAbOrS84kKnpB4s91rHJDCdskyKKuM
 mYPiHQbKZUBCoDrcbZFaQFKTOlfY6mTfq/Rt7zyKyWwQOwRsip53VHkQ5Tyv6mmW/IIc=;
Received: from arkadi by mail.hosting.lv with local id 1xhnrd-0008d2-PQ;
 Sun, 27 Dec 2026 15:00:41 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: sashiko-bot@kernel.org
Cc: arkadi@hosting.lv, dri-devel@lists.freedesktop.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] drm/ttm: flush highmem pages before write-combined or
 uncached use
Date: Sun, 27 Dec 2026 15:00:42 +0200
Message-ID: <20261227130042.1395991-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-289231@kernel.org>
References: <sashiko-outbox-289231@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does passing the full tt->pages array to drm_clflush_pages() over-flush
> lowmem pages on CPUs with X86_FEATURE_CLFLUSH?

Yes.  It costs time but is not incorrect.  It is deliberate because of
CPUs without CLFLUSH, where drm_clflush_pages() is a wbinvd, so calling
it once per highmem page or chunk would be much worse.  The wbinvd can
also repeat one already done by cpa_flush() when lowmem pages changed
caching.

> Will calling ttm_pool_flush_highmem() unconditionally here defeat
> write-combined and uncached page pooling for highmem allocations?

Pool hits with highmem pages do pay for a flush now.  Zeroing those pages
through a mapping with the pool's caching attributes could avoid it.  I
would rather do that separately and keep this fix small.

> Can swapin end up flushing the entire buffer twice?

Yes.  The flush in __ttm_pool_alloc() is wasted when swapin follows.  It
could be skipped for TTM_TT_FLAG_SWAPPED.  Swapin is a slow path, so I
would change that only if the maintainers prefer it.
