Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB975606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqRw+mC0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4148810E04F;
	Sat, 19 Dec 2026 05:33:05 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A14A10E31C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:32:50 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so885886eaf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658370; x=1798263170; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DOxwO276dHmRJaBvYrZm36QFJpGur+w5BtsN17qyOeA=;
 b=nqRw+mC0jj0tpd739mXBfVIlWHty+vT7OqCD2O3b8JexAlheJ5lymQ0v0ROY9lRdrF
 Bm0VvfFsQ5rFttH8lXHA+bjCz2bJ02uLcZI+MsFqKyrRZpU4e5Ahqua/uhF81A7kifhe
 bkTDGIg3IlvJzREbadkxXYAp/SlUijCkQRpRSYKu1l/1UIctsahbvcPzc9svYxQ7gw3x
 acsqRQ/OcHYm2h/xhJK9TX+Qxg67IyShE/qNm5QzzL3Ys6cK5XgxdPWJVYfwJybwFF/u
 l5jZ4q10d+Uujhi61E5dRBGg+tXUlh0tAJ3CRH0cl5I2a77ShVfgN22Pozd0VMPT32fY
 u+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658370; x=1798263170;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DOxwO276dHmRJaBvYrZm36QFJpGur+w5BtsN17qyOeA=;
 b=R8dt0akctwoGbzAeqioITnTQk6El5qqQ49OuRboAxE1D6EJ5UrEZjWpQTP0M5H5nUG
 PK7osIWHa7xRy8HmUBNGmsyv+DaQNLJVtvyqZD2S/ykzeMlcgqpKu7BEHLPRgaAWxeAB
 qrt2njMPU2F8701ld2cOYRRdt/Cix3Z9lkhoTZGtlwAgxCkNTh7ex5793YCXlhM63kVk
 d/1XUgjPORBHs68DeY3xWbVtOYRTv/lOA0HVMSduZDdqVR2DwJ4e7Y2xlp0fbNKHevVp
 VVdBQmNCyNK8ieg7e1EiBCqJb3DQK4Ac2/q9wgdMjykmdzFGU69tptlXL4W4Z32FKe57
 1Y+A==
X-Forwarded-Encrypted: i=1;
 AL+hErGZvnLu+WHeTyayKcgDmvSx1ndFSuxLpOkh0dPulxfhTQr6DK3fFDY/7mZf0LUHV9jge5kOayngw+M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG4ldPj6g6xr+gjRVbbKpJUzg4ihBTWLzG9UvW4quek4CRS/BrC
 cz0Cxg/k3hO0pPZjeHandvZzIe0Xevxo7LJ2g+6JAuQSdOBxSB1Nyv6N
X-Gm-Gg: AZFdTZcx2nsh6I4Vn85AMo984oiucKLyd9pWPcrEZvH7FlnrDMyT0A5ssP/Cwm3k/rO
 bHQE2bl5JRMzCxs2DC4vaijl+QDr+RCX6uR2JfGqaVORmSkVqPZeG7I/KAAgJBwGOh6VM8DF5eE
 N5DPM6bc88RU+rX+8NNodlrnzSNPzC/yylwpsdInW9b/S2bG25sZmTTMC23+eZ6zg2dyqV7N/+1
 xbxLemIZALjeaNV1uDVIHmvEyv78kePKHbFGYtMy8YOzsJIXDMezSs+RQmUkX+QfUh4FFdM1CvN
 50YtzK01AcFNsyupBOTFLHh4Gjhn87rcqB5GMsFXu/jhNwWDcmgHSXtxrvulJeVxw2vwMkRNbZn
 I3VsitwL+y2yls3Xwizp4cO7Rld76kYi7lPJDkHKQwcIed90SG5D98yWmhy4caN4cj9C6VnnE0+
 dCmN8qZTiiY71vhiE8V24ODQQuAb3mb8oYh8iFRu1AlrrzvHfVq3Cq7Nrr8egBGpJA7KP9IOMD2
 i/Rsjn6Ga2zfFz0JPtb0p8jER5YOq9g6EmrJGGme8fxjjLP5MS0BmnQUjytGPxvmNOifv0om3GA
 lrd/s30ZCN4ILN9CP6pSIJOU/xuCnAg7HRKt2Q9K03gZPkAAiPPyv1Qroz6/ucO063M=
X-Received: by 2002:a05:6820:1354:b0:71a:fa06:4dd7 with SMTP id
 006d021491bc7-72ec55dae93mr351160eaf.28.1797658369671; 
 Fri, 18 Dec 2026 21:32:49 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:32:48 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:39 -0600
Subject: [PATCH v2 3/4] drm/imagination: Don't hold queues.lock across
 drm_sched_stop() on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-3-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=5026;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=NxOKEdHI0M0Do1AawaWiF5y+NqV4bALGGaF3coJxWOk=;
 b=uQersnoZFFoKfnQcUJlxN/dwTAqnAgEFS5ilV3aziRb/cbkvtGYDFIp/5ccn1CBlYcx6uBKIV
 X+4wwi3VTxsAxW/MpZ2YDcN1Rtbqwn4huvAabpHjVaoO8zJdBLhEcfd
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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

pvr_queue_device_pre_reset() calls drm_sched_stop() with queues.lock
held. That waits for the run_job work, which takes queues.lock, so a hard
reset during a job submission can deadlock. Stop the queues after
dropping the lock, and take reset_sem in pvr_queue_destroy() so that none
is freed meanwhile.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260630095216.498D61F000E9@smtp.kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_device.h |  6 +++++
 drivers/gpu/drm/imagination/pvr_queue.c  | 40 ++++++++++++++++++++++++--------
 drivers/gpu/drm/imagination/pvr_queue.h  |  3 +++
 3 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index 86de00658cda..80a112944028 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -236,6 +236,12 @@ struct pvr_device {
 		/** @queues.lock: Lock protecting access to the active/idle
 		 *  lists. */
 		struct mutex lock;
+
+		/**
+		 * @queues.resetting: Queues stopped by a hard reset. Protected
+		 *  by @reset_sem, held for writing.
+		 */
+		struct list_head resetting;
 	} queues;
 
 	/**
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 6cf8081e2a1b..09ec3692f6ff 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -1395,6 +1395,8 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
 	if (err)
 		goto err_sched_fini;
 
+	INIT_LIST_HEAD(&queue->reset_node);
+
 	mutex_lock(&pvr_dev->queues.lock);
 	list_add_tail(&queue->node, &pvr_dev->queues.idle);
 	mutex_unlock(&pvr_dev->queues.lock);
@@ -1422,28 +1424,38 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
 
 void pvr_queue_device_pre_reset(struct pvr_device *pvr_dev)
 {
+	struct list_head *resetting = &pvr_dev->queues.resetting;
 	struct pvr_queue *queue;
 
+	lockdep_assert_held_write(&pvr_dev->reset_sem);
+
+	/*
+	 * drm_sched_stop() waits for the run_job work, which takes
+	 * queues.lock, so only collect the queues here.
+	 */
 	mutex_lock(&pvr_dev->queues.lock);
 	list_for_each_entry(queue, &pvr_dev->queues.idle, node)
-		pvr_queue_stop(queue, NULL);
+		list_add_tail(&queue->reset_node, resetting);
 	list_for_each_entry(queue, &pvr_dev->queues.active, node)
-		pvr_queue_stop(queue, NULL);
+		list_add_tail(&queue->reset_node, resetting);
 	mutex_unlock(&pvr_dev->queues.lock);
 
+	list_for_each_entry(queue, resetting, reset_node)
+		pvr_queue_stop(queue, NULL);
+
 	pvr_dev->reset_count++;
 }
 
 void pvr_queue_device_post_reset(struct pvr_device *pvr_dev)
 {
-	struct pvr_queue *queue;
+	struct pvr_queue *queue, *tmp;
 
-	mutex_lock(&pvr_dev->queues.lock);
-	list_for_each_entry(queue, &pvr_dev->queues.active, node)
-		pvr_queue_start(queue);
-	list_for_each_entry(queue, &pvr_dev->queues.idle, node)
+	lockdep_assert_held_write(&pvr_dev->reset_sem);
+
+	list_for_each_entry_safe(queue, tmp, &pvr_dev->queues.resetting, reset_node) {
 		pvr_queue_start(queue);
-	mutex_unlock(&pvr_dev->queues.lock);
+		list_del_init(&queue->reset_node);
+	}
 }
 
 /**
@@ -1472,12 +1484,19 @@ void pvr_queue_kill(struct pvr_queue *queue)
  */
 void pvr_queue_destroy(struct pvr_queue *queue, bool cleanup_queue_entity)
 {
+	struct pvr_device *pvr_dev;
+
 	if (!queue)
 		return;
 
-	mutex_lock(&queue->ctx->pvr_dev->queues.lock);
+	pvr_dev = queue->ctx->pvr_dev;
+
+	/* A hard reset uses the queue without queues.lock held. */
+	down_read(&pvr_dev->reset_sem);
+	mutex_lock(&pvr_dev->queues.lock);
 	list_del_init(&queue->node);
-	mutex_unlock(&queue->ctx->pvr_dev->queues.lock);
+	mutex_unlock(&pvr_dev->queues.lock);
+	up_read(&pvr_dev->reset_sem);
 
 	drm_sched_fini(&queue->scheduler);
 	if (cleanup_queue_entity)
@@ -1516,6 +1535,7 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
 
 	INIT_LIST_HEAD(&pvr_dev->queues.active);
 	INIT_LIST_HEAD(&pvr_dev->queues.idle);
+	INIT_LIST_HEAD(&pvr_dev->queues.resetting);
 	err = drmm_mutex_init(from_pvr_device(pvr_dev), &pvr_dev->queues.lock);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/imagination/pvr_queue.h b/drivers/gpu/drm/imagination/pvr_queue.h
index 149cc6d124bf..67f1dfcf7fd3 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.h
+++ b/drivers/gpu/drm/imagination/pvr_queue.h
@@ -90,6 +90,9 @@ struct pvr_queue {
 	/** @node: Used to add the queue to the active/idle queue list. */
 	struct list_head node;
 
+	/** @reset_node: Used to add the queue to the resetting queue list. */
+	struct list_head reset_node;
+
 	/**
 	 * @in_flight_job_count: Number of jobs submitted to the CCCB that
 	 * have not been processed yet.

-- 
2.56.1

