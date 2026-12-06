Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2267606A686
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GyBKasN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79D9910FC41;
	Tue,  8 Dec 2026 15:44:27 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4232A10E188
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Y8
 zeArnkAUZsrCRT45P1mGCu/rD+/eCU6ct7oGw3BqA=; b=GyBKasN/eAyRtC9ebr
 oPeDjOgIjwskYYkUNnOWDTUG8KXTBv9YBWxqwBnOpgSs8Kx1vUxmuPsdDipiGxUq
 zN3XSMkJczDsWhK/nch7JY0anl7xGedcOzgMqi2Jx7wZSi8VnvEUmvYoE0ZprXvf
 dMy6J/It6BUo8rzA573Krz9EM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgBnvQ5U6xRrqa9WJg--.38909S2;
 Sun, 06 Dec 2026 12:57:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/msm/dpu: avoid division by zero in plane bandwidth calc
Date: Sun,  6 Dec 2026 12:57:55 +0800
Message-ID: <20261206045756.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206042720.42-1-shxzhaosr@163.com>
References: <20261206042720.42-1-shxzhaosr@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgBnvQ5U6xRrqa9WJg--.38909S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1UuFW8GFWDtF4UKFW5GFg_yoW5Aw1fpr
 WxZFnxAw1DAayfAa48CF4Y9a1fua1I9FWDWrWqkr92ya4rt34rtF4YyFZIgFyjyrsFkw1U
 ta4DAFn8CF4Yq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNsjbUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RbvLmsU61Zu3wAA3J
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

_dpu_plane_calc_bw() derives three vertical blanking intervals:

	vbp = mode->vtotal - mode->vsync_end;
	vpw = mode->vsync_end - mode->vsync_start;
	vfp = mode->vsync_start - mode->vdisplay;

and divides by one of them:

	hw_latency_lines = catalog->perf->min_prefill_lines;
	plane_prefill_bw = plane_bw * hw_latency_lines;

	if ((vbp+vpw) > hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw));
	else if ((vbp+vpw+vfp) < hw_latency_lines)
		do_div(plane_prefill_bw, (vbp+vpw+vfp));
	else
		do_div(plane_prefill_bw, hw_latency_lines);

Two divisors can be zero.

First, drm_mode_validate_basic() only checks that vsync_start >= vdisplay,
vsync_end >= vsync_start and vtotal >= vsync_end, so it accepts a mode
where all four are equal.  vbp+vpw+vfp is then 0 and, as long as
0 < min_prefill_lines, the second branch divides by zero.  Such a mode can
be supplied through an atomic commit with a crafted mode blob, or through
the legacy SETCRTC ioctl; dpu_crtc_mode_valid() only rejects modes that
are too large.

Second, sc8280xp_perf_data is the only catalog that leaves
min_prefill_lines unset.  On that platform hw_latency_lines is 0, so the
else branch divides by zero whenever vbp+vpw is 0 as well, and normal
modes merely compute a prefill bandwidth of 0.

Skip the zero-blanking case so it falls back to hw_latency_lines, and
return plane_bw directly when min_prefill_lines is unset, since there is
no prefill latency budget to scale against on such catalogs.

Fixes: 0c3d3cc93811 ("drm/msm/dpu: consider vertical front porch in the prefill bw calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Also handle min_prefill_lines == 0.  sc8280xp leaves it unset, so the
   previous version still divided by zero in the else branch there, as
   pointed out by Sashiko.  Return plane_bw early in that case instead of
   scaling the prefill bandwidth against a zero budget.

 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index 1a471cd..eef8826 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -142,11 +142,17 @@ static u64 _dpu_plane_calc_bw(const struct dpu_mdss_cfg *catalog,
 
 	plane_bw = plane_bit_rate * scale_factor;
 
+	/* Some catalogs (e.g. sc8280xp) leave min_prefill_lines unset; there is
+	 * then no prefill latency budget to scale against.
+	 */
+	if (!hw_latency_lines)
+		return plane_bw;
+
 	plane_prefill_bw = plane_bw * hw_latency_lines;
 
 	if ((vbp+vpw) > hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw));
-	else if ((vbp+vpw+vfp) < hw_latency_lines)
+	else if ((vbp+vpw+vfp) && (vbp+vpw+vfp) < hw_latency_lines)
 		do_div(plane_prefill_bw, (vbp+vpw+vfp));
 	else
 		do_div(plane_prefill_bw, hw_latency_lines);
-- 
2.53.0

