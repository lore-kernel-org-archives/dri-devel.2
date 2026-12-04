Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E28606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=uRWWAd0a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53D9A1130FB;
	Fri,  4 Dec 2026 18:13:48 +0000 (UTC)
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC50E1130BE;
 Fri,  4 Dec 2026 18:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org; 
 s=smtpauto.stravinsky;
 h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description;
 bh=tuUzm7spuHnGinkquNC6NcWoXTucgqVFxwWaNv2Q4fg=; b=uRWWAd0awIRADaFnubqEer5bOf
 Cn2bMzQ7QSfdkyxdKX+PcZqeVait+XPbppBW/OMNnTiE3E3qH+DFunFSMxmnt44vi95mIcNrKrhjQ
 1Bhfpt49622TedO6Adj4dAy4aSTmobfwO0Obe+vXFLG3I3ZPKFgM4gCn8v+h3wf8he7AjmAFi784W
 W2N5envPLVmdwhkRkkFzM65WzpBPNzBCxzx4DgT+WFwwsa7+D5gR3uIvbCKKe2iSWbDug6M/8d5uO
 1LSPVgCLs1Rvw+jRP+XMdzpH8IOc5rKzgCcPUm1xN06oKdxr1gVt3wK2kYmzkhdPZgl8kLieznPSe
 uXHfE8zA==;
Received: from authenticated-user by stravinsky.debian.org with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.96) (envelope-from <carnil@debian.org>) id 1xZXmq-003FDH-1q;
 Fri, 04 Dec 2026 18:13:36 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
 id 7881ADC05EC; Fri, 04 Dec 2026 19:13:35 +0100 (CET)
Date: Fri, 4 Dec 2026 19:13:35 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: Francis Laniel <laniel_francis@npnm.eu>,
 Karol Herbst <kherbst@redhat.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@redhat.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, 1155040@bugs.debian.org
Subject: Re: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
 double vbios init checks") down to 6.12.y
Message-ID: <axMCz3ZFO1hTuLGu@eldamar.lan>
References: <axLsZp9QlnabnNm2@eldamar.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axLsZp9QlnabnNm2@eldamar.lan>
X-Debian-User: carnil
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg, Sasha,

On Fri, Dec 04, 2026 at 05:37:58PM +0100, Salvatore Bonaccorso wrote:
> Hi Greg, Sasha,
> 
> Francis posted this already some days ago in
> https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
> . In Debian we got for 6.12.y a couple of regression reports, said to
> be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
> double vbios init checks")  commit.
> 
> The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
> avoid double-running vbios scripts") got backported to v6.12.118,
> v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
> double vbios init checks") is missing.
> 
> Can you please queue it as well down to the 6.12.y series please?

Plase disregard. I noticed that the change was actually reverted.

Sorry for the noise.

Regards,
Salvatore
