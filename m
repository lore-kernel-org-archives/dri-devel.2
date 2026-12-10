Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A51606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfG0hjY6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC30F10E1B9;
	Thu, 10 Dec 2026 17:45:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8161F10E909;
 Thu, 10 Dec 2026 17:45:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B68E461F66;
 Thu, 10 Dec 2026 17:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF65B1F00936;
 Thu, 10 Dec 2026 17:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924722;
 bh=w1COVRdpThSVzjSfv+ikFkolLwPUJC9PcVb9hClKMpQ=;
 h=From:Subject:Date:To:Cc;
 b=EfG0hjY6YhJS6TIVH1vfaqUpKj73RivcO9/qrcI9c82sLmgqDcoJSqII61ubi1KXd
 WnrY5s0TdUZCoqS7l5AD58/BO3y0R/S5mI6UzTXDqNO4s1Lk6iZMz5WhsbXQnJ4wnN
 dTvw00lf/ED3L8lC45+ufUdIfPXc404TIy7R4yAUZt1c0dUIHmMheiWLw6XE2UOlwK
 nPfNzRRDi6xmIa7Xsd3MEF5M76/cFLsVMKiVmf0kyYImEeQt4UsWoGRAeq+zlKEZrH
 aM1DOhE9XDfY7YSQwL1viyhyNNcAa9HlzeKScJKc1iLlncuTtdT0wQkmBeSOs/EhJy
 9CPgUa+A518mQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH v2 00/16] IFPC support for A6xx
Date: Thu, 10 Dec 2026 18:45:04 +0100
Message-Id: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBREf4V0bUkfgNaV/2GIqeUi1wjFXiAYw
 r9bcO1mkpPMnFkYQUAgdk4WFmBCQt9FUIeEucZ2D+BYRWZKqEIKLfjge3TcFvN8w7p3PNdGV8c
 M8soaFld9gBrn3Xgtf0zj/Qlu2DRbo0EafPjsl5Pcev/tk+SCF8aoUyatsVpdPFH6Hu3L+bZNY
 7ByXdcvgsHfrMcAAAA=
X-Change-ID: 20261030-topic-a6xx_ifpc-5393d74e5da9
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danila Tikhonov <danila@mainlining.org>, Jonathan Marek <jonathan@marek.ca>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=3371;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=sOHUb25Dy1tGAAWKNdXUxthZys25EJk1Xh8s8Sjfn7I=;
 b=SfXV+CbBtCRtaKRf+zvTSrOuuk9FRmWEGSmUq4DbXwyq4YUufnFXdIURRa7hCstkdakryVUTP
 e54OoF/cNozAImuH+O78GELO0MIaJJVPepliYQiKqp/TDYGiHzYJK3w
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series wires up IFPC on all A6xx GPUs that support it. I was able
to validate it via a limited smoke test (kmscube not faulting +
watching the newly added ifpc counter go up; I only have remote access
to some of these) on SDM845 and SM8150.

Please give this a test on your boards - expected behavior is no change
except lower power consumption.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Split up the big 'Add A6xx IFPC' patch
- Add a metric ton of bugfixes (thanks, robots)
- Wire up all GPUs
- Add the missing IFPC enable/disable markers in .submit
- Don't use the perfcntr scaffolding for the IFPC counter
- Add the 'Restore perf selectors after IFPC' patch for a6x
- Also set GMU_CX_GMU_WFI_CONFIG=0x2 for A680 (thanks Akhil!)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261030-topic-a6xx_ifpc-v1-0-6992841a9a32@oss.qualcomm.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Sean Paul <sean@poorly.run>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Danila Tikhonov <danila@mainlining.org>
To: Jonathan Marek <jonathan@marek.ca>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Konrad Dybcio (16):
      drm/msm/a6xx: Name CP_ME_INIT ordinals
      drm/msm/a6xx: Configure GMU WFI state
      drm/msm/adreno: Use chip IDs for model helpers
      drm/msm/a6xx: Protect GMU DTCM in the A660-family CP_PROTECT table
      drm/msm/a6xx: Program SP_DBG_ECO_CNTL ECO on A635
      drm/msm/a6xx: Fix up some magic writes for A690
      drm/msm/a6xx: Clear boot slumber before legacy GMU shutdown
      drm/msm/a6xx: Expose GMU IFPC entry count in debugfs
      drm/msm/a6xx: Add A6xx IFPC support
      drm/msm/a6xx: Restore perf selectors after IFPC
      drm/msm/a6xx: Add IFPC tables for Adreno 630
      drm/msm/a6xx: Add IFPC tables for Adreno 640/680
      drm/msm/a6xx: Add IFPC tables for Adreno 650 family
      drm/msm/a6xx: Wire up IFPC on A615-family GPUs
      drm/msm/a6xx: Wire up IFPC on A690
      [RFT] drm/msm/a6xx: Wire up IFPC on A623

 drivers/gpu/drm/msm/Makefile                       |   2 +-
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c          | 293 ++++++++++++++++++++-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   3 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              | 230 +++++++++++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |  12 +-
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c              |  11 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |  31 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            | 115 ++++----
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml  |   1 +
 .../gpu/drm/msm/registers/adreno/adreno_pm4.xml    |  28 ++
 10 files changed, 594 insertions(+), 132 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261030-topic-a6xx_ifpc-5393d74e5da9

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

