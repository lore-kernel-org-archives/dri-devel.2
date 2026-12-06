Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50425606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LohHmYtN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 588A410FBF9;
	Tue,  8 Dec 2026 15:44:06 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A0D110E0C7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Am
 czDJdEb6kkoeeztIB1n3k1t6LFMU/eOKig7PGLv+Y=; b=LohHmYtNHFlp5mZ5o+
 XfA4Ih6L3cb8O0A3UmFldENoDQk7NtKFJay/lHSOUwgi+9iwc+QnqQa8sHtA3Osi
 IgCyUUXMHFU+0HKhQZIMtyNbizSmsYsX3zZs0caFDTJjSDf54Fdc3pbE5Q5RpGoe
 QIs4OBQVsEmUmnzhjF28MAvzw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgBXzBsT0xRrkmFKJg--.38835S2;
 Sun, 06 Dec 2026 11:14:28 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Alain Volmat <alain.volmat@foss.st.com>,
 Raphael Gallais-Pou <rgallaispou@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/sti: guard against zero sizes in HQVDP scaling check
Date: Sun,  6 Dec 2026 11:14:26 +0800
Message-ID: <20261206031426.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgBXzBsT0xRrkmFKJg--.38835S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4rCr1ktr15ur1fWr15Arb_yoW8GFy7pr
 ZxJr4a9rWfA3WjyryxA3WxZa4agayIq3yjgryDuanIvr1rJFWUXrnIg3yaqr97JFWrG3yr
 tFn3KFsxuryYyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pND7sUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hTZGGsU0xTspwAA3I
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

sti_hqvdp_check_hw_scaling() computes

	lfw /= max(src_w, dst_w) * mode->clock / 1000;
	inv_zy = DIV_ROUND_UP(src_h, dst_h);

src_w/src_h and dst_w/dst_h come from the atomic plane state (crtc_w/crtc_h
and src_w/src_h, the latter shifted down from 16.16).  dst_w/dst_h are
clamped to [0, ...] and src_* can be 0, and this helper is called before
the MIN_WIDTH/MIN_HEIGHT size validation.  A zero max(src_w, dst_w), a
mode clock below 1000, or a zero dst_h therefore divides by zero.

Return false (which makes the caller reject the mode) when any of those
denominators would be zero.

Fixes: 4fdbc678fe4d ("drm: sti: add HQVDP plane")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/sti/sti_hqvdp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hqvdp.c
index 360d213..ad07ad0 100644
--- a/drivers/gpu/drm/sti/sti_hqvdp.c
+++ b/drivers/gpu/drm/sti/sti_hqvdp.c
@@ -741,8 +741,12 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hqvdp *hqvdp,
 	unsigned int inv_zy;
 
 	lfw = mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
+	if (!max(src_w, dst_w) || mode->clock < 1000)
+		return false;
 	lfw /= max(src_w, dst_w) * mode->clock / 1000;
 
+	if (!dst_h)
+		return false;
 	inv_zy = DIV_ROUND_UP(src_h, dst_h);
 
 	return inv_zy <= lfw;
-- 
2.53.0

