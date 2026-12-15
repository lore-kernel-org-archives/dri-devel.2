Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24D7606A337
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3903F10E761;
	Tue, 15 Dec 2026 11:01:56 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 91CFD10FDA4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=BSqYx92okwn1TAX6jE8htguO8xnpbAv35h
 ts8F/twpg=; b=dsjiz3ycL/+PVjBMgx3iV2qTRh0ri2IVYjmRoSL5m+UneQfQKs
 XwZnqqW/NA1kDDKSjpoxD0TK2WVZNLxE3euX9+jZxC5ONJKhKYNcGTUTbYP5low0
 8NRH5yvu2PiDtsKBkInHppZgnZo9tBymweripkXyweHrwYdmPtQcgMlz4=
Received: from q.localdomain (unknown [113.200.174.117])
 by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id
 BLQMCkBGDpUFHiFrlr1NAA--.59963S3; 
 Tue, 15 Dec 2026 19:01:42 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH v2 2/2] fbdev: matrox: Balance PCI device enablement with
 pcim_enable_device()
Date: Tue, 15 Dec 2026 19:01:24 +0800
Message-Id: <20261215110125.86926-2-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
References: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkBGDpUFHiFrlr1NAA--.59963S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw1rXw43AF17CFyUury7Awb_yoW8WF48pF
 ZxGFyrKFy5GFyYga1UW397ZF15ta17J34fKrn7Cws8uwnxArWSvryfZFW5W3Z8XrWkCF9F
 yFy3tr18Gay7CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
 rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
 x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
 Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
 ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
 M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
 kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
 72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
 C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2Iq
 xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
 106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
 xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
 xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
 Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU2_M-UUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUICWsgA2CX9gAAsP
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

The preceding revert restores pci_enable_device() in matroxfb_probe()
without a matching pci_disable_device() on subsequent probe failure
or driver detach.

Use pcim_enable_device() to drop the enable reference on both paths.
This keeps PCI disablement in the driver core's cleanup path, even
when matroxfb defers framebuffer teardown until the last close.

Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261214070122.51492-5-23159100078@stu.xidian.edu.cn
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Restore only managed PCI enablement after the revert.
- Remove v1's extra PCI device reference and deferred
  pci_disable_device() call.

For stable, please apply this patch after 1/2.

 drivers/video/fbdev/matrox/matroxfb_base.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index ac04a19b684923bf3f1d369a22fa6798d930d82b..8772f62fb2166b517ba71becd4799447079d0650 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -2069,9 +2069,8 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pci_enable_device(pdev)) {
+	if (pcim_enable_device(pdev))
 		return -1;
-	}
 
 	minfo = kzalloc_obj(*minfo);
 	if (!minfo)
-- 
2.34.1

