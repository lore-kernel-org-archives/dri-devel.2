Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DEA606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4fUyUKK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ADDA10E728;
	Wed, 23 Dec 2026 18:15:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E82810E739
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:15:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E1BDD6124E;
 Wed, 23 Dec 2026 18:15:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798049714;
 b=k0N+QfiemGkZcgZ5Mu1YPDygYBNuhK745g05ZDAK1SsVlmetfqy+sek1P6lHypdXHLfz
 ZCEjnXG1SHnGeiNCVXDghBNIsvnNHtCRZopPNuQfSjFsQHLc6LTEG3eTAc3LZMOxt9eeg
 /5W30p2gfAaalYsh3avlWDL5W0lcpBTCeaFIbXwkY8rxbBP98azbQp8yip4Irik6ALAiD
 vWOZhRytWFLWMeT8SldY8+1ZV/4wdByVzscLci9zQR9E2alkgcBdziKIUUGBafyHr5vev
 8jVLtWRpg/So2HDo0MVcuMswvrYy//gAXC2KvvYps0/2tXa8e893nJdYZGODw225qWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798049714;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=k1HIwUr+u89OfQ3K2DJ72G68ZzmnG9mBKo3Fd9n9KeE=;
 b=CjGkL8nYMsnypoOiEkq3Zfcv/VEJn0BOcJ0ndwFn19ZThQTqxP+fq69mVYzU4ii9QJFA
 AlV1OEgE32xZfyvQhxtKegB606Wjeo19PVeqRC0HkftN1Nf7uorZA5qNKBlpKqxNNlJ8l
 dRVMLoqyatG/APolIakp+Z0/cX014yFvkNPkbhZt0X8mgShnkOEmj+8ZvutXwWZcgokeD
 Ud4JuwefNOb/hyIHvk/9Ws5U93n0D1dcrY/CY+1Fx0EV6zUR4ej73Pesg3J9+xNhXutTh
 BwItwxEWoly8WK0vPVegOJrMomfmLxalXnTzhR+QhckbDpw9+T9KzCPjQ18nIiCowlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EACDF1F000DA;
 Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798049714;
 bh=k1HIwUr+u89OfQ3K2DJ72G68ZzmnG9mBKo3Fd9n9KeE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=a4fUyUKKIbVSE/MWLuEbyp8Alm2RmcGOYznTym6jROGHrkYXYo/oTCtqDCf1g0i2j
 SbOc0dx6GP0coiKO5kKZubAHTqLE/4rSw5k6PqVU/Z/Wd6ASUr2VpouYvpcIsFy3vM
 iBY7plMLro0Nu0VUy4YR6nH3gDEY0bUE+oNOdZwexakTmzBAE9d73qDH6vqmpjtT5g
 7k8AKAJEWbPCnXCnMveMAuMfbZCVoGHhRAXhggYeHlDo8iQx0JOePhOxIfNlnKYUvE
 bPBXDxlNFAvdLhuMsecjuELcEGKUpKGkms2yyxkCZM6SG8SHFRwFbUrNoeOpkCRAX8
 Qlb039MFbmXnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 73E62570BB;
 Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 12:15:10 -0600
Subject: [PATCH 1/2] fbdev: au1100fb: Fix off-by-one in setcolreg palette check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-kbug-l3937-v1-1-2e213ff2821f@illinois.edu>
References: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
In-Reply-To: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049712; l=980;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=Qwi26HR8KVZR01/4/wlaNzdBJCRjKebbdm5HUkR3u6o=;
 b=NJTOKd33ap4tM+V/udz9bv4NYJkQGcrER0vsLQlh27VyFtc+PC2RfZHaWwqdaPOEjDmcOc3vr
 uXsGBixb9jfBzsAKrBx4JU4YOjYBk6D2NCWyAx3AqHEHSChkzwGMPmy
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

In truecolor mode au1100fb_fb_setcolreg() rejects only regno > 16, but
the pseudo palette has 16 entries. An FBIOPUTCMAP ioctl that sets color
register 16 writes one u32 past the end of the palette. Reject
regno >= 16.

Found by a static analysis tool.

Fixes: 3b495f2bb749 ("Au1100 FB driver uplift for 2.6.")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/video/fbdev/au1100fb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/au1100fb.c b/drivers/video/fbdev/au1100fb.c
index 1b29542aa69d..c5ae86fa5066 100644
--- a/drivers/video/fbdev/au1100fb.c
+++ b/drivers/video/fbdev/au1100fb.c
@@ -568,7 +568,7 @@ static int au1100fb_fb_setcolreg(unsigned regno, unsigned red, unsigned green, u
 
 	if (fbi->fix.visual == FB_VISUAL_TRUECOLOR) {
 		/* Place color in the pseudopalette */
-		if (regno > 16)
+		if (regno >= 16)
 			return -EINVAL;
 
 		palette = (u32*)fbi->pseudo_palette;

-- 
2.56.1


