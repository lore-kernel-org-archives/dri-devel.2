Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1AC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJuh6SZV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2722310E739;
	Wed, 23 Dec 2026 18:15:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78DBD10E71C
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:15:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2C25340890;
 Wed, 23 Dec 2026 18:15:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798049715;
 b=DvW2BKcl+QPKQJYGFd7V1HwW0uys46o63ZAH9hI51KcFhSi9WZG4YFWQ1tHlETs6hdIx
 SUlVe0F8nz2GLiqEgU0MJCXrf+2RIwabYkgN3FoEyt1PQduKw5YwrRNwKQaHvg9IFwfi+
 mbGovDy3f8mzrwzi5Qz1HzZzITEWH6M0EHsa/hPQy6/Do0W6xXsJa+ngjHTt7d9gZp/LU
 i2cAzonDkoUCgJakGhfuUulrGoV24sTwRzLJLTdWdmyskKTsL5SJfapNDvEL/KWx+Lr1l
 kqwIc/7VfPUXjehHfy+Qvs6/wyXoovWZtIfCP+Y6Ov0L8tSHN1tmGCMhRZnixH1cdug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798049715;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qYCMXYceGo41cplbyk7cj+a0E5HMrENSz0d84O7xFLM=;
 b=W2Tam7ZsVgW/a86GvJcf3L/XTz6nbJhIeA2sT4OxJ24vfAE3SHe4nVdSQun39CrQqgC7
 fWdhRDiLDp8LZaUSvnyTm9tQ/1VUO/HVVF8zJ9gZdI7ESb+B2FFBoShC62DIv7QABOk9A
 S4lUSaaPJPYJ13FlJAv5q3KuAUQYFcuUUKuRwlWFsrXcojEpkkoSvI72XF7V1csHcuii7
 3bv7PMFw3rlbWnITFZq61KjojyY1x984Gwmz9z+qaEmF6lafgqBeFEhd7FjJjxitW9h57
 oP/HZlcCGV0s7EHZY/p4MXB73/3hQt8lARFH/c3jkJJaveglnLHRusF/FZdtUC9pgyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3CCEE1F000DB;
 Wed, 23 Dec 2026 18:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798049715;
 bh=qYCMXYceGo41cplbyk7cj+a0E5HMrENSz0d84O7xFLM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=QJuh6SZVCu97ADFV7vMW18+bb6I869JfFxBgwgZjrbLLAch5Wi7LM7BqsC6XDwT/V
 o0w5NJyYk2Cls89go+h1El6tfxNuH+3l9GnYRQ9wb5Ea/pdBHIn7OfGX0qxQVbEiyD
 35C6aFEhp2t8LHR6iZXJIJOVo3KQrt3DUdvq/E7E87buGpXHMMM4qyYcQlEuYwTr17
 3KY0JyOyBz6XrVcVZYBgfo3UqOgadwlhRMtQ9JW6CdEktkHgbRsOR9CrZJ07+c3jUc
 6EACRHvJ7yIFdpfAJTVe9wgP8b4zEIaNH6hZPZeHhFNdZm7S5G8prVuGzLXST16erv
 eYdNGB02njYyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BA9DD570DE;
 Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 12:15:11 -0600
Subject: [PATCH 2/2] fbdev: au1200fb: Fix off-by-one in setcolreg palette check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-kbug-l3937-v1-2-2e213ff2821f@illinois.edu>
References: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
In-Reply-To: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049712; l=1000;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=QGCNnL0FB19s9EmFIeBysm0m/lbxBIC1HHSg1GtuZyg=;
 b=Mv2uQtMi8SDhGjDMaJuTes2FQRzxDoqhJdxQC3Oc58zVRsPGLlGPM9x8DFwEYsUTlWBQhbOJX
 XuWX7rcDCxBDWFm8BTlYDFCc37xnzMxXfO+GNXxuAaPY7AF1CoSh4Sq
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weidong Wang <weidongw@illinois.edu>

In truecolor mode au1200fb_fb_setcolreg() rejects only regno > 16, but
the pseudo palette has 16 entries. An FBIOPUTCMAP ioctl that sets color
register 16 writes one u32 past the end of the palette. Reject
regno >= 16.

Found by a static analysis tool.

Fixes: f95ec3c6df27 ("[PATCH] au1200fb: Alchemy Au1200 framebuffer driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/video/fbdev/au1200fb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/au1200fb.c b/drivers/video/fbdev/au1200fb.c
index 685e629e7e16..1d2d920ccd54 100644
--- a/drivers/video/fbdev/au1200fb.c
+++ b/drivers/video/fbdev/au1200fb.c
@@ -1159,7 +1159,7 @@ static int au1200fb_fb_setcolreg(unsigned regno, unsigned red, unsigned green,
 
 	if (fbi->fix.visual == FB_VISUAL_TRUECOLOR) {
 		/* Place color in the pseudopalette */
-		if (regno > 16)
+		if (regno >= 16)
 			return -EINVAL;
 
 		palette = (u32*) fbi->pseudo_palette;

-- 
2.56.1


