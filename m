Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF9A606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6UtSXXA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE9B110E111;
	Sat, 19 Dec 2026 02:13:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA71C10E111
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 946D643880;
 Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4D01F000DB;
 Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797646374;
 bh=8HMSqqbILij9PlcSNqbG//BSydeZJpxoVeGsY+mRz9Y=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=F6UtSXXATmHWfYeA27gb0NAHF/RP7MCcb9wZlT5VQjmVtmQJRgQRBPh7J8f+Zi8kk
 9LlgI7L+B0LbWDw7bDzAFZTMWqwoExPHPyx1alo0RdPel5gyxVmepjIDR4rj5RqxKy
 VlnONF0cNMB1svJMu8wCssKCayeaM3A9puWZ+uK3ypci+rUaZgqOgzF3USstY4QdMU
 RAiAqhIl0DulQ1OucNpPOXsPG6TWTODDW3lYwEkI/iP6AgRt0JYYqYoyEL2N3KH19d
 Z+bD5FRdmxcVHc5YGNZxXTNSTVrfFZJbUmUbwB+YDJQ0B/MX+hZbJgy69QVwK6SNkI
 akfsbfa5ijoqw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 6FBD53930210; Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4 final
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
References: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2026-12-19
X-PR-Tracked-Commit-Id: ae0542ad5667fc4714d3ccb02556e741411656e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f6f7e492a5adfe3b17e20a2baf178e4472de3cb6
Message-Id: <179764637312.2087866.9214910866198512709.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:12:53 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat, 19 Dec 2026 07:16:43 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f6f7e492a5adfe3b17e20a2baf178e4472de3cb6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
