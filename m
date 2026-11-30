Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D65606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BhleCZ0G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3178610F611;
	Tue,  1 Dec 2026 08:00:25 +0000 (UTC)
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com
 [162.62.57.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D41DD10F3F0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796068469; bh=8Yc+OaT3xURvfqcT0dnH2CWKaumt5jN/INXMkr0X248=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=BhleCZ0Gk4sD7+87si5XjTeSL4Lqz6JkVstrjBCn3FfGkqZEhzBE9BIsb2417KgEs
 2coobK4liAlcAmuPEfc3LCT40mXP6klnzWCzEcmG1pZHmsDD8PEqr07PrCPnEQ1Quf
 D8NDRQAIqu6ROsP3cyIdpXEkPKvwL/G4mxQrLpRg=
Received: from [127.0.1.1] ([5.195.0.150])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id D991AE3E; Tue, 01 Dec 2026 03:54:25 +0800
X-QQ-mid: xmsmtpt1796068465t2rosd460
Message-ID: <tencent_C2A9B2AC5EBC880E725B97CC890350E39705@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+BhMxGTE1w+V/aqsVglqX0RNZKV/UUiXS4e3M6ovayAAd08tfsa
 OiAdxXeV/cs7bGpKcRMaxLJNRKfQF25Nfh2QFuWLt8OM68/ecDE9oM2+pBcMIw/4yKJMH/oqe4aO
 c60bEreDkNrXxmoPXKD57vesJJMZrM/rW3C0VV1x1O8MDPC4qd8BXUNqFrJdN3vb62QSedtOKs+2
 aRBeBRXIUfQzdsDqSlTW5fUknWO1KbmDsaFLDHoFOytKLY6vPGyL5s+cUkjwQaHtTLKpqGJDfNDC
 cT1ujxQzHSm5ssdlKi0WMwwOzhIONssn066KW/GVF9TBbBAJSEHjJ5ppZ98HTioAd1lwLBQ5sqxw
 r9NYFN3pbzqQ+prH6sFNvYmzhJBFjeg6yXI3YhhwPjTcNbBlyPWJO8883pflNtf3hQss8Kih9/L2
 Luphyzlfkg5oeknTzcmMKnsv4aWLBoKTIDxCYWYge3uT0Fm506I42GWNvURL8fZrzk3qeMIy8SGE
 hS8ITGGNGFBKe4PcsCKr89K4ZR3jkaP306r0dQqrm57EFXd1927yVbvBTZtBpjgr20dYCVt9SYDE
 VUo3nrI3mV9NU5egMFDZlxgHeXiHYzLL+y5G1TGECoq5k+y+NSeLz6NG7H7JwB6cZvFsSctUjH5N
 QFs3lBMriJKl4SNa5hQd7He3uEo22p6uTrnnSsigPY3YdjqNpYvDU6McRtLG1nX9hgdvHlmFMeEb
 9Bd2syuqTgSLi6naODTijlJuz9LtXV1RvSHZ5ur/ypalYUi572KKReaNsmACX58MAXc+3oP9y6Kl
 lMq9MErmf6xDUuRSX4VW9RnitlB7PeguTuvmKpXonMyogW1ZY6hbsU/5RIvjuxdk5l88cmko9PaC
 JC+YeuWb6Zado/AaNvW0+HfE8NgHFpIMS5pHS+ecaAgBU8uOzNT2F/iQWghXScV2GEkyS1ClNgrQ
 ITXfIYO535KAIQsLQ4LL7XvH7yWtLN4XelH9veyKLqpJJ7t2eEHb6RsznYCfrzch7kHy0fO8d5yc
 LP4x7vXDP66J6xIpQ//2qUfL5luL8qtvulxj44rQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Date: Mon, 30 Nov 2026 19:54:25 +0000
X-OQ-MSGID: <179606846589.2563946.2972346807736765524@qq.com>
From: Jiawen Liu <1298662399@qq.com>
To: Jernej =?utf-8?q?=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after
 resume failure
In-Reply-To: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
 <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
 <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jernej,

Thanks for catching the stale framebuffer case. I'll disable the layer
before returning from the failed frontend init and use
dev_err_ratelimited() so repeated atomic updates don't flood the log.

I'll also correct the commit message. The put on disable doesn't balance
a get on every update. The existing PM refcount issue deserves a
separate fix.

Thanks for the Reviewed-by on 1/2. I'll keep that patch unchanged and
carry your tag. I'll send v2 as one thread with a cover letter.

Thanks,
Jiawen

