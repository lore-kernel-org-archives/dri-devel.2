Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4D7606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkhS2+9m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCCC310FBAA;
	Tue,  8 Dec 2026 15:43:17 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED0F910E05E
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:36:59 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38747f42472so2770350eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 22:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796452619; x=1797057419; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aQfihSGHMdkM6GKjkHfhkcrz05TsdUP1tFiMF63M+U0=;
 b=RkhS2+9mxcTNZXzFeM3F1DTdzC5bwwGhiJdUZEo7wO5xc59P3nJj9EDb3xSLT9EIsh
 yT5x0TjVl3yP544TfpRt3UUIAZYcMy6fqHWGSv3WhqQYAxBHjw4l5Gkgg+nJmf+brjvW
 zW8YWADn4Y+aACWWV/9Wpk8/cOrjTHgvQwpVoiVkY2pnLIzzgllcco8lVnveO8UpWkt9
 t8xWMJGAce+xZ77n/0e62H9POWZn8IxLBSJtMaMD6bNZiR4jP+egjY9KyCGveKmSJbgS
 wRmgATGU/LMyKfAnZCSdHUXr+g1CQ8APbJ6R4vVMC8tB6YEk4BQmsrd5QdpxxQb6NUfv
 oBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452619; x=1797057419;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aQfihSGHMdkM6GKjkHfhkcrz05TsdUP1tFiMF63M+U0=;
 b=oFENMRkubYI18dIKGpZJyKRhGWiF8kceC++miEcETjHEiRlQkMb7e/FQ0EKyrfqDSJ
 kC/+WOlxmkJCBT90bVkVB5DDTp6AhwwQD0ulHkbavLvRC6yo/Fum+bnVG3H5Ojj+3OWv
 MawjcnpXLMZzntc1bCFPWL8QP6IEPwz3dUeaZmlCl12oTudKIqRXbyNjItda/sOoK5+f
 L6YAgCP33IOiTjoV6K1P6bMqg/wc1/KyjvRK9kbeO+SYL39itKI9WZPnKfpat9AuHDj6
 g+Ki8xDCl1mx4MAGFhmW6gjrVA60W8VAJMF+ZACbO7fqpvOzApxclywWzzRIeTStxnWJ
 XuMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHcYzI2IMdjhAj5ZgRYBKAbb14D3mGSDgXV1SM4Z9E94MIZrcO/8103spnnlmifzh1GX6k9QXkjUSE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBeRqRkorATnowSV+tSSPwiXzdtExEGBdG+SmCE1N+kVI2qbLH
 hUrmrtdv7KCc5TOS2WkzFKykhrOJWkC6VShZKEwgEwiOZf29R5ReCzgC
X-Gm-Gg: AZFdTZdUVjXzXYOpdR3xUv7vHd60qvCHMZCx6z7/VhcrW4GGioQo6pfAD3TA2py7OYD
 HW2QldOl6cRSTMavGvhh1uLLHYBsHruW6IbSfZsABMDO6PZZ+OhVWDg5NCkGn19ire/HeLQKVig
 xc6iZs4i+SociSCEy1eFEWhgLa/uysGOpjW4WGlUFw9ZK7CAJRa++FJlcqBEqfKXqXMQcHfFV1+
 2K8nwo57t6syFerWOp+SJIqsdcGpQLcPY3EA0VwwiqNhMGqp+ufeqnos0xksMClkwSARnzBdLTY
 htgN/1bdwr8yYJXOdwxorI1h10hCl+8MMZkHM/eZyZN9ziKuXokn/SIMNw+OLkkFQJHolKKNIQX
 /TjMcNFAa8plsQZkEgfcoxFFzFXJ9Nnd5r4sCzT0748n29W+loWmI1XkVvkXz6vNw3cUbBYHklh
 6wwJ4ThxOGqkzacAHiX6y5i515QoddlKzi9sltI9wP0jJd+P9FcxIYdSrOGg9tP4yZm6q0YVrvn
 qk/UmKQPXNFgdrcx+pYZKRGc4xT0bX3AQu8Mn1O3ShencIFbljSA8Wi3CaFM7TKRqMr+A65gkhr
 PFN8FX60HkvcTQhXVxDBC1BXhsvG8E9kgcjHEM0YNxLJxcJ4MBM3oDUXC33r15+b8mE=
X-Received: by 2002:a05:7301:6f0b:b0:387:474a:c46c with SMTP id
 5a478bee46e88-38752139e7dmr4300628eec.12.1796452619101; 
 Fri, 04 Dec 2026 22:36:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5c89sm23831785eec.18.2026.12.04.22.36.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:36:58 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>, stable@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Date: Fri,  4 Dec 2026 22:36:51 -0800
Message-Id: <20261205063651.2523441-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On reset, wake_pending_user_interrupt_threads() releases the pending
timestamp registrations. For each record, under ts_list_lock, it unlinks
the record, puts its timestamp buffer and then puts its CQ buffer. This
has three problems:

 - The record is part of the kernel buffer of the timestamp buffer. If
   that put drops the last reference, the buffer is freed, and reading
   pend->ts_reg_info.cq_cb for the next put is a use-after-free.
 - The last put frees the buffer with vfree(), which may sleep, while the
   spinlock is held with interrupts off. The interrupt handler path
   defers these puts to a workqueue for this reason.
 - ts_reg_info.in_use stays set. A compute reset can leave the process
   running. If it then registers the same timestamp offset again,
   unregister_timestamp_node() sees in_use, unlinks the record a second
   time and puts both buffers again.

Do what unregister_timestamp_node() does: under the lock, take the
pointers, unlink the record and clear in_use. Then drop the lock and put
the references.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: 1157b5d6b3b0 ("accel/habanalabs: optimize timestamp registration handler")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    The kernel-doc of hl_mmap_mem_buf_put() says it "Shall be called from an
    interrupt context", but its release may sleep, as the comment above
    handle_registration_node() in irq.c says. It may be meant to say "not".
    This patch does not change that comment.

 .../habanalabs/common/command_submission.c    | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index 8a3febc2089e..8bff77bf42f8 100644
--- a/drivers/accel/habanalabs/common/command_submission.c
+++ b/drivers/accel/habanalabs/common/command_submission.c
@@ -1098,6 +1098,8 @@ static void
 wake_pending_user_interrupt_threads(struct hl_user_interrupt *interrupt)
 {
 	struct hl_user_pending_interrupt *pend, *temp;
+	struct hl_mmap_mem_buf *buf;
+	struct hl_cb *cq_cb;
 	unsigned long flags;
 
 	spin_lock_irqsave(&interrupt->wait_list_lock, flags);
@@ -1108,10 +1110,24 @@ wake_pending_user_interrupt_threads(struct hl_user_interrupt *interrupt)
 	spin_unlock_irqrestore(&interrupt->wait_list_lock, flags);
 
 	spin_lock_irqsave(&interrupt->ts_list_lock, flags);
-	list_for_each_entry_safe(pend, temp, &interrupt->ts_list_head, list_node) {
+	while (!list_empty(&interrupt->ts_list_head)) {
+		pend = list_first_entry(&interrupt->ts_list_head,
+					struct hl_user_pending_interrupt, list_node);
+		buf = pend->ts_reg_info.buf;
+		cq_cb = pend->ts_reg_info.cq_cb;
 		list_del(&pend->list_node);
-		hl_mmap_mem_buf_put(pend->ts_reg_info.buf);
-		hl_cb_put(pend->ts_reg_info.cq_cb);
+		pend->ts_reg_info.in_use = false;
+		spin_unlock_irqrestore(&interrupt->ts_list_lock, flags);
+
+		/*
+		 * As in unregister_timestamp_node(), put the references without
+		 * the lock: the release may sleep, and it may free the buffer
+		 * that holds pend.
+		 */
+		hl_mmap_mem_buf_put(buf);
+		hl_cb_put(cq_cb);
+
+		spin_lock_irqsave(&interrupt->ts_list_lock, flags);
 	}
 	spin_unlock_irqrestore(&interrupt->ts_list_lock, flags);
 }

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

