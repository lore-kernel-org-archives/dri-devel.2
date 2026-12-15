Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F37606A324
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8D2810E1D2;
	Tue, 15 Dec 2026 11:01:54 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id C5AE310E1D2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=jAjMko4gV1
 gPPaXgvMVKnbOXsQGIyVVRoO55V1mo2YA=; b=vy9U8dD4zTzzfn7AzcbJWVzgfM
 HIWAg4GAza/EDFw0QZFV+JDCQbQZPk1LWO2AGIeRI5DDD73vRa0Hu9XJa0PBASDe
 c0siOVSrXLdzQn5p7LMfeyrb7Hv4jhYsRVflSbOpe/gKSeXEfT0AgnaoUI9JRxMR
 Da/OxRbIKOv1GIP2E=
Received: from q.localdomain (unknown [113.200.174.117])
 by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id
 BLQMCkBGDpUFHiFrlr1NAA--.59963S2; 
 Tue, 15 Dec 2026 19:01:40 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH v2 1/2] Revert "fbdev: matrox: Convert to managed PCI and
 ioremap API"
Date: Tue, 15 Dec 2026 19:01:23 +0800
Message-Id: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkBGDpUFHiFrlr1NAA--.59963S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWryDGF4DCr4rJw1rZFyDAwb_yoWrZFyUpF
 Z5GFWYkF15JF17Wrs7AFWDu3WFk3Wxtry5Kry2vrZa9Fn8XrW8Zr4rXFWqqFW5J3sxKr17
 ArsYy3WUWr9ruF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9C14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
 rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
 1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j
 6r4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
 1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
 FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
 0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
 x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw4l42xK82IYc2Ij64vIr4
 1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
 67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
 8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
 wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
 v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JU-L0nUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUICWsgAYCXyAAAsQ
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

This reverts commit b2c3a91e2ba88aa3d671265c79b5eb321f96ed1e.

matroxfb_remove() marks the device dead and defers framebuffer
teardown if either display head is still in use. The driver core
releases the managed register and video memory mappings as soon
as the PCI driver detaches. A subsequent console redraw can then
access an unmapped address and fault.

Restore explicit management of the mappings and memory regions
so they are released during framebuffer teardown. The next patch
restores managed PCI enablement separately.

Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Split the revert from the PCI enablement fix as requested by Helge.

Please take both patches together. This series addresses the premature
unmapping on detach. It leaves the driver's deferred region release
and existing userspace mappings unchanged.

 drivers/video/fbdev/matrox/matroxfb_base.c | 30 ++++++++++++++--------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index 24d312c29fb64a8a98615f94e93dae7a6f31e5b0..ac04a19b684923bf3f1d369a22fa6798d930d82b 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -374,6 +374,10 @@ static void matroxfb_remove(struct matrox_fb_info *minfo, int dummy)
 	unregister_framebuffer(&minfo->fbcon);
 	matroxfb_g450_shutdown(minfo);
 	arch_phys_wc_del(minfo->wc_cookie);
+	iounmap(minfo->mmio.vbase.vaddr);
+	iounmap(minfo->video.vbase.vaddr);
+	release_mem_region(minfo->video.base, minfo->video.len_maximum);
+	release_mem_region(minfo->mmio.base, 16384);
 	kfree(minfo);
 }
 
@@ -1708,13 +1712,11 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		goto fail;
 	}
 	memsize = b->base->maxvram;
-	if (!devm_request_mem_region(&minfo->pcidev->dev, ctrlptr_phys, 16384,
-				     "matroxfb MMIO")) {
+	if (!request_mem_region(ctrlptr_phys, 16384, "matroxfb MMIO")) {
 		goto fail;
 	}
-	if (!devm_request_mem_region(&minfo->pcidev->dev, video_base_phys,
-				     memsize, "matroxfb FB")) {
-		goto fail;
+	if (!request_mem_region(video_base_phys, memsize, "matroxfb FB")) {
+		goto failCtrlMR;
 	}
 	minfo->video.len_maximum = memsize;
 	/* convert mem (autodetect k, M) */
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
+failCtrlIO:;
+	iounmap(minfo->mmio.vbase.vaddr);
+failVideoMR:;
+	release_mem_region(video_base_phys, minfo->video.len_maximum);
+failCtrlMR:;
+	release_mem_region(ctrlptr_phys, 16384);
 fail:;
 	return err;
 }
@@ -2060,8 +2069,9 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pcim_enable_device(pdev))
+	if (pci_enable_device(pdev)) {
 		return -1;
+	}
 
 	minfo = kzalloc_obj(*minfo);
 	if (!minfo)
-- 
2.34.1

