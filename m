Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E2E606AAC6
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey8PtjmZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2D5611364B;
	Fri, 18 Dec 2026 12:30:50 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A41A410F0E4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:30:44 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so2379465a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797597043; x=1798201843; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4/nd8G7n3NrAi7E/Thn0nek3hSPJmrbxCGdTHaxvjbE=;
 b=Ey8PtjmZASNXkDfXpGCtgdq3kOWltWlt2hsEmBjo4YPxQ7M40XVqYLPe7brImczvw8
 NFduZDHZ23uA9Ri+7ZPHsTd2SMYnS9Jj4mYBElgJmBZ/1zGk+w8WeBXlc9XRabTkWgsP
 sOrF+3LeWjWyRfEKniTWZ1DeJq3IfdTqWKPrqAR1QoEOCoKEo7dFCvAi4Qvael0Gw+WR
 hKE5V5OhTHuIrawG45tufusUXHW+7yRjAWgjaeTQT8hx1aPPCDE0u1532A4Bn82mNF/b
 k/n8wXI9dd3XIeeCJBLl08FLc5odk+Yh/JbYO3gQLfon+l1vT8Z/2MOk7nlGC2HwJS0J
 ylbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597043; x=1798201843;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4/nd8G7n3NrAi7E/Thn0nek3hSPJmrbxCGdTHaxvjbE=;
 b=Ld7362aK5RKCahCZwPQIwQR6ZsM+6fcUCykNAd9DmiDmouuUCmvv81bmJg5J5YVz8D
 ZDoZ/4XuPlgqpsb3AV9qvYjmjMqTAHZ8KvPF+zSCOq25rXZbpKhMVqD0fZX9zJTzHEne
 cM2Sp7w9NUa1ISUskwYA9ZeoEkRy9HxJxVBAwMmH+XTuk+D2DoitrDQEZnUzsCmm+neR
 VXw/tllIo+CIh4bC8XTApljHy5YDtanhxyAg9wc+C2fV3/NF8DDOTbwDy8KZvdpg8hEJ
 OTTrsBllXxlig9c8oa9otjVbrF3yW9QDMgKJKirByqFU4q+kNyhsstLFd+IYaZQV8IpX
 yJOw==
X-Gm-Message-State: AB4q+uEUplbQgDzVPDq7DuhkWXTY/Hq6F42sSvIhOMQthGEZP7h0iRMd
 0nOxUyjhxgNRxFQ4iIpMkPeai6wE87XnQ4C2RKv0miV4TOp8WHzm03ThTQRZlUml0geOc8sP
X-Gm-Gg: AZFdTZfK0q32xvtxeabKBszgUeAuWz50fT+PHFxZjWA4sfHpXvwAAIXj+Q/vn/p9sj2
 w5lwqtotxaH83XcHet2f0otiHIVhp0SmRkr7dTUMn15VqAK++5H6AlsXg19lpwxBKyGF4R1W1h/
 AXKQkreZMfmn0qhZnMoII81rHyhWa91t6te8nxilDL45S3IE5/eGZEKZi+itOheqtQ7HJxcl+b6
 Fi92TqH2/568hWu0+pPjh3s8G9vPwOWgAjv/iKoB2+ssSBGcTPZSJEAHTZzjk7iCZVoJ/zxukPK
 IP1/uTx+GCUkVC6dnbPXG8x2WHm1fr8unosHEOuHJ1r/OC7OZCipY4gay2u+lW+qDkm/Kbajbxv
 14dO7gm8eGZ5sKbeNwUBqFrAF4HJsqSKnJepYDSyzhtwOXYFrblqUYLjOvbXRWaJkSofPlRwgwg
 czrRlqVqxtm1KHXMtPVwYXKkKaQR44GQH54RkO63ZFY7n+hFGtUwgsX2xjqSmsHXWfTLlG8YzNk
 jDikXcDEsuDN6HlMcvAW1iXiWNsW7v1BQnnVcCd/9IVgFcvzHQG0OY8NTRa9/B2Q5vdOQPNtCHe
 LLv4xthM9WjVQj1VMRlHHbuNqytPEmuDJBK5olbXPf3lV2k/sFnsrMlE4nAb/+aLsW99h/OILbq
 uYa3btAnAHw5nV+kr2w9nxoA0lU+qjXuIh8sNupxE7pJhsPk=
X-Received: by 2002:a05:6402:2b8c:b0:6c7:2194:ce60 with SMTP id
 4fb4d7f45d1cf-6cb36a1e5afmr3181080a12.45.1797597042549; 
 Fri, 18 Dec 2026 04:30:42 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cb1fc01302sm1758419a12.2.2026.12.18.04.30.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:30:41 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: dri-devel@lists.freedesktop.org, christian.koenig@amd.com,
 thomas.hellstrom@linux.intel.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: [RFC PATCH] drm/sa: Stop reclaiming once the allocation fits
Date: Fri, 18 Dec 2026 17:30:35 +0500
Message-ID: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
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

drm_suballoc_try_free() reclaims an entire run of suballocations
with signaled fences before drm_suballoc_insert() checks for space.
When the allocator wraps around, even a small request can end up
dropping hundreds of fence references and freeing as many objects
under sa_manager->wq.lock. On non-RT kernels this delays preemption.

For example, on a Radeon RX 7900 XTX with KASAN enabled, a 1 KiB
request reclaimed 1027 entries from a 1 MiB pool. The loop spent
21.3 ms freeing the last 954 entries after need_resched() was first
observed to be set.

Stop reclaiming as soon as the aligned request fits before the next
entry. Removing entries after the hole leaves its start unchanged,
so compute the aligned start once per hole. Check the next offset
before subtracting to avoid underflow within the alignment padding.
Pass the full pool size at teardown to keep the existing drain.

This spreads the work over more calls and can keep references to
signaled fences alive longer. Large requests may still need a long
scan. In the same instrumented KASAN test with repeated AMDGPU VA
updates, the longest observed lock hold fell from 22.599 ms to
1.618 ms.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---

Notes:
    Is it acceptable to retain references to later signaled fences until
    another allocation needs the space? I tested on AMDGPU and would
    particularly appreciate feedback from Xe users.
    
    I used local builds based on db76e4b3b62c on a Ryzen 9 7950X. The
    worker alternates MAP (read/write) and UNMAP at the same address
    on one 4 KiB GTT buffer via amdgpu_bo_va_op_raw(). It submits no
    command buffers and sleeps for 2 ms every 128 calls. Six trials
    alternate the order of direct updates and a control phase that
    sets AMDGPU_VM_DELAY_UPDATE.
    
    For the latency test, a SCHED_OTHER observer shares a logical CPU
    with the worker (nice +8). It measures how late it returns from a
    1 ms sleep, including both timer and scheduling delays.
    
    Direct updates, no tracing, 2048 pairs per trial, 24576 calls total
    
                                  KASAN off           KASAN on
                               before    after     before    after
    VA wall median (us)            11       14         60       77
    VA wall p99 (us)               40       37        492      761
    VA wall max (ms)            2.465    1.087     37.638    2.535
    Observer lateness max (ms)  3.513    3.567     37.484    3.749
    Observer late >= 10 ms          0        0         24        0
    
    In separate instrumented KASAN runs, the maximum number of entries
    reclaimed per lock hold fell from 1189 to 4. Of 24600 lock holds
    per build, 24 lasted at least 10 ms before the change and none did
    afterwards.
    
    I also timed 8192 pairs per trial without KASAN or the observer.
    These are sums of elapsed times for 768 blocks of 128 calls per
    mode, including Python and libdrm overhead but excluding pauses.
    
                                Direct (ms)          Control (ms)
                               before     after     before    after
    Default boot             1200.141  1333.909    424.352  440.088
    With no_debug_objects    1049.903  1019.395    433.564  405.884
    
    The first run shows a throughput cost of about 10%. With
    no_debug_objects the median direct block took 1.317 ms instead
    of 1.242 ms, while p99 fell from 2.441 ms to 1.835 ms. The control
    also got faster in that comparison. With only one session per
    build and boot setting, I would not infer a throughput gain.

 drivers/gpu/drm/drm_suballoc.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballoc.c
index b74277bbc14bf83f40f57f27ff042e313ad40f35..50371b2c48e7c014416a6cf0468f5ca84172eebc 100644
--- a/drivers/gpu/drm/drm_suballoc.c
+++ b/drivers/gpu/drm/drm_suballoc.c
@@ -50,7 +50,8 @@
 #include <linux/dma-fence.h>
 
 static void drm_suballoc_remove_locked(struct drm_suballoc *sa);
-static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager);
+static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager,
+				  size_t start, size_t size);
 
 /**
  * drm_suballoc_manager_init() - Initialise the drm_suballoc_manager
@@ -101,7 +102,7 @@ void drm_suballoc_manager_fini(struct drm_suballoc_manager *sa_manager)
 
 	if (!list_empty(&sa_manager->olist)) {
 		sa_manager->hole = &sa_manager->olist;
-		drm_suballoc_try_free(sa_manager);
+		drm_suballoc_try_free(sa_manager, 0, sa_manager->size);
 		if (!list_empty(&sa_manager->olist))
 			DRM_ERROR("sa_manager is not empty, clearing anyway\n");
 	}
@@ -126,7 +127,8 @@ static void drm_suballoc_remove_locked(struct drm_suballoc *sa)
 	kfree(sa);
 }
 
-static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager)
+static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager,
+				  size_t start, size_t size)
 {
 	struct drm_suballoc *sa, *tmp;
 
@@ -135,6 +137,10 @@ static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager)
 
 	sa = list_entry(sa_manager->hole->next, struct drm_suballoc, olist);
 	list_for_each_entry_safe_from(sa, tmp, &sa_manager->olist, olist) {
+		/* Leave later entries for the next request once this one fits. */
+		if (sa->soffset >= start && sa->soffset - start >= size)
+			return;
+
 		if (!sa->fence || !dma_fence_is_signaled(sa->fence))
 			return;
 
@@ -364,7 +370,9 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 			tries[i] = 0;
 
 		do {
-			drm_suballoc_try_free(sa_manager);
+			size_t start = round_up(drm_suballoc_hole_soffset(sa_manager), align);
+
+			drm_suballoc_try_free(sa_manager, start, size);
 
 			if (drm_suballoc_try_alloc(sa_manager, sa,
 						   size, align)) {
-- 
2.56.1

