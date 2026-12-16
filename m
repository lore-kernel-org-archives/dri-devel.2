Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7DD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfJKkEy5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7FB910E393;
	Wed, 16 Dec 2026 10:12:02 +0000 (UTC)
X-Greylist: delayed 20122 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 10:11:55 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB0AA10E2DC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5w
 UNeOHgRP30fZjQbZRtIoR8rbno/iRjTfUDIHmfVAE=; b=qfJKkEy5qsBXllpDfj
 Y9BAALv0d7gh98x6Ikj87RxS6exz3KqanYXy2rES4hxStCJI4nxGaM+1hLThsNgH
 psMzxv6U3qLjr+4Hucpgjp637Kj4Nqst53jvt0aqOxQpTmZNZgjSOGdeaNztg0Wc
 BuehmWeNIlJsPpKKw2CDp0Uyw=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wDXf4rLYyJrqImoPQ--.41432S2; 
 Wed, 16 Dec 2026 18:11:24 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Philipp Stanner <phasta@mailbox.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
 Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>
Subject: [PATCH v2] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 18:11:25 +0800
Message-ID: <20261216101125.408-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXf4rLYyJrqImoPQ--.41432S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr45Jw17Kr1xGrW3GF1Utrb_yoW8tF1DpF
 W3JFnxAa4rGFWUKFWDtry2gF43Zr98KF9FqryxK3s5ZF1qvF4rXryF9r13ZFs5Ar4DAw4j
 yrWIkFZ0qr17ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWq2_UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8w1vXWsiY83olAAA3X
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
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi Lu <amatri@whu.edu.cn>

In spsc_queue, spsc_queue_push() writes queue->head via WRITE_ONCE()
when pushing into an empty queue, and spsc_queue_pop() reads queue->head
via READ_ONCE(), whereas spsc_queue_peek() performs a plain unmarked
load of queue->head.

On current mainline, empty-to-non-empty transitions on entity->job_queue
are serialized by entity->lock and rq->lock (since commit 2ab510e63197
("drm/sched: Fix virtual runtime race")), and no runtime bug has been
observed in the wild. However, as long as the lockless spsc_queue
helper remains in place, leaving spsc_queue_peek() as an unmarked plain
load is inconsistent with spsc_queue_push()/spsc_queue_pop() and relies
on callers never peeking concurrently with a first-element push to avoid
unmarked-access UB.

Use READ_ONCE(queue->head) in spsc_queue_peek() as a precautionary,
best-effort improvement to prevent compiler load tearing or reloading
and keep the spsc_queue accessors consistent until spsc_queue is
replaced.

Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261216043606.505-1-cod2643377464@163.com
Changes in v2:
- Rewrite commit message to clarify current mainline locking (since
  commit 2ab510e63197) and make clear that this is a precautionary,
  best-effort improvement against unmarked-access UB rather than a fix
  for an observed runtime or memory-ordering bug (Philipp Stanner,
  Sashiko).
- Drop Fixes: tags accordingly.
 include/drm/spsc_queue.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/drm/spsc_queue.h b/include/drm/spsc_queue.h
index ee9df8c..39bada7 100644
--- a/include/drm/spsc_queue.h
+++ b/include/drm/spsc_queue.h
@@ -54,7 +54,7 @@ static inline void spsc_queue_init(struct spsc_queue *queue)
 
 static inline struct spsc_node *spsc_queue_peek(struct spsc_queue *queue)
 {
-	return queue->head;
+	return READ_ONCE(queue->head);
 }
 
 static inline int spsc_queue_count(struct spsc_queue *queue)
-- 
2.43.0

