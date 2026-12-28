Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78101606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZMkIW5r6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFDC810F4B7;
	Tue, 29 Dec 2026 10:22:12 +0000 (UTC)
X-Greylist: delayed 628 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 21:04:07 UTC
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net
 (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
 by gabe.freedesktop.org (Postfix) with ESMTP id 94FFA10E6C9;
 Mon, 28 Dec 2026 21:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=lW9mj
 EMJ/uZCFFw2Aa9EIQFj5T12kkIFNHexv/KTHaM=; b=ZMkIW5r62faBdOSaMMa7W
 QSxG8zA+HlHHykGoGn2mXXlvF50Z0TCGXq/hdrtg7a7NJvO8hyJJAKhttUFYy5mt
 LYqc09Xd9G9ofQ8S3t0IQ1mBJE6vsUxNiYquv8HhmL3US4HmfNLAYqgnNxjtNFwE
 W8gAp9gNAUB4YxWqgZL+qg=
Received: from localhost.localdomain (unknown [59.66.217.214])
 by web4 (Coremail) with UTF8SMTPA id ywQGZQDnuDzDzjJr70lEAA--.33201S2;
 Tue, 29 Dec 2026 05:04:04 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: imagination@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/imagination: Avoid deadlocks between GPU reset and the
 watchdog
Date: Tue, 29 Dec 2026 05:04:02 +0800
Message-ID: <20261228210402.70242-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ywQGZQDnuDzDzjJr70lEAA--.33201S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF15tw1UKw1fGF1kCF4xXrb_yoW5uFyrpr
 Z3Casxt3yxXF4IqrsFq3WkZa48ua10ya47Jr15Kr9a9a15Wr95tr1Fqa4UJFWrArZ7Z3y3
 Xr1avrWrZFWjgF7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
 vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
 52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtV
 WrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
 I48JMxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVWxMxAIw28IcxkI7VAKI48JMxC20s
 026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
 JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
 v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IY
 s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
 0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bI739UUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A firmware-requested soft reset runs in the threaded IRQ handler and
calls pvr_power_reset(pvr_dev, false), which holds reset_sem for writing
while pvr_power_fw_disable() calls cancel_delayed_work_sync() on the
watchdog. If pvr_watchdog_worker() detects a KCCB stall and calls
pvr_power_reset(pvr_dev, true), it blocks on down_write(&reset_sem) and
deadlocks with cancel_delayed_work_sync(). Conversely, if a hard reset
takes reset_sem first and calls disable_irq(pvr_dev->irq), it waits for
the IRQ thread while the IRQ thread blocks on reset_sem.

Use non-blocking cancel_delayed_work() in pvr_power_fw_disable() when
called under reset_sem (!rpm_suspend), and guard KCCB stall polling in
pvr_watchdog_worker() with down_read_trylock(&pvr_dev->reset_sem) and a
!pvr_dev->lost check so an in-flight watchdog poll skips KCCB checks
while a reset holds reset_sem or after a failed reset marks the device
lost. On a hard reset, call disable_irq(pvr_dev->irq) before acquiring
reset_sem (re-enabling it if the device is already marked lost) so the
IRQ thread cannot block on reset_sem while disable_irq() waits for it.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/gpu/drm/imagination/pvr_power.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913..62ddbee42 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -96,7 +96,10 @@ pvr_power_fw_disable(struct pvr_device *pvr_dev, bool hard_reset, bool rpm_suspe
 	int err;
 
 	if (!hard_reset) {
-		cancel_delayed_work_sync(&pvr_dev->watchdog.work);
+		if (rpm_suspend)
+			cancel_delayed_work_sync(&pvr_dev->watchdog.work);
+		else
+			cancel_delayed_work(&pvr_dev->watchdog.work);
 
 		err = pvr_power_request_idle(pvr_dev);
 		if (err)
@@ -217,10 +220,13 @@ pvr_watchdog_worker(struct work_struct *work)
 	if (pm_runtime_get_if_in_use(from_pvr_device(pvr_dev)->dev) <= 0)
 		goto out_requeue;
 
-	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
+	if (!down_read_trylock(&pvr_dev->reset_sem))
 		goto out_pm_runtime_put;
 
-	stalled = pvr_watchdog_kccb_stalled(pvr_dev);
+	stalled = !pvr_dev->lost &&
+		  READ_ONCE(pvr_dev->fw_dev.initialised) &&
+		  pvr_watchdog_kccb_stalled(pvr_dev);
+	up_read(&pvr_dev->reset_sem);
 
 	if (stalled) {
 		drm_err(from_pvr_device(pvr_dev), "FW stalled, trying hard reset");
@@ -521,17 +527,20 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
 	 */
 	WARN_ON(pvr_power_get_clear(pvr_dev));
 
+	if (hard_reset)
+		disable_irq(pvr_dev->irq);
+
 	down_write(&pvr_dev->reset_sem);
 
 	if (pvr_dev->lost) {
+		if (hard_reset)
+			enable_irq(pvr_dev->irq);
 		err = -EIO;
 		goto err_up_write;
 	}
 
 	/* Disable IRQs for the duration of the reset. */
-	if (hard_reset) {
-		disable_irq(pvr_dev->irq);
-	} else {
+	if (!hard_reset) {
 		/*
 		 * Soft reset is triggered as a response to a FW command to the Host and is
 		 * processed from the threaded IRQ handler. This code cannot (nor needs to)
-- 
2.25.1

