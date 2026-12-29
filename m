Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64365606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w48yG4ti
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B0F810E724;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED6E210EB18
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:57:29 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso18890625ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 05:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798552649; x=1799157449; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1JL4L1rc6DVmhl33mUnMlqFiXe7e/numHfl/HA68u0A=;
 b=w48yG4tiUJa1GHmOxnt7HYSlAcqT6BZweFSGTNHmg6ZHHjtcAG7T2Qek3IIxqyZIlD
 7j09jyAekIDQDRDZ/rD+h2MZzJrbBkI0Kn5qFLsQkpHJYudRNX7X/I1pVEeTcgb5c/BY
 T5AUdJVB/7SeJHNIfCJ0MRREk/DRy4iFbonXCda0WLAeswAl/Cun4OqH51x5oagPYk4+
 1pUOzQQOyWTwzfS0W1uBdsu6j96XcZiiIWso1ovepZHnz4jPLLnyvj0fojCbuZKZQ0cb
 LxRDZxg+tcTt1Nij4it2+6VZUiVJbJ22cXAJ3fIhr89++QhjDp0LhlqNDq0KdX1fcjml
 FqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798552649; x=1799157449;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1JL4L1rc6DVmhl33mUnMlqFiXe7e/numHfl/HA68u0A=;
 b=sjl01Y3hdFIs9Lt37DDuTdLqWmmRLr6rHpxSsfvFhRCRzdVWhXjxoJxTD7+c8LNS43
 tcHgX+RseszE9EJ6I8bxnIjBo7a5TVF+m97/uV/yrtMgH7QAcwfemMvuaM1E6eufAd8p
 6GFx/35olpLymPHN0zIwYkFkScorLVSWFjW00fDvmmmMo9p0YrTzZ6ojRX2t8t1bUJYU
 vdD5bgqbgMSrWO7OnMKbASqDw0sjxTsUKEG34r38IPSQKWoQJ1tXWSZ2UJPbmF7azwBk
 K9TAiqedK2HrjdwbBH30yQwmgBj7kTQRb9BPYA9WO8uvka2EllB0QxHWQaZy/NM3mAk0
 ka9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGucwvTo4MUmB8sSdqmOAsJrq3LgaOzevJJxdTR0tdylHhIgX7qLrE/1gOL+Ao6f2MkGY8q4XKh/yA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFern9F/PRGm7Q0ned0JiyY2jeIQvqjEQGCokPY6ja0bSGMbt0X
 jkjMOFWhemiVoKGfKSSBUXyFfOZnsT6xxgzv5bxYB1/NM3J519a8JlN0
X-Gm-Gg: AZFdTZe1OYEu+IScLTGvqqpUvEd0bS8qfTepVXi8EQYVT75seiH+lF9WlZDkApvgE3B
 vpajIummyrvSrv5SeDHR2D0pEKykTDZQMxJ8tnLH39FZRzPww23sKWgPNufE+jVGZt8l87y4ICf
 bcrJsir4DpjbdXO6s5tVtf4BH6JYoQcMCLsy186jim9LzY6BCmFnD2kbpqRQwhG7ngaYK11dtZa
 fcmr0EvZB1O6cfZ9FhzhgaKXg53dTO0R6xeeMxcNAiFIbcwRZ3wfZBo9HrPna1wsmlkw32fdE/T
 uW+jZz6WzHrognbokz7YF+jt7et4Pcmjz+nmdEHKlqDgYwN9yNOFNaB1KKgCOMGUSUwY/YS27Kf
 uz9+C5r+I6QoDO/vttImDj3KL9DGubg6fcFWh6o4zt3LPetcPyaY/SqPPS9kr04NapO8gQ180sw
 FoSWd8t5zGt52Oo1Uz3uz5qzQ0/BkoE+h0NOd4ofb1jyUluSa3fHR4WIrPOpM1q+rHRhjjWRdZT
 C7UjsdQPunHl3RVJV8yLX8fu7wSqqOfO+nJsiT3d0NsFgnfXHVQWhDX9jmoryP47D0GmJ9f+HI7
 1epXPlh8JAtWt9qaGb7NxjWSBDUzwMbQEXHOntHa9MOrldd4HM3GMIUrbIolRxOn45uwOAwu0gR
 pWBSNGac=
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id
 d9443c01a7336-2f772387711mr176811235ad.61.1798552649330; 
 Tue, 29 Dec 2026 05:57:29 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7ee188cafsm74754695ad.23.2026.12.29.05.57.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 05:57:28 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: srini@kernel.org,
	ekansh.gupta@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] misc: fastrpc: Protect cctx->rpdev with a rwsem to avoid races
Date: Tue, 29 Dec 2026 21:57:24 +0800
Message-ID: <20261229135724.24220-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_internal_invoke() checks cctx->rpdev without a lock and sends 
the message if the non-null check passes. However, the removal side
can concurrently clear the cctx->rpdev field:

  CPU0 						   	CPU1
  fastrpc_internal_invoke()    	fastrpc_rpmsg_remove()
  if (!fl->cctx->rpdev)			    spin_lock_irqsave(&cctx->lock);
  	return -EPIPE;
                                    cctx->rpdev = NULL
									spin_unlock_irqrestore(&cctx->lock);

  fastrpc_invoke_send()
    rpmsg_send(cctx->rpdev->ept)    -> NULL pointer dereference

This can happen whenever the DSP stops or restarts during an ioctl. Even
if rpdev is still set, the rpmsg core destroys the endpoint as soon as the
remove callback returns.

This patches adds an small rwsem to protect the concurrent access to 
cctx->rpdev. The cctx->lock is not used to protect the read side in
fastrpc_internal_invoke() because rpmsg_send() may sleep.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 2e369878bd43 ("misc: fastrpc: Don't reference rpmsg_device after remove")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/misc/fastrpc.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -17,6 +17,7 @@
 #include <linux/sort.h>
 #include <linux/of_platform.h>
 #include <linux/rpmsg.h>
+#include <linux/rwsem.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -304,6 +305,8 @@ struct fastrpc_channel_ctx {
 	int sesscount;
 	int vmcount;
 	struct qcom_scm_vmperm vmperms[FASTRPC_MAX_VMIDS];
+	/* held for reading and clearing the rpdev field. */
+	struct rw_semaphore rpdev_sem;
 	struct rpmsg_device *rpdev;
 	struct fastrpc_session_ctx session[FASTRPC_MAX_SESSIONS];
 	spinlock_t lock;
@@ -1276,7 +1279,12 @@ static int fastrpc_invoke_send(struct fastrpc_session_ctx *sctx,
 	msg->size = roundup(ctx->msg_sz, PAGE_SIZE);
 	fastrpc_context_get(ctx);
 
-	ret = rpmsg_send(cctx->rpdev->ept, (void *)msg, sizeof(*msg));
+	down_read(&cctx->rpdev_sem);
+	if (cctx->rpdev)
+		ret = rpmsg_send(cctx->rpdev->ept, (void *)msg, sizeof(*msg));
+	else
+		ret = -EPIPE;
+	up_read(&cctx->rpdev_sem);
 
 	if (ret)
 		fastrpc_context_put(ctx);
@@ -2634,6 +2642,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	INIT_LIST_HEAD(&data->users);
 	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
 	spin_lock_init(&data->lock);
+	init_rwsem(&data->rpdev_sem);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
@@ -2676,11 +2685,13 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	unsigned long flags;
 
 	/* No invocations past this point */
+	down_write(&cctx->rpdev_sem);
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
 	list_for_each_entry(user, &cctx->users, user)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
+	up_write(&cctx->rpdev_sem);
 
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);
-- 
2.46.0
