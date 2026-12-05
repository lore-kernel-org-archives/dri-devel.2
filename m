Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907EE606A682
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 02:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUt/1aZt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED6A210E290;
	Sat,  5 Dec 2026 02:21:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 014E010E290
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 02:20:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E65FE600CE;
 Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02241F00936;
 Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796437252;
 bh=/t9KODmby1fZDXfs7+40OljjPXN3/l5Poe08nh46O9w=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=UUt/1aZtAV4RwQ9zCTXsANHiTeNtOTJld9y1Vf6l9ef5GahaDwfaH1ceAjoJS5j3c
 f4qDRiCPt4Cn3XC+64zgXXsCc/E1nLnUthsHsREWIkAgIhLrBSOeX4J/jiQAW6E2e/
 hYKB/r6b4RvKSfMK9T24+O1zE3NKushea1wVkNOLGfnzpgFbC7v+g2r9XYxli6lyLr
 ADJ5/vJIzaWsnleWsVhswZqzB8+89P9aAwHeYYbBhY4Lu0PbmSCqcZQ6LTyKY7Ra2T
 hKEhus8B17wsroJqjwlLPBWFJ7FHFfsF/I+IIYM0YXYMRDYLclPwNMGQgmsb0rJDeO
 q55dSN9hVW/Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 96C413809A0C; Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
References: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2026-12-05-2
X-PR-Tracked-Commit-Id: a11b38521a1204adac03fe85e5abab9f167b53e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2076c0591c1f232f3c1e6ce047f189bcf59610b4
Message-Id: <179643725123.2010239.11935167626229003939.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 02:20:51 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat, 5 Dec 2026 08:24:47 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-05-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2076c0591c1f232f3c1e6ce047f189bcf59610b4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
