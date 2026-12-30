Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AA2606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EJAiBGaA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD85B10E1D0;
	Wed, 30 Dec 2026 14:23:33 +0000 (UTC)
X-Greylist: delayed 149399 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 14:23:27 UTC
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net
 [4.193.249.245])
 by gabe.freedesktop.org (Postfix) with ESMTP id 3155510E1D0;
 Wed, 30 Dec 2026 14:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=H+FjF
 na3bYbLL71xRjRR85owu0c7FKdYlyPfMvodZkI=; b=EJAiBGaA1MIXQcTqi6Ij0
 3fbpIuqWpqiWMRJh1C7guMdCRXi7KbUbUX0SSpZXJ1W2Qa44OcZKTaztykZct3s/
 308hJtSlgpWaqEG1Ud9LmQyTOQJc8hEZHEizcIC2+QSIhf3H8nSFK0CQvNrTiJJ5
 k7TFHbGt1gknjfL2zBXvIc=
Received: from localhost.localdomain (unknown [59.66.217.214])
 by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7fXEzVrpklbAA--.10021S2;
 Wed, 30 Dec 2026 22:23:20 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>,
 Matt Coster <opensource@mtcoster.net>, Ryan Brue <ryanbrue.dev@gmail.com>,
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/imagination: Avoid deadlock between GPU reset and the
 watchdog
Date: Wed, 30 Dec 2026 22:23:16 +0800
Message-ID: <20261230142316.86098-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQDXW7fXEzVrpklbAA--.10021S2
X-Coremail-Antispam: 1UD129KBjvJXoW3AF4xKry5ury7Cw1xCFy8Zrb_yoW7KrWrpF
 Z8A3W7trWxXF42qr47Xw48Aa45ua1Fya45Gr1rGwn29Fs0qrnYyr1Fqa45Ja4rJrZ3Zay3
 JrnFvrWrZayUKrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
 0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
 Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
 FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ry5Mx
 AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
 Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
 xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
 JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcV
 C2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07brjgsUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQMRCWs0MH-0VwABso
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

A firmware-requested soft reset holds reset_sem for writing while
pvr_power_fw_disable() waits for the watchdog work to finish. If the
watchdog has detected a stalled KCCB and is trying to start a hard
reset, it waits for the same write lock. Neither task can proceed.

In the threaded IRQ path, switching to disable_irq_nosync() for soft
resets exposed this wait by allowing the reset to reach the synchronous
cancellation.

Cancel the watchdog without waiting during a soft reset. Keep synchronous
cancellation for runtime suspend. Have the watchdog try to take reset_sem
for reading before polling the KCCB and skip the poll if a reset is in
progress, the device is lost or the firmware is not ready.

Sample the reset counter under the read lock and check it again under
the write lock before disabling interrupts. If another reset intervened,
skip the stale hard reset. An unnecessary hard reset could otherwise
mark contexts with unfinished jobs as faulty.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Fixes: a55c2a5c8d68 ("drm/imagination: Fix deadlock in soft reset sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
Changes in v2:
- Leave IRQ masking after taking reset_sem so readers waiting for KCCB
  completions can still receive interrupts.
- Check the reset counter before acting on a watchdog stall.
- Narrow the subject and scope to the watchdog deadlock.

Ryan Brue's v2 4/4 separately proposes moving firmware-requested resets
out of the IRQ thread. The patches overlap in pvr_power.c. A
three-way merge on top of his four-patch series built successfully.
https://lore.kernel.org/dri-devel/20261218-rbrue-suez-pvr-pre-reset-lock-v2-4-eb74ddfaa7a7@gmail.com/

Static concurrency analysis flagged the lock dependency. Code review
confirmed it. An out-of-tree module modelling the locking and workqueue
calls reproduced the wait in a 5-vCPU x86_64 QEMU guest with an 80 ms
delay at synchronous cancellation. The revised model skipped a stale
hard reset and still reset on a simulated persistent stall.
Built for arm64 with W=1. Not tested on PowerVR hardware.

v1:
https://lore.kernel.org/dri-devel/20261228210402.70242-1-wang-p23@mails.tsinghua.edu.cn/
https://lore.kernel.org/lkml/20261228205319.69717-1-wang-p23@mails.tsinghua.edu.cn/

 drivers/gpu/drm/imagination/pvr_device.h |  6 ++++
 drivers/gpu/drm/imagination/pvr_power.c  | 44 +++++++++++++++++++-----
 2 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index c246122b4caf..5f62fb962a5b 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -256,6 +256,12 @@ struct pvr_device {
 		 * KCCB has been stalled for.
 		 */
 		u32 kccb_stall_count;
+
+		/**
+		 * @watchdog.reset_count: Number of GPU resets started,
+		 * protected by @reset_sem.
+		 */
+		u32 reset_count;
 	} watchdog;
 
 	/**
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913d7c..fcea71954d60 100644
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
@@ -204,11 +207,16 @@ pvr_watchdog_kccb_stalled(struct pvr_device *pvr_dev)
 	return false;
 }
 
+static int
+pvr_power_do_reset(struct pvr_device *pvr_dev, bool hard_reset,
+		   const u32 *watchdog_reset_count);
+
 static void
 pvr_watchdog_worker(struct work_struct *work)
 {
 	struct pvr_device *pvr_dev = container_of(work, struct pvr_device,
 						  watchdog.work.work);
+	u32 reset_count;
 	bool stalled;
 
 	if (pvr_dev->lost)
@@ -217,17 +225,17 @@ pvr_watchdog_worker(struct work_struct *work)
 	if (pm_runtime_get_if_in_use(from_pvr_device(pvr_dev)->dev) <= 0)
 		goto out_requeue;
 
-	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
+	if (!down_read_trylock(&pvr_dev->reset_sem))
 		goto out_pm_runtime_put;
 
-	stalled = pvr_watchdog_kccb_stalled(pvr_dev);
-
-	if (stalled) {
-		drm_err(from_pvr_device(pvr_dev), "FW stalled, trying hard reset");
+	reset_count = pvr_dev->watchdog.reset_count;
+	stalled = !pvr_dev->lost &&
+		  READ_ONCE(pvr_dev->fw_dev.initialised) &&
+		  pvr_watchdog_kccb_stalled(pvr_dev);
+	up_read(&pvr_dev->reset_sem);
 
-		pvr_power_reset(pvr_dev, true);
-		/* Device may be lost at this point. */
-	}
+	if (stalled)
+		pvr_power_do_reset(pvr_dev, true, &reset_count);
 
 out_pm_runtime_put:
 	pm_runtime_put(from_pvr_device(pvr_dev)->dev);
@@ -511,6 +519,13 @@ pvr_power_get_clear(struct pvr_device *pvr_dev)
  */
 int
 pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
+{
+	return pvr_power_do_reset(pvr_dev, hard_reset, NULL);
+}
+
+static int
+pvr_power_do_reset(struct pvr_device *pvr_dev, bool hard_reset,
+		   const u32 *watchdog_reset_count)
 {
 	bool queues_disabled = false;
 	int err;
@@ -528,6 +543,17 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
 		goto err_up_write;
 	}
 
+	if (watchdog_reset_count) {
+		if (pvr_dev->watchdog.reset_count != *watchdog_reset_count) {
+			err = 0;
+			goto err_up_write;
+		}
+
+		drm_err(from_pvr_device(pvr_dev), "FW stalled, trying hard reset");
+	}
+
+	pvr_dev->watchdog.reset_count++;
+
 	/* Disable IRQs for the duration of the reset. */
 	if (hard_reset) {
 		disable_irq(pvr_dev->irq);
-- 
2.25.1

