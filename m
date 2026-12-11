Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27067606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx+FRIgm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83C5510E9BE;
	Fri, 11 Dec 2026 16:50:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B76410EDF5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:50:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12E5A413A0;
 Fri, 11 Dec 2026 16:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E55121F01562;
 Fri, 11 Dec 2026 16:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797007806;
 bh=cn6jnCaItA1GhYi3KwPKlqx4MMIHmfSfT6Z7bxXNbGw=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=Dx+FRIgm4KYM2kr3CMW+p8R7WYSzFww6F8v8dkC+1VdjLxMVRhdS9uDddIh+KNHZf
 FXzqxnpJPZ9QBWuAH+TpkrLlnHDl0CHXZCDF1dsyzXvL555XvPyrMVhtBywJTxhAOO
 o8JlfEkAKUfAtlYZkR27slrR3tzm+jHUPiIPp5F8+EmYCbJx0CJeS7r3xGE4DHeA7C
 toh9MiyoWHJ4cn9HcJcNaac/v4jsRYVRrlnqLgW0VGiXNKpBH0HWQ1jpguRxKI6zvr
 e1I3xO0XSFIOfRjjRztIgKOy/zGJyRnER7j4Jaf/omCgx+qlxYGV0exy9JwQ4JEhZ8
 kwzY9H1/XKImw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3C98391B056; Fri, 11 Dec 2026 16:50:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] tools: ynl-gen: share the policy of ops that take
 the same attributes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179700780441.806382.9526611772707777334.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:50:04 +0000
References: <20261206230505.628389-1-julius@bairaktaris.de>
In-Reply-To: <20261206230505.628389-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 donald.hunter@gmail.com, jiri@resnulli.us, daniel.zahka@gmail.com,
 riana.tauro@intel.com, rodrigo.vivi@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, willemb@google.com,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon,  7 Dec 2026 00:05:05 +0100 you wrote:
> With split policies every op gets a policy array of its own, sized up to
> the highest attribute the op takes. Every devlink op accepts
> DEVLINK_ATTR_INDEX, the third to last attribute of the set, so each of
> the 71 devlink op policies is an array of at least 185 entries, and
> net/devlink/netlink_gen.o carries 220 kB of read-only data, most of it
> zeros.
> 
> [...]

Here is the summary with links:
  - [net-next] tools: ynl-gen: share the policy of ops that take the same attributes
    https://git.kernel.org/netdev/net/c/936040a7930a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


