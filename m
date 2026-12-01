Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCAC606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OCprPKZN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93C6B10E05F;
	Tue,  1 Dec 2026 07:48:27 +0000 (UTC)
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com
 [111.22.67.137])
 by gabe.freedesktop.org (Postfix) with ESMTP id 472AA10E05F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=OCprPKZNnJ+h2uZiHAW1LU58+oWfzkDRnh40OqbQ8KKe6efESEc8LyQ19G0eyXal7mFf0jIpw3UfV
 YppPjNqj3A6AJKoMKO+mMd0Szl/2hxkMt8vN790kRe5DMp7Gb4ofIymqGNIkYdSwmf80JNd7efhD87
 9HhCptTNtSBPOEKE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b0e7bc06c2-24257;
 Tue, 01 Dec 2026 15:48:17 +0800 (CST)
X-RM-TRANSID: 2ee46b0e7bc06c2-24257
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
 by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0e7bbf405-15c83;
 Tue, 01 Dec 2026 15:48:17 +0800 (CST)
X-RM-TRANSID: 2ee66b0e7bbf405-15c83
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/bridge: analogix_dp: Drop dead error check for
 analogix_dp_init_analog_func()
Date: Tue,  1 Dec 2026 15:48:15 +0800
Message-ID: <20261201075000.1673-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
References: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

A gentle ping on this patch, sent three weeks ago on Nov 11:

  drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()
  https://lore.kernel.org/all/20261111094845.1673-1-laixiangwu@cmss.chinamobile.com/

Since commit 917c8d192ba6ad ("drm/bridge: analogix_dp: don't wait for
PLL lock too early") removed the PLL lock polling loop,
analogix_dp_init_analog_func() only performs register writes and always
returns 0, which makes the error check on its return value in
analogix_dp_set_bridge() dead code.  The patch drops that check.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


