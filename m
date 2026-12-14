Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85FA606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M/NixuL2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5685210E0D5;
	Mon, 14 Dec 2026 13:24:51 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E981F10E0D5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2w
 38kAFQMsW30DOS+FCnkx9ZDzf1dm4zTV0TwKo2wHw=; b=M/NixuL2AxHaU+5r5h
 7rKr6WNpDvowdYvf/ZqePNggypHn3zE+n3AdyyyIZ4spDDknfR92W77++uGWiIWq
 B2aC11CkFW3NiAf6RFKfxu+CdsLFKfLcdfY0g3ogS0LrfswK4P4z+hJVhCw6yEsB
 OVt0IdzxtI4BU2cNSmI1Bzyq8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wAH9DUT7h9rfxmYOw--.51904S2; 
 Mon, 14 Dec 2026 21:24:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Kristoffer Ericson <kristoffer.ericson@gmail.com>,
 Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] fbdev: s1d13xxxfb: clear freed regs_save and disp_save
 pointers on resume
Date: Mon, 14 Dec 2026 21:24:35 +0800
Message-ID: <20261214132435.227801-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wAH9DUT7h9rfxmYOw--.51904S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr45GF4DXrW8try3JFyUtrb_yoW8WryxpF
 sYgF9xtr15Gr4xGrnrAw1xAF1rJa4rtFWYkrW2yws5W343CF48urWkWa45Wr98JFWkWrWU
 KFZF9ay5Gay5uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jEv3nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RRjs2sf7hQIXAAA3z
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

In s1d13xxxfb_resume(), s1dfb->regs_save and s1dfb->disp_save are freed
with kfree(), leaving dangling pointers on struct s1d13xxxfb_par.

On a second suspend/resume cycle, s1d13xxxfb_suspend() skips allocating
s1dfb->regs_save because the pointer is still non-NULL, copies register
state into freed memory with memcpy_fromio(), and s1d13xxxfb_resume()
then double-frees s1dfb->regs_save. Clear both pointers to NULL right
after kfree() (clearing disp_save as well for symmetry even though its
allocation path is currently #if 0'd out).

Compile-tested only on x86_64.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/video/fbdev/s1d13xxxfb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/video/fbdev/s1d13xxxfb.c b/drivers/video/fbdev/s1d13xxxfb.c
index ab09790d6268..554b50658ff2 100644
--- a/drivers/video/fbdev/s1d13xxxfb.c
+++ b/drivers/video/fbdev/s1d13xxxfb.c
@@ -979,12 +979,14 @@ static int s1d13xxxfb_resume(struct platform_device *dev)
 		/* will write RO regs, *should* get away with it :) */
 		memcpy_toio(s1dfb->regs, s1dfb->regs_save, info->fix.mmio_len);
 		kfree(s1dfb->regs_save);
+		s1dfb->regs_save = NULL;
 	}
 
 	if (s1dfb->disp_save) {
 		memcpy_toio(info->screen_base, s1dfb->disp_save,
 				info->fix.smem_len);
 		kfree(s1dfb->disp_save);	/* XXX kmalloc()'d when? */
+		s1dfb->disp_save = NULL;
 	}
 
 	if ((s1dfb->display & 0x01) != 0)
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

