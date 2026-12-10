Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F5D606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/jqCnlC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C031B112D53;
	Thu, 10 Dec 2026 17:45:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 082CD112D4B;
 Thu, 10 Dec 2026 17:45:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F83E61337;
 Thu, 10 Dec 2026 17:45:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F641F00936;
 Thu, 10 Dec 2026 17:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924727;
 bh=8hUJz+BLdmup+ivM/Oh+/UxDArAl5NJgB6eERRG1Eqs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=m/jqCnlCqUe8dzgQQ33jfngTptKaT7SxKLv8fH5rC60G31gesnSkv06SSGrLCH4kp
 Ye1x51C6wK4b9DsmNFR2X5LHLQukxU8xa0U6JkErUvXGdDDI2CE7JiZx3BXVQxLiN+
 e/env1f6WLMAGPLZEvN0LMthH8Z4t/WTAN2/Cs+OXNHodCwxE7Dxr+C4RwMMf6KCbm
 OHzxp4X1bFb7bJtl9Zfsiite3PtCFS4E5gd1m6oAaPY3HSP0zUB0xC1lQmB1Q8sFLG
 /Kl+zBvxhmLphnbmFqY+88Zy1wZhv7tXpwy650JYMXgMBJsLLqLatmMtF/zQ63MGBe
 8LX7fyjxt7IrA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:05 +0100
Subject: [PATCH v2 01/16] drm/msm/a6xx: Name CP_ME_INIT ordinals
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-a6xx_ifpc-v2-1-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=5380;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=yB6/eun5TmgiP8DvcqBhBv4TbK14hXP5CTirKW8Q4Gw=;
 b=NFb/TtwcD4C4EP0SbBxC4RIVfMI2ZVTNHxVipARazR2GjOqBFG8iQu43q2wCLUH2YuI+u+rCc
 lj5VhQnVKkSDSBmQVWbgHZlzB9cafJ5ijjaNpxgORoypwlcnAkVgtRW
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

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Define symbolic names for the CP_ME_INIT ordinal fields and use them
for the existing masks (which are left unchanged).

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              | 28 ++++++++--------------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              | 22 ++++-------------
 .../gpu/drm/msm/registers/adreno/adreno_pm4.xml    | 28 ++++++++++++++++++++++
 3 files changed, 43 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..14e81e571c5b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -910,7 +910,11 @@ static int a6xx_cp_init(struct msm_gpu *gpu)
 
 	OUT_PKT7(ring, CP_ME_INIT, 8);
 
-	OUT_RING(ring, 0x0000002f);
+	OUT_RING(ring, CP_ME_INIT_0_MAX_CONTEXT |
+		       CP_ME_INIT_0_ERROR_DETECTION_CONTROL |
+		       CP_ME_INIT_0_HEADER_DUMP |
+		       CP_ME_INIT_0_DEFAULT_RESET_STATE |
+		       CP_ME_INIT_0_UCODE_WORKAROUND_MASK);
 
 	/* Enable multiple hardware contexts */
 	OUT_RING(ring, 0x00000003);
@@ -938,7 +942,6 @@ static int a7xx_cp_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct msm_ringbuffer *ring = gpu->rb[0];
-	u32 mask;
 
 	/* Disable concurrent binning before sending CP init */
 	OUT_PKT7(ring, CP_THREAD_CONTROL, 1);
@@ -946,22 +949,11 @@ static int a7xx_cp_init(struct msm_gpu *gpu)
 
 	OUT_PKT7(ring, CP_ME_INIT, 7);
 
-	/* Use multiple HW contexts */
-	mask = BIT(0);
-
-	/* Enable error detection */
-	mask |= BIT(1);
-
-	/* Set default reset state */
-	mask |= BIT(3);
-
-	/* Disable save/restore of performance counters across preemption */
-	mask |= BIT(6);
-
-	/* Enable the register init list with the spinlock */
-	mask |= BIT(8);
-
-	OUT_RING(ring, mask);
+	OUT_RING(ring, CP_ME_INIT_0_MAX_CONTEXT |
+		       CP_ME_INIT_0_ERROR_DETECTION_CONTROL |
+		       CP_ME_INIT_0_DEFAULT_RESET_STATE |
+		       CP_ME_INIT_0_OPERATION_MODE_MASK |
+		       CP_ME_INIT_0_REGISTER_INIT_LIST_WITH_SPINLOCK);
 
 	/* Enable multiple hardware contexts */
 	OUT_RING(ring, 0x00000003);
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..5ae4bb4dff21 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -515,7 +515,6 @@ static int a8xx_cp_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct msm_ringbuffer *ring = gpu->rb[0];
-	u32 mask;
 
 	/* Disable concurrent binning before sending CP init */
 	OUT_PKT7(ring, CP_THREAD_CONTROL, 1);
@@ -523,22 +522,11 @@ static int a8xx_cp_init(struct msm_gpu *gpu)
 
 	OUT_PKT7(ring, CP_ME_INIT, 7);
 
-	/* Use multiple HW contexts */
-	mask = BIT(0);
-
-	/* Enable error detection */
-	mask |= BIT(1);
-
-	/* Set default reset state */
-	mask |= BIT(3);
-
-	/* Disable save/restore of performance counters across preemption */
-	mask |= BIT(6);
-
-	/* Enable the register init list with the spinlock */
-	mask |= BIT(8);
-
-	OUT_RING(ring, mask);
+	OUT_RING(ring, CP_ME_INIT_0_MAX_CONTEXT |
+		       CP_ME_INIT_0_ERROR_DETECTION_CONTROL |
+		       CP_ME_INIT_0_DEFAULT_RESET_STATE |
+		       CP_ME_INIT_0_OPERATION_MODE_MASK |
+		       CP_ME_INIT_0_REGISTER_INIT_LIST_WITH_SPINLOCK);
 
 	/* Enable multiple hardware contexts */
 	OUT_RING(ring, 0x00000003);
diff --git a/drivers/gpu/drm/msm/registers/adreno/adreno_pm4.xml b/drivers/gpu/drm/msm/registers/adreno/adreno_pm4.xml
index 2723da19cf5b..a30c28320589 100644
--- a/drivers/gpu/drm/msm/registers/adreno/adreno_pm4.xml
+++ b/drivers/gpu/drm/msm/registers/adreno/adreno_pm4.xml
@@ -2454,5 +2454,33 @@ opcode: CP_LOAD_STATE4 (30) (4 dwords)
 	</reg64>
 </domain>
 
+<domain name="CP_ME_INIT" width="32">
+	<doc>
+		Feature/ordinal 1 of CP_ME_INIT.
+	</doc>
+	<reg32 offset="0" name="0">
+		<doc>Select whether multiple hardware contexts can run at once or are serialized</doc>
+		<bitfield name="MAX_CONTEXT" pos="0" type="boolean"/>
+		<doc>Enable register protection mode</doc>
+		<bitfield name="ERROR_DETECTION_CONTROL" pos="1" type="boolean"/>
+		<doc>Header dump information, reserved</doc>
+		<bitfield name="HEADER_DUMP" pos="2" type="boolean"/>
+		<doc>Default Reset states enabled for PFP and ME</doc>
+		<bitfield name="DEFAULT_RESET_STATE" pos="3" type="boolean"/>
+		<doc>Drawcall filter range</doc>
+		<bitfield name="DRAWCALL_FILTER_RANGE" pos="4" type="boolean"/>
+		<doc>Ucode workaround masks</doc>
+		<bitfield name="UCODE_WORKAROUND_MASK" pos="5" type="boolean"/>
+		<doc>Disable the save/restore of performance counters across preemption.</doc>
+		<bitfield name="OPERATION_MODE_MASK" pos="6" type="boolean"/>
+		<doc>Register initialization list</doc>
+		<bitfield name="REGISTER_INIT_LIST" pos="7" type="boolean"/>
+		<doc>Register initialization list with spinlock</doc>
+		<bitfield name="REGISTER_INIT_LIST_WITH_SPINLOCK" pos="8" type="boolean"/>
+		<doc>Disable DMS</doc>
+		<bitfield name="DMS_DISABLE" pos="11" type="boolean"/>
+	</reg32>
+</domain>
+
 </database>
 

-- 
2.56.1

