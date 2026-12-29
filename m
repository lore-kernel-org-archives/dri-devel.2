Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26ADA606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLr3JGqp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C97F210F49E;
	Tue, 29 Dec 2026 10:20:22 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 357CF10E3C3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 05:18:21 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f7325b734cso6508835ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 21:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798521501; x=1799126301; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MUsekvleVzdOh+JnzEXrHxAe3KbQs/XrHCOFbglqt6U=;
 b=GLr3JGqpRO4b3CWCasuNcvWKDQcrnQD86a77upH07FbcRhJkiEWUhfzn0XCHCars4C
 jCGJ04f6UufFHE3tlkv5VNcZWNpPtRoY0zpa7TYNmCY+7LrKGTlCjpmInAKcbqaSNhxg
 siusQ4MUss6iFkDDJSZkWifhu6zhEqJ4JThizO6E63s4FjfpnfaKii9pjLFl2Us1GD+u
 /gOHHHoreHrzxOJCGvQYTe3vMPpb6WH2wL9sk5gIxM8lkPFbzCVeJwn2iVPWhMwKGgJO
 xQiD/0Ktb/BjGNEiIYzn0N7V9qWzAuBm8LqLyeMZJKO+Hd+ktrJf45m+TbeNreQEFsAY
 cK6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798521501; x=1799126301;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MUsekvleVzdOh+JnzEXrHxAe3KbQs/XrHCOFbglqt6U=;
 b=wjrpnTU3LIfVTTo4NLB9H4r0aM6VjXgk5Y7xtqL7I/Fu0w1cp6Fz971NgE+cmRBDwe
 JFHUIHetGRVLhunSfHhX1nJegrDWuIGvvx2OQYjzJ5oW0kSoMgPEP03s122cHRSuUjCx
 jkqwU0zEzV4QE0Tsd+aUtU21BMYQucv3eGtsHjWfHkwg6T1vTWlGWTu9npFuvtIruNaL
 3VQC4kSc0vwA/MzA/EokZUcWEp6g1dxDAlHNqOUa9KZaIuC9rdpZa04VQLcQUOC/aIDy
 gzXWSj2/xX5qg+LLq/VQ5+XxkA5KuabzA/cPul6hdokmpZsFgJSM2DoLpA4QLPTQIVAh
 h7og==
X-Forwarded-Encrypted: i=1;
 AL+hErECJLWTCSWPBXJBwM8yPXE5KLmjxYu2k/BG/Qfq7glERCSa+4OCvTAgH2szNrjpn74RK8WgDCDzE6U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFbHZIww8kUTfh8ZkwQFv7JNVmjtW2jeqsk54h5o02oO1oYwM6M
 qxPvuJLAu4dNWLrgR0QhMCSC27cfRxM5MKfm23vd3bVbrL1inNSLLSm9
X-Gm-Gg: AZFdTZegfOhLRlOKUI+/KQV1TbZTIn+PLizq8WvDUAesMijU0FkGHppvA6J1FHfKUk4
 EkHOgb5J2cZFXNez20Q6fCxQHXO1CJKqoW/N8BO/G/A7NW2ZR9CxfNqjG/IBA1/NAQp24Dn5G2C
 cVNkozTwzCfOC/QVnI2pQdlbsEKoDOMMSo+Pi2NG8WQ2+rvjc+SOr7x4FsDYVlK3qonXMUQdmm7
 mxMff+AdV4sp3ktY8xq6bVehSzkqRPdXiRCmmT6qw2CNNdVO3qB/GHKTZhPAe3x3kgA5q+ADAkt
 J8CF9L2ShxZFHF+UEHJ6CDO+55VzlDMXAbL2EzkC8YewZoHPXUZIgCUDEaAXxaFQv/1Mokjc8Db
 dYIsBLj8SDDBbjefji95ggaFyMygw+/oXQ3huoR7ihNiE/42nhS2sY641UN2ORiI7O1tWXXA7jS
 l6IIV5zfg4JDhovPG8Ifk+6hThS6HNpfopJm4oECSKYGRO2NZCAw6w3iFjT5EnbUFuOzQ2BB6xL
 3xfyZT9VQL08YCkHoAa2YczfmPX0Cxy5giiuY4Ye2W5fvDAwV8JpJypMcD5fzatIZFHCDAh6AnD
 Plwb0NFGuZ7PCuYgbXsJQ/UqVkItwyQJH51xltztNACKIpR6I1b3KMsI0aeeoA==
X-Received: by 2002:a05:6a00:816:b0:8f2:7d65:66fd with SMTP id
 d2e1a72fcca58-8f27d656b95mr27672149b3a.0.1798521500580; 
 Mon, 28 Dec 2026 21:18:20 -0800 (PST)
Received: from gmail.com ([219.142.237.12]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628fc32sm21530938b3a.49.2026.12.28.21.18.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 28 Dec 2026 21:18:20 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 John Harrison <John.C.Harrison@Intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 baijiaju1990@gmail.com, Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] drm/xe/pxp: Avoid PXP termination timeout during queue
 creation
Date: Tue, 29 Dec 2026 13:18:05 +0800
Message-Id: <20261229051805.47099-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_exec_queue_create_ioctl() holds vm->lock for reading across
xe_exec_queue_create(), which calls xe_pxp_exec_queue_add() ->
pxp_start() and waits up to 500 ms for pxp->termination. Concurrently,
pxp_events_work() reinitializes pxp->termination and calls
pxp_invalidate_queues() before pxp_terminate_hw(). Killing a
preempt-fence compute queue takes vm->lock for writing, stalling the
ordered pxp->events.wq until the 500 ms timeout expires:

  xe_exec_queue_create_ioctl       pxp_events_work
  --------------------------       ---------------
  down_read(&vm->lock)
  xe_exec_queue_create()
    xe_pxp_exec_queue_add()
      wait_for_completion_timeout(
          &pxp->termination)
                                   pxp_prep_for_termination()
                                   pxp_invalidate_queues()
                                     xe_exec_queue_kill(q)
                                       down_write(&vm->lock) /* blocks */
                                   pxp_terminate_hw()        /* never */

Move xe_pxp_exec_queue_add() out of xe_exec_queue_create() into
xe_exec_queue_create_ioctl() right after releasing vm->lock (for both
VM_BIND and regular queues, since VM_BIND extensions do not reject
DRM_XE_EXEC_QUEUE_SET_PROPERTY_PXP_TYPE). On failure, jumping to
put_exec_queue drops the queue via xe_exec_queue_destroy(), which
handles the published LRC BO back-pointers and safely removes an
unlinked q->pxp.link.

Fixes: f8caa80154c4 ("drm/xe/pxp: Add PXP queue tracking and session start")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c | 31 +++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..c0ae69ee94dc 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -536,19 +536,10 @@ struct xe_exec_queue *xe_exec_queue_create(struct xe_device *xe, struct xe_vm *v
 		goto err_post_alloc;
 
 	/*
-	 * We can only add the queue to the PXP list after the init is complete,
-	 * because the PXP termination can call exec_queue_kill and that will
-	 * go bad if the queue is only half-initialized. This means that we
-	 * can't do it when we handle the PXP extension in __xe_exec_queue_alloc
-	 * and we need to do it here instead.
-	 */
-	if (xe_exec_queue_uses_pxp(q)) {
-		err = xe_pxp_exec_queue_add(xe->pxp, q);
-		if (err)
-			goto err_post_init;
-	}
-
-	/*
+	 * Registering a PXP queue can wait on PXP termination, whose worker
+	 * kills queues and takes vm->lock, so the caller registers it after
+	 * releasing vm->lock.
+	 *
 	 * Publish the LRC BO back-pointers last: past this point the queue can
 	 * only be destroyed through xe_exec_queue_destroy(), so a concurrent
 	 * reader that takes a reference via bo->q cannot race with the
@@ -558,8 +549,6 @@ struct xe_exec_queue *xe_exec_queue_create(struct xe_device *xe, struct xe_vm *v
 
 	return q;
 
-err_post_init:
-	__xe_exec_queue_fini(q);
 err_post_alloc:
 	__xe_exec_queue_free(q);
 	return ERR_PTR(err);
@@ -1436,6 +1425,12 @@ int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
 			err = PTR_ERR(q);
 			return err;
 		}
+
+		if (xe_exec_queue_uses_pxp(q)) {
+			err = xe_pxp_exec_queue_add(xe->pxp, q);
+			if (err)
+				goto put_exec_queue;
+		}
 	} else {
 		logical_mask = calc_validate_logical_mask(xe, eci,
 							  args->width,
@@ -1483,6 +1478,12 @@ int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
 		if (IS_ERR(q))
 			return PTR_ERR(q);
 
+		if (xe_exec_queue_uses_pxp(q)) {
+			err = xe_pxp_exec_queue_add(xe->pxp, q);
+			if (err)
+				goto put_exec_queue;
+		}
+
 		if (xe_exec_queue_is_multi_queue_secondary(q)) {
 			err = xe_exec_queue_group_add(xe, q);
 			if (XE_IOCTL_DBG(xe, err))
-- 
2.34.1

