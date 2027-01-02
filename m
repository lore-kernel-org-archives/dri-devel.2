Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A57606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtJ7ARcD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FA2F10ED2F;
	Sat,  2 Jan 2027 13:24:13 +0000 (UTC)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A457D10ED51
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:24:06 +0000 (UTC)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3bb812cb6deso4090558a91.2
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896246; x=1799501046; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vHxc1bSbbY46JhitdZwVhFByr/VXgKj5/t/jQtZrcgY=;
 b=jtJ7ARcDQZIgXAe3IFBd9K3NuR5soa7FbYcvquUtzXKz6g3E09hv0tVL/BkKqD07/8
 Lr3VVKaWulvDt6xoScxaAtfhmuYD6F78oMcUq75kHzTQ4gd3a3AF0yppTxtwvQI+Yy5l
 yMhqDt27H1/tUV7yEUh2PIQ+YQq+jAuX1SeK2YyxoamVyXM1AB/SrjqQVR1yTWBDZIzn
 PHTCr4mhw6PAoFZ3092obu5kxbSBq867zMRUqefd34o93F12UkEu4XxcsyQyYgDWVhpL
 i8YK55gIE95F4PXg8iz3annUtGM4O4leVuOfVfQ1KUMbFhPFKNfSf/pDaTIZ2lZvwq7l
 Spzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896246; x=1799501046;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vHxc1bSbbY46JhitdZwVhFByr/VXgKj5/t/jQtZrcgY=;
 b=RJ+ApTR2FziUeUd6IAU4dg5hhX82tMUfL2QjJN7qwaYH8ssDUCJA2GrdcbMASvJXEf
 3wWkDFTkumCBjWwWi9dRc7A11/gCdLzmPDivh3RPnwa6NBFbwvMxD0HBitsK4W3bGWff
 E63OxobrYkM+fM6fXFWFe6J7aG1r/oua8oOUP1jhnTup0vt0Dw1XbABiR9kZjJvyZ7/P
 dfuT8McECMD6KSS1sVSO2/qnpP0HWe+eb3siuXa0DfS6tlB3XZWfAIVYM2UBlOMlgeTq
 VRK9HPUuZZ6RW0gD4N/XNhFmYfbu0pPWsaCMCfCwFnoqrmkuvmWMZuC8Jp/yaDjIqqeB
 VA7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHWyxAefLH7pEuVo/H5zEGvxZgQR5kYtMuC5VjudjJB6DyUoPLlfMGe599Aw/I9Es7/Dmmg+O3eyVs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGR3oyRbuXvWHmWScatC+Kullwzs5hOPLGBW2p3q0te6gCziL8B
 7bDitmhWT9vOTcxlikHSXsZyKcbFfvex4yoNC/YWCq/9KAHr+uNehIqHM/jyzg==
X-Gm-Gg: AZFdTZfCBrOcKSEV+53Yp/Yy6/nsZN4CrnZJtV/Pz5YDSDsf/HjFbUpHEolNu0nvO+S
 RPL+nlHDz8NacZ6YeRNNOvimYImXX5DFWbaCcsPJaQSrDWwg31H6ppNekiHVZa3OkxaJymp8Z1r
 9kP83cR7/KzSIkDkVMhE7B95zPxI2CPsoFJhoWGUsaE43NBlFIzOxEgdW0IWAKl8zkFlkmF635m
 BZ93dt3EaB7EBsqyXx9hzG7Euj+V4BeLHOF1nzAxKHvDuAWg4wdJP/LHVSGxX3XdNQynT2XrVhC
 gnjWyLAcQUTQ9o0XibiXeA3FrSxE3WGi58+gUr9Bb6BikSZOkKNsEnVQf0dJqJ7Fl49oVMGeT7O
 C/ge26Z7grt/9RKduogSesxHBaKWWj34oetwapNws/Mc4aLKlOsBM/yOUzfgGOKJXxfRv50CEvn
 fzhQejGwQt00wG0ZnyoCaFmMIGV5WDXAMsXz9k0/ZInWsj87As0dkq+Jjs4bGg+7vDCSIyAaBJZ
 qa3pqFpjHt3U7o7RwmuA6IhZiAN8aCiZA/hxDP7j3L+fGkiuLw8G5Qxiy1qcQMPOfmVy1k68m5T
 L/QpfRTCyM/Gxej3tVzunmGdWqotxBa6V1fVea5WhanfeU1SUxkA4PNawsDhGRJVBB3Q
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id
 98e67ed59e1d1-3bbbbbce3d8mr25401800a91.63.1798896246117; 
 Sat, 02 Jan 2027 05:24:06 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.24.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:24:05 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:03 +0900
Subject: [PATCH 5/5] drm/sched: Document the rules for reading entity->rq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-drm-sched-rq-v1-5-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

The previous patches cleaned up the places in drm-sched that read
entity->rq without the lock. The only lockless read left is the one in
drm_sched_entity_wakeup(), and rq does not change at that point.

Document when rq changes and when it can be read without the lock, and
remove the FIXME.

This series only covers drm-sched itself. amdgpu also reads entity->rq
directly, which needs a separate review, so narrow the TODO down to that
and keep it.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 Documentation/gpu/todo.rst  | 15 ++++++---------
 include/drm/gpu_scheduler.h | 15 ++++++++++-----
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index a908e7dd8c76..6701ef8d8479 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -910,15 +910,12 @@ Contact: Christian König <christian.koenig@amd.com>
 
 Level: Advanced
 
-Add locking for runqueues
--------------------------
-
-There is an old FIXME by Sima in include/drm/gpu_scheduler.h. It details that
-struct drm_sched_rq is read at many places without any locks, not even with a
-READ_ONCE. At XDC 2025 no one could really tell why that is the case, whether
-locks are needed and whether they could be added. (But for real, that should
-probably be locked!). Check whether it's possible to add locks everywhere, and
-do so if yes.
+Check whether amdgpu needs locking when reading entity->rq
+----------------------------------------------------------
+
+drm-sched itself has been cleaned up (see the description of @rq in struct
+drm_sched_entity), but amdgpu still reads entity->rq directly in some places.
+Determine whether each of them needs the lock, and clean them up accordingly.
 
 Contact: Philipp Stanner <phasta@kernel.org>
 
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index ce9cc5de91fd..e62adeebbabe 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -107,15 +107,20 @@ struct drm_sched_entity {
 	/**
 	 * @rq:
 	 *
-	 * Runqueue on which this entity is currently scheduled.
+	 * Runqueue this entity currently belongs to. Protected by @lock.
+	 *
+	 * The lock is needed because @rq can change when a new job is armed
+	 * while the entity has no jobs left, i.e. the queue is empty and the
+	 * last popped job has finished.
+	 *
+	 * Conversely, @rq can be read without the lock as long as it is
+	 * guaranteed that the queue still has a job or that the last popped
+	 * job has not finished. For example, drm_sched_entity_wakeup() reads
+	 * it while the queue still has a job.
 	 *
 	 * When handling an armed job, read the scheduler from
 	 * &drm_sched_job.sched instead of going through @rq. It does not
 	 * change after the job is armed, so no lock is needed.
-	 *
-	 * FIXME: Locking is very unclear for this. Writers are protected by
-	 * @lock, but readers are generally lockless and seem to just race with
-	 * not even a READ_ONCE.
 	 */
 	struct drm_sched_rq		*rq;
 

-- 
2.43.0

