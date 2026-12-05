Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBBC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HSxCQ43d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6340510FBEE;
	Tue,  8 Dec 2026 15:43:55 +0000 (UTC)
X-Greylist: delayed 312 seconds by postgrey-1.36 at gabe;
 Sat, 05 Dec 2026 02:23:32 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FD0B10E097
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 02:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kh
 TcOaW3mVrksg6kqn9/Z3+BY/1TpTFzsIP9raWn0gY=; b=HSxCQ43doQLboYxwQd
 vEDy+L2yB1xbfL00RM5kAqF5Bod9GKDYcGQSTIiuNQe1VoYCEfBwiLAtwiWIVylO
 5C8B51RijPyWjsZVN9aHqdwRwRtyUaMd+dfn/+HUSYKzBxI/g2o7V7zRgClUCwF5
 LBh23N5SbF41DWOyz3iswLY3M=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wC3LqIGdRNrF+XIMA--.455S2;
 Sat, 05 Dec 2026 10:20:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Sandy Huang <hjc@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/rockchip: avoid division by zero in the scaler factor
 helpers
Date: Sat,  5 Dec 2026 10:20:53 +0800
Message-ID: <20261205022053.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wC3LqIGdRNrF+XIMA--.455S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWxZF1fXr4rGry8Jw15twb_yoW8CrWrpw
 s7CrWYyrWqkFWjvwsrXwn3ZrW5C3Z2kayakFnrAwnIgF1IqwsFgFW3Ka4FgrsIqF129F45
 ArZ0q34DCF42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMWlvbUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7Qf9PGsTdQfL1AAA3+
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

scl_cal_scale2() is called unconditionally on the non-ext VOP path
(including when src == dst) and scl_cal_scale() on the scale-up/-down
path, both dividing by (dst - 1) where dst is the plane destination
size.  Two reachable cases hit a zero divisor:

 - dst == 1 is a legal one-pixel destination, so (dst - 1) is 0.  This
   is the extreme down-scale; saturate to 0xffff, the maximum 16-bit
   factor, like vop2_scale_factor() does for dst < 2.

 - scl_cal_scale2() also runs when src == dst.  The original formula then
   evaluates to 1 << 12, the fixed-point 1.0 factor for this register
   (scl_vop_cal_scale() uses 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT as the
   no-scale default).  Return that value explicitly so a 1x1 plane no
   longer computes 0 / 0.

Note the VOP2 driver encodes 1:1 differently (scale factor 0 together
with a separate SCALE_NONE mode register), so its "return 0" for
src == dst is not the value to use here; the non-ext VOP has no such mode
register and represents 1:1 with 1 << 12.

Fixes: 4c156c21c794 ("drm/rockchip: vop: support plane scale")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
index f04c973..785d28b 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
@@ -355,11 +355,17 @@ enum vop_pol {
 
 static inline uint16_t scl_cal_scale(int src, int dst, int shift)
 {
+	if (dst < 2)
+		return 0xffff;
 	return ((src * 2 - 3) << (shift - 1)) / (dst - 1);
 }
 
 static inline uint16_t scl_cal_scale2(int src, int dst)
 {
+	if (src == dst)
+		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
+	if (dst < 2)
+		return 0xffff;
 	return ((src - 1) << 12) / (dst - 1);
 }
 
-- 
2.53.0

