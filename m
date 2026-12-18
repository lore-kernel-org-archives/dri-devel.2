Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7A6606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:31 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A80C21124FA;
	Fri, 18 Dec 2026 08:34:25 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 9487010E351
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=fvLuTui6Rz
 pgBswTgq69a8J6oYelZnvEAPqSg0S2Oh0=; b=aL56WzQl4r5hXhhBIgSksM8dzt
 XCxjfa/4faFPzsY2ASQUAFkT+YM/LFu3/As8OUlV39QuHYj6vTe7ADY9AP9PUAPM
 0hqD6fRAQ0GWnOpSzibYLl5kVCAc7WFcpgOM98wVYCzs64GbdUtqqYvoZeASmEOu
 ReZtJz4oZCa7PnbKo=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
 by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id
 BbQMCkC2XreZoiRr1DwHAA--.14993S2; 
 Fri, 18 Dec 2026 11:03:54 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Florian Tobias Schandinat <FlorianSchandinat@gmx.de>,
 Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] fbdev: viafb: deallocate cmap after unregistering framebuffer
Date: Fri, 18 Dec 2026 11:03:53 +0800
Message-Id: <20261218030353.198907-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkC2XreZoiRr1DwHAA--.14993S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tr48ZF4UXr43Zw4UJrWUJwb_yoW5Jr1fpF
 45KFyakFZ5tr4kCr4Uur48AFWrJ3Z3AFya9ryIy3sIgw13Ar1jgryUAFW5ua98ArW7Gr4x
 tr1Dtw1vgFW5uaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
 j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
 ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
 rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gr4l42xK82IYc2Ij64vIr41l4I8I3I
 0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
 GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
 0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
 rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
 4UJbIYCTnIWIevJa73UjIFyTuYvjxUcdgADUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQULBWsj9gFZ8wAAsf
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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

In via_fb_pci_remove(), fb_dealloc_cmap(&viafbinfo->cmap) is called before
unregister_framebuffer(viafbinfo).  Because fb_dealloc_cmap() frees and
clears info->cmap.{red,green,blue} while the framebuffer is still
registered with fbcon and sysfs, a concurrent or teardown cursor update
(for example via store_fbstate() -> fb_set_suspend() -> fbcon_resumed() ->
viafb_cursor()) dereferences info->cmap.red[fg_color] and triggers a NULL
pointer dereference:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:viafb_cursor+0x5be/0x16d0
  Call Trace:
   viafb_cursor drivers/video/fbdev/via/viafbdev.c:825
   bit_cursor drivers/video/fbdev/core/bitblit.c:367
   fbcon_cursor drivers/video/fbdev/core/fbcon.c:1434
   set_cursor drivers/tty/vt/vt.c:896
   redraw_screen drivers/tty/vt/vt.c:1010
   fbcon_resumed drivers/video/fbdev/core/fbcon.c:2634
   fb_set_suspend drivers/video/fbdev/core/fbmem.c:685
   store_fbstate drivers/video/fbdev/core/fbsysfs.c:372

Move fb_dealloc_cmap(&viafbinfo->cmap) after unregister_framebuffer(),
matching via_fb_pci_probe()'s error path and other fbdev drivers.

Found with syzkaller in QEMU.  Compile-tested on x86-64 with W=1; not
runtime-tested on physical VIA hardware.

Fixes: 29b619fae69a ("viafb: viafbdev.c, viafbdev.h")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/video/fbdev/via/viafbdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/via/viafbdev.c b/drivers/video/fbdev/via/viafbdev.c
index dd9374e8a..4f5069e4e 100644
--- a/drivers/video/fbdev/via/viafbdev.c
+++ b/drivers/video/fbdev/via/viafbdev.c
@@ -1907,10 +1907,10 @@ int via_fb_pci_probe(struct viafb_dev *vdev)
 void via_fb_pci_remove(struct pci_dev *pdev)
 {
 	DEBUG_MSG(KERN_INFO "via_pci_remove!\n");
-	fb_dealloc_cmap(&viafbinfo->cmap);
 	unregister_framebuffer(viafbinfo);
 	if (viafb_dual_fb)
 		unregister_framebuffer(viafbinfo1);
+	fb_dealloc_cmap(&viafbinfo->cmap);
 	viafb_remove_proc(viaparinfo->shared);
 	i2c_bus_free(viaparinfo->shared);
 	framebuffer_release(viafbinfo);
-- 
2.34.1

