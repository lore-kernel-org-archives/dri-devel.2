Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=ObgimaON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 278E811286D;
	Thu, 10 Dec 2026 09:36:04 +0000 (UTC)
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDCC210E15D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:55:19 +0000 (UTC)
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
 t=1796853318;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=Lx0kmXwWWcul4HCpxvfNXdWqbEZeiwVkikrh1sJ6SeA=;
 b=ObgimaONLkwcpYgzjvKxuFs5mXrjozkTf9aHkxT+OxkSG0m0EW4R4F6/IASryDzt2ElX5z
 KpE8bMvZRWwCiouzPD+WDSfw+2LtI4+CsesO+dBTmnwoEs5Qo2W2kfuxYjInTOCUeRA9wR
 SLicPqmFLFQv3H4FQ0viXZwAdPMV1gk=
To: Helge Deller <deller@gmx.de>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Stian Halseth <stian@itx.no>, stable@vger.kernel.org
Subject: [PATCH] fbdev: aty128fb: Fix the pcim_request_region() checks
Date: Wed,  9 Dec 2026 22:55:07 +0100
Message-ID: <20261209215507.988368-1-stian@itx.no>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcim_request_region() returns 0 on success and a negative error code
on failure. aty128_probe() tests both calls with "!". That was right
for the request_mem_region() calls they replaced. Those returned a
pointer. Now every probe that gets its regions fails:

  aty128fb: cannot reserve frame buffer memory

Test the return values for non-zero.

Fixes: e36aa3669e0f ("fbdev: aty128fb: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Stian Halseth <stian@itx.no>
---
Compile-tested only. I have no Rage 128 to test it on.

 drivers/video/fbdev/aty/aty128fb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/aty/aty128fb.c b/drivers/video/fbdev/aty/aty128fb.c
index 6f71c3c63..837bd739a 100644
--- a/drivers/video/fbdev/aty/aty128fb.c
+++ b/drivers/video/fbdev/aty/aty128fb.c
@@ -2017,14 +2017,14 @@ static int aty128_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 
 	fb_addr = pci_resource_start(pdev, 0);
-	if (!pcim_request_region(pdev, 0, "aty128fb FB")) {
+	if (pcim_request_region(pdev, 0, "aty128fb FB")) {
 		printk(KERN_ERR "aty128fb: cannot reserve frame "
 				"buffer memory\n");
 		return -ENODEV;
 	}
 
 	reg_addr = pci_resource_start(pdev, 2);
-	if (!pcim_request_region(pdev, 2, "aty128fb MMIO")) {
+	if (pcim_request_region(pdev, 2, "aty128fb MMIO")) {
 		printk(KERN_ERR "aty128fb: cannot reserve MMIO region\n");
 		return -ENODEV;
 	}
-- 
2.56.1

