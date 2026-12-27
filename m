Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859B6606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=gh4UyU5S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 203B610EA6C;
	Sun, 27 Dec 2026 17:19:59 +0000 (UTC)
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E07CD10E504
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv; 
 s=mail;
 h=Sender:Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2Onhq/JrbUP4KML+t6EW9NfCMn4a5k7shUyBhBfBeF0=; b=gh4UyU5SYN1kzvuQdReo+zmkZE
 BWlAotLix80ioNkjzf4RDMsMyQqqpgsxqh5aLwCOK87y8jj7dRCfLgJ/9yZNrKegztGjMQTorTRau
 TCMAxDQvH0Ew+VyEXOlT/d2fsfDzPyStBmFbyKaSe4XWjIpM0GP0graUkL/t7NIgvOgA=;
Received: from arkadi by mail.hosting.lv with local id 1xhnO3-0008FW-AK;
 Sun, 27 Dec 2026 14:30:07 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: sashiko-bot@kernel.org
Cc: arkadi@hosting.lv, dri-devel@lists.freedesktop.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/ttm: flush highmem pages before write-combined or
 uncached use
Date: Sun, 27 Dec 2026 14:30:07 +0200
Message-ID: <20261227123007.1384645-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-288410@kernel.org>
References: <sashiko-outbox-288410@kernel.org>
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

> Does flushing inside __ttm_pool_alloc() miss highmem pages that
> ttm_tt_swapin() re-dirties right afterward?

Yes.  ttm_tt_swapin() runs after the flush and copies through a cached
kmap.  I reproduced it on a Radeon 9600: with v1 about 21% of the words
were read wrong after swapin.  Fixed in v2, which is clean in the same
test.

> Should ttm_pool_restore_and_alloc() also call ttm_pool_flush_highmem() on
> its resumed completion path?

Yes, also fixed in v2.

> On non-CLFLUSH x86 CPUs, does flushing here on every allocation defeat
> WC/UC page pooling and duplicate cpa_flush_all()?

The flush is needed for pooled pages too, as ttm_pool_type_give() clears
highmem pages through a cached mapping.  Avoiding the cost can be done
separately.

> does passing the full tt->pages array to drm_clflush_pages() flush every
> lowmem page in the buffer unnecessarily?

It does.  It is harmless, and flushing page by page would be much worse
without CLFLUSH, where each call is a wbinvd.

v2: https://lore.kernel.org/all/20261226201247.1225231-1-arkadi@hosting.lv/
