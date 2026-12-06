Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E1A606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGYGn/TV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A4A10FBF8;
	Tue,  8 Dec 2026 15:44:01 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AE5910E082
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nz
 BG3xhEuZCa50/IVJE8EH/znD5OLmb1+pK3S2+S+1U=; b=aGYGn/TVvYRXUsp4Aw
 D56P9MWGr4uxVIYYaQiQxL6xsdq9FTeSbwO87lQ9q5t88rmKqqoMYQ1g3SUdcw43
 agVpVgyxs6MSl3veHDBkXjojdxFdvS3fwF4/l0Ha+PrS/UL4qPPapyFbsKS8oOlo
 Kk83QDfVZ9HIHquG/XkJ49Vqw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp4 (Coremail) with SMTP id PygvCgC3InQp5BRr0jfQKA--.54622S2;
 Sun, 06 Dec 2026 12:27:22 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/msm/dpu: avoid division by zero in plane bandwidth calc
Date: Sun,  6 Dec 2026 12:27:20 +0800
Message-ID: <20261206042720.42-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgC3InQp5BRr0jfQKA--.54622S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr43KrW7tF1UCw13uFykKrg_yoW8CrWfpr
 W7AF1rA34DJayava48GF4Y9Fy3ua1I9ayIgr9Fkwn3ta4rt345XF4jyF9agrWUZa9xGw17
 tasxAFn0yF4SvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMzuAUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QojYWsU5Cp5EwAA3+
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_dpu_plane_calc_bw() divides by the vertical blanking total:

	vbp = mode->vtotal - mode->vsync_end;
	vpw = mode->vsync_end - mode->vsync_start;
	vfp = mode->vsync_start - mode->vdisplay;

	if ((vbp+vpw) > hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw));
	else if ((vbp+vpw+vfp) < hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw+vfp));

drm_mode_validate_basic() only checks that vsync_start >= vdisplay,
vsync_end >= vsync_start and vtotal >= vsync_end, so it accepts a mode
where all four are equal.  vbp+vpw+vfp is then 0 and, since
0 < min_prefill_lines, the second branch divides by zero (dpu_crtc
mode_valid only rejects modes that are too large).  Such a mode can be
supplied through an atomic commit with a crafted mode blob, or through
the legacy SETCRTC ioctl, which also calls drm_mode_validate_driver().

Skip the zero case so it falls back to hw_latency_lines.

Fixes: 0c3d3cc93811 ("drm/msm/dpu: consider vertical front porch in the prefill bw calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index 1a471cd..7a8032e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -146,7 +146,7 @@ static u64 _dpu_plane_calc_bw(const struct dpu_mdss_cfg *catalog,
 
 	if ((vbp+vpw) > hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw));
-	else if ((vbp+vpw+vfp) < hw_latency_lines)
+	else if ((vbp+vpw+vfp) && (vbp+vpw+vfp) < hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw+vfp));
 	else
 		do_div(plane_prefill_bw, hw_latency_lines);
-- 
2.53.0

