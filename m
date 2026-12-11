Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741E5606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfH1I/Y+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC95B10E465;
	Fri, 11 Dec 2026 23:44:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2880910E465
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:44:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CFE2E40961;
 Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B038C1F0156B;
 Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032656;
 bh=5zGLw7o0eRHMQ37H2rkiIz15DEdbkhtsKinUUT2G4Rg=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=JfH1I/Y+xfg2ylKiuSGZgm2fUGm0nsGQLP8InjAAXvF3Ekob54nl+5xByPF9Whsn5
 bLMQJeC0T7Zq8GNOVW8jEjWq8jfabtOalyZPz4Vh+bqLXfBOnWan5c42+w3E8JZ7pR
 18h5mTchP5OizM9ixBuVruQmJcfOusuxmiQPJ2UTvRaDn/WHqcybv9O0QHvyEiBmsb
 lj/iwcyq6T2KXoZKJLjBzQPUtlncdUHF27YJ+ml34ZrZnFSJw8ucp/R0VzzLysK8U7
 rOb1TV2agOJ/bwdlsgddeP+j+qTaBiSTCuxKCZS3dnn9IfiFF+5ke4YirspICCpqMU
 msqcX51ZiVSNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 992953808236; Fri, 11 Dec 2026 23:44:16 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
References: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2026-12-12
X-PR-Tracked-Commit-Id: 4f7ab90b08577a26e6b31ba4e1786b3afd7bb81c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a032b88320b592c08c10bd19ef08e08e811161f2
Message-Id: <179703265515.1020268.8069719405948404396.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 23:44:15 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat, 12 Dec 2026 08:30:47 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-12

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a032b88320b592c08c10bd19ef08e08e811161f2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
