Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D867606A335
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:08:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045071130E7;
	Fri,  4 Dec 2026 16:08:49 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id B94711130E7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=SKBrTq8yeuJ9rbf8wWwnsWTEuEdL9cjXYu
 urOVp8U/U=; b=S+15RegEZmBAcCOX1exhjlR5TGJqpH8bDzlNy6UOUpNrmrZFjU
 2fCyeidqCC6VGC3lDvXFfkOSia2Pmcrd/SQUMmjQ7YaeBSg5BRt1uMfRt35NtRuA
 1lJm24Iv2u3Z6DOTTFc0D7hVzKVf7TKas7bkG8IDuK1ZyyimuHNLkprtU=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
 by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id
 BLQMCkBWnQKE5RJrRt2NAg--.49773S2; 
 Sat, 05 Dec 2026 00:08:36 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bernie Thompson <bernie@plugable.com>,
 Simona Vetter <simona.vetter@ffwll.com>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2 1/2] fbdev: udlfb: fix shadow buffer handling when the
 framebuffer grows
Date: Sat,  5 Dec 2026 00:08:34 +0800
Message-Id: <20261204160835.16470-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204093601.9900-1-25031212351@stu.xidian.edu.cn>
References: <20261204093601.9900-1-25031212351@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkBWnQKE5RJrRt2NAg--.49773S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFWUJF1DXw4kWw18XFWrZrb_yoWrZF17pF
 WFgFW3trn8trWIgF4DCa1FqFyYyan7WFyrCFW7K34xAw15JF1a9r95Cry09w18ArZ3ZF1j
 vrWYkF18C3W5XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
 0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
 Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
 FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r1l42
 xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
 GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
 8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
 MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
 8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUxZ2aDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0ISAAAs0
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
video mode is set. The shadow buffer that mirrors the data sent to the
device is only reallocated when shadowing is enabled and the allocation
succeeds. If shadowing is disabled at runtime or the allocation fails,
the driver keeps the previous, smaller shadow buffer, and
dlfb_render_hline() later compares lines of the larger framebuffer
against it, reading beyond the end of the smaller allocation.

Allocate the new shadow buffer before publishing the new geometry and
replace both buffers under dlfb->render_mutex, which serializes damage
rendering. Free the old shadow buffer directly afterwards; it is only
used by damage rendering, which no longer references it.

info->var can already describe the new mode before dlfb_ops_set_par()
installs the matching framebuffer. Reject damage requests that do not
fit into the installed framebuffer, so that concurrent rendering cannot
walk past the buffers of the previous mode either.

Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
  - Publish the new buffers and geometry under dlfb->render_mutex and
    free the stale shadow buffer directly instead of deferring it.
  - Validate damage requests against the installed framebuffer so that
    concurrent rendering cannot walk past the previous mode's buffers.

 drivers/video/fbdev/udlfb.c | 45 +++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/video/fbdev/udlfb.c b/drivers/video/fbdev/udlfb.c
index 8b7b4bdac4fb..66d30cdfbe60 100644
--- a/drivers/video/fbdev/udlfb.c
+++ b/drivers/video/fbdev/udlfb.c
@@ -646,6 +646,18 @@ static int dlfb_handle_damage(struct dlfb_data *dlfb, int x, int y, int width, i
 		goto unlock_ret;
 	}
 
+	/*
+	 * info->var can describe the new mode before dlfb_ops_set_par()
+	 * installs the matching framebuffer. Reject damage that does not
+	 * fit into the framebuffer that is currently installed.
+	 */
+	if (height > 0 &&
+	    ((u64)y + height - 1) * dlfb->info->fix.line_length +
+	    (u64)(x + width) * BPP > dlfb->info->fix.smem_len) {
+		ret = -EINVAL;
+		goto unlock_ret;
+	}
+
 	if (!atomic_read(&dlfb->usb_active)) {
 		ret = 0;
 		goto unlock_ret;
@@ -1209,6 +1221,7 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 	const void *old_fb = info->screen_buffer;
 	unsigned char *new_fb;
 	unsigned char *new_back = NULL;
+	unsigned char *old_back;
 
 	new_len = PAGE_ALIGN(new_len);
 
@@ -1235,11 +1248,6 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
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
@@ -1251,10 +1259,29 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 		if (!new_back)
 			dev_info(info->dev,
 				 "No shadow/backing buffer allocated\n");
-		else {
-			dlfb_deferred_vfree(dlfb, dlfb->backing_buffer);
-			dlfb->backing_buffer = new_back;
-		}
+
+		/*
+		 * Damage rendering reads the buffers and the geometry under
+		 * dlfb->render_mutex. Publish the new state under the same
+		 * lock so that it never pairs the new framebuffer with the
+		 * old shadow buffer.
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
+		 * The shadow buffer is only used by damage rendering, which
+		 * no longer references the old one; it can be freed directly.
+		 * The old framebuffer may still be touched by fbcon, so it
+		 * stays on the deferred list.
+		 */
+		vfree(old_back);
 	}
 	return 0;
 }
-- 
2.34.1

