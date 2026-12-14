Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79210606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:02:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEF6210E565;
	Mon, 14 Dec 2026 07:02:15 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 2AF6E10E2F8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=YAgFkrYFWJ
 WPS2KIlM+D38bhZMDBhre95rAOppIbSaQ=; b=gRgSUpt/RUQO3gNSiKgzFsa6cs
 FitKCmwvLOwB3tA363ZoNWW7XiE/N97p12V5LlbZzqrO7mR/phf1+10sW/6Qy7uc
 Z8qqJ2R+rpkW9yNrQg8mhksDYhKEy3yPpM7HAAG33ELR6u3fdmqqXPqerahoAQ/e
 RbSPYxpNIN51bKR7w=
Received: from q.localdomain (unknown [113.200.174.117])
 by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id
 BbQMCkDmCZBDlB9rrUA+AA--.47837S5; 
 Mon, 14 Dec 2026 15:01:58 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Antonino Daplas <adaplas@gmail.com>,
	Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: nvidia: Free the colormap on probe failure and removal
Date: Mon, 14 Dec 2026 15:01:21 +0800
Message-Id: <20261214070122.51492-4-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkDmCZBDlB9rrUA+AA--.47837S5
X-Coremail-Antispam: 1UD129KBjvJXoW7KryxCFWfGr1rJF18Wry3Jwb_yoW5JrWDpF
 s8Kay5XFZxtFnrGF4DCa1xZFnYya93A3y7CFZrK3WS9r45X34kuF1fGFyav398JrWxAF4j
 qF15tw1xCF48CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmC14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
 rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2
 x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
 Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
 ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
 M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
 kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
 72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
 C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2Iq
 xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
 106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
 xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
 xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
 Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU6RRiUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAFst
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

nvidia_set_fbinfo() allocates a colormap, but neither the probe error
path nor nvidiafb_remove() releases it. Each probe and removal cycle
leaks the color channel arrays.

Free the colormap on failure after mode setup. For a registered
framebuffer, release it with the framebuffer in fb_destroy so open
files retain the colormap until the last reference is dropped. Finish
device cleanup before unregister_framebuffer(), which can invoke
fb_destroy synchronously.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/nvidia/nvidia.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/video/fbdev/nvidia/nvidia.c b/drivers/video/fbdev/nvidia/nvidia.c
index 395f5d0455fa4f74c37d4e9c6d73444fc8262f5b..20be444ecf7ef46f7eb113cd6c18fada0aa15096 100644
--- a/drivers/video/fbdev/nvidia/nvidia.c
+++ b/drivers/video/fbdev/nvidia/nvidia.c
@@ -1028,10 +1028,19 @@ static int nvidiafb_release(struct fb_info *info, int user)
 	return err;
 }
 
+static void nvidiafb_destroy(struct fb_info *info)
+{
+	fb_dealloc_cmap(&info->cmap);
+	fb_destroy_modedb(info->monspecs.modedb);
+	kfree(info->pixmap.addr);
+	framebuffer_release(info);
+}
+
 static struct fb_ops nvidia_fb_ops = {
 	.owner          = THIS_MODULE,
 	.fb_open        = nvidiafb_open,
 	.fb_release     = nvidiafb_release,
+	.fb_destroy     = nvidiafb_destroy,
 	__FB_DEFAULT_IOMEM_OPS_RDWR,
 	.fb_check_var   = nvidiafb_check_var,
 	.fb_set_par     = nvidiafb_set_par,
@@ -1423,6 +1432,7 @@ static int nvidiafb_probe(struct pci_dev *pd, const struct pci_device_id *ent)
 	return 0;
 
 err_out_iounmap_fb:
+	fb_dealloc_cmap(&info->cmap);
 	arch_phys_wc_del(par->wc_cookie);
 	fb_destroy_modelist(&info->modelist);
 err_out_free_base1:
@@ -1444,13 +1454,9 @@ static void nvidiafb_remove(struct pci_dev *pd)
 	NVTRACE_ENTER();
 
 	nvidia_bl_exit(par);
-	unregister_framebuffer(info);
-
 	arch_phys_wc_del(par->wc_cookie);
-	fb_destroy_modedb(info->monspecs.modedb);
 	nvidia_delete_i2c_busses(par);
-	kfree(info->pixmap.addr);
-	framebuffer_release(info);
+	unregister_framebuffer(info);
 	NVTRACE_LEAVE();
 }
 
-- 
2.34.1

