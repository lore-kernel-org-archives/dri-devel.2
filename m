Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB12C606A330
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH1fk7bF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D3A310F9D4;
	Mon, 21 Dec 2026 19:38:52 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B47210F9D2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 19:38:40 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so21306966b.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797881919; x=1798486719; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cz7oSw9n69SeA+2nP0kl7zFlGyE9L/vYDLqwS760I0s=;
 b=FH1fk7bFKpUOdBphMYJJDFtDZQDkeczr90z6RCs+Cz4WhfQOpzXzBl5RRTQJpCLM1U
 epym0ea8rflX0pUp0dpToE0vn/AK8zySU16+rdRTxGF7QVOENOI21reKIqyFVgJTVBWD
 lA402uNRtBKRJ/35OcVpU/VC6qF8d8D7sokVi2IEl9fNUN+XMB+O/MIi6nFFGW5NfkZn
 7zw0LT4KcK1JZqacxDO8w12p2Eos+gy0jb9igVSc5I6TCfvXDcHlTEwHYFC+bqAAKe1A
 3ZALfzKVtRoy+5rUm2+ZDJXGNAMP3ATDCtZ0YD3dMmd8kVuDT6bZOx5qdgHTXRjjBU78
 6hmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881919; x=1798486719;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cz7oSw9n69SeA+2nP0kl7zFlGyE9L/vYDLqwS760I0s=;
 b=NhpFAC0+W5o9n0FgxkryiRgi+5+niZrfh9ejooYuJHvv5KER5gersze7pS4AEj/p9+
 Gym6PQWF9DHb+kMIqOb3/HW4GvvgIVR3CiU2q9IDEC3wI5SBQ3yVJe+5STOOIkljgseN
 97vFgWzmfJu5SZs5R8PdxeNdP2skjuA+QQvGUyXCWNF4aA+aDo9/Hrr5NTkWNls2ggv0
 pp5azE8nRiavwk8aQIkliCS4DM+CegP4UHIEqa/NeWJd0i29vencmXhGG+JGPSz9kCVk
 lxhZQSmv+6Up/w3ZFmLX4aw39+4Byy3Gk/gJzQ6WydwLCGCuZkSguuRbQSrJgSqLxYu1
 i8jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHo67ay/SiPhxvUWT6rOxfynCqchjmnWqZmq36KiP/jk3JyTgQToScldjjtaWvbsqQqvM/ziAXa9sc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/OAWhSJ3BQDrlfXa9OuQQCAWmA8S7BL88EI2HNGKbEOUrgRGu
 VyCc4QuBnwtTorVTghixpSYD2oHLX8LLVIudj0gvrDkSTo7jND+qQY2T
X-Gm-Gg: AZFdTZdBcLxDtf9cSh4loAlRLMCIlRvr2OROOjVVytMLxaHNNNs7qRF29IJQD4CSkPz
 QmVUHegWB3EttEJXk9ZXXWKf/iJr9LdNPk5wA1ZyFr9m1hX55nDG/2sUBNPlXRyl2CkNewKIqF5
 7t7HjO/KXLZB6849BkdLYTxwWTWx/cQgNBES+PTjhB9CnPzDhd08/1QegkOS/y28ycdnHTAtaM/
 a7IQDsrw/8DQChdOanFstuMf2x2KN52fC+1XNK2+LKbgnJPxG8eyZkQhYw7MmYsVwxAs2xDF7Em
 74k9XOKbgeNLH4pH6wP+VdJkRB6y88+R2NvtY7OtOzyz0WNQ6zc/lkRzV5qwjp3JK6JmloE5W8m
 AYljqc4wNnAEY9baQ1welnE3dhs+tF/CiVlA+nWNAoIBujpsYVNyUXbA3La7Sc+Tf6g8MSkce4o
 1tezLHTL5LDxc70HVGzJbixORxNRR8BXboSDKaCn/yaAGS/743mrerdkUyXNAEyXlQ7GAXBUGnO
 mU5ozU2v1l0TB8Ki6Ll5otmtg5ps2v37L2skYeVDa8o9lYYvs2leGtr0ykU4f7SzZS5pXu/IqSi
 U0aTd1Gb1lIb3EsrBXGp8G6jF0xQa6NQnXsddvrJW9xmlRpZaeOsfc5l2m6jXPmZ88PKMhMZaOW
 SOv8PDMkqMnGtdavB4gSASfNHDLg0NfxBElb2qRUcf+fylaY=
X-Received: by 2002:a17:906:5193:20b0:c59:a6fe:73f9 with SMTP id
 a640c23a62f3a-c59a6fe7529mr282767466b.33.1797881918571; 
 Mon, 21 Dec 2026 11:38:38 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:38:37 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com, phasta@kernel.org, sumit.semwal@linaro.org,
 Chong.Li@amd.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org
Subject: [RFC PATCH 1/2] dma-buf: Add dma_fence_chain_prune() for batched
 cleanup
Date: Tue, 22 Dec 2026 00:38:32 +0500
Message-ID: <20261221193833.208416-2-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
References: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMDGPU can accumulate a long list of completed page table updates
behind a busy fence. To spread the cleanup over several workqueue
invocations, the worker needs to limit how much of the list it walks.
A single call to dma_fence_chain_walk() can unlink the entire list.

Factor the unlink loop out of dma_fence_chain_walk() and share it with
dma_fence_chain_prune(). The new helper borrows a reference to the
starting node so that the caller can resume from that same node.
Both paths stop at the first unsignaled predecessor.

Charge each cmpxchg attempt against the budget, including attempts
that lose a race with another walker. Report budget exhaustion even
when the last attempt removed the last link. This allows one extra
pass and avoids another lookup just to test for the end of the chain.

The existing iterator still consumes its reference and walks without
a budget. The new budget limits unlink attempts only. Releasing a
reference can itself take an unbounded amount of time.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---
 drivers/dma-buf/dma-fence-chain.c | 64 +++++++++++++++++++++++--------
 include/linux/dma-fence-chain.h   |  1 +
 2 files changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/dma-buf/dma-fence-chain.c b/drivers/dma-buf/dma-fence-chain.c
index a588f55ea4d3..e5f4b33f91ee 100644
--- a/drivers/dma-buf/dma-fence-chain.c
+++ b/drivers/dma-buf/dma-fence-chain.c
@@ -28,25 +28,12 @@ static struct dma_fence *dma_fence_chain_get_prev(struct dma_fence_chain *chain)
 	return prev;
 }
 
-/**
- * dma_fence_chain_walk - chain walking function
- * @fence: current chain node
- *
- * Walk the chain to the next node. Returns the next fence or NULL if we are at
- * the end of the chain. Garbage collects chain nodes which are already
- * signaled.
- */
-struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
+static __always_inline struct dma_fence *
+dma_fence_chain_skip_signaled(struct dma_fence_chain *chain, unsigned int *budget)
 {
-	struct dma_fence_chain *chain, *prev_chain;
+	struct dma_fence_chain *prev_chain;
 	struct dma_fence *prev, *replacement, *tmp;
 
-	chain = to_dma_fence_chain(fence);
-	if (!chain) {
-		dma_fence_put(fence);
-		return NULL;
-	}
-
 	while ((prev = dma_fence_chain_get_prev(chain))) {
 
 		prev_chain = to_dma_fence_chain(prev);
@@ -69,8 +56,53 @@ struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
 		else
 			dma_fence_put(replacement);
 		dma_fence_put(prev);
+
+		if (budget && --(*budget) == 0)
+			return NULL;
 	}
 
+	return prev;
+}
+
+/**
+ * dma_fence_chain_prune - prune a batch of completed predecessors
+ * @fence: chain head, referenced by the caller
+ * @budget: maximum number of unlink attempts
+ *
+ * Stop at the first unsignaled predecessor. Count failed exchanges against
+ * the budget too, since another walker may be pruning the same chain.
+ * Unlike dma_fence_chain_walk(), this does not consume the reference.
+ *
+ * Return: true if the budget was exhausted and another pass may be useful.
+ * A zero budget or a non-chain fence does nothing and returns false.
+ */
+bool dma_fence_chain_prune(struct dma_fence *fence, unsigned int budget)
+{
+	struct dma_fence_chain *chain = to_dma_fence_chain(fence);
+
+	if (!chain || !budget)
+		return false;
+
+	dma_fence_put(dma_fence_chain_skip_signaled(chain, &budget));
+	return !budget;
+}
+EXPORT_SYMBOL_GPL(dma_fence_chain_prune);
+
+/**
+ * dma_fence_chain_walk - chain walking function
+ * @fence: current chain node
+ *
+ * Walk the chain to the next node. Returns the next fence or NULL if we are at
+ * the end of the chain. Garbage collects chain nodes which are already
+ * signaled.
+ */
+struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
+{
+	struct dma_fence_chain *chain = to_dma_fence_chain(fence);
+	struct dma_fence *prev = NULL;
+
+	if (chain)
+		prev = dma_fence_chain_skip_signaled(chain, NULL);
 	dma_fence_put(fence);
 	return prev;
 }
diff --git a/include/linux/dma-fence-chain.h b/include/linux/dma-fence-chain.h
index 705c4394ac0d..f1ad4c8b057b 100644
--- a/include/linux/dma-fence-chain.h
+++ b/include/linux/dma-fence-chain.h
@@ -120,6 +120,7 @@ static inline void dma_fence_chain_free(struct dma_fence_chain *chain)
 	     iter = dma_fence_chain_walk(iter))
 
 struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence);
+bool dma_fence_chain_prune(struct dma_fence *fence, unsigned int budget);
 int dma_fence_chain_find_seqno(struct dma_fence **pfence, uint64_t seqno);
 void dma_fence_chain_init(struct dma_fence_chain *chain,
 			  struct dma_fence *prev,
-- 
2.56.1

