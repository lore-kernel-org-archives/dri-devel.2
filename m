Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED679606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eAPo0ZB1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A22EA10FC22;
	Tue,  8 Dec 2026 15:44:14 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1819B10E093
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 09:40:30 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b626b43b0cso58574a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 01:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796550029; x=1797154829; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ts4FgVTp6OBZ/mq4vnGeSltO6cF6qQ5yBhft1sm8oUs=;
 b=eAPo0ZB15L+ibvt4dzzEEK5OAlZ4LpJIP7BFAZtlhVRIzortG1xRzOOsVGXs3G0LiF
 2CTtDucV+uhqQPN8PFso/q+uBepcuulnqNvZxca/bvkpFxBfC2wHYB9bOr/81Dwe/NWy
 1sm2qyCRFbKm9mTBlqYFnMZ4b3+VedA2xK15XfOBvSt7N22WOWw176bE+zgKKQ2tuRAi
 2Ca64TPPKjfy/+pBwgrasAeKLUzjy78i3Uz6TBJ3SdZrPZAibeC1meGskqfhSfSpU2PU
 wX3j1ln2sJr8PvV5uoD5D7743v7zed/yywIgsW/GjNd6c9laFCOdk+8cJ+17kCUoMccK
 adIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796550029; x=1797154829;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ts4FgVTp6OBZ/mq4vnGeSltO6cF6qQ5yBhft1sm8oUs=;
 b=jX4rhTgirX8LKvWZse4UlQg6ZYwz9xX2tGRP1ni6kC4fK2mYVRde3CVZDGp5UYxloy
 bgWJzqGwBcnF/46sWye6LlKD9xa5WhCte7QBAmDBeeIUZzQ+WCS9DMK9RqSTzCz9NlyP
 iKm4OZOqOcxIiCJIOT77KCkJyFOGgedW8doc+NywLgkcZnT8dOID10NKetoIkpj13o08
 hmnjVw7pJRBMhCIOH59C4rXElGtmhI3vR4yS0nKSZ8WYRZ8pLwWkErDRu9S1uBatCzXy
 IASaFggOcQrzvMGBsxyTEvC4AT8ztsy0GsR60P2Bxt5ikAd0EFPcmZxyXe3JLN+o/R/U
 N//Q==
X-Gm-Message-State: AB4q+uH9icPq2CZox6sP4t8SWzaOF+5c2oyblVx/hVi3LnjrzrW31d3w
 /AS+goTY0T66Z5k6goGMEIq6HHFl59KTXwsx/eYMspPOLCa3gyIz5E04t4iS6x2IuXg=
X-Gm-Gg: AZFdTZfojgAcefjNNHNcMOLJPA/weBAwC2d/dVe3dGBPzJAlpZdtIEvsjxdQ4oWWNP9
 0tdtRNH3Ek66Fq2+nYvp9NbXC83igH5vSFR9PcFuLYwJhycvwdbz7+SfMz/bwsrdAzpzFLEbJ54
 RRskOAHTldE+2dMdv5AnWBJj0iQQN9mn4/a6lj1Jp2tqwvxpbfwmvOtgG6cpYmVnyVN6BnA/G6b
 2cg5w1zZU1HDNoT6BtWRGqvcTpI1zpfdozGSamA8L+9+DEpqpxP0RB3IwupNutN2vcRAbTFjaNh
 mjw1KyD60IP0imygW8fy7sD1clbg1JO0615FiDEnlSKOmXFgNxhNO4Be5u4vHG8wskJVEsCQ7ZB
 qyK+SCbmbrWTWBRx5f1MhyPd2xcRoMQjbyBwg3W0gsubbDLlWaaL7LpipLQLKpHXjf37enXZTTe
 Hq5yYzKy2nyUqHEqR7ioWHDN5fveIKrPMnLHwPbxgju3v0nwwZ56ijkrpAm6lygVV9hue+Zp7YE
 lPsqENcQTg59tf3PfrqtFiwalAVEt+M/hxE0v1zVmPXejkzsWshYMcQC1RgQ/1flQ/6mYZACKWW
 C77JaRygdRx2h5hUAIjsng5rRA==
X-Received: by 2002:a17:90b:4c04:b0:3b3:c107:8458 with SMTP id
 98e67ed59e1d1-3b612406271mr7505354a91.5.1796550029514; 
 Sun, 06 Dec 2026 01:40:29 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc73566sm12046152a91.17.2026.12.06.01.40.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 01:40:29 -0800 (PST)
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
Subject: [PATCH] drm/sched: Preserve entity->rq when no schedulers are ready
Date: Sun,  6 Dec 2026 17:40:23 +0800
Message-ID: <20261206094023.852192-1-wirsbf@gmail.com>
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

Commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
initialization and checks") removed the !entity->rq checks from
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_job_init() under the assumption that entity->rq can never be
NULL once an entity is initialized.

However, when a multi-scheduler entity calls
drm_sched_entity_select_rq() and all schedulers in entity->sched_list
have !sched->ready (for example when amdgpu marks rings not ready
during reset or teardown), drm_sched_pick_best() returns NULL and
drm_sched_entity_select_rq() overwrites entity->rq with NULL.
Immediately afterwards, drm_sched_job_arm() dereferences
entity->rq->sched unconditionally, and drm_sched_entity_push_job(),
drm_sched_entity_kill(), drm_sched_entity_flush(), and
drm_sched_entity_wakeup() likewise assume entity->rq is non-NULL.

Keep the existing entity->rq (and entity->sched_list) when
drm_sched_pick_best() returns NULL, matching single-scheduler entities
and preserving the entity->rq != NULL invariant. Also drop the stale
-ENOENT warning from the drm_sched_job_init() kernel-doc comment left
behind by commit 2df5efb45425.

Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 16 +++++++++-------
 drivers/gpu/drm/scheduler/sched_main.c   |  5 -----
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 03e68b410..2fc6802e7 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -595,14 +595,16 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
 	}
 
 	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
-	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-	if (rq != entity->rq) {
-		drm_sched_rq_remove_entity(entity->rq, entity);
-		entity->rq = rq;
-	}
+	if (sched) {
+		rq = sched->sched_rq[entity->rq_priority];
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
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 1a40a3549..b990a49df 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -584,11 +584,6 @@ EXPORT_SYMBOL(drm_sched_resubmit_jobs);
  * of struct drm_sched_job. Take a look at that struct's documentation to see
  * who sets which struct member with what lifetime.
  *
- * WARNING: amdgpu abuses &drm_sched.ready to signal when the hardware
- * has died, which can mean that there's no valid runqueue for a @entity.
- * This function returns -ENOENT in this case (which probably should be -EIO as
- * a more meanigful return value).
- *
  * Returns 0 for success, negative error code otherwise.
  */
 int drm_sched_job_init(struct drm_sched_job *job,
-- 
2.56.1

