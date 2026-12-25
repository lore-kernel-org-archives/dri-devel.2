Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C439E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=D2loBCRg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 386FD10E08A;
	Fri, 25 Dec 2026 09:27:31 +0000 (UTC)
X-Greylist: delayed 472 seconds by postgrey-1.36 at gabe;
 Fri, 25 Dec 2026 09:27:25 UTC
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de
 [46.38.247.119])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 059D310E08A;
 Fri, 25 Dec 2026 09:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
 s=key2; t=1798190368;
 bh=EI/7GMLnnrSnnAgvnmzKZBQG2JmQP6jOnLwDnyUXyno=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=D2loBCRgWSXb9ZSXC4bxKLNQ/XCvbiDxHsvTljVxEaRxhCbspyLTwkuMfZ5Ae0kdq
 W9Cn25iDlEMPqlVi8fJzPcssYmJ6bLoTFtKYx3LFCq2d41WIXMFsKrsJTNlsRxJjUU
 BeJ8m3xXs8cmWjJY6ATaQdZH/KvhUsiRcusljkia6BqUK0CW6OyC4/9kvG+CZovPoM
 UAsTqPcBCvLKRM579huKEOgBHPmmz9DS1AlTlp4ERs++n/xr2C7FGv2blObx66lXRt
 7kYeMicW/fi+E5NqWouGaVhDKFHnGhCxoDF87SFpN5NWYLCcAWUPlzJJ/8PVnqRnVL
 hGmQBO3NS/UPQ==
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
 by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jwgD04VNcz8CHt;
 Fri, 25 Dec 2026 10:19:28 +0100 (CET)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
 by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jwgD03jwtz50TW;
 Fri, 25 Dec 2026 10:19:28 +0100 (CET)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Score: -2.901
X-Spam-Level: 
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jwgD00hLlz8sh6;
 Fri, 25 Dec 2026 10:19:28 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown
 [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
 by mxe9fb.netcup.net (Postfix) with ESMTPSA id 974F25F762;
 Fri, 25 Dec 2026 10:19:26 +0100 (CET)
Authentication-Results: mxe9fb;
 spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f)
 smtp.mailfrom=regressions@leemhuis.info
 smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
Date: Fri, 25 Dec 2026 10:19:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates
 <burke.cates@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261224232857.5670-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179819036756.1843958.130384844963561070@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 974F25F762
X-Rspamd-Action: no action
X-NC-CID: WmpWQhPxURmwUFcKzuOb2IRYkn7D6MSmmGSZrAsJwufdlOE/qdg=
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.12.26 00:28, Liviu Nicoara wrote:
> On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
>> A Tested-by would help if you find the time.
> 
> Following up on my earlier status note: the organic
> disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> [...]
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Sadly this missed 7.4 final. Wondering how many people will be affected
by this -- and if the answer is "likely quite a few or many" I wonder if
we should we ask the stable team to pick this up rather sooner that later.

Burke, Liviu, what do you think?

Ciao, Thorsten

