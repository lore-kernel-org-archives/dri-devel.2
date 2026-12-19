Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01732606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=kfdwiHOt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ED8110EBDC;
	Sat, 19 Dec 2026 15:15:48 +0000 (UTC)
Received: from mail-244104.protonmail.ch (mail-244104.protonmail.ch
 [109.224.244.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C84A10EBC0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1797693326; x=1797952526;
 bh=RORARrEZjI62H3VBcrcfDr034cl2GzXEMern+J27CQg=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=kfdwiHOt9R/RxmSY1zhVLFDTCw34jXHiyq7NkKvWqg7JfmWxA+0tFWZTeeg/iFpd9
 EgG3oPwu65By5zKtTNavRjsFMf81iDEohQQKhMO4YsEUEYNurxmgTPrNk61cvFiVCI
 u9QKJ5KoKWCc/HP8zQS+wPGr8d4Zd0L4y8lrb5c06HeVD/st/ClLIo9trVYr1BGy21
 PyjFYQ2ltylRJywEpTMYenBFgXgx5lQueP/2vNToXZZpubk9p9q4ofGs9aHN+IHMlW
 dIpToN1FPdI42HBnN4e/faCscC7zwkDHphAzdvhlWpmkCWgQg2yuwl/B3oFhLTgjc+
 0WDUTzg0Vh3JA==
X-Pm-Submission-Id: 4js7PP0T7rz2ScNj
From: "Beat M. Liechti" <beat@softbase.tech>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management
 changes
Date: Sat, 19 Dec 2026 16:15:20 +0100
Message-ID: <20261219151520.13363-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
References: <20261211065643.14520-1-beat@softbase.tech>
 <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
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

Hi Vladislav,

thank you for testing, and for the detailed report. The CRTC state on
ctl_0 with the encoder still flushing ctl_1 is the swap this series
fixes, and it is good to have it confirmed on SM8250.

I have just sent v4, with you in Cc:
https://lore.kernel.org/r/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

It clears stale mixer state on resource assignment and bases the modeset
check on whether DSPPs are reserved. As that check changed, I carried
your Tested-by only on the msm_atomic_check() patch. If you have time to
repeat the test on v4, ideally with Night Light off/on as well, that
would be very welcome.

Kind regards,
Beat
