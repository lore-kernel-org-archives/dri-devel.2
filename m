Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61DC606A684
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=JHFt08TS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1907C10E05D;
	Sat,  2 Jan 2027 13:22:31 +0000 (UTC)
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEF4610E37B;
 Sat,  2 Jan 2027 13:22:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 83436179D55; Sat, 02 Jan 2027 14:22:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
 s=dkim; t=1798896142; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=uK794DXB03Yw68z+stHJCt/q54fjQbNg8Bx/U4LobDk=;
 b=JHFt08TSjslUuFbGE5rJf9HJEIlMaE+gbgpG8zfYV9xLGGB2VxBfTUnloRqjhEIyEZ0bGr
 +ggbwzX4VXb52K6PLx07Z8goGw5MmHNtC9niIWrz6N/RDMFYGKdMUZe7Hlvm2Lqy7InvN7
 8GyraTYNPKYD/pgbNezuGII0eD/lVzp89QyQVSvOK9VShHF5UIfZMl9YgjLuliJgu7qYGr
 KIQrxK+uYV2qN/FXIEmlIERj0gXFCFravBcEhZq/UBk7K+Ex9gc8dJvYL2v/DduVV0Xz9K
 h0oks1xJzhci1fBrCh3SpnOBD9Ry9SxJdd5YC6OCQg4ay995hFyaLralTpMQtQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: Brajesh Gupta <brajesh.gupta@imgtec.com>,
 Ryan Brue <ryanbrue.dev@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, imagination@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/imagination: Fix deadlock between runtime suspend and FW
 requests
Date: Sat,  2 Jan 2027 14:22:14 +0100
Message-ID: <20270102132214.3441226-1-leow149@lucidmail.xyz>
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

A runtime suspend disables the IRQ and waits for the threaded handler to
finish. If that handler is processing a free list grow or reconstruction
request at this point, it takes a power reference to send the reply, and
waits for the suspend to finish. Neither of them gets any further, and all
later users of the GPU hang too:

  pvr_power_device_suspend        pvr_device_irq_thread_handler
    pvr_power_fw_disable            pvr_fwccb_process
      disable_irq                     pvr_free_list_process_reconstruct_req
        __synchronize_irq               pvr_kccb_send_cmd
                                          pm_runtime_resume_and_get

The handler doesn't need the reference, as the GPU stays powered until it
is done. Send the replies without one. The other caller of
pvr_fwccb_process(), the release of a free list, can run while the GPU is
suspended, so take the reference there.

Fixes: 74ef7844dd8c ("drm/imagination: Disable interrupts before suspending the GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
I ran into this on a TrimUI Smart Pro (A133P, GE8300, MIPS firmware) after
GPU hangs in an overclocking test. To reproduce it, I used a debug patch
that wakes the IRQ thread during each runtime suspend and lets it send a
HEALTH_CHECK command. With a power reference the first try hangs in the
same way as above. Without it, 95 out of 95 suspends went fine and the GPU
still worked. I haven't tested a real free list request during a suspend.

Ryan Brue's "drm/imagination: Fix deadlocks in the GPU reset" series moves
the release of free lists and the soft reset out of the IRQ thread. Those
can take a power reference there too, so both changes are needed. They
touch neighbouring lines, I can rebase if the series goes in first.

Written with Claude Opus 5.6.

 drivers/gpu/drm/imagination/pvr_ccb.c       |  5 +++++
 drivers/gpu/drm/imagination/pvr_free_list.c | 17 +++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index 7043b491f..4382f5ae9 100644
--- a/drivers/gpu/drm/imagination/pvr_ccb.c
+++ b/drivers/gpu/drm/imagination/pvr_ccb.c
@@ -177,6 +177,11 @@ process_fwccb_command(struct pvr_device *pvr_dev, struct rogue_fwif_fwccb_cmd *c
 /**
  * pvr_fwccb_process() - Process any pending FWCCB commands
  * @pvr_dev: Target PowerVR device
+ *
+ * The GPU has to stay powered during the call. The threaded IRQ handler can rely
+ * on this, as a runtime suspend waits for it before the power goes off. It must
+ * not take a power reference to send a reply: with a suspend already in
+ * progress, both would wait for each other. All other callers need a reference.
  */
 void pvr_fwccb_process(struct pvr_device *pvr_dev)
 {
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 43b6829fe..377baab8b 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -4,6 +4,7 @@
 #include "pvr_free_list.h"
 #include "pvr_gem.h"
 #include "pvr_hwrt.h"
+#include "pvr_power.h"
 #include "pvr_rogue_fwif.h"
 #include "pvr_vm.h"
 
@@ -391,7 +392,7 @@ void pvr_free_list_process_grow_req(struct pvr_device *pvr_dev,
 	resp->ready_pages = free_list->ready_pages;
 	pvr_free_list_put(free_list);
 
-	WARN_ON(pvr_kccb_send_cmd(pvr_dev, &resp_cmd, NULL));
+	WARN_ON(pvr_kccb_send_cmd_powered(pvr_dev, &resp_cmd, NULL));
 }
 
 static void
@@ -487,10 +488,14 @@ pvr_free_list_release(struct kref *ref_count)
 		/* Flush the FWCCB to process any HWR or freelist reconstruction
 		 * request that might keep the freelist busy, and try again.
 		 */
-		pvr_fwccb_process(free_list->pvr_dev);
-		err = pvr_fw_structure_cleanup(free_list->pvr_dev,
-					       ROGUE_FWIF_CLEANUP_FREELIST,
-					       free_list->fw_obj, 0);
+		err = pvr_power_get(free_list->pvr_dev);
+		if (!err) {
+			pvr_fwccb_process(free_list->pvr_dev);
+			err = pvr_fw_structure_cleanup(free_list->pvr_dev,
+						       ROGUE_FWIF_CLEANUP_FREELIST,
+						       free_list->fw_obj, 0);
+			pvr_power_put(free_list->pvr_dev);
+		}
 	}
 
 	WARN_ON(err);
@@ -636,5 +641,5 @@ pvr_free_list_process_reconstruct_req(struct pvr_device *pvr_dev,
 	memcpy(resp->freelist_ids, req->freelist_ids,
 	       count * sizeof(resp->freelist_ids[0]));
 
-	WARN_ON(pvr_kccb_send_cmd(pvr_dev, &resp_cmd, NULL));
+	WARN_ON(pvr_kccb_send_cmd_powered(pvr_dev, &resp_cmd, NULL));
 }

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

