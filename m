Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB607606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4TyYN5S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E11E10E09C;
	Tue, 22 Dec 2026 19:56:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 256E210E19B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 19:56:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 485F461C68;
 Tue, 22 Dec 2026 19:56:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D0A1F000D9;
 Tue, 22 Dec 2026 19:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797969408;
 bh=vmzflXGMOOKeXFdO2scKRPtl+wM2JJC59j9LcdPy3uY=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=l4TyYN5Sjbx8/ttOdAACTLMsHkN+f0w5t4Y+OYOsy4EevxkVdmf/TT51YqC4MI6vw
 +dkEC4e5sNClSWqqRUUVvuZ5flH5Ra8lNof7wJiUtGs2LhL8ce15gXO4a8rW/nfQHI
 O39iWITeudhf9sII9idty2E7rRC9SG2nZJlv4erKPEJY5f48godNz89FdvnXjx0NvQ
 0aSLeJF/Uk3aBC2uAOxEeVXXdEJx0/DWTW6HtP64zftemP3aQ5vkicDopaE9AN2QuN
 36pOFuj7H80ptt6iZDjhIOaZjQbm5lTI1cLT8QwtPg5q/AxsOk3ISIKBoN23v+whyE
 eBxL5dZ8zT/kA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 E9D293808236; Tue, 22 Dec 2026 19:56:47 +0000 (UTC)
Subject: Re: [git pull] drm for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
References: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-next-2026-12-21
X-PR-Tracked-Commit-Id: d38fec6627e2e412506457d1c17f38a68e9bce38
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 361e242db296dd387eda145115d146b65919e665
Message-Id: <179796940672.1166485.7443399342518679701.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:46 +0000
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

The pull request you sent on Mon, 21 Dec 2026 16:12:20 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2026-12-21

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/361e242db296dd387eda145115d146b65919e665

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
