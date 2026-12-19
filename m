Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2DB606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=vO2a30ZD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9A7B10F2D4;
	Sat, 19 Dec 2026 15:40:20 +0000 (UTC)
X-Greylist: delayed 1539 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 15:40:14 UTC
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch
 [185.70.43.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5144810F2D4;
 Sat, 19 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1797694811; x=1797954011;
 bh=WHoEw+hjDaFiJDMwBiRyG1E/5BZsIYLymXflkwmeCQo=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=vO2a30ZD9lGoCIb5N3cmVK423ocPzGuyDqmvHE5XfMZN+6zCrVe1tZ/O12NwYPqFi
 p15kTK2VLMh+ESh8t8OpIBV9/55+qRR7HfmE8mmIhqrbs3T7jLM+IyWvVGBeHktUzc
 jdpVHdeUzjfnZdyacEG6Mw6bbzpOHJxk6pu+9OqjCI9hqkoTC+tIo5wrG5Bm2Mh6kE
 /NYgCB4YMSShGTtICARCU4U606gQgksM1e/VrKADabplmN150tpErkU0qd+BTzIeKC
 JvRt5PTR/a6vJ3XVX9aYCPDfKrDlOR8DnQV7qZ21IMugzt2x1k1Vce/xSCwqTqEY7F
 jz9pV0YbWIUog==
X-Pm-Submission-Id: 4js7xx1b45z2ScdF
From: "Beat M. Liechti" <beat@softbase.tech>
To: sashiko-reviews@lists.linux.dev
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
Date: Sat, 19 Dec 2026 16:40:03 +0100
Message-ID: <20261219154003.33024-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279606@kernel.org>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
 <sashiko-outbox-279606@kernel.org>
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

The Sashiko report is valid: with patch 1, a modeset that also clears CTM
and GAMMA_LUT can leave PCC/GC enabled in the DSPP behind the reused
mixer. I will fix this in v5. Zhongyuan, Vladislav: please hold off
testing until then.

Kind regards,
Beat
