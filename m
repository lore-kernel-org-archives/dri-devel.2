Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1163A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=coc+E8JW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6560D11280B;
	Fri, 11 Dec 2026 06:58:32 +0000 (UTC)
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30493112998
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1796972211; x=1797231411;
 bh=p0cUZ1iD9zGMI1IFf6zYUcGGFzU0thPPCLvFzilA8yI=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=coc+E8JW9mOE7q/GwrHt/nbRViDc8LEWeq9/3l+w49K4tK2WY8cC9wYToHzCE0X/M
 wLOpSOXohQHEfnZXhb526rf9RFJ5rkFGXaDXUZPTxovfJ4f2xWsulZ7CSZHdOunGTf
 uHz7JgsOWN8dBEPPTxztGQ/e5FGOlIIGNiiwI0IG79oT1v/6KBUZT+rDFw5e4oo4h1
 46DnnFCoSwJh4exxX3roF+yci+odAOHzQ64/Wn3xmk3OONjmSscI+sUB4yK4WJ9jgu
 0AQALUpr0ndABJFpL6gSvDN0D7TaJJxFYqHaClZyNWbApsRpM2fOw8ab3YBxHinIMD
 BRmlxnLm7yAKg==
X-Pm-Submission-Id: 4jm0jp6LtTz1DDrS
From: "Beat M. Liechti" <beat@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>
Subject: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Fri, 11 Dec 2026 07:56:30 +0100
Message-ID: <20261211065643.14520-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Closing the lid of an X1E laptop under GNOME with an external display
attached moves the still active external CRTC to other CTL/LM blocks
without a modeset, which ends in SMMU faults and a hung display
pipeline. Zhongyuan Zhang hit the same bug on SM8550 with KWin. Patch 1
fixes that in DPU. Patch 2 removes the CTM-only allow_modeset hack in
msm_atomic_check(), which patch 1 makes redundant.

Changes in v3:
- Patch 1: require a modeset only when CTM/GAMMA_LUT gets enabled, not
  when it gets disabled; drop the verbose comments (Dmitry)
- Patch 1: Zhongyuan's Tested-by not carried over, as the check changed
- Patch 2: commit message adjusted to the relaxed check in patch 1;
  picked up Reviewed-by (Dmitry) and Tested-by (Zhongyuan)
- Link to v2: https://lore.kernel.org/r/20261101122943.8155-2-beat@softbase.tech

Changes in v2:
- Patch 1: don't set allow_modeset on behalf of userspace (Dmitry)
- Patch 2: new, drops the legacy CTM check (Sashiko review)
- Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech

Beat M. Liechti (2):
  drm/msm/dpu: don't reassign resources on color management changes
  drm/msm: drop the CTM modeset hack from msm_atomic_check()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |  9 +++++++--
 drivers/gpu/drm/msm/msm_atomic.c         | 17 +----------------
 2 files changed, 8 insertions(+), 18 deletions(-)

-- 
2.53.0

