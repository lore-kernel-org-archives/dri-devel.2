Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C57606FC81
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOhk2irs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3957F10F714;
	Tue, 29 Dec 2026 16:22:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E6A710EBC3;
 Tue, 29 Dec 2026 16:22:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 696116118B;
 Tue, 29 Dec 2026 16:22:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798561356;
 b=TKCBgy40R2EsB8YMs0ZVQils1wpCInyZrFIEjaMR4igRS6XSNxIGcx6wIBNuEJBpvftQ
 c+CuJm8n7Oy9C3y/e7Czz8TnKCYPfcKiPiKlVYvlof/2VzD+6onVhmOK9LLpY05h2q8e1
 YWU6daeuvVtzFL4L21IZsIkeg1VugxyWIzjoI7K1KXNYk0pbeMW0lhsY0xMkF3cHXGvSn
 tNYzChWMcXdmcJXBG1tP01HSLBgxTtqxLnXQNb0pu+n9h3b1BVxOus4MPgms0g2ukFG25
 IeLsZVgNn/zC3TaBwFbLgHr8YpeYJfWsEKC/+hqM1xGPtZjeLzS7jmwleGTgTyMdIrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798561356;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mUrwlASlN429eAi4ZGcUxVyrXvupp7/Nwuo8ZYUiroU=;
 b=jxuwD5VywJJvT/lfqahXQL2ftTJjemRLL0xsjps2bR6s1ZOwNR2JA+l+c87IvI6ewh9d
 DoK8j1H795IHWi4yuOQmnR+Xw8zn4nbxaYOVbhsWIQNd5GVbPRnil2q/2f4WnbA3SfSUd
 W0ULd+RWlEjrWXDuRbfcI9Y+ompor3WTiRpDW8qkeKane/ODhLEyjNqs12Wvj5mygkROL
 lNHHKiz59aWC63QKjzzWzA/0y3j0GuG9oBUz49QWz/P2DVTQDpdyqjKQjKAY7bxNmqNHO
 1jL02zQwNo2jbsEYNGUcId31n+pYJh3+OH118/07OwU+dAZL1S2cKuLGK7reoTEgEaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 878421F00AEB;
 Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561356;
 bh=mUrwlASlN429eAi4ZGcUxVyrXvupp7/Nwuo8ZYUiroU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=cOhk2irsCD7kK1Gemge9qtWRM8GeJtxRIEpOrQxu//V0dm8SKRuEEmqkpBriaXJ/0
 9gufiUb8CejNtiyKKfobXvzNm5gyjuZGzT3ZE7ML2JNfkSYnlSarqVRFW66WrK/4Oq
 3xajIC5mJKMjhoD0Avytq3Ryz6RRSHPbA1SxXBQuO74IghKzJz442OfGANxzt8cKIu
 C7LeXHlS4JOKrqfWQmBeAh6loUb1FhSp55DMSsZ6/+3ISlpUDFpPknNRXf0YTkThRa
 QPZrqVHMRun2GITgIRue4iwcmIF38aWOHbXP4u9Uf1ioaIr8jkFikDp3rMrIdsHKwh
 Cxvo0dD4A6RoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 12AE35878C;
 Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jialin Yang <zeshimengxin71453@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 2/2] drm/msm/dpu: fix transposed PCC matrix in
 _dpu_crtc_get_pcc_coeff()
Date: Wed, 30 Dec 2026 00:22:35 +0800
Message-Id: <20261229-dpu-ctm-pcc-fix-v1-2-87a29ea6a672@gmail.com>
In-Reply-To: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
References: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561353; l=1841;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=KRdSLK0ImmA4opnxqVHwPffPROGuccKj9MR7gN7s2iM=;
 b=Rj4t2dr2LjDkK6VCujATm0m6j75CnIiaGjQGgPKjrn9Sq999zjit+fF1DT0yZpHYJLF/WF2r3
 G49qqOSDF6bAgCaby2aYhxNMbxWi6NlSceq4+jL0WhEjOJUH8dmT+Ib
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: zeshimengxin71453@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jialin Yang <zeshimengxin71453@gmail.com>

dpu_setup_dspp_pcc() writes cfg->r.{r,g,b} to PCC_RED_{R,G,B}_OFF,
cfg->g.{r,g,b} to PCC_GREEN_{R,G,B}_OFF, and cfg->b.{r,g,b} to
PCC_BLUE_{R,G,B}_OFF, so struct dpu_hw_pcc_cfg is row-major by output
channel.

_dpu_crtc_get_pcc_coeff() previously assigned the row-major DRM CTM
array into columns (cfg->g.r = matrix[1], cfg->b.r = matrix[2], and so
on), programming the transposed matrix into hardware. Assign each row
of ctm->matrix to the matching output channel row in cfg.

Fixes: 4259ff7ae509 ("drm/msm/dpu: add support for pcc color block in dpu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -806,15 +806,15 @@
 		return;
 
 	cfg->r.r = dpu_crtc_convert_s3_15(ctm->matrix[0]);
-	cfg->g.r = dpu_crtc_convert_s3_15(ctm->matrix[1]);
-	cfg->b.r = dpu_crtc_convert_s3_15(ctm->matrix[2]);
-
-	cfg->r.g = dpu_crtc_convert_s3_15(ctm->matrix[3]);
+	cfg->r.g = dpu_crtc_convert_s3_15(ctm->matrix[1]);
+	cfg->r.b = dpu_crtc_convert_s3_15(ctm->matrix[2]);
+
+	cfg->g.r = dpu_crtc_convert_s3_15(ctm->matrix[3]);
 	cfg->g.g = dpu_crtc_convert_s3_15(ctm->matrix[4]);
-	cfg->b.g = dpu_crtc_convert_s3_15(ctm->matrix[5]);
-
-	cfg->r.b = dpu_crtc_convert_s3_15(ctm->matrix[6]);
-	cfg->g.b = dpu_crtc_convert_s3_15(ctm->matrix[7]);
+	cfg->g.b = dpu_crtc_convert_s3_15(ctm->matrix[5]);
+
+	cfg->b.r = dpu_crtc_convert_s3_15(ctm->matrix[6]);
+	cfg->b.g = dpu_crtc_convert_s3_15(ctm->matrix[7]);
 	cfg->b.b = dpu_crtc_convert_s3_15(ctm->matrix[8]);
 }
 


