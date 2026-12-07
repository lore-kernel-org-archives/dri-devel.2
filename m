Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A0C606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sT8tUz2b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FF0C10FC18;
	Tue,  8 Dec 2026 15:44:12 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDA7F10F24E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:30:06 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f11b4d6484so4733635ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 03:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643006; x=1797247806; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AjiD1T1bliGbmVOUEubFHOjQvardh5B5xn1pX7Z+//g=;
 b=sT8tUz2bhkRxCC7yHn53dZU1jPxkOQpvO9aVkQl1bO7QZcHB8Bg3hMHEKMyE5D7YIw
 Td4ZHVzlpazsxkzZyDdAVLqkwhNGUeN9LDyIznxdYu/WUgLLpQ0E/9FHkOwbMZrMZhHW
 lCbEQ2mww2S3ZHxbx5rXA7nv6bEg8A6csR7gcOj6VnOZ8tbL2cCwavVKExvZhNp0s/Sh
 VLQcTb2NldyegO1n77lCG9dy7pTjQJC7B6TgALd+fGq5vRwWUjYnkPQepjFxUFBEMmF1
 nNJXkmzXqsS/LX/beXcdMXAB4hfQFRd/M+BcGMt/BXsbIYap8J9b8yOwpvLlHolWH7MO
 wnig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643006; x=1797247806;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AjiD1T1bliGbmVOUEubFHOjQvardh5B5xn1pX7Z+//g=;
 b=dDdOPn/dwXNBOh6REgf3/UW9IhdEYvLcRRuV6TZeHlgazdJBJvpmGseT68L+1cYBii
 MwwaummIz8SCuLEKV2/GN9sF4cL7hcTKCwg4hYgzRSyJQ6rZq3NkPQX/3AYTydNylKhl
 +bJgV/JZQYvP/oKAHMaFI8qep5giIr7EeCOml8loi+pTQlZmw64xQWhA2udntm6y6AGR
 5zbAdmPJg9bukHWk1hp9v6tfjmdD6dIgxYgk3QjM6jhTXhEex8Jouq5wO5M/L/xtsrnO
 dWkQKQuPnaTJdWEe/Z38oYUo06FdvePzHsNidH/wCsAVJpu/NVKduv1Rf+XI8tCCC1qw
 fgbw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/ieJGQ7DXM5ewiJ4SNtxhRnAerD4TGmXGwOWlkuHfM+qj1Ky7aYDuteqaE56W0ITTorpE94VHe4Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2+iONlzVGgCgcvq3Uysqd47VNkvYxz6N5rd+2I5/wekYAeqld
 RZ/pDZkwpS18LCLQEILNxyfQP90JDKYbWlvOguM0KhIDQhN7Tpm5O9kQ
X-Gm-Gg: AZFdTZfSBdvasZRiWGyCYYW64/0fGcwKu7LM7ChLi6U9NQ9X6e7QJQIcDK+WpfBCGJC
 YU6j+a6KWhh6Jiw0UhI5vJ+5fg+IzWPXBrF/hrRy2Fq5TvXX1bs2rgGFxJnMbeYZVAFYzX4dg5p
 rl9zXekIVMjgl9j1SnyyLV2NdGg6kdYXMcKnXi1A70DtEeMdNIJ92GzGKH1kL3LiR55rwRupfBB
 6/d8DIL3TU7IbJzmGpmQdj5owJML6cjkG9gPcqbSMdYy8OppNc7Q2wNpP5sruRBzqu/OmiJ4usN
 KQhIgUICXBKqju3W4zaJqTGdAhybg5S6/OuNELI5DO7zhA9sMWJLlgEj+9/bt+CqNq98dryGZe8
 BbdoIFqjaCCnUv1dpSERLpbfPC9xLtTbFhtz5Ra7SmKkC/Z+iTGBAiDGf9fJCA9mBFLRgRxw5DQ
 ZGLY79UcL0Cb0OJstfDkl9xw0yoFQA85Tfng6th8fsnuoJ0BXdJDMC7MQ9V7Lg+IFHe3yhqdR1C
 bxh+PRy/5LZTS8Uw2ugspiVL4GNWG0aU2I/3HCFkjPf2ckDzNg1qZjDfN/UXMZqsiPUeY4YjWnE
 FovbkUx9Zl+3FRKMBBarFASpwA==
X-Received: by 2002:a17:90b:180f:b0:3ac:9c37:9422 with SMTP id
 98e67ed59e1d1-3b60e069b35mr11899328a91.2.1796643006289; 
 Mon, 07 Dec 2026 03:30:06 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168ca65bsm7546502a91.4.2026.12.07.03.30.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 03:30:05 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Mon,  7 Dec 2026 19:29:59 +0800
Message-ID: <20261207112959.1981265-1-wirsbf@gmail.com>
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

Keep the existing entity->rq (and entity->sched_list) when
drm_sched_pick_best() returns NULL, preserving the entity->rq != NULL
invariant and ensuring that a pending single-scheduler switch via
drm_sched_entity_modify_sched() can still take effect once the target
scheduler becomes ready.

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v4:
- Simplify drm_sched_entity_select_rq() as suggested by Tvrtko: drop the
  fallback loop and only update entity->rq and clear entity->sched_list
  when rq is non-NULL.

Changes in v3:
- Guard drm_sched_rq_remove_entity() against a NULL entity->rq and scan
  all entries in entity->sched_list for a valid fallback.

Changes in v2:
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..326f6a4cd 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -596,13 +596,15 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
 	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
-	}
+	if (rq) {
+		if (rq != entity->rq) {
+			drm_sched_rq_remove_entity(entity->rq, entity);
+			entity->rq = rq;
+		}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+		if (entity->num_sched_list == 1)
+			entity->sched_list = NULL;
+	}
 
 	spin_unlock(&entity->lock);
 }
-- 
2.56.1

