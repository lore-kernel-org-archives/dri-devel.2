Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F6F606A321
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=b0R5yzOZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2528D10F36C;
	Thu, 24 Dec 2026 18:29:20 +0000 (UTC)
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch
 [79.135.106.111])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C10010F368
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798136951; x=1798396151;
 bh=VyLS34RJloFaZ2ibYB/zQYhAGKZ6G8Hi+kka7yptP1I=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=b0R5yzOZal8RRTI/iVjrKR5blTHM6u4YdmPG9QZXL8428PTUhCMvjnWnw6Zw+jkQP
 HYY6UliSycBGPX2ng4fTeTaWGxHNPobFF9F0t8qUy5FEYkZGiNBEPdN8LqZY4O8Zhg
 BvgQmOvn/RCiGbxFSfY1Uh3BzV2WhzJkN8mBVJjV1lvhKllwMX/vwJMZ28avCIGsZH
 uvOP6S0CrRkW/jVBhu9yBQ/NWfihPI+bsa9hsXaKHzNOOPJNsHhdEbMOf91PeiiOPO
 +Ggmtt0ciifLl/lFX2t7HjDRis7aIvIhAunC3U0pOVAnuMJZtHIkjr1/fSLtWvDjBG
 DwUcf6G0lMV+A==
X-Pm-Submission-Id: 4jwHSj2nZWz1DF7h
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management
 changes
Date: Thu, 24 Dec 2026 19:29:08 +0100
Message-ID: <20261224182908.94099-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhongyuan, hi Vladislav,

v5 is out now, so if you have time, I would be glad if you could test it
on your devices.

Zhongyuan: the DSPPs are now always reserved together with their mixers,
so KWin's Night Light commits should no longer be rejected on mixers
that have a DSPP. It would be great to know if that works on your
device.

No hurry, enjoy the holidays!

Kind regards,
Beat
