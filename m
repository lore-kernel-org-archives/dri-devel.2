Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84968606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:41:55 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94A6210E5B0;
	Sat, 12 Dec 2026 14:41:49 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 53EE510E445
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:MIME-Version:Content-Transfer-Encoding; bh=nJS9hehdXb
 VcqhTduADE1PsvRBkJ/tf+v7sZr3g+RC8=; b=DjFzxGJMn0vtFUE3ngLl9bdx6C
 yGcFF2/uCsh5lMLPDON0O+NCX8pFOytC4v7ulATQDdPem4PXCNPdHszKohX1i39E
 MK5kSuFvROgMtBqvFBRbfH8kzSULdN5fl+PJf53DJNs+udLfS1F4qu0YehMWHJbF
 QQyhnHVSw9QEEq7cQ=
Received: from q.localdomain (unknown [113.200.174.35])
 by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id
 BLQMCkCGTJMZXR1rDB8qAA--.30527S2; 
 Sat, 12 Dec 2026 22:41:38 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Dave Airlie <airlied@redhat.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] drm/mgag200: Stop connector polling before device teardown
Date: Sat, 12 Dec 2026 22:41:28 +0800
Message-Id: <20261212144128.218809-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkCGTJMZXR1rDB8qAA--.30527S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXry5Ww4UWw13try8uF4fAFb_yoW5Ww18pF
 Z8AayFkrZYqF4DKa15AF1293WYya97Xry8urWxWw1xCwnxtr1vyF4vyr15WF15AFWvyr13
 Za9Fqa17uF4UCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
 C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
 07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
 15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
 r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s
 026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
 JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
 v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
 j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
 W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU84GQ3UUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUFCWscDt9ktAACs-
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

The device creation helpers start connector polling before
drm_dev_register(). A registration failure or PCI removal leaves the
delayed poll work active, so it can outlive the device that owns it.

Disable the delayed work and wait for it to finish on both teardown
paths. Connector probing through an open DRM file can still try to
queue the work, so keep it disabled for the rest of teardown.

Call drm_kms_helper_poll_fini() to finish polling cleanup. On removal,
do this after drm_dev_unregister() has removed the connector sysfs
interfaces.

Fixes: 2bae076f3e35 ("drm/mgag200: Set .detect_ctx() and enable connector polling")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---

Notes (mgag200-poll-cleanup-v2):
    Changes in v2:
    - Move poll_fini after drm_dev_unregister() in the remove path, as
      pointed out by Sashiko.
    - Disable the delayed work before unregistering and on registration
      failure to prevent connector probes from queueing it again.
    
    v1: https://lore.kernel.org/r/20261212095220.205207-1-23159100078@stu.xidian.edu.cn/

 drivers/gpu/drm/mgag200/mgag200_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mgag200/mgag200_drv.c b/drivers/gpu/drm/mgag200/mgag200_drv.c
index dfae5812284dd05c64017e66feb7968746e79f33..d294aff97074c8919f54e18f9a1bfe133e374e78 100644
--- a/drivers/gpu/drm/mgag200/mgag200_drv.c
+++ b/drivers/gpu/drm/mgag200/mgag200_drv.c
@@ -9,6 +9,7 @@
 #include <linux/aperture.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/workqueue.h>
 
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
@@ -20,6 +21,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
+#include <drm/drm_probe_helper.h>
 
 #include "mgag200_drv.h"
 
@@ -275,8 +277,11 @@ mgag200_pci_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	dev = &mdev->base;
 
 	ret = drm_dev_register(dev, 0);
-	if (ret)
+	if (ret) {
+		disable_delayed_work_sync(&dev->mode_config.output_poll_work);
+		drm_kms_helper_poll_fini(dev);
 		return ret;
+	}
 
 	/*
 	 * FIXME: A 24-bit color depth does not work with 24 bpp on
@@ -291,7 +296,10 @@ static void mgag200_pci_remove(struct pci_dev *pdev)
 {
 	struct drm_device *dev = pci_get_drvdata(pdev);
 
+	/* An open DRM file can still probe a connector during teardown. */
+	disable_delayed_work_sync(&dev->mode_config.output_poll_work);
 	drm_dev_unregister(dev);
+	drm_kms_helper_poll_fini(dev);
 	drm_atomic_helper_shutdown(dev);
 }
 
-- 
2.34.1

