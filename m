Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD20C606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bx1rU3Ba
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83A0910FC4B;
	Tue,  8 Dec 2026 15:44:37 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2AFB10E079
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:31:03 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38431138772so2454049eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 00:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796459463; x=1797064263; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b7NS5VjWHBGqszmq1yLLDbVRIEpdd9nMEt4Sq6/h+nE=;
 b=Bx1rU3Ba5Kqf84vRDv4ZXTBM/iCXQFVB4QOSjMvHVJyMojcN/vsELCVEOVF8xVemXR
 ZRbWd/GKSXyvRgyji2f96D7H/0MiyIJYVopbD4MUg9oE8Ovp3DfYKSXSx3lT+gA1Cv3c
 1QGrlJLLD2BF5KgcBxDYmlZvL2N74Fd4W1fRdZUN84av1avd4ACkWlHVmpQdBFS1lSDg
 HmkczsHY4eue2HmqlY+hITJeS+03ZT7jGU9oL+RR9ds0u1jaVzAfgRCPIE5uhPOeSO9V
 PaBi8bFbH0hUrfSzHNm1J+1XiObNeNPLWyoxnCFkglKQQYiTWD7rR8/2E9ji7wNKqP9O
 fpzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796459463; x=1797064263;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b7NS5VjWHBGqszmq1yLLDbVRIEpdd9nMEt4Sq6/h+nE=;
 b=KuyhcV7QGuq8pfaMB1rSjm8aZQYJ5Blv0kkPZhpCbrvo0uh+LDtHa54pDre+kFuwzV
 O+GWl3iUuHW80Pzl78ay3j3SG6+XKsBv4VBuElIyp3UC5v+xPYRU+g5lviwDz+iKNvdP
 nI2GrhPzGT/70IP5/WCWK9a6WjT3l6Cilyb35UWWpPXCNdeQyEs5wfl5NIcK8NRogfFE
 aMW1IsA4kuHNJzBcZbt9EcYIYQEXOVJ/S5WlsXcpmrrakWdJtWRZ0ls6hliP1JQtoyHy
 cWtJLu6WmGnE4KE0H4c8+dzT3V5bIN4zkn4FSLRHUr0Ot99jF2uKnHNz177/IuJD10nY
 9oiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEYMc21DbU5YKcw2xpZn3cx2h4WuPfRG0BOb+f71T7EsaBYC/VR8LhMxXvpqoGQD2YrwzAbHV8tJco=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/36FPRHNBh6cjtk1ISlvU2+FWk+03iyTBcGcatUdS4SAU6yngo
 qumEIo6/acYZFhPiez4VW2LT52iGrhV9rjFRIbsTuJIUrqIWVnhsV66u
X-Gm-Gg: AZFdTZcQRKKhlUqSEXKdp6oW2V66YIVu/nOGExmliAZsP/Fyc5e5VDIMNEQavYphbW1
 pxt9/tFzI/PGaPMDJGTy71ORVOWHmj8eaDKOxE/3J+r/YIBhidYvIui8MOklPlzU8KB1M9Xfd+h
 4fvxQF5wFBywKbPQpaKW/RfYTQLlKFaNSDYPlqZVuYDzFL0CL/7u3cxZDvhqL1ny4SQfSCxOkP4
 eXU8ciM3gDKJGJA4uBrnRJYA9pQcoYunWu5a4hSUv+qd/ghJ01IKMjx+MBMxJFlZRXzu4yqtakD
 oKOW5isBNyjU1t89QT0W6tQUgaE+yCwKwcoEeLMtUq0Ly8tqPWw1Uv7SB5y3Y+Hw5pPiRO5O4PN
 bwujeGKwZJyEFAn5JPoSSiSSYxN3EWw1H7QQ4iBprzu5/HfFNV+c7zAqRWHsEcR6PgjufI47s40
 8P5vZKP94R2NXd91wB+87VmZJhDfn2FbXBu9WUpc+D1EnNcqW+XzFzZ2uPcs72dlGHsPhR5SxLV
 LnhjfMKkeOSblRki/0odC8vfZ9J7JQJm83khaM+yjifosqCIHFjbZhF3XiszgC3J7hqsqQ2HVf/
 zv3lNVzFHnSz7v6DuC10B2GCJWwmV9jJQOocsmOh2WhpzSCmAzQbP1sUThRtP+Bsstw=
X-Received: by 2002:a05:693c:884f:b0:386:de41:be4e with SMTP id
 5a478bee46e88-387521de421mr4299802eec.27.1796459462653; 
 Sat, 05 Dec 2026 00:31:02 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875220c35asm16840767eec.22.2026.12.05.00.31.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 00:31:02 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>, stable@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/habanalabs: Fix timestamp record release on reset
Date: Sat,  5 Dec 2026 00:30:56 -0800
Message-Id: <20261205083056.2602922-1-praneethb2002@gmail.com>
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

Under the lock, save the two buffer pointers, unlink the record and
clear in_use. Then drop the lock and put the references. The pointers
are saved first because the first put may free the record.
unregister_timestamp_node() also clears in_use and unlinks the record
under the lock before putting the references.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: 1157b5d6b3b0 ("accel/habanalabs: optimize timestamp registration handler")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - Rewrote the comment and the changelog. v1 said the code does what
      unregister_timestamp_node() does, which is only partly true (Sashiko).
      No code change apart from the comment.
    
    v1: https://lore.kernel.org/all/20261205063651.2523441-1-praneethb2002@gmail.com/
    
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. The v2 changes were made with Claude Opus 5.5 after it checked the
    Sashiko review against the source. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    The kernel-doc of hl_mmap_mem_buf_put() says it "Shall be called from an
    interrupt context", but its release may sleep, as the comment above
    handle_registration_node() in irq.c says. It may be meant to say "not".
    This patch does not change that comment.

 .../habanalabs/common/command_submission.c    | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index 8a3febc2089e..e823d3553e68 100644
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
@@ -1108,10 +1110,23 @@ wake_pending_user_interrupt_threads(struct hl_user_interrupt *interrupt)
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
+		 * Put the references without the lock: the release may
+		 * sleep, and it may free the buffer that holds pend.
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

