Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F76D606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrzV6hEP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC49610F4A1;
	Mon,  7 Dec 2026 16:37:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 612C810F4B9;
 Mon,  7 Dec 2026 16:37:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 69EBA61FEC;
 Mon,  7 Dec 2026 16:37:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65541F00A11;
 Mon,  7 Dec 2026 16:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796661440;
 bh=Z4DlQ7PX5NZmaFqV+Mc5PL5vW/DlO1YaI/LMJfHet7w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=BrzV6hEPm8/AySUA5s6T/WWJUreEdYA7Tws29E49XkO7vX9j1Xm8p7xElMZBnkAS2
 nG7MNFjewa8njToNvQSbbViWQvcdi0M00YCvJZwPyjnLgTBfzG8dvmQy6NhJENt+wm
 MqAHM7Z1VIuCFto5YIuB4FO2g0eAz2GFDj6qO1e74AqAfh4aiA2bs2GdEh+gngu9uj
 oW5gt4lP/KK6R+ML6dtDUXrrMLImtJf1S5yd8ITSnoBAGWnU4tCPFPIuns5z9/fUWx
 Z2MqmDJ5HIMJuHbkQpQXwLdSQvaygLVohDV4POCFpF5cCOatVpXoFl8aq1R2qfmJtE
 JvLPPi8YX261A==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:37:08 +0100
Subject: [PATCH 1/2] drm/msm/dp: clear flush mode before setting it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-psr-v1-1-e6381af51d34@oss.qualcomm.com>
References: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
In-Reply-To: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Paloma Arellano <quic_parellan@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661430; l=2228;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=OUpRuQ7LbwrS2uz5Dgwj1kuNuIUAWiec7k6htKuGqRk=;
 b=mpVLzzQqUq/B80c32iqCA6LEEgPJ5OBsR5Ms26+MevTYPmjpfEAMtOiDXp8vYSEn0vTzuWiFy
 pDz0HltTGtFCt9btf8zgWOVxrt+axSGNTmkBUzdOdlf1IeencmAiw3k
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

msm_dp_setup_peripheral_flush() ORs the selected flush mode into
REG_DP_MAINLINK_CTRL without clearing the FLUSH_MODE field first.

Clear the field before programming it, so each call sets exactly the
selected mode.

Fixes: 21497a463347 ("drm/msm/dp: enable SDP and SDE periph flush update")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 6 ++++--
 drivers/gpu/drm/msm/dp/dp_reg.h  | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 47647fdec9de..8f2cfc5b8b66 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -389,14 +389,16 @@ static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 static void msm_dp_setup_peripheral_flush(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
+	u32 val;
 
 	mainlink_ctrl = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
 
 	if (ctrl->hw_revision >= DP_HW_VERSION_1_2)
-		mainlink_ctrl |= DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE;
+		val = DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE;
 	else
-		mainlink_ctrl |= DP_MAINLINK_FLUSH_MODE_UPDATE_SDP;
+		val = DP_MAINLINK_FLUSH_MODE_UPDATE_SDP;
 
+	FIELD_MODIFY(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, &mainlink_ctrl, val);
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 265da58e064c..bd26d5586dbb 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -125,8 +125,8 @@
 #define DP_MAINLINK_CTRL_RESET			(0x00000002)
 #define DP_MAINLINK_CTRL_SW_BYPASS_SCRAMBLER	(0x00000010)
 #define DP_MAINLINK_CTRL_FLUSH_MODE_MASK	GENMASK(24, 23)
-#define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 1)
-#define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 3)
+#define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	(0x00000001)
+#define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	(0x00000003)
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
 
 #define REG_DP_STATE_CTRL			(0x00000004)

-- 
2.56.1

