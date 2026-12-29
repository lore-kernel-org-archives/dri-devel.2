Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70544606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmySSYzZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 907D610F49C;
	Tue, 29 Dec 2026 10:20:17 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11E8610ECFC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 06:49:34 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8ef7387257fso239321b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798526974; x=1799131774; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
 b=YmySSYzZ1T2TXYTdd7SnQCvBtP7nu4d61uvXSwOjsifm8ReU3ZiKH9+gbwuBAe0zYP
 VwUzV8ziEsXMmjypMpCIG8bH3ZGw6bru54qlhPbA4o0/z7cPrRkR19tfuMmpERv3zxcd
 0DIJwLcoy3INpXmazLVftjY2JX8dk6P5XLyyQgQQTiv2N/D8nezP5dNVHg3iLom2AlxG
 lDcX3mFBCKFwSOaL84W3G5RduIdrvPYz1qO5ELwA8VvubZpg0Bl7zMCW3T8wn7oNCAjX
 Z7D6rPuCg91XJQ2h7KnB9VHQrJlRwEfG6Afm92m4CZdu2aOaeuhl3ydtwPXaJOb4p9Oi
 9DvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798526974; x=1799131774;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
 b=D9To3vqJz2xxDIpfKMQJDDBW3Y8C7PL2T6MeQNtDYYKn3MRtlZDGAA9NYZrz5WGNTI
 uqBtYda6b5SW/PQHJJePJvponNoRXT4JZn0Akl/fo2nofLZ+6dlozkapplPt3ztwAm/U
 FcuUhcmq8KFvYmK8amFgcNb/Luy8yy94p1yB76FNadY6/2iwmsSzR++Qb+2P4n4kMk3o
 zvNhriiBY13xX59aU/rHrYw2X8bmI7Z4xoTcge6D8Vj9AA/gbiiz9vqPq1z1uE/i6Tk7
 61Ie93G4Lk6aoFObfCjEjiRVjmoYb3ISuQbGMkn/1ueEm6QLnn57baKSLWszMV1x8EHj
 d2Xw==
X-Forwarded-Encrypted: i=1;
 AL+hErFkZbt5bHoTgLetsBAs7Q27gnxOZz+P+55s+Y9yUOkqAqS82zXNSeauQAxCRUZNUniUXu3YGTrr3Gg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHNeq6xOi4SKzNvxJCMbd2Qn3qVIBDrQzokJzAd9zqP02MVSBBo
 tfZ388CzPzpoCh9lgyAhM5i1LhX1Lnux8fEf3e/2QyPJXzNEDCX6NGgt
X-Gm-Gg: AZFdTZfSfgYVpiiWjhFEchvCARY31cEDr3muRQXzgeq2MwQ0pnUX9yHNUwmg85od2OF
 TFEi5fTOdDONpL42Ohd0csHbwSL3cRthAtM/bsg8oV9BtUIcjSTDTBKm5JZjeopJ4EyILxL68bc
 WC5LfFNdWOKpuJ9E4ib1T693JTjE5V09vPUSmUta6hD9/Lzars/k4caMdV8MsmxT2uJqMCq+N/P
 Iamis5581FUaV9q9qqZfqiyjKlM5O6+3QvBmZ+hxcuN14Rj8FKY5UvBjmvcKQmhCIaaaGMAZphl
 N9hLdpyR09HPBxo2Yw/Qq9+aVFTCOnsoOMh5EttWcywIg+Fj+u8a+WXT7jU79KpxF5IBP15g0wS
 TC9UWGN4+tUjZxf4HxgYDnTxNFPcAkOW2LxK0lku+qCFmvOYH/dnUmrd+7wdvhIJZ4LFmJQ+NCX
 WIrcFUzICOJcf7F4cFHuFXrn5GKmITdtWkhDZqShCFpTysL6/g24JklYnk52VYpPBmS3Z3q79Kk
 1+XUMbqE5oTP2Po55VBcEB+2HHDJA0wkq8qKvicAm6CYxlWL/0l9nYL3+sQcJ74SP0aX0NAsIZR
 aeXrYw1xlEx3KxqofLYZM8ci0aMs0w5HK0uuOXEffo89tmKqNfQBkmhj4C7zTdW6LQrXtnEWbQv
 XpmMexnqkbTZJTz5BnkjGwVjpWXXO+EaZrRPrXnWE5TDiF3fRaC69ZpItNckeiltLMBz2k3GQj7
 n6krQKYvJ3UfEgPGduCR6EVF0=
X-Received: by 2002:a17:903:98d:b0:2f5:9ff9:5c40 with SMTP id
 d9443c01a7336-2f7720c8cabmr296688845ad.1.1798526974394; 
 Mon, 28 Dec 2026 22:49:34 -0800 (PST)
Received: from gs-framework-13-pro.tail9e6fba.ts.net
 ([2001:569:be8c:8a00:986f:efe:24c6:a420])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f789e4669dsm127120275ad.32.2026.12.28.22.49.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:49:33 -0800 (PST)
From: George Sleen <gsleen@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Dave Airlie <airlied@redhat.com>, Simona Vetter <simona@ffwll.ch>,
 "Eduardo P . Gomez" <eduardoprocopiogomez@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 George Sleen <gsleen@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm/ttm/pool: update allocated_pages before freeing pages
Date: Mon, 28 Dec 2026 23:48:39 -0700
Message-ID: <20261229064839.30896-1-gsleen@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unloading a large local LLM from a program like llama-server can freeze the
display for over a minute and cause intense CPU usage in the ttm workqueue.

ttm_pool_shrink() takes all pages off the list at once, but allocated_pages
is only lowered one entry at a time, as ttm_pool_dispose_list() frees them.
Until that's done, other workers keep looping in ttm_pool_free(), calling
ttm_pool_shrink() on lists that are already empty.

Subtract pages from allocated_pages as soon as they leave the list, before
they are freed. Update ttm_pool_type_fini() too, as it previously relied on
ttm_pool_dispose_list() to update the counter.

In ttm_pool_type_give(), count the pages before adding them to the list.
Otherwise, another worker could take and subtract them first, and the
counter would no longer be accurate.

Tested on Linux 7.4 with an Intel Arc B390 (xe) on the Intel Core Ultra
X7 358H SoC, by unloading Gemma 4 26B (Q4_0, 262144 tokens of context,
about 20 GiB of GPU memory) from llama-server with the Vulkan backend.
ttm.page_pool_size was 131072, and memory was being swapped to zram.
Here were the worst results of 8 unloads each:

                             before         after
  time                       92 s           < 8 s
  ttm_pool_shrink() calls    278 million    115 thousand

With the default page_pool_size, I saw no freeze in 4 unloads without this
patch. However on more aggressive page_pool_sizes (I had previously set mine
to 512 MiB) the system can become totally unresponsive.

Fixes: 0180d6ff34e6 ("ttm/pool: make pool shrinker NUMA aware (v2)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5.6
Signed-off-by: George Sleen <gsleen@gmail.com>
---
Eduardo's RFC [1] makes the same change to ttm_pool_type_give(), but from
my understanding, the loop in ttm_pool_free() is still there. The two patches
change some of the same lines.

Without this patch and with the default page_pool_size, one unload made 378
thousand calls to ttm_pool_shrink(). Only 32 of them found pages to free.

I wrote the code change however I did use an LLM to help with:
 - finding the cause
 - testing my patch
 - reasoning about the code

[1] https://lore.kernel.org/all/20261125024630.257843-1-eduardoprocopiogomez@gmail.com/

 drivers/gpu/drm/ttm/ttm_pool.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 2f6c666868d5..b95213448f2c 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -336,11 +336,11 @@ static void ttm_pool_type_give(struct ttm_pool_type *pt, struct page *p)
 	}
 
 	INIT_LIST_HEAD(&p->lru);
+	atomic_long_add(num_pages, &allocated_pages[nid]);
 	rcu_read_lock();
 	list_lru_add(&pt->pages, &p->lru, nid, NULL);
 	rcu_read_unlock();
 
-	atomic_long_add(num_pages, &allocated_pages[nid]);
 	mod_lruvec_page_state(p, NR_GPU_ACTIVE, -num_pages);
 	mod_lruvec_page_state(p, NR_GPU_RECLAIM, num_pages);
 }
@@ -405,7 +405,6 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 		struct page *p;
 		p = list_first_entry(dispose, struct page, lru);
 		list_del_init(&p->lru);
-		atomic_long_sub(1 << pt->order, &allocated_pages[page_to_nid(p)]);
 		ttm_pool_free_page(pt->pool, pt->caching, pt->order, p, true);
 	}
 }
@@ -414,12 +413,24 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 static void ttm_pool_type_fini(struct ttm_pool_type *pt)
 {
 	LIST_HEAD(dispose);
+	unsigned long num_to_free, num_pages;
+	int nid;
 
 	spin_lock(&shrinker_lock);
 	list_del(&pt->shrinker_list);
 	spin_unlock(&shrinker_lock);
 
-	list_lru_walk(&pt->pages, pool_move_to_dispose_list, &dispose, LONG_MAX);
+	for_each_node(nid) {
+		num_to_free = LONG_MAX;
+		num_pages = list_lru_walk_node(&pt->pages,
+					       nid,
+					       pool_move_to_dispose_list,
+					       &dispose,
+					       &num_to_free);
+		num_pages *= 1 << pt->order;
+		atomic_long_sub(num_pages, &allocated_pages[nid]);
+	}
+
 	ttm_pool_dispose_list(pt, &dispose);
 }
 
@@ -466,6 +477,7 @@ static unsigned int ttm_pool_shrink(int nid, unsigned long num_to_free)
 
 	num_pages = list_lru_walk_node(&pt->pages, nid, pool_move_to_dispose_list, &dispose, &num_to_free);
 	num_pages *= 1 << pt->order;
+	atomic_long_sub(num_pages, &allocated_pages[nid]);
 
 	ttm_pool_dispose_list(pt, &dispose);
 	up_read(&pool_shrink_rwsem);

base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.56.1

