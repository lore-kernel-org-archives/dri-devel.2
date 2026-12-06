Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8A3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbXnfmnL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7537A10FC09;
	Tue,  8 Dec 2026 15:44:00 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9B4810E979
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 14:03:18 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8a07b5f2795so164731b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 06:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796565798; x=1797170598; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+L5cwe5zuQzYp3CQKYOb/odTV8d0xbJ58brTROge0iM=;
 b=rbXnfmnLcCYkzFEWZ0Aaqd+iq6geqYKk6FfUKxRF/msH09KCd3h/rhyeBBVQvmrEmd
 Fs6zBarTeEBGvM98E507BRQ1m62akDtNtY5Ik7fSaY9oPnShedLNIi3tXnp2Uazy30c4
 6J/WZCUhLJBRnxNAvAc3em2P5w5K87+d42IMi5WIJdcjhP/ys561yNZc8/Tj4jwzix8M
 Zfzr7nCiM/JbWT7U6JFDSEw1pHHjJiL/oeMhc2u0Kd5pQNn3yYOL23Lh3BS10ECzSdHg
 zpUW8VldRezY6w0NjVvD+E2//dhD1iANN9S9LFJ+ardeCTH1knXJCgUePAgP3LurOeWV
 vHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796565798; x=1797170598;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+L5cwe5zuQzYp3CQKYOb/odTV8d0xbJ58brTROge0iM=;
 b=0Vz4kTqJgqroFfipvKzLDyra1KqXhpLLbI77sV+vzz5DxWa4dPUhfDOz/VQ+m0doPO
 5Z9rro+Ey9c9qRpuKiT3jGJ+q4y2mIxgQW5qtGt6+vKbYsWuSJlECi5c/G8VJqlNc1FM
 633RXgoqLZmUZeBSnbnCJu2WmveQP8Rhrf8RU9cB+//vsWyVJoQDbd3VcbYcHuvOn+Xb
 VnCNt9iX1XFC/1ZcQ0Znl1dCjE2SAJvkv4M5IPWRna9lMm12y7yeHRIZi5rIHjvPHtul
 KZEiSlTJZn1peYzRfdUtVpa3tRvqSaEuBzckNOgObKvaeerOX8hnUwutjwuutFCiR4l2
 eOOg==
X-Gm-Message-State: APuU4Z+qwVmAZqG91tGK3yBUxP6VS3JoqIfH+9WaQbl0chxxk33ediGS
 FWOWr4yvQ2wY6BbPYrdQuvJ+TBlss4LJqLv98mqkXcr1FP6uazo4Rblph1zeIZZyaN0=
X-Gm-Gg: AZFdTZeM9uj3tWJufIocOEDOwq0OYTmCWgHor6GImfqF6/k1Ln2LjSQwP7hwB6PCRHD
 Wlfzkv40yuEcH+LtAjzfF7Db8Z0/HzGQ4aJk2PlaugO/859kMqTDT2uzA+4GdhmXFDCroNwT5Qx
 4KYB9lDZVjWU2MLEP+T7HUlvh/WPM1chJyLrjbpZ7Io6ybf6bQCPgJ0Lqzh1R6Ae0sQBHRY1c88
 g3bOmLbpAffEAaPGLT5pxOFjrU+9Bvk/JCncXHU7gUQEvbY73dUTxl74Tj0h78zO7+ntTUH9a1Q
 WG+cq9LBPi6gHspUf3tATozyep8/Nl99Rm+kG8MTfUUvZZjPXabbP3qOAt+RJXa4+hwDiXEyVld
 5YLCj/kny7QWXVGINokFdFEVGMMfrlc6y0WeY7BpgO9zyh/TQjxCwxl5coTJz5WKrJr/a84ib/S
 Z+gCtKTXlKNvazE/29NK8eGO3LI/AdpeEOKvz11XNeNy1COFkRDY+An19rJTfp0x2e6GJ3tVP0r
 fMId58PzxdB+I0thDvlxasb6zA56Y8s/qpjmZXBogOHaB1LpJs1U1aPjxV1cK+kY6ykVS73csPv
 dkPSp29cNLqJ5e/Ox6/X7+MibE/UMGoj4Sr9jf+k+xSzQKc=
X-Received: by 2002:a05:6a00:2e9b:b0:8b1:a8cd:2495 with SMTP id
 d2e1a72fcca58-8df5b191815mr7552925b3a.2.1796565798254; 
 Sun, 06 Dec 2026 06:03:18 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de0f10994asm4352349b3a.7.2026.12.06.06.03.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:03:17 -0800 (PST)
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
Subject: [PATCH v3] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 22:03:11 +0800
Message-ID: <20261206140311.1028513-1-wirsbf@gmail.com>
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

When drm_sched_pick_best() returns NULL, select entity->rq->sched if it
is still in entity->sched_list with a valid sched_rq, or otherwise fall
back to the first entry in entity->sched_list with a non-NULL sched_rq
(handling drm_sched_entity_modify_sched()). Passing that scheduler
through the normal run-queue update path preserves entity->rq != NULL
while also handling priority changes and num_sched_list == 1 cleanup
consistently.

Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v3:
- Assign sched = entity->rq->sched when the current scheduler is still
  in entity->sched_list (with non-NULL sched_rq) so FIFO/RR priority
  run-queue updates and num_sched_list == 1 sched_list cleanup still run.
- Fall back to the first entry in entity->sched_list with a non-NULL
  sched_rq (rather than only sched_list[0]), and guard entity->rq before
  drm_sched_rq_remove_entity().

Changes in v2:
- Handle the case where entity->rq->sched is no longer in
  entity->sched_list after drm_sched_entity_modify_sched().
- Add Fixes: 6d602e031103 ("drm/sched: move calling
  drm_sched_entity_select_rq") for older stable trees.
- Drop the drm_sched_job_init() kernel-doc removal so the fix
  backports cleanly to stable kernels that still return -ENOENT.

 drivers/gpu/drm/scheduler/sched_entity.c | 36 ++++++++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..f3e1d01f9 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,38 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
+	if (!sched) {
+		struct drm_gpu_scheduler *fallback = NULL;
+		unsigned int i;
+
+		for (i = 0; i < entity->num_sched_list; ++i) {
+			struct drm_gpu_scheduler *s = entity->sched_list[i];
+
+			if (!s || !s->sched_rq)
+				continue;
+			if (entity->rq && s == entity->rq->sched) {
+				sched = s;
+				break;
+			}
+			if (!fallback)
+				fallback = s;
+		}
+
+		if (!sched)
+			sched = fallback;
 	}
 
-	if (entity->num_sched_list == 1)
-		entity->sched_list = NULL;
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
+		if (rq != entity->rq) {
+			if (entity->rq)
+				drm_sched_rq_remove_entity(entity->rq, entity);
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

