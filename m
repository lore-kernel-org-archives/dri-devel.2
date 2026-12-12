Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD70606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwpPWg8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D849910EDA8;
	Sat, 12 Dec 2026 16:37:07 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A20F310E56F
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:21:59 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3869f03af6aso1915234eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 08:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797092519; x=1797697319; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=awYqWjVoC6ilNpkn4/njxcZYumHqD8dbr8ZOx9fNEeQ=;
 b=BwpPWg8Tt7EkmzNmc1zRoYJeQ+bYmrigpbUrHimEHC+SMCkp9RFgDuT+gH4ivHg3sy
 E1+pZnkbSyG+HJwoCgUn+UAekROpspaV+10EZmQDFECvaPFgvIaKwx1SbhEzyP4Zgb8K
 +cAplejsN4vwGQ33ifATPD/DN3YerRdXNX2mHUYIagER9CrmF1EMW+Qit95/F+dqODU/
 2SBVo6sS2VT6uKec/rF2pvYXSdMh+QiwZPcQ4u+XPmCF4gAqfPfV5AHLuZq5kInhEVQo
 yzCFwtTzBpXKg1uT1ZKsGR6cN1nYTaz2JJ8cRpHH1WaxgFAP/CWFiMWBCeAunIYBXTKd
 iLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797092519; x=1797697319;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=awYqWjVoC6ilNpkn4/njxcZYumHqD8dbr8ZOx9fNEeQ=;
 b=txlSJoqEs9aXM3vXacWP1+AEYsRZ6i9egVizVMS1GHrv1rG6LWVduFhJnafGTcwakL
 l72IxRCHM8Ngw5kH64WsNEWzfC+pJ2LSIS3OuygBOf8v5jr2pgdOuYOPwG0QK54J9QJF
 ZEWjfvHCBuaavtVqdcCLQgq9yzpCfch7O+NnI1iZ+WvrbkzgkB+uaIzvcgvZP0174CJA
 iAAMkYp8rLd0Gvl6CEqCMfXXjV1tHdO+u38PsfXkdEC4p6TKPmXysPdcEU/qAaEkt8Co
 05FUGMifLF5B+OQ1WR/EUCoLCvFtIh3lazYuHG1b01EPMHGRvWNlhE8zr44xigV27nrR
 1FZg==
X-Forwarded-Encrypted: i=1;
 AL+hErG4XYAB9vacWhpb0d7fdqRCzUZ5QTq4lQevc2otZqjumJaCAYzalEbG68bQaSU7yuY/u54y4S+zQ8A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhG5kqYeh46tG0udCzPY6eJqePANt0PT9WgFjPMRaID5GPNoVp
 mSX3GLP+nX+5XmX1rwmYrjfA4pzw65DpzGJArbUiDfBy6NeekmiaDnHM
X-Gm-Gg: AZFdTZc5r/J3K/Zmw7SKb4jIPyNvpORuoP9fM44RiKg7fLmM0DcMAmXBM9BxDdD84FX
 yybHKIobHKvtd42uiHnHQnghpJdb9c/OMrXM/u/Tt5+UV9L497ZsnWHMQxaz12Io9WmgBa2ZqMQ
 M8Izh3Sg3axJkZd60KnzfnMm3EYetwhFUGcrjWmHZdNDNHALy4V5FpyJZZxnEmkPQkZewKf5q5q
 /Rg+atC08j2lgxGOyD9QJErNQNRHeltQXtACvX/gmCmcNT+KXvvDzKbcFAP27k1Tyc2X2kDRGtP
 fvkBWvOmLJ9A2QWtP2qPyIQRSa7yRa7IwGJ3V7HSdfxMkFNF62E8pGO9RnPmoFxhEvNyd1bpVPl
 5M2wM31YaO8pGYhuzrBScVEZeqh+aEUehlR8Hsj7Kr/g6rmd106tFEP24KmoEYZ13GcTOuXvEy+
 4EXjWxo4OedJAeD9ZRP7jI+BuFlbecgcnKu38EGIcogJ3g7IWiOqVUWVJHSY2/R05DMKfdlTeJJ
 tbOuWuGihvcyvzK8Ih79GBHDVjAmzh0fCk4Pu+IRh8D0OdHwI3iPGaNf2t2jPcdGt39HSemoMUp
 RSfe24EDcdUfxA==
X-Received: by 2002:a05:7301:2a02:b0:386:b8a7:a195 with SMTP id
 5a478bee46e88-389f4ad3087mr2674787eec.2.1797092518524; 
 Sat, 12 Dec 2026 08:21:58 -0800 (PST)
Received: from c ([216.23.126.182]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758ec66sm8355472eec.8.2026.12.12.08.21.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 08:21:58 -0800 (PST)
From: Jiahou Chu <jiahouchu@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 Jiahou Chu <jiahouchu@gmail.com>
Subject: [RFC PATCH] drm/ttm: defer evicting BOs with active bookkeeping fences
Date: Sun, 13 Dec 2026 00:21:51 +0800
Message-ID: <20261212162151.68233-1-jiahouchu@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 16:37:07 +0000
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

During blocking VRAM allocations, TTM walks the LRU list and evicts the
first non-pinned candidate whose reservation lock can be acquired, even if
that buffer object carries an unsignaled DMA_RESV_USAGE_BOOKKEEP fence.

For compute and user-mode queue workloads (such as AMDKFD processes on
non-XNACK hardware), every mapped BO carries an active eviction fence
while compute queues are running. Evicting even a single such BO triggers
process-wide queue preemption and 100ms+ stalls, even when idle BOs with
signaled fences remain further down the LRU list at the same cgroup
protection tier.

Track active bookkeeping fences with orthogonal try_busy/hit_busy flags in
struct ttm_bo_evict_walk so both ttm_bo_evict_alloc() and
ttm_bo_evict_cgroup() prefer evicting idle BOs before falling back to busy
BOs, while strictly preserving dmem.low protection boundaries:

  1. Unprotected idle BOs       (try_low=false, try_busy=false)
  2. Unprotected busy BOs       (try_low=false, try_busy=true)
  3. dmem.low-protected idle    (try_low=true,  try_busy=false)
  4. dmem.low-protected busy    (try_low=true,  try_busy=true)

Signed-off-by: Jiahou Chu <jiahouchu@gmail.com>
---
 drivers/gpu/drm/ttm/ttm_bo.c | 82 ++++++++++++++++++++++++++++++++++--
 1 file changed, 78 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
index 53c68e29e..e5387b2d5 100644
--- a/drivers/gpu/drm/ttm/ttm_bo.c
+++ b/drivers/gpu/drm/ttm/ttm_bo.c
@@ -618,6 +618,10 @@ struct ttm_bo_evict_walk {
 	bool try_low;
 	/** @hit_low: If we cannot evict a bo when @try_low is false (first pass) */
 	bool hit_low;
+	/** @try_busy: Whether we should attempt to evict BOs with active bookkeeping fences */
+	bool try_busy;
+	/** @hit_busy: If we skipped a busy BO when @try_busy is false */
+	bool hit_busy;
 
 	/** @alloc_state: State associated with the allocation attempt. */
 	struct ttm_bo_alloc_state *alloc_state;
@@ -681,6 +685,17 @@ static s64 ttm_bo_evict_cb(struct ttm_lru_walk *walk, struct ttm_buffer_object *
 	if (bo->pin_count || !bo->bdev->funcs->eviction_valuable(bo, evict_walk->place))
 		return 0;
 
+	/*
+	 * Defer evicting BOs carrying active GPU/compute bookkeeping fences
+	 * (e.g. AMDKFD eviction fences or active user queues) until idle BOs
+	 * within the same cgroup protection tier have been exhausted.
+	 */
+	if (!bo->deleted && !evict_walk->try_busy &&
+	    !dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_BOOKKEEP)) {
+		evict_walk->hit_busy = true;
+		return 0;
+	}
+
 	if (bo->deleted) {
 		lret = ttm_bo_wait_ctx(bo, walk->arg.ctx);
 		if (!lret)
@@ -745,6 +760,15 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 	evict_walk.walk.arg.trylock_only = true;
 	lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
 
+	/*
+	 * If unprotected idle BOs were insufficient, fall back to unprotected
+	 * BOs with active bookkeeping fences before crossing dmem.low.
+	 */
+	if (!lret && evict_walk.hit_busy) {
+		evict_walk.try_busy = true;
+		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+	}
+
 	/* If we failed to find enough BOs to evict, but we skipped over
 	 * some BOs because they were covered by dmem low protection, retry
 	 * evicting these protected BOs too, except if we're told not to
@@ -752,13 +776,22 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 	 */
 	if (!lret && evict_walk.hit_low && state->may_try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+		if (!lret && evict_walk.hit_busy) {
+			evict_walk.try_busy = true;
+			lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
+		}
 	}
 	if (lret || !ticket)
 		goto out;
 
-	/* Reset low limit */
-	evict_walk.try_low = evict_walk.hit_low = false;
+	/* Reset low and busy-fence pass state */
+	evict_walk.try_low = false;
+	evict_walk.hit_low = false;
+	evict_walk.try_busy = false;
+	evict_walk.hit_busy = false;
 	/* If ticket-locking, repeat while making progress. */
 	evict_walk.walk.arg.trylock_only = false;
 
@@ -770,10 +803,17 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
 		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
 	} while (!lret && evict_walk.evicted);
 
+	if (!lret && evict_walk.hit_busy && !evict_walk.try_busy) {
+		evict_walk.try_busy = true;
+		goto retry;
+	}
+
 	/* We hit the low limit? Try once more */
 	if (!lret && evict_walk.hit_low && !evict_walk.try_low &&
-			state->may_try_low) {
+	    state->may_try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		goto retry;
 	}
 out:
@@ -825,9 +865,22 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 	if (lret < 0 || lret >= target_bytes)
 		return lret;
 
+	if (evict_walk.hit_busy) {
+		evict_walk.try_busy = true;
+		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
+					      target_bytes - lret);
+		if (pass < 0)
+			return pass;
+		lret += pass;
+		if (lret >= target_bytes)
+			return lret;
+	}
+
 	/* Second pass: also evict BOs at the low watermark. */
 	if (evict_walk.hit_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
 					      target_bytes - lret);
 		if (pass < 0)
@@ -835,10 +888,24 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 		lret += pass;
 		if (lret >= target_bytes)
 			return lret;
+
+		if (evict_walk.hit_busy) {
+			evict_walk.try_busy = true;
+			pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
+						      target_bytes - lret);
+			if (pass < 0)
+				return pass;
+			lret += pass;
+			if (lret >= target_bytes)
+				return lret;
+		}
 	}
 
 	/* Full sleeping-lock pass for remaining target. */
-	evict_walk.try_low = evict_walk.hit_low = false;
+	evict_walk.try_low = false;
+	evict_walk.hit_low = false;
+	evict_walk.try_busy = false;
+	evict_walk.hit_busy = false;
 	evict_walk.walk.arg.trylock_only = false;
 
 retry:
@@ -854,9 +921,16 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
 		lret += pass;
 	} while (lret < target_bytes && evict_walk.evicted);
 
+	if (lret < target_bytes && evict_walk.hit_busy && !evict_walk.try_busy) {
+		evict_walk.try_busy = true;
+		goto retry;
+	}
+
 	/* One more attempt if we hit the low limit during sleeping-lock pass. */
 	if (lret < target_bytes && evict_walk.hit_low && !evict_walk.try_low) {
 		evict_walk.try_low = true;
+		evict_walk.try_busy = false;
+		evict_walk.hit_busy = false;
 		goto retry;
 	}
 

base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
-- 
2.56.1

