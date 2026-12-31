Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDF8606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKu2LTic
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DAC410E8C6;
	Thu, 31 Dec 2026 23:41:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2AB210E8CC
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:40:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8B8660E46;
 Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB6A1F000CA;
 Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798760457;
 bh=N4JUVnQRa1arV5Er0dxM0xyJxBj0HkdVWpymMJ7c4UY=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=hKu2LTicRwRdjm2TZpVKrT6kuswJ9CiLwVMWBZTCuWHNa0cC89aYuY5iZR+dkgaJG
 pYRVw2x8ohYcqTiG0IoLKSb5azb1XWmXidqqkpKVDxXALGbRfIRbALRKJRQx+XRHgI
 vfqMdk6d+pE2Ahd+P8jUBe3AxIOsQjzUuA5t7XdXJiauZ2HIPkJzRZQMr1mX0FKkwT
 RRHS6jf+SlXSe6vm2lvdyGC+HCd7gGTJt2ySMAqW6hMIcgzEgXSxS5qPFuZJmbGHPm
 gVf8lJnGmQCKuv2JC5f+IVreLiudvabftNMPFd8S9ECnlDxao2Iw3HmnogELE5uzBt
 3M3sp9rVMXzyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 79F02380820F; Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
Subject: Re: [git pull] drm next fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git
 tags/drm-next-2027-01-01
X-PR-Tracked-Commit-Id: 3cdc1429d35b9986c28708010e7d5f432b37286f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 211c637f587463fc36ceef58dbb5f204ce0317f5
Message-Id: <179876045602.40458.1849596189661523706.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 23:40:56 +0000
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

The pull request you sent on Fri, 1 Jan 2027 08:46:50 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2027-01-01

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/211c637f587463fc36ceef58dbb5f204ce0317f5

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
