Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEEB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQdwWEMl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60ABA10EA52;
	Sun, 27 Dec 2026 17:19:55 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 047F810E373
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:02:01 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38a2a394335so5515250eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 09:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798304521; x=1798909321; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+by1DDi6pBvvcKvuImtwr3sRftCi8bAMsANOk9U8zSs=;
 b=lQdwWEMlfxa1h/7SGl2GjIp8+nYXyd7MD6tqeEjwDGz1H6ftjiKJpdY9JXFIHY0Qgs
 KED/NWUOTlApJgRIIxdjvdZ4m1A8h2pnpIHuglX99+Zb5u+RZJnFiFj2CALhVsY4J+hJ
 7bh/jeUXeDV0AnDi2hOyZY6efeJYhZyk/UEP3vZX3BbeaMJBnfDoopTaARZguDGMNqIJ
 pVZTE1BeURHG15JkA9kVzhKDlf4+Kcxexal39wyUXFaCPWpRsWMzWdyyRorPz0gSUdvk
 tbBPkQ6B5LYYxQq7xFHYVg31lUaPIU36sqPyWxBHVO7CJk/j1QRw5qXWbPgpzAQ5idma
 1FwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798304521; x=1798909321;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+by1DDi6pBvvcKvuImtwr3sRftCi8bAMsANOk9U8zSs=;
 b=ziL46F4XL7Rn1MSVMUQLPpWm+nHEE2j+vpBxnT/OymSxbNx7XR7eEgIhs7TrEyLSPC
 cR66muDE61UGmZSsStM3xM6dChwx7X5/qRdcs16Uu7axkEaRnuyPhurYnDsVnDqEEWmD
 MLBSI3d468CbD3prhZi7AfB2oKz7sFSyqjsH6e/geg+6W7nEDKDqnYjIgspEqS8M3SJ4
 Po01OxIGir8y4PJMzbNwdCC43d3z5RvPfeiPJHbDXpjNfFJJ1U65p3is+3fRNci/gc4F
 pd0TJXZ9Di4JcKGqzP7SDehTGhXtv4x9BTyZ1Ix8G25+tTR4whUseP+SwyI/8zXv/VMp
 z8dA==
X-Gm-Message-State: AB4q+uG5RNwZFYTCEqLja0lL4c0Ms/1rvZRZg5SCiTX4oQJTmeGt1WDi
 BP72DSw9d/BlU7X5XS+UBq3EEhj0Zuh1KiEzkCctvqVUXMM8qO2uEv5QfNMy5sZ9
X-Gm-Gg: AZFdTZdBZDwoxJy+3XMlsxiEYk9gYD/uJtYvlt0ZgUaPhYBeyWHmTVxe6kd0Kuj71Ro
 O8Das+ov+ZHdJqhZW+MX/3jpOlk+PSBodxX214mtbQVHnsG0BYZ6quwJsZov6qPw2CV7Tqnaqw4
 TkVEhXWpERc1nOVzKvsEaH+K/7VtEYb6lJbcXrGQW2LnDAY84OfY2JX8yijteQhU7jDbHgLsDXp
 /xVnDZ6efFcvZf+z8BIJA7iWju1Dy8PPTFLBtpzahkVGSZ1UuSt5DFr/3ssEmcOA+lz9VHj6s4y
 5A7zM7j9YoA9QNj+jd+d1Guj9SneXD5W+ZnK28qoytETAnrGB2iHQ4LFcjJ55hWb94I1PVq6oDX
 /4eH2X3kpvB+4ci740XMAzq+dTHwnGkONSA8oHBdziLLezNU6VGvf9XzG6kzEXtcI9FdxSnep0H
 fVB1EfbQkGtcdQ3Y89aKM+zRoME6MGhtBawkXjYCqqasdQVNwgmp4e2v/QDsDkqt3/HdkDtBTo6
 4ZBJN0IbCUzGOxRDBu53jB1eZX1ekuYC6S8BqX0RxBUmwGG7r9LRIyuODTT7uN47+SGsvnt62BP
 pK0mcU54GC06hPLi6Qu3ekH/B8w4aevEvYzIlFDkpypOd3P9JuUTbSyb6Snwj5A6vTRVuqO3trd
 /7mXGUHQijWwhFCLRmDwu6v/n7dbjmK/dzCVq3LFYLPtKqkq5aeMoZN/+phin83hJn7gi5EI=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id
 5a478bee46e88-38b1822f399mr20886067eec.8.1798304520788; 
 Sat, 26 Dec 2026 09:02:00 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19298140eec.9.2026.12.26.09.01.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 09:02:00 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang7@gmail.com>, Chunyan Zhang <zhang.lyra@gmail.com>
Subject: [PATCH] drm/sprd: Don't let signals cut the DPU waits short
Date: Sat, 26 Dec 2026 22:30:41 +0530
Message-ID: <20261226170153.3089-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The waits for the DPU stop & register update are interruptible, but
the code only checks for an timeout. With a signal pending they return at it
once, and the driver goes on as if the hardware was done. For the stop
it even marks the DPU as stopped while it is still running.

These run in the atomic commit path, which cannot return an error to
restart the syscall, so to fix this, lets make the waits uninterruptible. 
Also, They are limited to 500 ms anyway.

Fixes: b07bcf34b6c9 ("drm/sprd: add Unisoc's drm display controller driver")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/gpu/drm/sprd/sprd_dpu.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/sprd/sprd_dpu.c b/drivers/gpu/drm/sprd/sprd_dpu.c
index 8fa3c733c..0156c3daa 100644
--- a/drivers/gpu/drm/sprd/sprd_dpu.c
+++ b/drivers/gpu/drm/sprd/sprd_dpu.c
@@ -133,8 +133,8 @@ static int dpu_wait_stop_done(struct sprd_dpu *dpu)
 	if (ctx->stopped)
 		return 0;
 
-	rc = wait_event_interruptible_timeout(ctx->wait_queue, ctx->evt_stop,
-					      msecs_to_jiffies(500));
+	rc = wait_event_timeout(ctx->wait_queue, ctx->evt_stop,
+				msecs_to_jiffies(500));
 	ctx->evt_stop = false;
 
 	ctx->stopped = true;
@@ -154,8 +154,8 @@ static int dpu_wait_update_done(struct sprd_dpu *dpu)
 
 	ctx->evt_update = false;
 
-	rc = wait_event_interruptible_timeout(ctx->wait_queue, ctx->evt_update,
-					      msecs_to_jiffies(500));
+	rc = wait_event_timeout(ctx->wait_queue, ctx->evt_update,
+				msecs_to_jiffies(500));
 
 	if (!rc) {
 		drm_err(dpu->drm, "dpu wait for reg update done time out!\n");
@@ -761,13 +761,13 @@ static irqreturn_t sprd_dpu_isr(int irq, void *data)
 	/* dpu update done isr */
 	if (reg_val & BIT_DPU_INT_UPDATE_DONE) {
 		ctx->evt_update = true;
-		wake_up_interruptible_all(&ctx->wait_queue);
+		wake_up_all(&ctx->wait_queue);
 	}
 
 	/* dpu stop done isr */
 	if (reg_val & BIT_DPU_INT_DONE) {
 		ctx->evt_stop = true;
-		wake_up_interruptible_all(&ctx->wait_queue);
+		wake_up_all(&ctx->wait_queue);
 	}
 
 	if (reg_val & BIT_DPU_INT_VSYNC)
-- 
2.46.0

