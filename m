Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CEA606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3jy9nY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB73410E87B;
	Sat, 19 Dec 2026 16:02:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D20CF10E87B;
 Sat, 19 Dec 2026 16:01:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 05E88601D6;
 Sat, 19 Dec 2026 16:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DB01F000DC;
 Sat, 19 Dec 2026 16:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797696116;
 bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Hf3jy9nY+q+mgH/QEdG0j7KdIGBoRIKZZYV1+0hLNqkW6nFVj4ZSBP6yBUUIqEVsp
 SheXs0lEeNHpXeue04mLt0J41UsmTnRCrTbSbjfRupanWYjw2VQkM47N9SfC0VaeoR
 WNuBolGBSRexQOx2MFn8UgtqfuVn2of3xIDPCP4gRApb+aQQnt6Yt2vjKr1lyRHnmj
 af9oB+hr9ocReawhjjCjbO4Motpvt12415yIcSGkBT8CAmMSZvencHfh1CfwodfLDx
 eUNRMb37jKSlyLtkJtgneuay+ct0kcO6Qp5v+qEffKa5I+kQ8cTljPUNhTWycvjv+M
 VOMOJvxuf+p5Q==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm: clean up GPU devfreq when msm_drm_init() fails
Date: Sat, 19 Dec 2026 11:01:54 -0500
Message-ID: <20261219160154.4153197-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209021204.3741704-1-sashal@kernel.org>
References: <20261209021204.3741704-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping?

-- 
Thanks,
Sasha
