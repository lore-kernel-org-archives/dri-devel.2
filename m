Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6E5606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gqfiFnY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C370E10FC12;
	Tue,  8 Dec 2026 15:44:11 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1854310E378
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ml
 TIqMXYwOP9/c8927Ils8X2K5q7k827BRbann/4mSc=; b=gqfiFnY/Upqmziatm4
 WsQBUFaaDKF4IGC6j1CSX6K049A0H0Cnyz3OGX5jBIWZEnVk/6gz71J3YktPf+mF
 FBzKCmpKl6ScFcZhb7hMW+xpjBi/CNcHLCXHjMQSGPmZK4dudJDvWm10edNIBaTo
 af5jfJkezXD1cwfvBK6BLfMEM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgAXQTX20hRr2LwiKQ--.59141S2;
 Sun, 06 Dec 2026 11:13:59 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/omapdrm: avoid zero output height for interlaced planes
Date: Sun,  6 Dec 2026 11:13:58 +0800
Message-ID: <20261206031358.80-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgAXQTX20hRr2LwiKQ--.59141S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW8Cw45KFy3Ar17ZrWrZrb_yoW8XrWfpF
 Wjka1Du3ZrGF4IqrW7Z3ZYya45uwn3AayFgr17Cws7u3W5Z39xArWUJa9xZFykur4fKr4x
 XFsrt3sxZF1Skw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_FApDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RfREGsU0vfnUwAA3V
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

For an interlaced manager dispc_ovl_setup_common() halves out_height:

	if (ilace) {
		...
		out_height /= 2;
	}

A one-pixel tall destination (crtc_h == 1) is accepted by the atomic
check but halves to 0, and dispc_ovl_calc_scaling() then divides by
out_height:

	decim_y = DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxvdownscale);

raising a divide error.  The earlier
`out_height == 0 ? height : out_height` sanitizer runs before the halving,
so it does not help.

Keep out_height at least 1 after the interlaced halving.

The interlace halving predates at least
commit 0c6921de3710 ("OMAPDSS: DISPC: pass pclk & lclk to calc_scaling")
and likely further; the true origin could not be determined at reasonable
cost, so this carries no Fixes: tag.

Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/omapdrm/dss/dispc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdrm/dss/dispc.c
index 2a23b4c..a5cf867 100644
--- a/drivers/gpu/drm/omapdrm/dss/dispc.c
+++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
@@ -2624,6 +2624,9 @@ static int dispc_ovl_setup_common(struct dispc_device *dispc,
 				in_height /= 2;
 			pos_y /= 2;
 			out_height /= 2;
+			/* a 1-pixel tall interlaced plane halves to 0 */
+			if (!out_height)
+				out_height = 1;
 
 			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
 				in_height, pos_y, out_height);
-- 
2.53.0

