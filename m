Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC9A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS+ARm2y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BDCB10FBDD;
	Tue,  8 Dec 2026 15:43:48 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4948710E969
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:30:05 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f0d66a36d5so929845ad.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796556605; x=1797161405; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HYYeW2s00XFOkV2/vxyRNjLWlf84HTR/AfFkjc5yFfU=;
 b=PS+ARm2yv46W3OE/WuIyH1qKQXc2P1/09YPyUpMg5JVVOZLc0iuIiQV96suhAQWE9R
 x3vbFGylBh0ZvoG0b689AJ1rW0xaoDdQBPxIUiwnpkdQuA+PLmuQp83uGDk12H3IYSVE
 5xUB5gkC/9FCcI19AtP1RWecaN1wCut6deJZ1MlyaoJ426tQhWMNWzpCftyE/4sQYRgZ
 VY8TKdp4ny/ranariMt4k3zB1gI3zOVkIo24yV6OlC3RbhP6rjKs4XqSmBfYIpmy6Vxo
 XH4P6Upa5EjovrRk6xQDgIHIlM/k8uRe1FE/yek/q8DhmqDUQNrQ6ek72tdRsqtbBVo/
 h8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796556605; x=1797161405;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HYYeW2s00XFOkV2/vxyRNjLWlf84HTR/AfFkjc5yFfU=;
 b=pyh9aAaHZnXYPnvROlTsJhUM6mX9kLOHtEzm3pQ12X/5/xIt5PxI1qZnzvnSL5A9nJ
 TjZPDdokBv7fh4fR/XrLgQVoUtwBHikuwUd34mMZgUqBXRXpxILr7BkknP6egNAnKu15
 u0yUjtJLmM614RpMF/1JZfLL5ejhhtpaQar/B4gdPgYet3Ut9wtZT/JhYqmnmwBsSgp0
 i7eBYm85z9M7cMTtl8ducOLA7twjI+zVuU/zLzW5IpCu6OQSdiW23Wf22X2UQA7Vkg5Z
 SXCbjbUDe4OF/is0NYCLiSVHaIbAFXKSGIeAp9VQmL2wHQf7B9r9uiZereA/s2UToVfY
 3NTw==
X-Gm-Message-State: AB4q+uE1j7sCwbzhvKcnnaYZntkHRCTLpTDs/KFpbfQIsjHU3noqR2CE
 tVMAIjsxgGyX7Q/BeQBjC1vQk35QtPRDbzyuwKLUHKVb0qVN2au8nufKELMB0aAHxaM=
X-Gm-Gg: AZFdTZdZizO6UA85Bw7Ykdm5goCASAxVPvqfMIlzkKYHtHfi9HzK0G4ZTQE03BHIZnz
 EkfZL8wjRLTmurQbFr4KKRjv2TVQRoIt/S7pnYV6ZgrhBxSCLj4VqFHyPiN86TLCZrZ7nEfFJ/h
 e5hDrunR7wAZV5EPGiXpQpEMiM9LOYyIc9gv6TzBIVBMeftFKENOzQB5oPiEr8guso9FISv4CHZ
 WCCM5ZBBp7Nk3+3H1fU/6tjSRheVu38xg7dgVhTrzeukIph/iPfAbxZIXhdmN0OjPlp3RPDRXTn
 UNbruoH73pw9Q6csP3rXHNSXW33B/5kWincCgbAB1DZ5oiz665S+7Rvix1AG1x9Nr82IGrm7lnp
 Ap35WoIGKoLVcvppm9nlQudMPSA2MNWSo3Gn7Fk9pjx3QpBRBbzi+WOaK+5EZhZPiDecIOrAD/p
 q9Uy1tji46pgvP6GyqB/yWtU4sVKoKGpkth1VGOWtSVK2I3UXLZlLwYXHdaF/+NEh7Tokn2Ujna
 07DvfKZoTvwyPPCLX5SkhksiPoVd34NcD0XjMKutqaa089cpureblvy6uinhEdrsVJ3Xv0VbiP8
 gCf78n7AFRLv0CJlflFV53VDtpAW1XfYMcfenP63Ux1cx/Y=
X-Received: by 2002:a17:902:db06:b0:2e9:5714:607b with SMTP id
 d9443c01a7336-2f1e7fb4c75mr85272245ad.0.1796556604707; 
 Sun, 06 Dec 2026 03:30:04 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791ac5bsm35979985ad.27.2026.12.06.03.30.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:30:04 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 19:29:58 +0800
Message-ID: <20261206112958.929358-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Commit 6d602e031103 ("drm/sched: move calling
drm_sched_entity_select_rq") moved drm_sched_entity_select_rq() into
drm_sched_job_arm() immediately before dereferencing entity->rq->sched.
Later, commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
initialization and checks") also removed the !entity->rq checks from
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_job_init() under the assumption that entity->rq can never be
NULL once an entity is initialized.

However, when drm_sched_entity_select_rq() is called and all
schedulers in entity->sched_list have !sched->ready (for example when
amdgpu marks rings not ready during reset or teardown),
drm_sched_pick_best() returns NULL and drm_sched_entity_select_rq()
overwrites entity->rq with NULL. Immediately afterwards,
drm_sched_job_arm() dereferences entity->rq->sched unconditionally, and
drm_sched_entity_push_job(), drm_sched_entity_kill(),
drm_sched_entity_flush(), and drm_sched_entity_wakeup() likewise assume
entity->rq is non-NULL.

When drm_sched_pick_best() returns NULL, preserve the existing
entity->rq if entity->rq->sched is still in entity->sched_list.
Otherwise (for example after drm_sched_entity_modify_sched() replaces
entity->sched_list to restrict jobs to a subset of engines), fall back
to entity->sched_list[0]->sched_rq[entity->rq_priority] when sched_rq
is non-NULL, matching drm_sched_entity_init().

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v2:
- Handle the case where entity->rq->sched is no longer in
  entity->sched_list after drm_sched_entity_modify_sched() by falling
  back to entity->sched_list[0]->sched_rq[entity->rq_priority].
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 31 +++++++++++++++++++-----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..de9e1e75f 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,33 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
+	if (!sched) {
+		bool in_list = false;
+		unsigned int i;
+
+		for (i = 0; i < entity->num_sched_list; ++i) {
+			if (entity->rq &&
+			    entity->sched_list[i] == entity->rq->sched) {
+				in_list = true;
+				break;
+			}
+		}
+
+		if (!in_list && entity->num_sched_list &&
+		    entity->sched_list[0] && entity->sched_list[0]->sched_rq)
+			sched = entity->sched_list[0];
 	}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
+		if (rq != entity->rq) {
+			drm_sched_rq_remove_entity(entity->rq, entity);
+			entity->rq = rq;
+		}
+
+		if (entity->num_sched_list == 1)
+			entity->sched_list = NULL;
+	}
 
 	spin_unlock(&entity->lock);
 }
-- 
2.56.1

