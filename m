Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFDC606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=X0qvt/uz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADF9C10F7E8;
	Tue,  1 Dec 2026 11:20:02 +0000 (UTC)
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de
 [188.68.63.166])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B72010E3C6;
 Tue,  1 Dec 2026 11:19:55 +0000 (UTC)
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
 by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdz194Pdwz46XP;
 Tue,  1 Dec 2026 12:19:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
 s=key2; t=1796123949;
 bh=8Rfh1PxYQAG+wq3IMzvJ8Zh6/yeD78yyC2jvioKQM3M=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=X0qvt/uz/mXMyYPXNNRIpa2d54Tx9oActNcOLIeHh+zeHeTwO8UX6APw9dhFIzNmv
 4NPQHmxtzvgFpyO9cVK0nEh5wN2bbWxlPoL594o05GazY+x4Y9PxTxQqlJgiVx9zSO
 0QGjQppVL5DxcK5rGcDxP56nKN0HCj0iQcUsvr8uJdltTmUjw1Ku8NV5wamX48qbIL
 20cidK2uvWmzkGZNR3nQ8wOSR4WT1gL7ian+mPmntypFZ839ypYa9dcXOZINnMul3G
 3VuW/IzljRq+w28wnbrHLOn+AR12yTBq3jd1KxmnAknG19/83uBARqde0SAfPWdzhR
 Rp0RCXMgiyKIw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
 by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdz0n2gqdz4JkT;
 Tue,  1 Dec 2026 12:18:49 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.901
X-Spam-Level: 
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdz0m2Xy1z8v5w;
 Tue,  1 Dec 2026 12:18:48 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown
 [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
 by mxe9fb.netcup.net (Postfix) with ESMTPSA id 68C6F5FBC0;
 Tue,  1 Dec 2026 12:18:47 +0100 (CET)
Authentication-Results: mxe9fb;
 spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f)
 smtp.mailfrom=regressions@leemhuis.info
 smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
Date: Tue, 1 Dec 2026 12:18:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Burke Cates <burke.cates@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
 <0212b0be-857c-475c-98a3-165df9de34c7@leemhuis.info>
 <6052053c-5e1c-46e4-98e3-e6e7608683c1@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <6052053c-5e1c-46e4-98e3-e6e7608683c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179612392807.428530.9562591872503840632@mxe9fb.netcup.net>
X-NC-CID: mjqHd6OANweroVQtlipf2oZodlT9iCgZuSO9YkguJg2Z1UXpMS8=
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

On 11/23/26 17:25, Burke Cates wrote:> On 23/11/2026 03:00, Thorsten
Leemhuis wrote:
>> Was this regression ever resolved through the proposed or another
>> patch[1]? Looks like it feel through the cracks, but it's easy to miss
>> something from the outside.
> 
> No, it is still open, and there has been no reply from the
> maintainers.

That is still the case afaics (please correct me if I'm wrong).

Given that we are close to -rc6 (which is where Linus wants all known
regressions to be fixed), I'm considering to ask Linus to pull this
straight from the list.

Dave, Sima: Or do you want to pick this up for this weeks -fixes pull?

Ciao, Thorsten

> 1bda647ce61b was not reverted, and nothing in
> drivers/gpu/drm/msm/dp has changed this path in v7.4-rc4 or
> next-20261120: msm_dp_display_unprepare() still calls
> msm_dp_ctrl_off_link() after a failed enable. The patch applies
> unchanged to both.
> 
> Two other postings touch the same function, but as far as I can tell
> neither covers this path:
> 
> - Gianfranco Mariotti's 7/7 has a Fixes: tag for 1bda647ce61b. It
>   gates the dongle power-down and PHY re-init on dp->plugged for a
>   cable unplug; the off_link() call stays unconditional.
>   https://lore.kernel.org/all/20261121214105.32596-8-gianfranco.mariotti94@gmail.com/
> - MST v9 08/29 replaces power_on with active_stream_mask. After a
>   failed enable no stream bit is set, so unprepare() still runs
>   off_link(). My patch would need rework on top of it.
>   https://lore.kernel.org/all/20261119-msm-dp-mst-v9-8-ca61be4edfc3@oss.qualcomm.com/
> 
> Xilin Wu's broader rework (hdr10 v2 09/20) has no newer revision.
> 
> I'm happy to send a v2 or test a different approach on the A16.
> 
> An AI coding assistant helped check the trees and draft this reply.
> 
> Thanks,
> Burke

