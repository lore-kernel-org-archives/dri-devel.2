Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11EB606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKrlyaml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5581210E72C;
	Wed, 23 Dec 2026 23:27:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B19F10E581
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:27:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A08661206;
 Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE1C1F000DA;
 Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798068449;
 bh=+lShuePGgPrHSS6927UIYD+syF2+Rio8CP/347M/jbk=;
 h=Subject:From:In-Reply-To:References:Date:To:Cc;
 b=NKrlyamlqBoy9DN2Trh0x4dsfKjA5O1AZaj9rk0U8lHrhv9Z7fkMfyIEW6+bRfZOB
 855MbYdZsHpnPrDH5hVz1LiqE569UJ0+b97agA0olPwpekUK71eRoqKyXo2u/4bo+b
 uKMDyrF6w5fKcFtQZUhuxU9UX6CRyIJUUk/8WNq7a2n+D1RhfHtvzab5wmRmJXZTDU
 Y4ZP+Yg3mzdkd8vMhrpDPt1PiOx2zKw8aqq+TVX5ewzbbJcypIjZWsn2qf73fkOv+Q
 LWbZGZo/w+tXjEyn4n6Py6r/LbUMepjiiEj5poMisGIhE5IHUDuABnoBmSJVTPt8jH
 Vq9YUOESr5lOQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 32B073808236; Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
Subject: Re: [GIT PULL] fbdev fixes and updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <aysHGtBaLsmqHQla@carbonx1>
References: <aysHGtBaLsmqHQla@carbonx1>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aysHGtBaLsmqHQla@carbonx1>
X-PR-Tracked-Remote: http://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git
 tags/fbdev-for-7.5-rc1
X-PR-Tracked-Commit-Id: 69975cbda1533d0f89e9cfae56fa35e96fcf85e5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c45b73cd9ffad7f15712c9bc735a967c8f14e7b8
Message-Id: <179806844770.2030591.6711163998244410373.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:27 +0000
To: Helge Deller <deller@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Wed, 23 Dec 2026 00:26:18 +0100:

> http://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git tags/fbdev-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c45b73cd9ffad7f15712c9bc735a967c8f14e7b8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
