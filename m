Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE6A606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hMX94z30
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 372D010E6D2;
	Sun, 20 Dec 2026 11:04:12 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53F5610F10F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9r
 3iNXC3dPjTOUiIWPgjy2Wdzn1xeAjw1dE2KS1HCXg=; b=hMX94z304kEOKBFX/u
 hLju871S3Hs4w5I5hMX76Q02D0MUKt68buO5Wwa5JZHlNNexiw18rEJqLwv9lTgR
 J/UKi0+k+SQWdYHM5RKK5XShBPFbRdJNawq7hEErVrepcGKuXb88P9KR21d2HrK5
 34qH3fMLcH9zq20ouZw5Zol/I=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzsmtp4 (Coremail) with SMTP id PygvCgB3Q3WRHCVr_81VMg--.19348S2;
 Fri, 18 Dec 2026 19:44:24 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH] accel/ivpu: Protect context_xa lookup with xa_lock in
 ivpu_mmu_irq_evtq_handler()
Date: Fri, 18 Dec 2026 19:44:11 +0800
Message-ID: <20261218114411.44456-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgB3Q3WRHCVr_81VMg--.19348S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4rKw18Gw1xZF4xCF17Wrg_yoW5KFWfpF
 y5JFy5Ar18XFyF93Z3Za1UJFyruw4SqFWfWF92g3sa9w15urn5GrW8tw1aqr4jgr1rGF43
 t3yUKFyUAF1DZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_Z2-UUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC1BlRc2slHJns1wAA3f
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In ivpu_mmu_irq_evtq_handler(), the faulty context is looked up via
xa_load(&vdev->context_xa, ssid), and file_priv->has_mmu_faults is then
read and written without holding vdev->context_xa's lock.

xa_load() only takes rcu_read_lock() internally and drops it before
returning. Meanwhile, file_priv_release() unbinds the context via
xa_erase_irq(&vdev->context_xa, file_priv->ctx.id) in file_priv_unbind()
and immediately frees file_priv with kfree(file_priv) without waiting for
an RCU grace period or synchronizing with the IRQ handler. A concurrent
file_priv_release() on another CPU can therefore free file_priv right
after xa_load() returns, causing a use-after-free read and write on
file_priv->has_mmu_faults in IRQ context.

Commit 0240fa18d247 ("accel/ivpu: Dump only first MMU fault from single
context") originally held xa_lock(&vdev->context_xa) around this lookup
and flag update, and commit 4480912f3f8b ("accel/ivpu: Move parts of MMU
event IRQ handling to thread handler") dropped the lock when refactoring
the handler.

Protect the xa_load() lookup and file_priv->has_mmu_faults check/update
with xa_lock_irqsave() and xa_unlock_irqrestore() (matching
XA_FLAGS_LOCK_IRQ and remaining safe in both hard IRQ and threaded IRQ
contexts), and defer ivpu_mmu_dump_event() until after releasing the
lock.

Fixes: 4480912f3f8b ("accel/ivpu: Move parts of MMU event IRQ handling to thread handler")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including file_priv_unbind() calling
xa_erase_irq(), file_priv_release() calling kfree(file_priv), and commit
4480912f3f8b removing xa_lock() from ivpu_mmu_irq_evtq_handler()) were
manually traced and verified against drm-misc-fixes and drm-misc-next.
Compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

 drivers/accel/ivpu/ivpu_mmu.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_mmu.c b/drivers/accel/ivpu/ivpu_mmu.c
index c846499d9..118b200c5 100644
--- a/drivers/accel/ivpu/ivpu_mmu.c
+++ b/drivers/accel/ivpu/ivpu_mmu.c
@@ -943,12 +943,15 @@ int ivpu_mmu_disable_ssid_events(struct ivpu_device *vdev, u32 ssid)
 void ivpu_mmu_irq_evtq_handler(struct ivpu_device *vdev)
 {
 	struct ivpu_file_priv *file_priv;
+	unsigned long flags;
 	u32 *event;
 	u32 ssid;
 
 	ivpu_dbg(vdev, IRQ, "MMU event queue\n");
 
 	while ((event = ivpu_mmu_get_event(vdev))) {
+		bool dump_event = false;
+
 		ssid = FIELD_GET(IVPU_MMU_EVT_SSID_MASK, *event);
 		if (ssid == IVPU_GLOBAL_CONTEXT_MMU_SSID ||
 		    ssid == IVPU_RESERVED_CONTEXT_MMU_SSID) {
@@ -957,13 +960,16 @@ void ivpu_mmu_irq_evtq_handler(struct ivpu_device *vdev)
 			return;
 		}
 
+		xa_lock_irqsave(&vdev->context_xa, flags);
 		file_priv = xa_load(&vdev->context_xa, ssid);
-		if (file_priv) {
-			if (!READ_ONCE(file_priv->has_mmu_faults)) {
-				ivpu_mmu_dump_event(vdev, event);
-				WRITE_ONCE(file_priv->has_mmu_faults, true);
-			}
+		if (file_priv && !READ_ONCE(file_priv->has_mmu_faults)) {
+			WRITE_ONCE(file_priv->has_mmu_faults, true);
+			dump_event = true;
 		}
+		xa_unlock_irqrestore(&vdev->context_xa, flags);
+
+		if (dump_event)
+			ivpu_mmu_dump_event(vdev, event);
 	}
 
 	queue_work(system_percpu_wq, &vdev->context_abort_work);
-- 
2.53.0

