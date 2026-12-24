Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6C3606A326
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=h7gX5qGx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FA3D10EC0B;
	Thu, 24 Dec 2026 18:28:30 +0000 (UTC)
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch
 [185.70.43.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA23F10EC0B
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798136901; x=1798396101;
 bh=EfKTbCTUKhP2+0Vmic7bhGLYmcBi7LXw34/PbuLJtj8=;
 h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=h7gX5qGxJ726kOOjLSXpHXa6XAfhBXzw2Rj176ZXoUA4mcONh8JYQHC7iaHbs3S7v
 PydZUmSG9cHeBClj7jTZa/PtgxppOp3zc4vCOOz+WDYrcSAqKZG+lVmlIS8gIdcvUN
 oGk8K/FTSxdC4sxDfZypToiB9biJCi8JPwpHGhxHgXsENuonHJ8DbOe+w6Liy4evcD
 3SG5/GWXdoOH9+yxt37LeWPRz2Y0ei7pJYl63zVos5eAgYFORQC4oNZX9TG4+9NAyg
 pue85QqtlrIC3AAElGd1mHFLv+2G9uGuadmwFJiXFpIfsfVnFwv9GK0vVZ11qLPYjI
 kGYarT/M+HtpQ==
X-Pm-Submission-Id: 4jwHRl0YZ0z1DF7v
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:14 +0100
Subject: [PATCH v5 1/4] drm/msm/dpu: always reserve the DSPPs wired to the
 mixers of a CRTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every DSPP is hardwired to the output of one layer mixer. The DSPPs are
only reserved when CTM or GAMMA_LUT is set, and
_dpu_crtc_setup_cp_blocks() only programs reserved DSPPs. Nothing turns
off PCC and GC when a DSPP is released, so a CRTC without CTM and
GAMMA_LUT that gets a mixer whose DSPP was used before keeps applying
the old color correction, until the MDSS loses power or the DSPP is
programmed again.

This happens when a CRTC is disabled with color correction enabled and
its mixers are then used without it, while another CRTC keeps the MDSS
powered. If a CRTC drops CTM and GAMMA_LUT in a modeset, this is hidden
by mixers[].hw_dspp still pointing to the released DSPP, which the next
patch fixes.

Reserve the DSPP together with its mixer whenever the mixer has one, so
that every modeset programs it and disables PCC and GC if they are not
used. Mixers without a DSPP are still rejected if CTM or GAMMA_LUT is
set.

This also stops _dpu_rm_reserve_lms() from clearing the reservation of
DSPP_0, which may belong to another CRTC, when no DSPPs are requested.

Fixes: e47616df008b ("drm/msm/dpu: add support for color processing blocks in dpu driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/179812256487.2039800.15463528572196046351@oss.qualcomm.com
Assisted-by: LLM
Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
index 7e77d88f8..d905af876 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
@@ -301,7 +301,7 @@ static int _dpu_rm_reserve_cwb_mux_and_pingpongs(struct dpu_rm *rm,
  * @pp_idx: output parameter, index of pingpong block attached to the layer
  *      mixer in rm->pingpong_blks[].
  * @dspp_idx: output parameter, index of dspp block attached to the layer
- *      mixer in rm->dspp_blks[].
+ *      mixer in rm->dspp_blks[], or -1 if the mixer has none.
  * @topology:  selected topology for the display
  * Return: true if lm matches all requirements, false otherwise
  */
@@ -332,13 +332,11 @@ static bool _dpu_rm_check_lm_and_get_connected_blks(struct dpu_rm *rm,
 	}
 	*pp_idx = idx;
 
-	if (!topology->num_dspp)
-		return true;
-
+	/* The DSPP is wired to the mixer, so it always goes along with it */
 	idx = lm_cfg->dspp - DSPP_0;
 	if (idx < 0 || idx >= ARRAY_SIZE(rm->dspp_blks) || !rm->dspp_blks[idx]) {
-		DPU_ERROR("LM_%d, invalid DSPP_%d\n", lm_idx, idx);
-		return false;
+		*dspp_idx = -1;
+		return !topology->num_dspp;
 	}
 
 	if (reserved_by_other(global_state->dspp_to_crtc_id, idx, crtc_id)) {
@@ -358,7 +356,7 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 {
 	int lm_idx[MAX_BLOCKS];
 	int pp_idx[MAX_BLOCKS];
-	int dspp_idx[MAX_BLOCKS] = {0};
+	int dspp_idx[MAX_BLOCKS];
 	int i, lm_count = 0;
 
 	if (!topology->num_lm) {
@@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 	for (i = 0; i < lm_count; i++) {
 		global_state->mixer_to_crtc_id[lm_idx[i]] = crtc_id;
 		global_state->pingpong_to_crtc_id[pp_idx[i]] = crtc_id;
-		global_state->dspp_to_crtc_id[dspp_idx[i]] =
-			topology->num_dspp ? crtc_id : 0;
+		if (dspp_idx[i] >= 0)
+			global_state->dspp_to_crtc_id[dspp_idx[i]] = crtc_id;
 
 		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
 					 pp_idx[i] + PINGPONG_0);

-- 
2.53.0

