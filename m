Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5AA606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 04:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SfJfRR02
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3ED310E00A;
	Wed, 16 Dec 2026 04:39:06 +0000 (UTC)
Received: from proxy25214.mail.163.com (proxy25214.mail.163.com
 [103.129.252.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36BB710E383
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 04:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DG
 4/6Cwj1WitNDrsRzaiaayDGs8XLpzNrg/5tmwx2wE=; b=SfJfRR02KLUEd4ycJp
 vEzSlwIgoXnQd3g+sp2/TEgGAqZA/Rg6tGky0FQwNC9Q/eJfTnHA8bTUu1AH8/VL
 cc2JiwGCUydaDpRPZR7BCZF5hhS1mUIu0JMWvDVjh5uSSWX+JSe87wefInNaL4qz
 i1c5y9xkShIFGhM6r1ydeqb0A=
Received: from DESKTOP-8BCJEBG (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wD3v+k0FSJrmLUgOg--.14420S2; 
 Wed, 16 Dec 2026 12:36:05 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
 Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 12:36:06 +0800
Message-ID: <20261216043606.505-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.55.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v+k0FSJrmLUgOg--.14420S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1UCr4xtrWDGw4rZw1fJFb_yoW8Cr4kpF
 yDGF17Z3WrKr4UtayDJry7Wr43CFnagFW7tryxG345AF1DtF4rXryrur13XFWFyrs5Ar45
 ArWjga90qr17Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UuWl9UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xW1o2siFTXYuQAA34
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi Lu <amatri@whu.edu.cn>

spsc_queue_push() updates queue->head via WRITE_ONCE(*tail, node) when
pushing into an empty entity queue, and spsc_queue_pop() reads it via
READ_ONCE(queue->head). However, spsc_queue_peek() performs a plain
unmarked load of queue->head.

When the scheduler worker pops the last job of an entity and subsequently
calls drm_sched_rq_pop_entity() or drm_sched_can_queue(), it invokes
spsc_queue_peek() without serializing against a concurrent producer
calling drm_sched_entity_push_job(). That concurrent WRITE_ONCE() and
plain load on queue->head constitutes a KCSAN data race, and callers
dereference fields such as next_job->submit_ts and s_job->credits
directly through the returned pointer.

Use READ_ONCE(queue->head) in spsc_queue_peek() to pair properly with
spsc_queue_push() and preserve address-dependency ordering.

Fixes: 1b1f42d8fde4 ("drm: move amd_gpu_scheduler into common location")
Fixes: 27105db6c63a ("drm/amdgpu: Add SPSC queue to scheduler.")
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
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
2.55.0.windows.2

