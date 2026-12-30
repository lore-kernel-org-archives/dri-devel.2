Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7936B606A695
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=YzuS6XdF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D432610E1CA;
	Wed, 30 Dec 2026 01:55:04 +0000 (UTC)
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 210A710E1CA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:54:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 61CCB1780A7; Wed, 30 Dec 2026 02:54:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
 s=dkim; t=1798595696; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=YOauRdz2AcAo33sBg8mmtr/hD1J5hQ5UNjzedQ3vXag=;
 b=YzuS6XdF+B2w8VNMC0Nh7rJzT4my6gz+wo4CdrpSUmf5F1sWup8P/iSGoemtfyEclder97
 NvtrPBkyyUtiuAqghRq0dWf0i/USCETt9AKwrm4pZBw8DFYyHkBTkdidbuB2FEYFQGbvXv
 Vvg9kbrHBGxz6qhJDJr5QKN4QT6pu08/VNtWCWtrUTCXwGj0wbdcbyVKNVmdKtM+xfcogy
 zWh9/2H5P7Ei2gAl/ffgeZNq6SKBGIgCNp+hDa4CjlKsqg1QdI3ZCVD783Ip905gT52GfM
 QS+JFi6NrKjBd9E/wlbkiEFODCrVDQyTuKCI0OXBui36Jt8BvA414pOO0O+cGA==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Helge Deller <deller@gmx.de>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Yao Yiqi <yyaqia@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] fbcon: Keep the cursor blinking when the console lock is busy
Date: Wed, 30 Dec 2026 02:54:53 +0100
Message-ID: <20261230015453.2106011-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fb_flashcursor() gives up when it can't get the console lock, and does not
queue itself again. The cursor then stops blinking until the next console
output. With a slow serial console I see this now and then after booting.

Queue the work for the next blink in that case.

Fixes: 3b0fb6ab25dd ("fbcon: Use delayed work for cursor")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
Tested on a TrimUI Smart Pro (A133) with kernel 7.4 and a serial console
at 115200 baud: after printing 1500 lines to the kernel log, the cursor
still blinks, and it stops when I turn blinking off in sysfs.

The patch and its description were written with Claude Opus 5.6, an AI
coding assistant.

 drivers/video/fbdev/core/fbcon.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 6013b8422..741ac4933 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -404,8 +404,15 @@ static void fb_flashcursor(struct work_struct *work)
 	/* instead we just fail to flash the cursor if we can't get
 	 * the lock instead of blocking fbcon deinit */
 	ret = console_trylock();
-	if (ret == 0)
+	if (ret == 0) {
+		/*
+		 * Try again at the next blink. If the blinking was stopped
+		 * meanwhile, that run sees cursor_blink_on and ends it.
+		 */
+		queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
+				   par->cur_blink_jiffies);
 		return;
+	}
 
 	/* protected by console_lock */
 	info = par->info;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

