Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DB1606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:02:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D788610E0BC;
	Mon, 14 Dec 2026 07:02:10 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 8C7E910E0BC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=x+H4QM0Pg1
 Ymy3F4f41l8oZYnQY+BJint6pcHrcwOL8=; b=zF8i3alTOdP2u/dMMQzLRxXW1L
 sDyhsKxTFarBm6r3xf13IUS3/UOSpVw/jFIn0ZoIW+fQk1hgMe+0g+OHPhH+tV/k
 biXKeBtFNLZBw5DmKz6/Q84pCr0wmZlmimK0/WBX9sgyG7s/wBK+6S1zoms05wgM
 /sczgP3KdOjOqKTyA=
Received: from q.localdomain (unknown [113.200.174.117])
 by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id
 BbQMCkDmCZBDlB9rrUA+AA--.47837S4; 
 Mon, 14 Dec 2026 15:01:53 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: cirrusfb: Release resources on the last framebuffer
 reference
Date: Mon, 14 Dec 2026 15:01:20 +0800
Message-Id: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkDmCZBDlB9rrUA+AA--.47837S4
X-Coremail-Antispam: 1UD129KBjvJXoWxXFyDuF15Jw47ZrWkKrWrAFb_yoW7Jry5pF
 45Cay5trZ8tF12gr4DC3W5ZFnYkFs7tryrCr47Ja9ayr13JrWFgFy8GFy0vFWrA393AF17
 XrW5tw1UC3WqkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
 rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
 x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
 Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
 ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
 M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
 kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
 72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
 C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2Iq
 xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
 106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
 xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
 xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
 Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU8EfOUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAEss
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

An open file can keep fb_info alive past unregister_framebuffer().
Releasing it in cirrusfb_cleanup() triggers the reference count warning
and drops resources that the remaining users can still access.

Move the colormap, mappings and framebuffer cleanup to fb_destroy and
keep the parent device alive until then. Track the VGA port reservation
per device so a delayed cleanup only releases its own ports. Unmap the
Laguna register window when present and balance PCI enablement on both
failure and final cleanup.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/cirrusfb.c | 35 +++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/video/fbdev/cirrusfb.c b/drivers/video/fbdev/cirrusfb.c
index 2693b5cc053f3e5bb65bc462cdee276e823de5a2..d9fcd04f69f5c2551ff11fd06cf7610efadc57ce 100644
--- a/drivers/video/fbdev/cirrusfb.c
+++ b/drivers/video/fbdev/cirrusfb.c
@@ -355,6 +355,7 @@ enum cirrusfb_dbg_reg_class {
 struct cirrusfb_info {
 	u8 __iomem *regbase;
 	u8 __iomem *laguna_mmio;
+	bool ports_reserved;
 	enum cirrus_board btype;
 	unsigned char SFR;	/* Shadow of special function register */
 
@@ -1855,8 +1856,6 @@ static void cirrusfb_imageblit(struct fb_info *info,
 }
 
 #ifdef CONFIG_PCI
-static int release_io_ports;
-
 /* Pulled the logic from XFree86 Cirrus driver to get the memory size,
  * based on the DRAM bandwidth bit and DRAM bank switching bit.  This
  * works with 1MB, 2MB and 4MB configurations (which the Motorola boards
@@ -1929,15 +1928,16 @@ static void cirrusfb_pci_unmap(struct fb_info *info)
 	struct pci_dev *pdev = to_pci_dev(info->device);
 	struct cirrusfb_info *cinfo = info->par;
 
-	if (cinfo->laguna_mmio == NULL)
+	if (cinfo->laguna_mmio)
 		iounmap(cinfo->laguna_mmio);
 	iounmap(info->screen_base);
 #if 0 /* if system didn't claim this region, we would... */
 	release_mem_region(0xA0000, 65535);
 #endif
-	if (release_io_ports)
+	if (cinfo->ports_reserved)
 		release_region(0x3C0, 32);
 	pci_release_regions(pdev);
+	pci_disable_device(pdev);
 }
 #endif /* CONFIG_PCI */
 
@@ -1956,11 +1956,23 @@ static void cirrusfb_zorro_unmap(struct fb_info *info)
 }
 #endif /* CONFIG_ZORRO */
 
+static void cirrusfb_destroy(struct fb_info *info)
+{
+	struct cirrusfb_info *cinfo = info->par;
+	struct device *dev = info->device;
+
+	fb_dealloc_cmap(&info->cmap);
+	cinfo->unmap(info);
+	framebuffer_release(info);
+	put_device(dev);
+}
+
 /* function table of the above functions */
 static const struct fb_ops cirrusfb_ops = {
 	.owner		= THIS_MODULE,
 	.fb_open	= cirrusfb_open,
 	.fb_release	= cirrusfb_release,
+	.fb_destroy	= cirrusfb_destroy,
 	__FB_DEFAULT_IOMEM_OPS_RDWR,
 	.fb_setcolreg	= cirrusfb_setcolreg,
 	.fb_check_var	= cirrusfb_check_var,
@@ -2030,6 +2042,8 @@ static int cirrusfb_register(struct fb_info *info)
 	/* sanity checks */
 	assert(cinfo->btype != BT_NONE);
 
+	get_device(info->device);
+
 	/* set all the vital stuff */
 	cirrusfb_set_fbinfo(info);
 
@@ -2063,6 +2077,7 @@ static int cirrusfb_register(struct fb_info *info)
 
 err_dealloc_cmap:
 	fb_dealloc_cmap(&info->cmap);
+	put_device(info->device);
 	return err;
 }
 
@@ -2072,10 +2087,6 @@ static void cirrusfb_cleanup(struct fb_info *info)
 
 	switch_monitor(cinfo, 0);
 	unregister_framebuffer(info);
-	fb_dealloc_cmap(&info->cmap);
-	dev_dbg(info->device, "Framebuffer unregistered\n");
-	cinfo->unmap(info);
-	framebuffer_release(info);
 }
 
 #ifdef CONFIG_PCI
@@ -2100,7 +2111,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	info = framebuffer_alloc(sizeof(struct cirrusfb_info), &pdev->dev);
 	if (!info) {
 		ret = -ENOMEM;
-		goto err_out;
+		goto err_disable;
 	}
 
 	cinfo = info->par;
@@ -2140,7 +2151,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	}
 #endif
 	if (request_region(0x3C0, 32, "cirrusfb"))
-		release_io_ports = 1;
+		cinfo->ports_reserved = true;
 
 	info->screen_base = ioremap(board_addr, board_size);
 	if (!info->screen_base) {
@@ -2163,7 +2174,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 
 	iounmap(info->screen_base);
 err_release_legacy:
-	if (release_io_ports)
+	if (cinfo->ports_reserved)
 		release_region(0x3C0, 32);
 #if 0
 	release_mem_region(0xA0000, 65535);
@@ -2174,6 +2185,8 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	if (cinfo->laguna_mmio != NULL)
 		iounmap(cinfo->laguna_mmio);
 	framebuffer_release(info);
+err_disable:
+	pci_disable_device(pdev);
 err_out:
 	return ret;
 }
-- 
2.34.1

