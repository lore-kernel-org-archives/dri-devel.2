Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F5F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:26 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 613DD10E911;
	Sat,  5 Dec 2026 17:50:21 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 708BE10E911
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 17:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=FSqT1XyRMFosB6uvRzp3rUWpu306D50UXl
 BLg9qL9h0=; b=gIqp6WstQamDLm4h2VBbXntAcD1tO19vKKRJudod/hHsA+HFGD
 VqI8I/Dn5kUGyIIsHe7UtzGTp9LASoAlPOasN66c86kBR71Yzr4BdZaMQrMj0gcd
 SyBPtOm0wXFzePpnHtxrpwlx7zbrcZbbDE3VwO5wbF7lolQIAKFqcFXVA=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
 by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id
 BrQMCkAmSwHRThRrUUOVAg--.11045S3; 
 Sun, 06 Dec 2026 01:50:11 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bernie Thompson <bernie@plugable.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v4 1/2] fbdev: udlfb: fix shadow buffer handling when the
 framebuffer grows
Date: Sun,  6 Dec 2026 01:50:08 +0800
Message-Id: <20261205175009.9119-2-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205175009.9119-1-25031212351@stu.xidian.edu.cn>
References: <20261205175009.9119-1-25031212351@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BrQMCkAmSwHRThRrUUOVAg--.11045S3
X-Coremail-Antispam: 1UD129KBjvJXoWxAFW8GF1DCr45ZF4xWw4Uurg_yoWrtr1xpr
 W5Kay5trs8JrWxWF4qka1rXF4Yya1kWFyfKrZrK34fC343XF1Y9ryxCry29r18ArZ7ZF1j
 vrWY9F18C3W5J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUQvb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
 1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
 xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
 jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YV
 CY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GwCF04k20xvY
 0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I
 0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAI
 cVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcV
 CF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIE
 c7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jSWlkUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUSD2sUKNsOQwABsZ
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dlfb_realloc_framebuffer() grows the virtual framebuffer when a larger
video mode is set, but keeps the previous, smaller shadow buffer when
shadowing is disabled at runtime or when the allocation of a new one
fails. dlfb_render_hline() then compares lines of the larger
framebuffer against that buffer and reads beyond its end.

Replace the shadow buffer even when no new one could be allocated, and
publish the framebuffers together with their line length under
dlfb->render_mutex, which already serializes damage rendering. The
replaced shadow buffer is only used by that rendering and can be freed
directly afterwards.

info->var can describe the new mode before dlfb_ops_set_par() installs
the matching framebuffer, so also reject damage requests that do not fit
the framebuffer that is installed right now.

Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v4:
  - Publish the buffers and the line length under the existing
    dlfb->render_mutex only; drop the local geometry snapshots.

Changes in v3:
  - Publish the new buffers under dlfb->render_mutex and free the
    stale shadow buffer directly instead of deferring it.
  - Validate damage requests against the installed framebuffer.

 drivers/video/fbdev/udlfb.c | 44 ++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/drivers/video/fbdev/udlfb.c b/drivers/video/fbdev/udlfb.c
index 8b7b4bdac4fb..30d711884ce5 100644
--- a/drivers/video/fbdev/udlfb.c
+++ b/drivers/video/fbdev/udlfb.c
@@ -639,9 +639,17 @@ static int dlfb_handle_damage(struct dlfb_data *dlfb, int x, int y, int width, i
 	width = DL_ALIGN_UP(width + (x-aligned_x), sizeof(unsigned long));
 	x = aligned_x;
 
+	/*
+	 * info->var can describe the new mode before dlfb_ops_set_par()
+	 * installs the matching framebuffer; never render past the
+	 * framebuffer that is installed right now.
+	 */
 	if ((width <= 0) ||
 	    (x + width > dlfb->info->var.xres) ||
-	    (y + height > dlfb->info->var.yres)) {
+	    (y + height > dlfb->info->var.yres) ||
+	    (height > 0 &&
+	     ((u64)y + height - 1) * dlfb->info->fix.line_length +
+	     (u64)(x + width) * BPP > dlfb->info->fix.smem_len)) {
 		ret = -EINVAL;
 		goto unlock_ret;
 	}
@@ -1085,7 +1093,9 @@ static int dlfb_ops_set_par(struct fb_info *info)
 		return result;
 
 	dlfb->current_mode = fvs;
+	mutex_lock(&dlfb->render_mutex);
 	info->fix.line_length = line_length;
+	mutex_unlock(&dlfb->render_mutex);
 
 	if (dlfb->fb_count == 0) {
 
@@ -1209,6 +1219,7 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 	const void *old_fb = info->screen_buffer;
 	unsigned char *new_fb;
 	unsigned char *new_back = NULL;
+	char *old_back;
 
 	new_len = PAGE_ALIGN(new_len);
 
@@ -1235,11 +1246,6 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 			dlfb_deferred_vfree(dlfb, info->screen_buffer);
 		}
 
-		info->screen_buffer = new_fb;
-		info->fix.smem_len = new_len;
-		info->fix.smem_start = (unsigned long) new_fb;
-		info->flags = udlfb_info_flags;
-
 		/*
 		 * Second framebuffer copy to mirror the framebuffer state
 		 * on the physical USB device. We can function without this.
@@ -1251,10 +1257,28 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 		if (!new_back)
 			dev_info(info->dev,
 				 "No shadow/backing buffer allocated\n");
-		else {
-			dlfb_deferred_vfree(dlfb, dlfb->backing_buffer);
-			dlfb->backing_buffer = new_back;
-		}
+
+		/*
+		 * dlfb_render_hline() reads these buffers under
+		 * dlfb->render_mutex. Publish them under the same lock, so that
+		 * rendering never pairs the new framebuffer with the old shadow
+		 * buffer, and replace the shadow buffer even when no new one
+		 * could be allocated.
+		 */
+		mutex_lock(&dlfb->render_mutex);
+		old_back = dlfb->backing_buffer;
+		dlfb->backing_buffer = new_back;
+		info->screen_buffer = new_fb;
+		info->fix.smem_len = new_len;
+		info->fix.smem_start = (unsigned long) new_fb;
+		info->flags = udlfb_info_flags;
+		mutex_unlock(&dlfb->render_mutex);
+
+		/*
+		 * Only damage rendering used the old shadow buffer, and it
+		 * holds dlfb->render_mutex, so it can be freed directly.
+		 */
+		vfree(old_back);
 	}
 	return 0;
 }
-- 
2.34.1

