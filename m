Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A47606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An9Pxxok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A709010EC25;
	Mon, 14 Dec 2026 23:35:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9825B10E040
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:35:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 62A1D42D56;
 Mon, 14 Dec 2026 23:35:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797291331;
 b=umqylJwzQC/ANq9B200znNtOzVoJkFXZIBYV0o/qP0/bHvpOs0rd/YtN+wOBDDdODaXb
 o0GceE0REfn78AXMT2n1Giy9+CkghjFq3GA8oWt1ZAq0RWHXOUSu9A49a3lUBfn9Sgj+D
 aiMhLblfqwH4MSEXI+eILVoARBbCWktR4xWAYwXUmyW0jLpZOGljleXCBgHylOVVyrJ6N
 L8B0TpEa3pK0SB1UHA8/prkr+U88u4+2CxrU6tS2VlJwaqUGWsUcyBfGRKUTDrqfDSTq2
 boQrwR3khzu6kZo1TJ1/CtNFQ35pGCWbIXLTySdQSdEd/yHSFHRrXYBcHZX5Yceo8pA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797291331;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Jz8kFnKwatGdeBQPqLkiiJtDrlKnQOMa8NWLxEVJJiQ=;
 b=CgJP0Q3v8d8mGYemjfT0Lj+ukD001lM7YSX5OaXF64rg7KheeOVsk5nxQCL9ZGtnrVOH
 hMT5yo0zmc/fiBut6VE4uZ+HfpKw9voiPzr12ypZB4CaV0ownUencS7g4RPmIUpqJ0xqQ
 I8URUVSpsuGrhhKZ1sOAJyDvphXVevEfWicf8TklaS/JpHlXkgUuIuDLMeDEHkkmnFi+A
 7ocLUa3jo0TCujTw/s3zcEbEQ+9oxtkAL5G+kRUsyy4uWWBS41ZLyDCLo2ibCiJVgxVtz
 PpRfTQmNzaR/ssQO+66Mt4AJtCrXz/xsXGTnLJEGQMBeiiFl7/Iy+nA39iaouOoz61A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C492A1F0156A;
 Mon, 14 Dec 2026 23:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291331;
 bh=Jz8kFnKwatGdeBQPqLkiiJtDrlKnQOMa8NWLxEVJJiQ=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=An9PxxokXEMsQx1cbyUdprFlyuCoFhUmEGrA1YMl9KASjiwhqgDxQyC8RhvLaOLzt
 dMDmTrbeAGh/eQO4aKU7o1CZM6/Y57MFeahchjYPWr7WHsIzirySqEjFI7kDV24tsN
 xSYBfd9Vf5pQf2nsziGlCDTPYnm/egQq2/b1C3PQPMvj/ey0q8G7z/QOwgpJnpTl9v
 D6TVZF/m8GG2D54Kxw77z8h2GqRM10Y8gNaZa54sXDuwvT8L6UvCWgIXlPRHxGpMHw
 jGoTAiJWTFNdW6Ax+YqDDLcvMkntUThYWV0+clrd3L5Dzil3nrRarbmeoZTJMXTee9
 14eLEqYtD56tA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5626953DB7;
 Mon, 14 Dec 2026 23:35:30 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 14 Dec 2026 17:35:31 -0600
Subject: [PATCH] fbdev: xen-fbfront: Fix off-by-one in xenfb_setcolreg()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-kbug-l2905-v1-1-5166383f0037@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAEJ9IGsC/yXMQQ5AMBBA0avIrDXRiUq4ilhoDQZBWhVJ4+6K5
 Vv8H8CRZXJQJQEsnex4WyNkmoAZ23UgwV00YIaFRJmLWftBLFhmSpRGS42qQJO3EIPdUs/XN6u
 b387riczxHuC+H7606wBuAAAA
X-Change-ID: 20261214-kbug-l2905-9cb1b2562c4a
To: Helge Deller <deller@gmx.de>
Cc: Markus Armbruster <armbru@redhat.com>, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291330; l=1545;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=SdLUTAOyNaqmMTn1TzAuP41yPn/kUvItI/0vg6LJKgE=;
 b=YRlNGTefDrxXOaueg9s981SedoUqTVm0p72v2DiGyfiT79AN3WYFWzQzBrfxtwjhDSGJHl7tW
 V5zYHlJ1ooVCePKh4AIdYkSh/K2i5oiQq9hpUPDvNEfugkHNJ6dkhcR
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Content-Transfer-Encoding: 7bit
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
Reply-To: weidongw@illinois.edu
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weidong Wang <weidongw@illinois.edu>

xenfb_setcolreg() rejects regno only when it is greater than
info->cmap.len (256), so regno 256 is accepted and written to
pseudo_palette[256], one entry past the 256-entry array at the end of
the fb_info allocation. FBIOPUTCMAP with start 256 reaches this
out-of-bounds write. Reject regno >= info->cmap.len.

Found by a static analysis tool.

Fixes: 4ee36dc08e5c ("xen pvfb: Para-virtual framebuffer, keyboard and pointer driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/video/fbdev/xen-fbfront.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/video/fbdev/xen-fbfront.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/xen-fbfront.c b/drivers/video/fbdev/xen-fbfront.c
index 7ef909d4242d..c6160f80e0b1 100644
--- a/drivers/video/fbdev/xen-fbfront.c
+++ b/drivers/video/fbdev/xen-fbfront.c
@@ -216,7 +216,7 @@ static int xenfb_setcolreg(unsigned regno, unsigned red, unsigned green,
 {
 	u32 v;
 
-	if (regno > info->cmap.len)
+	if (regno >= info->cmap.len)
 		return 1;
 
 #define CNVT_TOHW(val, width) ((((val)<<(width))+0x7FFF-(val))>>16)

---
base-commit: 058c75486a8d17fb17ab6a6cdd99189690adddd6
change-id: 20261214-kbug-l2905-9cb1b2562c4a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


