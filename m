Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB523606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5huus92
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F9F010E91C;
	Wed, 16 Dec 2026 01:40:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F248D10E91C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFAF643C94;
 Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AE81F01562;
 Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797385224;
 bh=A3LEGrjbVH7gyJHbrwIsnh8tGsL8ghPx4SC6PCXUiNA=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=U5huus92BmHc1fsR5MDowdQ/WD9PHjwA9P56GYZRAL4cdJ7jQQRtI08Vb1McIYf+U
 qAd3mti+Ee9+4nff3JekhkvBmlR8gtY/2UKZYe0tvpkAnUDEbVFwT82+LrWxTDiwg1
 kp25ZY0Mz9e44BOhVh+Fj3jf5DiniZmo/ad/8dH8A4fQQMUvipsabGuG46Y3yLzrjt
 N5MV+WY6NKI5c4j9yh07i82ty6ruEeNu6iaO6HlnmC10I0WLddYvVdWfJKYwdk+Srx
 +AxFsi6Nse6DU+wZoIesZgRZPCZpLLxtKIgwQGqRW1hgz1iFARz4Eo4lCe3UASOClm
 tkLOMSDHfxDng==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96CE9392ED32; Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
Subject: Re: [git pull] drm nouveau urgent fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
References: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2026-12-16
X-PR-Tracked-Commit-Id: 41f000256e9545e9a06aa412cc62e796953ce694
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d74658b96e25068f71203c4be3d2c2c827f8b10c
Message-Id: <179738522328.786279.5577824587115842201.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 01:40:23 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 LKML <linux-kernel@vger.kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Wed, 16 Dec 2026 11:34:17 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-16

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d74658b96e25068f71203c4be3d2c2c827f8b10c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
