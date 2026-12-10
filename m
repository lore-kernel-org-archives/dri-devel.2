Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F394B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8FmCH25
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F08410ED5D;
	Thu, 10 Dec 2026 17:46:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06ADF112D72;
 Thu, 10 Dec 2026 17:46:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E169B40B5B;
 Thu, 10 Dec 2026 17:46:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3261F00A04;
 Thu, 10 Dec 2026 17:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924806;
 bh=cjJX5JH8HRbFn9yiOqxa6E/xGF21xn6EU65Fm3DTcGs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=M8FmCH25CRMc9Y1vAx9hgTZL0gFFGxMzk4XGi8OyeIKarrnufaiPhPMPgxF2+WFUj
 DETxYx2OSZ32+xEY45UCbRh9VoiWWBmOxH+lMAuWHhgNmV+oIw24TN3cYdd3TmhFkG
 MW47yBdez1YGoX7zR6qdtQlbuvNlHoeOcifPTys6qto5GcUEU5nQUk7x0cE7aObEyh
 cxYw5GE973kMu6SOkEXkW45Tz8CFtDgu0uvqUaMqvOLH3FwVr0xmDCeWFkeYwJQkOS
 9zJz0jfbhwi+tE3/z4WHof8O2cUBxaKNib90CV9tm2ZLWGstnKqBLM/i7RoUbVzPYD
 kNOKcwmiM0CTQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:19 +0100
Subject: [PATCH v2 15/16] drm/msm/a6xx: Wire up IFPC on A690
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-a6xx_ifpc-v2-15-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=1470;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=hD3wBsBA5lzLL8rS4V4BY8wCKobI0YdFx6mooXn5HCg=;
 b=e1ncUJCdePuZqRRqnRmZAHsxY93EJK4DWVFUB3UtypmFmuWdJB2KcxXN8l1HZqKhQQuPatAAe
 TRivpZtxvReANq3BjVumL7dgYtx7KblXQbviBsClRsP4DnwjN9o6ZI6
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

A690 lies somewhere between A650 and A660 as far as features go.
Both of those families share a common set of IFPC tables. KGSL doesn't
enable it on A690, but that's mainly because support for that SKU was
only partially enabled.

Reuse these tables on A690 to enable IFPC. Keep this a separate commit
in case we need to revert it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 256eb5630804..3daef8483043 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -1437,7 +1437,8 @@ static const struct adreno_info a6xx_gpus[] = {
 		.gmem = SZ_4M,
 		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
 		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
-			ADRENO_QUIRK_HAS_HW_APRIV,
+			ADRENO_QUIRK_HAS_HW_APRIV |
+			ADRENO_QUIRK_IFPC,
 		.funcs = &a6xx_gpu_funcs,
 		.zapfw = "a690_zap.mdt",
 		.a6xx = &(const struct a6xx_info) {
@@ -1446,6 +1447,8 @@ static const struct adreno_info a6xx_gpus[] = {
 			.gbif_cx = a640_gbif,
 			.gmu_cgc_mode = 0x00020200,
 			.prim_fifo_threshold = 0x00800200,
+			.ifpc_reglist = &a650_ifpc_reglist,
+			.pwrup_reglist = &a650_pwrup_reglist,
 		},
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x07000200, 0x07000400),

-- 
2.56.1

