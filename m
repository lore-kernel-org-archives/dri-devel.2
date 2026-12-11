Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB84D606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ZN/QxNEP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59513113285;
	Fri, 11 Dec 2026 09:18:16 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1DD211326F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:18:09 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 709643306;
 Fri, 11 Dec 2026 17:18:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-fbdev@vger.kernel.org,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Helge Deller <deller@gmx.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] fbdev: s3c-fb: initialize the vsync waitqueue before
 requesting the IRQ
Date: Fri, 11 Dec 2026 17:18:03 +0800
Message-ID: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa264653bb203a1kunm92e5fca3cf78a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhlPVk0ZS0NCHkMZGB0YSFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=ZN/QxNEPzZAJ5sGeU1XDeILL8XL6zc9jyYJxtDd5pRH/YQsA9EubsiAJcn7+i71sILWkNB3gWjC+7wCDC4URw58GFc2gBjOpEFkka0olcC93pmNYfjmM2XLj22cGu4mc6TiWq0U8MJxEhL6L3gTSoLZVzjX5n7Ma/yCE9rEnXik=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=HGWvpOzdgIGkHPudLE1WPgPTdpKUvalEXFtig3oTYb8=;
 h=date:mime-version:subject:message-id:from;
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

s3c_fb_probe() requests the frame interrupt and only later, from
s3c_fb_probe_win(), initializes sfb->vsync_info.wait.  sfb is
kzalloc'ed, so a VSYNC interrupt that arrives between
devm_request_irq() and the first s3c_fb_probe_win() reaches
s3c_fb_irq() with an all-zero waitqueue and wake_up_interruptible()
walks a zeroed list head in __wake_up_common.

A display controller left running by the bootloader splash or a warm
reboot makes the interrupt pending when the IRQ is enabled.

Move init_waitqueue_head() to s3c_fb_probe() before the request and
drop the copy in s3c_fb_probe_win(); the waitqueue is per device, not
per window.

The crash seen when a pending interrupt is delivered during the window:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
 Read of size 8 at addr 0000000000000000 by task swapper/1/0
 Call Trace:
  <IRQ>
  __wake_up_common+0x62/0x110
  __wake_up+0x36/0x60
  s3c_fb_irq+0xbe/0xd0 [s3c_fb]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  </IRQ>

Fixes: efdc846d2f71 ("s3c-fb: add wait for VSYNC ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/video/fbdev/s3c-fb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP).  That kernel is
built with CONFIG_FB=n, so the run also loads a small module that
provides the fbdev core symbols used by the driver; the driver itself
is unmodified.  A platform stub with one window and a virtual VSYNC
IRQ plus kprobe_widen on devm_request_threaded_irq was used.  Before
the patch three runs reported "trying to register non-static key" and
then KASAN null-ptr-deref in __wake_up_common (stack s3c_fb_irq);
with the patch the same run delivered 143 interrupts in the window and
the probe registered window 0 with no splat.  Compile-tested before
and after with W=1 and default options, no new warnings; checkpatch
--strict clean.

diff --git a/drivers/video/fbdev/s3c-fb.c b/drivers/video/fbdev/s3c-fb.c
index fde78707d313..45958ee47c67 100644
--- a/drivers/video/fbdev/s3c-fb.c
+++ b/drivers/video/fbdev/s3c-fb.c
@@ -1180,8 +1180,6 @@ static int s3c_fb_probe_win(struct s3c_fb *sfb, unsigned int win_no,
 
 	dev_dbg(sfb->dev, "probing window %d, variant %p\n", win_no, variant);
 
-	init_waitqueue_head(&sfb->vsync_info.wait);
-
 	palette_size = variant->palette_sz * 4;
 
 	fbinfo = framebuffer_alloc(sizeof(struct s3c_fb_win) +
@@ -1419,6 +1417,8 @@ static int s3c_fb_probe(struct platform_device *pdev)
 		goto err_lcd_clk;
 	}
 
+	init_waitqueue_head(&sfb->vsync_info.wait);
+
 	ret = devm_request_irq(dev, sfb->irq_no, s3c_fb_irq,
 			  0, "s3c_fb", sfb);
 	if (ret)
-- 
2.43.0

