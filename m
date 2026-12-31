Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3A4606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSy5xwIt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9223210E8CC;
	Thu, 31 Dec 2026 23:41:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E31510E8D1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:41:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6177E4431D;
 Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DBA1F000C4;
 Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798760460;
 bh=ZcOHWlXNi00LBfUXWoiNZey+JvUhTRLNSBMVqhnBIac=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=lSy5xwIt4podDpppi5eTRLuHMkd8KlumlxRXnro77xPEcQmxv1cgK+5+PHBu4c/Mf
 xOKBIRATVQesJDepOWoAxtH0sWxMtqlFI7xQixx4Y6vGQphelwMiTaui9yEk5H0AuU
 BX/sVuq18nkyeUKZPkzy/+p3++r1PkVp6bDyosfUOUz3U+LkuUrsJ+gm91ybM9xKFC
 HQsum9ZSQU+x05xBOhDIO4fduZJ4K4W4ZtTME5yuPPcorYQz40vH3lADl7twJZhDF9
 xuSnBDDLtSslJQQTkyWGMuRlrwJlGXU39GfbAnU7rm7GyfD6rgIfAgogt2na/YPvoe
 7hN8+1ulviYaw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 3CB82380820F; Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
References: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-fixes-2027-01-01-1
X-PR-Tracked-Commit-Id: 37f23d0c103e4c7baf8f1667e5e66150bbad4e5f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
Message-Id: <179876045895.40458.347333417568085262.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 23:40:58 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri, 1 Jan 2027 08:51:59 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2027-01-01-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4282ca8931bb8199f569bb2bb46752b22b6b31f4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
