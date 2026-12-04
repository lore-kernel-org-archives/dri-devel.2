Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82103606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:08:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC1181130ED;
	Fri,  4 Dec 2026 16:08:51 +0000 (UTC)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net
 (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
 by gabe.freedesktop.org (Postfix) with ESMTP id 93E1A1130EA
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
 Message-Id:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=c5a9bQeksTAImqcKosSQJ3eLrJoJFJnGzg
 eyr5eWRjI=; b=R8nzG6u3dbJ6EKzIzNya++22OImzPK7rD9agL6QzqFJvdfwqMd
 57DCgsTetYczI/1sajaoziNVgZesfi0FTTK27/w6RxTvtcL8VauJiZTCpJHcNLdN
 3PdFa23xzrdeEe7hmPkprXPwlWVRtDHXvWmJdVXRF2xPEsCrQENKDtwTM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
 by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id
 BLQMCkBWnQKE5RJrRt2NAg--.49773S3; 
 Sat, 05 Dec 2026 00:08:37 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bernie Thompson <bernie@plugable.com>,
 Simona Vetter <simona.vetter@ffwll.com>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2 2/2] fbdev: fbmem: don't fail registration when fbcon
 cannot take over
Date: Sat,  5 Dec 2026 00:08:35 +0800
Message-Id: <20261204160835.16470-2-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204160835.16470-1-25031212351@stu.xidian.edu.cn>
References: <20261204093601.9900-1-25031212351@stu.xidian.edu.cn>
 <20261204160835.16470-1-25031212351@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BLQMCkBWnQKE5RJrRt2NAg--.49773S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy8Xw1UXFWfXF4kGr45KFg_yoW8Cw1fpF
 s8Ka45KrZ8tr4Uuw4Uua1I9F95C3Z7WrWF9FW7t3W5Zrs8XrW09rWUJa4UGa45Ar1xAry0
 qF4UJw48uFW5ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUQvb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY
 1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
 xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2
 jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YV
 CY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_JwCF04k20xvY
 0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I
 0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAI
 cVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcV
 CF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIE
 c7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jTnm_UUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oJSwAAss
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

do_register_framebuffer() installs the framebuffer in registered_fb[],
sets its reference count and registers it with fbcon. It then returns
the result of fbcon_fb_registered() to the caller, so a failed console
takeover is reported as a registration failure even though the
framebuffer itself is fully registered.

A driver can reject fbcon's internal fb_open() call, which makes the
takeover fail. The driver then frees the fb_info because it was told
that registration failed, leaving a dangling entry in registered_fb[]
and triggering the reference-count warning in framebuffer_release().

Console takeover is auxiliary. Report success once the framebuffer is
registered and leave the console unbound if the takeover failed.

Fixes: 97b67986f145 ("fbcon: call fbcon_fb_(un)registered directly")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/video/fbdev/core/fbmem.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index c8aa163b0ecf..2f6d6be673b4 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -535,7 +535,13 @@ static int do_register_framebuffer(struct fb_info *fb_info)
 	}
 #endif
 
-	return fbcon_fb_registered(fb_info);
+	/*
+	 * The framebuffer is registered now. A failed console takeover
+	 * is not a registration failure; reporting it would make drivers
+	 * free a live fb_info and leave registered_fb[] dangling.
+	 */
+	fbcon_fb_registered(fb_info);
+	return 0;
 }
 
 static void unbind_console(struct fb_info *fb_info)
-- 
2.34.1

