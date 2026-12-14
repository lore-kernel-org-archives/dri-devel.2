Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EBA606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:02:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFD6810E548;
	Mon, 14 Dec 2026 07:02:14 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 9A65510E548
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=w5TtZFQOcl
 jkb7GeXBPvKNhpbphuMHQpv7D+LS/wIRs=; b=tzUf6hYZu6qq84mw0oV5dxvyTw
 1WvYb1HHQ1geLQtlk1wItH6BpA1ZUDSrZc+KaAKlDdBQ5zWuEG6Hsrv515h+2BkU
 55Dc4TSfaRRgt+CHuepOH1QkLqm+z/0xbniAIgvP3QOXpwsTpKc0h82cEm6M/h8S
 9/UKfS0M/9WJDcj80=
Received: from q.localdomain (unknown [113.200.174.117])
 by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id
 BbQMCkDmCZBDlB9rrUA+AA--.47837S6; 
 Mon, 14 Dec 2026 15:02:04 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: matrox: Keep mappings alive until deferred removal
 completes
Date: Mon, 14 Dec 2026 15:01:22 +0800
Message-Id: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkDmCZBDlB9rrUA+AA--.47837S6
X-Coremail-Antispam: 1UD129KBjvJXoWxZw1DCw17Ww1UJr43WF4xtFb_yoWrKFykpF
 Z5JFyYkF98JF17WrsrAFWDX3WFk3WxJ345Kry2vFZa9rn8X3y8ZrWrXFWjqayfJ397Kr1x
 Arnay3WUWr97uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUQj14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
 rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
 kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
 z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr
 1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_
 Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4
 xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8
 JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20V
 AGYxC7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF
 x2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14
 v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY
 67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2
 IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_
 Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUySoXUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAGsu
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

matroxfb_remove() marks the device dead and returns while the
framebuffer is in use. The last close finishes removal. With managed
resources, the driver core unmaps the registers and video memory as
soon as the PCI remove callback returns. The console can still access
the framebuffer in the meantime.

Restore explicit mapping and region management so that the existing
deferred cleanup releases them. Hold a PCI device reference across
deferred removal and balance pci_enable_device() on probe failure
and final cleanup.

Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/matrox/matroxfb_base.c | 40 +++++++++++++++-------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index 24d312c29fb64a8a98615f94e93dae7a6f31e5b0..c1890aca5054d352d7674ae9381b68fe437d47ea 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -374,6 +374,12 @@ static void matroxfb_remove(struct matrox_fb_info *minfo, int dummy)
 	unregister_framebuffer(&minfo->fbcon);
 	matroxfb_g450_shutdown(minfo);
 	arch_phys_wc_del(minfo->wc_cookie);
+	iounmap(minfo->video.vbase.vaddr);
+	iounmap(minfo->mmio.vbase.vaddr);
+	release_mem_region(minfo->video.base, minfo->video.len_maximum);
+	release_mem_region(minfo->mmio.base, minfo->mmio.len);
+	pci_disable_device(minfo->pcidev);
+	pci_dev_put(minfo->pcidev);
 	kfree(minfo);
 }
 
@@ -1708,14 +1714,10 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		goto fail;
 	}
 	memsize = b->base->maxvram;
-	if (!devm_request_mem_region(&minfo->pcidev->dev, ctrlptr_phys, 16384,
-				     "matroxfb MMIO")) {
+	if (!request_mem_region(ctrlptr_phys, 16384, "matroxfb MMIO"))
 		goto fail;
-	}
-	if (!devm_request_mem_region(&minfo->pcidev->dev, video_base_phys,
-				     memsize, "matroxfb FB")) {
-		goto fail;
-	}
+	if (!request_mem_region(video_base_phys, memsize, "matroxfb FB"))
+		goto failCtrlMR;
 	minfo->video.len_maximum = memsize;
 	/* convert mem (autodetect k, M) */
 	if (mem < 1024) mem *= 1024;
@@ -1725,19 +1727,19 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		memsize = mem;
 	err = -ENOMEM;
 
-	minfo->mmio.vbase.vaddr = devm_ioremap(&minfo->pcidev->dev, ctrlptr_phys, 16384);
+	minfo->mmio.vbase.vaddr = ioremap(ctrlptr_phys, 16384);
 	if (!minfo->mmio.vbase.vaddr) {
 		printk(KERN_ERR "matroxfb: cannot ioremap(%lX, 16384), matroxfb disabled\n", ctrlptr_phys);
-		goto fail;
+		goto failVideoMR;
 	}
 	minfo->mmio.base = ctrlptr_phys;
 	minfo->mmio.len = 16384;
 	minfo->video.base = video_base_phys;
-	minfo->video.vbase.vaddr = devm_ioremap_wc(&minfo->pcidev->dev, video_base_phys, memsize);
+	minfo->video.vbase.vaddr = ioremap_wc(video_base_phys, memsize);
 	if (!minfo->video.vbase.vaddr) {
 		printk(KERN_ERR "matroxfb: cannot ioremap(%lX, %d), matroxfb disabled\n",
 			video_base_phys, memsize);
-		goto fail;
+		goto failCtrlIO;
 	}
 	{
 		u_int32_t cmd;
@@ -1952,6 +1954,13 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 	return 0;
 failVideoIO:;
 	matroxfb_g450_shutdown(minfo);
+	iounmap(minfo->video.vbase.vaddr);
+failCtrlIO:
+	iounmap(minfo->mmio.vbase.vaddr);
+failVideoMR:
+	release_mem_region(video_base_phys, minfo->video.len_maximum);
+failCtrlMR:
+	release_mem_region(ctrlptr_phys, 16384);
 fail:;
 	return err;
 }
@@ -2060,12 +2069,14 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pcim_enable_device(pdev))
+	if (pci_enable_device(pdev))
 		return -1;
 
 	minfo = kzalloc_obj(*minfo);
-	if (!minfo)
+	if (!minfo) {
+		pci_disable_device(pdev);
 		return -ENOMEM;
+	}
 
 	minfo->pcidev = pdev;
 	minfo->dead = 0;
@@ -2109,9 +2120,12 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 
 	err = initMatrox2(minfo, b);
 	if (!err) {
+		/* The last close can run after PCI removal. */
+		pci_dev_get(pdev);
 		matroxfb_register_device(minfo);
 		return 0;
 	}
+	pci_disable_device(pdev);
 	kfree(minfo);
 	return -1;
 }
-- 
2.34.1

