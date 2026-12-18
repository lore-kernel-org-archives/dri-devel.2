Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF15606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=F53HSI1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67C7B10F111;
	Fri, 18 Dec 2026 11:49:29 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20BA310F111
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:49:22 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xeWSe-0006NU-OJ; Fri, 18 Dec 2026 06:49:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=InB0ZLMZ4770ji8UMNJq5JIWWkCGGojI2A7ryYQ8ymY=; b=F53HSI1Gkxmh1W0HrUK0
 tErNBGbdSungX+6Ta3A6reslJyYWvEKNodOXMxgEQigNSZMBUcSFdHy3HawCtPD7oIqILxDUxjOly
 9SCEVjlsXDAeCGHhikR+q/h8+E/KlLVK08hc8ztWkuzVU43B4OHcgwEuMGR6q+KPATtL3G6Yfb6Xw
 jaX5qI/rGV5c0OtGvTEO4y+GxM9FWE+X0HmnSP5lVBXulEGh4UOuckMbApdse6aZpjc54q1LZkRA2
 XL2Af9yK6wf9dqK0ePcKAOubJ7Y4QMjVlBdlB81UzBNAv9EJLf0vnTTsFbFz73NhNW6qZA39EVG/F
 q81YUfzmcisWnw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v5 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
In-Reply-To: <sashiko-outbox-277414@kernel.org>
Date: Fri, 18 Dec 2026 17:18:45 +0530
Message-ID: <874icaajxe.fsf@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
 <70c1e3d40cb8a88a1df81b41bd9b3366c6242e62.1797587418.git.j@gnu.org>
 <sashiko-outbox-277414@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Fri, 18 Dec 2026 11:10:01 +0000
>
> [Severity: High]
> Can this leak backlight_device.use_count across framebuffer
> unregistration?

Yes, and it comes from reading fb_info's blank: register_framebuffer()
marks a framebuffer with an fb_blank powered down, so fbcon_switch()
unblanks it when fbcon takes it over, which fbcon didn't do before. The
ep93xx-fb, ssd1307fb and au1200fb findings and the extra commit come from
the same call, and recording the unblank before fb_blank() succeeds
leaves the two states out of step when it fails.

I'll rework this patch for v6 so that a takeover calls no fb_blank(), and
fbcon's state follows fb_blank()'s result.

Anush
