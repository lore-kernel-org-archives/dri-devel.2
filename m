Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A8A606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 15:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYrGpunR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04B4A10E31A;
	Sat,  2 Jan 2027 15:05:31 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA95610E31A
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 15:05:24 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f84129609cso12596075ad.0
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 07:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798902324; x=1799507124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+9Nn/U7VqVZjSqWvgot/tFhsX1v+c7N/wQMvPCOkVzo=;
 b=DYrGpunRl/CGwqJJ/Gw7YV5BLfJbqG4YHUZcCUBdYtFj+Qn/Fs4/nfAk+GCbP7Azby
 J4J7B079n//U7ANovcnwEITgvx74sOZd430PGtBe5QQ7GaldSiXhCMnYTFJu/S+qJdek
 axgbzXyaqMjFfyWXWo4Cl3tcp3K7o0S1kjJ2+Q4KL86ajZ5I+pvRngcPf8RJbqLN8T7S
 vbG/AzU1S+NN1TGD4bO5ynHj4t8+DSBPQ1QvCqMc5bH5a+a8U2of4A+Un8IsMC9/ww5p
 Oc1qHBChNuGKk1Nzj7s+etQxKz2iXSACqKc0NN0ELYFQ2Gsj98f6uniRgaPr28+n4Foz
 OWhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798902324; x=1799507124;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+9Nn/U7VqVZjSqWvgot/tFhsX1v+c7N/wQMvPCOkVzo=;
 b=J4GAHqMw6DZ4AlcNYrhk/UwuQOzkNccBBBMQcYt62fSt0JnNgOO0GmhfXmDuBU+UqM
 l0mB1yELRn6n5wdClI4die3ZqMMR7Ev9UC/dgoj/vu7jd+TQhNZa6ccTXiVWodGNcIlP
 ancWVJJhoGBTzvIqgE9tF1O1Al9pjnj9BULNCn/w16FxiWSm/xLFH/+b3liumyGyVsj2
 vqqb25JNT+WKMje797vMJOS3KzRX7vG91aEjt34l/zmkhuLSMkdxGFrrtXNNo4g2Djxo
 mOSOTD3x7Mkb0p+eXTj8Bpqw7ZRFbNJW90sfyPcu37X2no+ZOM7ysLgagX0EQE+cgCr9
 /5jg==
X-Forwarded-Encrypted: i=1;
 AL+hErGlz1+JaV0Sx4pE7a8SqMxRFB64fUZyBDbNhSel80kYZFKR607idbffJMdGXIFiJwkSt49paPzeCNQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRxlkVy/s+Cjs1NHDXYF7WAOWE4HwfXBLqYQRrBr7saCHBmWLw
 3lZV5iC4aWDetB1khQea/2Jw1S3Yky3leeE77hXmRdGTUtZrVvbcs416
X-Gm-Gg: AZFdTZdfc55HzpNO8DvO6VrxI68ukdIYgaZKV/DyHwY+/zi/GX+y/jnAGlr4DwZrLjb
 0n8++hebi8RxMmbR8jXV5pIUGlDjglPdF1YoMT72mkQTK9B1XScC5fuoCvxtK83Ry8R4YnpKOYK
 BXbbDT1eI3jei1/svsi0+m93LayePkJpsNnA+VzUJzMGEvYjzYT4V2JXyIGvb3UUloHNWlU2AK8
 tdVuggj+j7zWLlGsUgMvZqtdXE8UzgZWA8pi02fEZIV7E6iohqlT2KAttbbnZzOkw3n552MEAHs
 jlCazS4BKrvTVEk7j5LGCwNcRjtncl/BXuzHgiCxjfkStSeINP8zupqXBBBUvSd6WefoAH8xxbC
 CqQro45vjuvCnLZSJWdsLy1Mxv0vO6ud/s6wN+LjZiWCxShXfL9HqOrsING/QfJ5Xkl7kWR2szZ
 GSZ61/ofj23kG0Mjpdsi8+QQDsIy2w+v2avyAaZU4sZxEQB2GbMeqAEzv9Z22tcwOqltXCe93Iv
 uyvJzZQvA56O2uQIU92TcObJYIpgynUGiPsMGFtIB+zhUCaNNsFwtuNsUAeI8aySr4tc4mutpvx
 uO16AY02jfZsXPWHkMbX9CLNoOMR1dwJpWh0dAlc7ujk3Xo=
X-Received: by 2002:a17:903:1c3:b0:2f7:4e7b:593c with SMTP id
 d9443c01a7336-2f77215162fmr461914575ad.4.1798902324015; 
 Sat, 02 Jan 2027 07:05:24 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7ec110867sm155491585ad.13.2027.01.02.07.05.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 07:05:23 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/xe: avoid UAF on group->cgp_update_q in CGP_SYNC_DONE
 handler
Date: Sat,  2 Jan 2027 23:05:18 +0800
Message-ID: <20270102150518.3947609-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_guc_exec_queue_group_cgp_sync() records a non-refcounted pointer to
@q in group->cgp_update_q before sending an asynchronous H2G CGP_SYNC on
the primary queue's GuC ID.  When a secondary multi-queue is destroyed,
disable_scheduling_deregister() and deregister_exec_queue() complete
teardown synchronously via handle_multi_queue_secondary_sched_done() and
handle_deregister_done() without waiting for group->sync_pending or
clearing group->cgp_update_q, freeing q->guc and q.

When the asynchronous G2H CGP_SYNC_DONE later arrives for the still-live
primary queue, xe_guc_exec_queue_cgp_sync_done_handler() dereferences
the dangling group->cgp_update_q pointer to clear
upd_q->guc->multi_queue.{registering_cgp,updating_cgp}, causing a
use-after-free read and write.

Those two flags are only ever inspected in
guc_exec_queue_revert_pending_state_change() when
q == READ_ONCE(group->cgp_update_q) && READ_ONCE(group->sync_pending),
and both are unconditionally overwritten on the next
xe_guc_exec_queue_group_cgp_sync() call.  Simply clear
group->cgp_update_q without dereferencing it in
xe_guc_exec_queue_cgp_sync_done_handler().

Found via AI-assisted code review (Gemini) and manually verified.
Compile-tested only (W=1 on x86_64); not runtime-tested on hardware.

Cc: stable@vger.kernel.org
Fixes: 116a19d83efe ("drm/xe/multi_queue: track and recover lost CGP updates across VF migration")
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index a92d99026..781632758 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3776,7 +3776,7 @@ int xe_guc_exec_queue_cgp_sync_done_handler(struct xe_guc *guc, u32 *msg, u32 le
 {
 	struct xe_device *xe = guc_to_xe(guc);
 	struct xe_exec_queue_group *group;
-	struct xe_exec_queue *q, *upd_q;
+	struct xe_exec_queue *q;
 	u32 guc_id = msg[0];
 
 	if (unlikely(len < 1)) {
@@ -3798,12 +3798,7 @@ int xe_guc_exec_queue_cgp_sync_done_handler(struct xe_guc *guc, u32 *msg, u32 le
 	 * tracking so a later migration does not needlessly replay it.
 	 */
 	group = q->multi_queue.group;
-	upd_q = READ_ONCE(group->cgp_update_q);
-	if (upd_q) {
-		upd_q->guc->multi_queue.registering_cgp = false;
-		upd_q->guc->multi_queue.updating_cgp = false;
-		WRITE_ONCE(group->cgp_update_q, NULL);
-	}
+	WRITE_ONCE(group->cgp_update_q, NULL);
 
 	/* Wakeup the serialized cgp update wait */
 	WRITE_ONCE(group->sync_pending, false);
-- 
2.98.0

