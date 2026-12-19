Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7174A606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sS3J/jOs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C033010E4DE;
	Sat, 19 Dec 2026 05:32:54 +0000 (UTC)
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com
 [74.125.231.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97A9C10E31C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:32:44 +0000 (UTC)
Received: by mail-oo2-f11.google.com with SMTP id
 006d021491bc7-71baaabbbb1so863839eaf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658364; x=1798263164; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s4mUDxq+rHWeMdlqBnNcNayg5P9lHiPVWQW7Dr7ILpk=;
 b=sS3J/jOsu1YZoh8e/6kRWCmZrlnt3LaNnFJTPWEigkEpw947PCRLxYI5op2YY2IBjX
 77J44TgS5qx31iPRqEkx/9GqR43QPd/HtDZUpFDRYbbkJuNYKz5w2IkOb8ip5BiTGB5I
 lR57MC5f8AEpgBHen2mmVeXrF02+JA1W8K8eUN6xaLEVXify0qW+rV2hzXNppddP2DP8
 hAwrR159x2ugF9IsbBzNEe7czis6p8ybrasJw6xzCDl1UigCXBIDAvDNgxdVQAq2TTIa
 W8sQ3o21+wO8F0fybprlsHnLHMEE5xEsOAgYfzyUy6+sfdnyaII/63h6XPm54J7hp5fE
 QR+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658364; x=1798263164;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s4mUDxq+rHWeMdlqBnNcNayg5P9lHiPVWQW7Dr7ILpk=;
 b=n9AcWyS9N8pHuhNHivo/qPo14nzk7AsBdi5iqg1usHwXfiZp6y8grn9XjPlUusm1aj
 ebZaS7oB7up6yEFviAjolGCOAkhZ/zC/ZK30v8Y/gprbFlApAsdWEBxTLiGBlroXqHb2
 WFanOiZC+K3ohlRH3TihNEmSG/a4s4hqxbE0AoxoHlpN4zTowUCYoFZBv/cWweX5ajVT
 7u9G966WYYtxAmaFCj79jzRJaY8FyWXwiTCokYPBKKe5qSDDWkg/s0jie+A2/nQ8Wt1d
 eV6VSqMZg+b9qR/rqSru7y0U1ikQhc7EVsZ6oOIfMxIwp4joRn/8cvA8XVJw2XDdJ/Zm
 zYKw==
X-Forwarded-Encrypted: i=1;
 AL+hErGr1iyjhsvnoLq8bYD/+lWHLnmzH6n1WGEboTMxD3AYbitCVTm+LyDkc3Y+Q+i3nfPLYA0b6moVDfs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIoOo1sBlgKKjDjxBbi2+uNzWaWCw8R/XzgqBowksUv7+yR4W4
 3/xgWXygIJA4r7cDQKRDnoJd0EqOB1bD6Zvmitl/rvP3gHalMpLIK85f
X-Gm-Gg: AZFdTZdXKRteMi5HIRSVdPEAzvfkjhV+P8fM7RfG14N11Yv2sXGd+uXeDM2F65rhqBn
 pH1b30g7qGE7lstX5LWfw4JKS8fZdYZNjga1UCc3Yj9YFpf3Yydlhp+aKiTiJrfFBWiUlcSN+4h
 TT6zPqUUv4ZtQ4YTSvxp3ZjoVBMFvLwFk5NIJPurhyyOAMWM747Dwsaji6HBF4U2EuZOxkh8A3A
 fopnPdlZI+/zo4wjrqV31/HrSrzpBuZJPvxf2+ib0l8/DqbhsVyEU9fPNXN8R7WaKl617wxtcbw
 uheRBjQ3n48OIsSo74TdNKDqB5+zWuUcu6i5po/EqzNbfe2fCyeN6vySYwsdConZnbOlYoUKb9f
 1asrng+rMr2IzNRwvJy/8z1YLLGQhznUbMtrj5mQ7jNOYKPlqXXbTesGgEjZftZUJw2kkqTSWKn
 9CQAmorpPheqEYjxe6GOjs9MK6UkvDl3x3bqw/ELwdMArCtFcinihoCgLjraDZq7cryUxtgN8oG
 dyt+hDipPDLPtcgAraoIkaJwzP2yCMDt2Yp3F2qOTgrr7r5WrzX2i/fNCumv4BAw1iyDgeSSCmm
 ghJgF1aLKtms1CA7gkTLmzgpD7ip8rSr/ot4he+pa5bSXg==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id
 006d021491bc7-72f59291b7fmr118440eaf.38.1797658363592; 
 Fri, 18 Dec 2026 21:32:43 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:32:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:37 -0600
Subject: [PATCH v2 1/4] drm/imagination: Release jobs and free lists from a
 work item
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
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
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=7084;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=EG20tOi7aNnipYqblonW+NZldGGMChXsGLripcLses8=;
 b=eMdayPzjaT5QUcXFV4zWAyQ+6yDsG4xwefckYHmzLl3ID96o94alYu1o66Hfdvh+19Iw5JZCj
 Nzsu1jfTH/FCj4l/26iiVGI+AlTflQyOxIv8PnuguAFO1pOArV/dyKb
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

Releasing a job or a free list takes reset_sem and waits for a firmware
reply. Neither works in the IRQ thread, and a job can also be released
with reset_sem held. Use a work item on sched_wq instead, and keep that
workqueue until the DRM device is released, as jobs can live that long.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_drv.c       |  3 +++
 drivers/gpu/drm/imagination/pvr_free_list.c | 26 ++++++++++++++++++++++++--
 drivers/gpu/drm/imagination/pvr_free_list.h |  4 ++++
 drivers/gpu/drm/imagination/pvr_job.c       | 16 ++++++++++++++--
 drivers/gpu/drm/imagination/pvr_job.h       |  4 ++++
 drivers/gpu/drm/imagination/pvr_queue.c     | 11 +++++++++--
 6 files changed, 58 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274f..9d5696a7b536 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -1469,6 +1469,9 @@ static void pvr_remove(struct platform_device *plat_dev)
 	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
 	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
 
+	/* Let finished jobs be released. */
+	flush_workqueue(pvr_dev->sched_wq);
+
 	WARN_ON(!xa_empty(&pvr_dev->job_ids));
 	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
 
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index faf5e586d8dc..67607e22037a 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -357,6 +357,28 @@ pvr_free_list_grow(struct pvr_free_list *free_list, u32 num_pages)
 	return err;
 }
 
+static void pvr_free_list_release(struct kref *ref_count);
+
+static void
+pvr_free_list_release_worker(struct work_struct *work)
+{
+	struct pvr_free_list *free_list =
+		container_of(work, struct pvr_free_list, release_work);
+
+	pvr_free_list_release(&free_list->ref_count);
+}
+
+/* As for a job, the IRQ thread can't release a free list. */
+static void
+pvr_free_list_release_async(struct kref *ref_count)
+{
+	struct pvr_free_list *free_list =
+		container_of(ref_count, struct pvr_free_list, ref_count);
+
+	INIT_WORK(&free_list->release_work, pvr_free_list_release_worker);
+	queue_work(free_list->pvr_dev->sched_wq, &free_list->release_work);
+}
+
 void pvr_free_list_process_grow_req(struct pvr_device *pvr_dev,
 				    struct rogue_fwif_fwccb_cmd_freelist_gs_data *req)
 {
@@ -386,7 +408,7 @@ void pvr_free_list_process_grow_req(struct pvr_device *pvr_dev,
 	resp->delta_pages = grow_pages;
 	resp->new_pages = free_list->current_pages + free_list->ready_pages;
 	resp->ready_pages = free_list->ready_pages;
-	pvr_free_list_put(free_list);
+	kref_put(&free_list->ref_count, pvr_free_list_release_async);
 
 	WARN_ON(pvr_kccb_send_cmd(pvr_dev, &resp_cmd, NULL));
 }
@@ -601,7 +623,7 @@ pvr_free_list_reconstruct(struct pvr_device *pvr_dev, u32 freelist_id)
 
 	mutex_unlock(&free_list->lock);
 
-	pvr_free_list_put(free_list);
+	kref_put(&free_list->ref_count, pvr_free_list_release_async);
 }
 
 void
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.h b/drivers/gpu/drm/imagination/pvr_free_list.h
index bfb4f5fc622c..427dd4dfeaeb 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.h
+++ b/drivers/gpu/drm/imagination/pvr_free_list.h
@@ -9,6 +9,7 @@
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 #include <linux/xarray.h>
 #include <uapi/drm/pvr_drm.h>
 
@@ -48,6 +49,9 @@ struct pvr_free_list {
 	/** @ref_count: Reference count of object. */
 	struct kref ref_count;
 
+	/** @release_work: Work item for a release from the IRQ thread. */
+	struct work_struct release_work;
+
 	/** @pvr_dev: Pointer to device that owns this object. */
 	struct pvr_device *pvr_dev;
 
diff --git a/drivers/gpu/drm/imagination/pvr_job.c b/drivers/gpu/drm/imagination/pvr_job.c
index b8a58d817009..f7fda0be3b46 100644
--- a/drivers/gpu/drm/imagination/pvr_job.c
+++ b/drivers/gpu/drm/imagination/pvr_job.c
@@ -21,9 +21,9 @@
 #include <linux/types.h>
 #include <uapi/drm/pvr_drm.h>
 
-static void pvr_job_release(struct kref *kref)
+static void pvr_job_release_worker(struct work_struct *work)
 {
-	struct pvr_job *job = container_of(kref, struct pvr_job, ref_count);
+	struct pvr_job *job = container_of(work, struct pvr_job, release_work);
 
 	xa_erase(&job->pvr_dev->job_ids, job->id);
 
@@ -39,6 +39,18 @@ static void pvr_job_release(struct kref *kref)
 	kfree(job);
 }
 
+/*
+ * Releasing a job takes reset_sem and waits for the FW. The IRQ thread can't
+ * do that, nor can anyone holding reset_sem, so leave it to a work item.
+ */
+static void pvr_job_release(struct kref *kref)
+{
+	struct pvr_job *job = container_of(kref, struct pvr_job, ref_count);
+
+	INIT_WORK(&job->release_work, pvr_job_release_worker);
+	queue_work(job->pvr_dev->sched_wq, &job->release_work);
+}
+
 /**
  * pvr_job_put() - Release reference on job
  * @job: Target job.
diff --git a/drivers/gpu/drm/imagination/pvr_job.h b/drivers/gpu/drm/imagination/pvr_job.h
index 0ca003c5c475..3f237d4f47d9 100644
--- a/drivers/gpu/drm/imagination/pvr_job.h
+++ b/drivers/gpu/drm/imagination/pvr_job.h
@@ -8,6 +8,7 @@
 
 #include <linux/kref.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_gem.h>
 #include <drm/gpu_scheduler.h>
@@ -34,6 +35,9 @@ struct pvr_job {
 	/** @ref_count: Refcount for job. */
 	struct kref ref_count;
 
+	/** @release_work: Work item releasing the job. */
+	struct work_struct release_work;
+
 	/** @type: Type of job. */
 	enum drm_pvr_job_type type;
 
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 24a8645aa913..15eb42326fd5 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -1473,6 +1473,11 @@ void pvr_queue_destroy(struct pvr_queue *queue, bool cleanup_queue_entity)
 	kfree(queue);
 }
 
+static void pvr_queue_destroy_wq(struct drm_device *drm_dev, void *wq)
+{
+	destroy_workqueue(wq);
+}
+
 /**
  * pvr_queue_device_init() - Device-level initialization of queue related fields.
  * @pvr_dev: The device to initialize.
@@ -1497,7 +1502,9 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
 	if (!pvr_dev->sched_wq)
 		return -ENOMEM;
 
-	return 0;
+	/* Jobs can be released until the last file is closed. */
+	return drmm_add_action_or_reset(from_pvr_device(pvr_dev), pvr_queue_destroy_wq,
+					pvr_dev->sched_wq);
 }
 
 /**
@@ -1508,5 +1515,5 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
  */
 void pvr_queue_device_fini(struct pvr_device *pvr_dev)
 {
-	destroy_workqueue(pvr_dev->sched_wq);
+	drain_workqueue(pvr_dev->sched_wq);
 }

-- 
2.56.1

