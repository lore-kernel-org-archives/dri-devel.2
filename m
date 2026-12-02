Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601D7606A329
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnW19HI6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C39A010E07B;
	Wed,  2 Dec 2026 17:08:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 827A410E07B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 17:08:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8815F6291E;
 Wed,  2 Dec 2026 17:08:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4040D1F00893;
 Wed,  2 Dec 2026 17:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796231298;
 bh=dHgXB04CBs6vJp81JqSnGWXXDgEq2UvBVRvXEwyIxqU=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=hnW19HI6OGXbJtDHxpctb2JHU0Ay2KAmmopV+97TmytPy3AzvCnT1np9YqEVucqNf
 m9Jut30CcjuC6UMEZNuEGjJGjJiXSYBbXal+bDH/Vcshu0hc9UxG2Qe4w2YJfjzNoV
 stZ48shOfOwLRZmne+/0Q3OAQJG69g/lhlXHpn9MsqaylEuma8acRmS1uAQfHDcnQj
 5rcpjmKZjJ86v0g7P/4PLrk4P98wfI+PfusACMWHQMMQltqR06TkJTL2rAvPMRQ4jq
 po5cU/1b+wSrFV58df93O3p95KH0ZyRmX9U4RDUviIj4Yjm7Aup1n7sR2B8cxkOifx
 fSvnIizLF6iwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 346243808236; Wed,  2 Dec 2026 17:08:18 +0000 (UTC)
Subject: Re: [git pull] drm fix for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tw16-6bUtVJuZ=cQotNsib26SM7FDUyFgwztbEBPkDo4Q@mail.gmail.com>
References: <CAPM=9tw16-6bUtVJuZ=cQotNsib26SM7FDUyFgwztbEBPkDo4Q@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tw16-6bUtVJuZ=cQotNsib26SM7FDUyFgwztbEBPkDo4Q@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2026-12-02
X-PR-Tracked-Commit-Id: 4cd3c5bdf16789fc8c8736ed1a1a645b8cecb3b6
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a4e3ddc683aed1e464b607defe73a0b4c69ec531
Message-Id: <179623129693.2070310.6155549093250550008.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 17:08:16 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Wed, 2 Dec 2026 09:00:17 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-02

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a4e3ddc683aed1e464b607defe73a0b4c69ec531

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
