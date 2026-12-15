Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A4E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C221710FBB3;
	Tue, 15 Dec 2026 08:04:40 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 5BB9410E206
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Lw7XbYuH9H
 O+5NZsx7Pd9lalq1A+1M4j6ptBht382Xc=; b=5MsMuOqN1jIYwuRK6OXDU66/xh
 hbnxDQmjQaKL7XkDcD46Pq9WM62xj/6PP6ryzpwzTjOUoOArYLl96IPJ/HCgmy4a
 23G7eP58/CSSGyNPP6LgbL1Bc4RUr7waghNIrnVGFDOlzJPT/DzwZam5s7wAMsUx
 K9yq9oJh1scwSIppc=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
 by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id
 BrQMCkBmK8VyzyBr8Q5LAA--.6989S2; 
 Tue, 15 Dec 2026 13:26:11 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] fbdev: arkfb: release the DAC after unregistering the
 framebuffer
Date: Tue, 15 Dec 2026 13:26:10 +0800
Message-Id: <20261215052610.37244-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BrQMCkBmK8VyzyBr8Q5LAA--.6989S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrW3GrWxKw18WFWxAw4UCFg_yoW8WF43pF
 s5JFWYkrZrtF48Ca1DCF1IgFyrA3WaqryFkFW7tw1SvFn8ArW0vrW8tFyjga98ArZ7Cr4I
 qF98K3yDWFZ8uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
 C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
 07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
 15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
 r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
 026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
 JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
 v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
 j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
 W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8mZX5UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUIBWsgA2BfPQAAsA
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:04:33 +0000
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

Unregistering the framebuffer can call arkfb_release() through
fbcon. The release callback still needs the DAC to set the display
mode. KASAN reported a use-after-free during PCI device removal:

  BUG: KASAN: slab-use-after-free in arkfb_release+0x1f6/0x200
  Call Trace:
   arkfb_release+0x1f6/0x200
   fbcon_release+0x82/0x270
   fbcon_fb_unbind+0x25b/0x3d0
   unregister_framebuffer+0x2cf/0x350
   ark_pci_remove+0x124/0x1d0

Keep the DAC alive through unregister_framebuffer(). Release it
after unmapping the framebuffer, as in the probe error path.

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: 681e14730c73 ("arkfb: new framebuffer driver for ARK Logic cards")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/video/fbdev/arkfb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/arkfb.c b/drivers/video/fbdev/arkfb.c
index 195dbf4a5..87cbd030f 100644
--- a/drivers/video/fbdev/arkfb.c
+++ b/drivers/video/fbdev/arkfb.c
@@ -1089,11 +1089,11 @@ static void ark_pci_remove(struct pci_dev *dev)
 	if (info) {
 		struct arkfb_info *par = info->par;
 		arch_phys_wc_del(par->wc_cookie);
-		dac_release(par->dac);
 		unregister_framebuffer(info);
 		fb_dealloc_cmap(&info->cmap);
 
 		pci_iounmap(dev, info->screen_base);
+		dac_release(par->dac);
 		pci_release_regions(dev);
 /*		pci_disable_device(dev); */
 
-- 
2.34.1

