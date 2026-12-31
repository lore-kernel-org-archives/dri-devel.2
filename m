Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAFD606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=YUm5IqH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58CFB10F465;
	Thu, 31 Dec 2026 14:59:42 +0000 (UTC)
X-Greylist: delayed 349 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 14:59:35 UTC
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5F4310E38E;
 Thu, 31 Dec 2026 14:59:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 410A510DEAD; Thu, 31 Dec 2026 15:53:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1798728820;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=e9rRQ7q+yuh9impalqZUqu2VQ1z4GTolhYJ5fsut8Xc=;
 b=YUm5IqH+OThAHYq22gd6VoFGG/59ZOBHyBSdhj9nvmNTU/47DfS2orz6/+2nUFfo0DDwAq
 AF86fxb4Kvty6FoVxRK4s/F79r0nSAk5C5fUDRuLzJ6H9/0OLqeObuAGMcbIAQgl1vDace
 rhSU+BSyqOoVESaeNw8mbS56Y2Tze1DGe0K9i3n7Co4jurapHmprgbm8ar82ChROlm4GQV
 ABJcIBbzWxa5fuhz2oxjmJSum7fZ6jIeVDphoP7hxfNtPtFdxIpTxmcFE4ojzYUD5mcXym
 gasQ86tHM87EI7LherEovMvCW4WNgNyTFwZqjoaUarbpu0FW0Yvka8cBXiSDgg==
Message-ID: <2532f7d5-12df-4673-bbbf-3d0728785915@nabladev.com>
Date: Thu, 31 Dec 2026 13:55:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Lyude Paul <lyude.paul@maintainer.cc>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20261025213027.842978-1-marex@nabladev.com>
 <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
 <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
 <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 5:36 AM, Thorsten Leemhuis wrote:
> On 12/4/26 22:48, Lyude Paul wrote:
>> Hi - did Dave ever pick this up? I'm back so I can look at this if not
> 
> Lo & welcome back! No, he afaics did not. Ciao, Thorsten
Could it be picked up ? My laptop still cannot shut down.

Thank you !
