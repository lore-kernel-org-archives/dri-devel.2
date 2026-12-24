Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50675606A326
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=aqOH84JS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE43810F365;
	Thu, 24 Dec 2026 18:28:42 +0000 (UTC)
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch
 [79.135.106.111])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1784D10F350;
 Thu, 24 Dec 2026 18:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798136903; x=1798396103;
 bh=mGmj/MOUMg3lwBmjTRjNbFNs5fbW1U1E/u2kCHyvFEk=;
 h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=aqOH84JSTcsHV0Wm19kblp7a47GYkvF1U7Z6qTYypP7wNnE+agfQcamLSN/IvmQdj
 ScAogonfdGHzPtjY1u6lbwFwpqnjQzLLQnXG7UBmvYYd1gtUWD9++ovP7wLUjdsYK+
 0OrSprIueZGXy0CadVg6zOtrBrV0iD5vUkC95jLaGnCm8jsKBbjN+f6UdS6q0Td8NF
 l7ZZ9cC8xBZ0LBvr7G9En14enhfqFlqacdlLFYauo1QKuJPjUsyXjqxr4k0Vi8bSu7
 37Gt+Wj0emgwk3T41sd34UNjl1Aeq4FOcjCy6sIG1KKy9bjKmA8WlQTa441YmO4nI4
 4mDrSEsNDNGqA==
X-Pm-Submission-Id: 4jwHRm2Wnrz1DDL5
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:15 +0100
Subject: [PATCH v5 2/4] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-2-986dfb46f037@softbase.tech>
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

dpu_crtc_assign_resources() fills cstate->mixers[] with the blocks
reserved for the CRTC, but it never clears entries it does not fill.
As the CRTC state is duplicated with kmemdup(), a modeset that moves a
CRTC to mixers without DSPPs leaves mixers[i].hw_dspp pointing to the
released DSPPs, and a modeset that reduces the number of mixers leaves
stale entries behind num_mixers. Before the previous patch, dropping
both CTM and GAMMA_LUT in a modeset was enough to release the DSPPs.

_dpu_crtc_setup_cp_blocks() then keeps programming and flushing these
DSPPs on later modesets and color management changes, although they
may be reserved by another CRTC by then.

The code this was moved from cleared the array first and set hw_dspp
to NULL for mixers without a DSPP. Restore that by clearing the mixers
before filling them with the newly reserved blocks.

Fixes: 17666e764f38 ("drm/msm/dpu: fill CRTC resources in dpu_crtc.c")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..0860f7bd8 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1461,6 +1461,7 @@ static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 		return ret;
 
 	cstate = to_dpu_crtc_state(crtc_state);
+	memset(cstate->mixers, 0, sizeof(cstate->mixers));
 
 	num_ctl = dpu_rm_get_assigned_resources(&dpu_kms->rm, global_state,
 						crtc_state->crtc,

-- 
2.53.0

