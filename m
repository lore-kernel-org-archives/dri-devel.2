Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063E2606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KHDx5kDh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AB6610EBC5;
	Wed,  9 Dec 2026 02:11:43 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28A5010EBC5
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 02:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oy
 0Io6ljDm07bvsfEIz+bsijNwNqQSI/HXNVv2uj78Y=; b=KHDx5kDhtKrLvJccsq
 jluC3fimOpaLuPOzIw0hO6N6WjMGLMzlAh/xZqPF0PtdVoczRoUhuR6qpghd7JbF
 +IlkD/wPWyLC7cgnLnj0zhOyeO+DfV0/eTAE1+s7inZEpufhvywwioiWNpKKH6XP
 99PQz7oSbFdqn9VwnE0UCXPeE=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wD3v9TBuBhrkKaNNA--.21185S2; 
 Wed, 09 Dec 2026 10:11:14 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Alain Volmat <alain.volmat@foss.st.com>,
 Raphael Gallais-Pou <rgallaispou@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5] drm/sti: avoid overflow and divide-by-zero in HQVDP scaling
Date: Wed,  9 Dec 2026 10:11:11 +0800
Message-ID: <20261209021111.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v9TBuBhrkKaNNA--.21185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kAr17Ww1UJF4kKw1rWFg_yoW5Kr1fpF
 s8CF4UCrZ5AF12y3s3Aa1xu3W5Ga1Sqay5uFy7uayxXw1SqFWvqrsxKrWaqFn7ArWFg34F
 qFn8KFs8uryjvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEfOz7UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QM-fWsYuMMOIwAA3J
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sti_hqvdp_check_hw_scaling() computes

	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
	lfw /= max(src_w, dst_w) * mode->clock / 1000;
	inv_zy = DIV_ROUND_UP(src_h, dst_h);
	return inv_zy <= lfw;

All the operands are int, so the divisor is evaluated in 32-bit signed
arithmetic.  src_w/src_h and dst_w/dst_h come from the atomic plane
state, this helper runs before the MAX_WIDTH/MIN_WIDTH validation, and
drm_atomic_plane_check() only bounds the sizes from above.  A commit can
therefore reach this function with

  - dst_h == 0, which divides by zero in DIV_ROUND_UP();
  - a width of zero or less, which makes max(src_w, dst_w) zero;
  - a product of max(src_w, dst_w) and mode->clock above INT_MAX, which
    is undefined behaviour and wraps to a zero divisor when it lands in
    (-1000, 1000), as 2^30 * 148500 does.

Reject non-positive sizes up front, compute the divisor in 64-bit
arithmetic while keeping the original /1000 truncation, and compare
inv_zy <= budget / width_load as a multiplication protected by
check_mul_overflow(), so the function neither divides nor overflows.

Fixes: 4fdbc678fe4d ("drm: sti: add HQVDP plane")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20261206031426.18-1-shxzhaosr@163.com/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v5:
 - Drop the zero divisor test: a zero width_load means an unlimited LFW
   and correctly passes, as pointed out by Sashiko and confirmed in
   review.  The multiplication comparison needs no protection against a
   zero divisor.
 - Keep the original /1000 truncation so that every input that did not
   overflow before is accepted or rejected exactly as before.
 - Guard the multiplication with check_mul_overflow() instead of relying
   on an upper bound of width_load, which is about 2^52 and can overflow
   u64 when multiplied by inv_zy.

 drivers/gpu/drm/sti/sti_hqvdp.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hqvdp.c
index 360d213..ea9fb9a 100644
--- a/drivers/gpu/drm/sti/sti_hqvdp.c
+++ b/drivers/gpu/drm/sti/sti_hqvdp.c
@@ -11,6 +11,7 @@
 #include <linux/io.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/reset.h>
 #include <linux/seq_file.h>
 
@@ -737,15 +738,28 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hqvdp *hqvdp,
 				       int src_w, int src_h,
 				       int dst_w, int dst_h)
 {
-	unsigned long lfw;
+	u64 budget, width_load, scaled;
 	unsigned int inv_zy;
 
-	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
-	lfw /= max(src_w, dst_w) * mode->clock / 1000;
+	if (src_w <= 0 || dst_w <= 0 || dst_h <= 0)
+		return false;
+
+	/*
+	 * The original int expression max(src_w, dst_w) * mode->clock can
+	 * overflow (undefined behaviour) for a huge crtc_w and wrap to a zero
+	 * divisor.  Keep the same "/ 1000" truncation, but in 64 bits, and
+	 * compare by multiplication so no division by width_load is needed.
+	 * A zero width_load means an unlimited LFW, which correctly passes.
+	 */
+	width_load = div_u64(mul_u32_u32(max(src_w, dst_w), mode->clock), 1000);
+	budget = (u64)mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
 
 	inv_zy = DIV_ROUND_UP(src_h, dst_h);
 
-	return inv_zy <= lfw;
+	if (check_mul_overflow((u64)inv_zy, width_load, &scaled))
+		return false;
+
+	return scaled <= budget;
 }
 
 /**
-- 
2.53.0

