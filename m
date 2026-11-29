Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4B2606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=WUVgvQJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 438DE10F172;
	Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
X-Greylist: delayed 347 seconds by postgrey-1.36 at gabe;
 Sun, 29 Nov 2026 22:33:55 UTC
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2A2010E88D
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:33:55 +0000 (UTC)
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
 t=1795991286;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=ZBT0FUzh5wImX+Lx3CSb8pqRX6b22XJInxTx+3jlMX4=;
 b=WUVgvQJt23z3dvSiPNKa5vcFOICSeoA9XozRPI/MfHad7djV3tzLoBnW8nVPkKPap0ix3c
 IUTOSwWBu5l3IqINWFsPZogiwPvEI4JVWLZjKpPbyQwRCdO1ZpmTmIvuEhKAnqBb0DrLQe
 5DVKlyksPoqndso1fqAmW4omQRA+8S4=
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shixiong Ou <oushixiong@kylinos.cn>,
 Stian Halseth <stian@itx.no>, stable@vger.kernel.org
Subject: [PATCH] fbdev: atyfb: Fix the pcim_request_region() check
Date: Sun, 29 Nov 2026 23:27:47 +0100
Message-ID: <20261129222747.499487-1-stian@itx.no>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcim_request_region() returns 0 on success and a negative error code
on failure. atyfb_pci_probe() tests it with "!". That was right for
request_mem_region(), which it replaced and which returned a pointer.
Now every probe that gets its region fails:

  atyfb 0000:01:02.0: probe with driver atyfb failed with error -16

On a Sun Ultra 5 (onboard Mach64) there is no framebuffer console.
The screen stops at the early boot messages.

Test the return value for non-zero.

Tested on a Sun Ultra 5 with 7.3.6: atyfb binds the onboard Mach64
and fbcon takes over the console.

Fixes: 27c97be7f3c6 ("fbdev: atyfb: Convert to managed PCI and ioremap API")
Closes: https://github.com/sparclinux/issues/issues/133
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Stian Halseth <stian@itx.no>
---
aty128fb has the same inverted check twice, from e36aa3669e0f
("fbdev: aty128fb: Convert to managed PCI and ioremap API"). I have no
Rage 128 to test a fix on, so it is not part of this patch.

 drivers/video/fbdev/aty/atyfb_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/aty/atyfb_base.c b/drivers/video/fbdev/aty/atyfb_base.c
index b1f3364..d19949c 100644
--- a/drivers/video/fbdev/aty/atyfb_base.c
+++ b/drivers/video/fbdev/aty/atyfb_base.c
@@ -3549,7 +3549,7 @@ static int atyfb_pci_probe(struct pci_dev *pdev,
 	/* Reserve space */
 	res_start = rp->start;
 	res_size = resource_size(rp);
-	if (!pcim_request_region(pdev, rp - pdev->resource, "atyfb"))
+	if (pcim_request_region(pdev, rp - pdev->resource, "atyfb"))
 		return -EBUSY;
 
 	/* Allocate framebuffer */
-- 
2.43.0

