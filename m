Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF76606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5cp8I0f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCDEB10F0CF;
	Sun, 13 Dec 2026 12:32:20 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B717410EF43
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:32:10 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e3ae0b8572so55332b3a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797165130; x=1797769930; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
 b=U5cp8I0frN6b83BqWhoWy/UbI8TL8I3yP7U9L74HjT8LRphdGWKD6nMNwfsTFxhRoX
 YGu2zbErtfeZOBAjcC+MV+qPy0Qr6v7fn9uaBzA1MlcZ9RhVNeLfQhLR1f9bhkORdN2K
 6GVau8mPjQTsnEj1LkuG+WnRL+d/aqCXr0zVXDNCY3rJIVktChNURpWoUUqb6FoS7zI5
 39+FnwvuJj+Zwe6ZR0vuQju9DN5T8/fp0Gn3iKMcseSVVVy0dkaKi69418tOBqdWz0yZ
 4K1OErxUENOoOrTDw4jlChAtj6NTOBzSD2BHhUwI3ta8NBsgX6ps7t84Sm2nX4ktzKOj
 lHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797165130; x=1797769930;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2jFJ9tDNhbtBf2FIoPV4OQdpWTps/eyKHbi1su31Q5Q=;
 b=YyKSR7vmkNPE6SvUylScLCaUSccoYsjym7pmz2P++eRJ1BuPKYnvSHXQI9gHcpXNII
 /eYqUdcReJ4jDVcArTH+KGD4GmFD8PCfBrySbjR34IIAuX7Vso4dbtyVAqzLUYfloyLm
 N0SphuXJN3L0MMALncDyy3A7XTyVuKOGmLRXIKHP9t9rgsJMj4H7skpqN3JQKscQcwTe
 MSxP8gjkblJhBprCbIrub1BjukpdxQAbSxEHohkZSj93BjKy654D3cZam5nbDAtmmPJm
 9GYXCyLL74SkcVhtA3SALVRwoHMr2QXA+4j35kls02PT6ZtO5HbEioGqf5XLyu7/PoLc
 AVMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHiFo20zOTdWfM9HEeTAJZ5rJIOWPuycYUzFf+jTRZ0aIEWwZCfnXaduN+iBwRXf1piWGFtFmtMYgk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpDAoakummi6FwenFMtb5iFref4V4qZk53J9/OlzLltbzKb8xc
 L766roZ1xzFnOLdQW04L0PipMWt+WF3X2rnnJtRr5VF6+TUvVwV3kAxo
X-Gm-Gg: AZFdTZcPMA1nbUFR3e1bYxfFSRptNyRuGt/diF7n50DUPOuSf5zIjNJAgaDTf1MrFOy
 /1lcbbOND1bfQlmN/TrQvNyCSG2d1Ke/sDPlAdz0o9aLM4FetGAzKj4ppZsmgGUyLnKDiUeePsk
 HBBmV6TOAT1tyHi+mYBzXrV/1xRjE9hj3sASP9BcbGFmXx6PH8d7ThaEnivg9L7MT8Dvpn+uu1Y
 FdTzOKdKO/v+1TeA4tt6Ss0n2M8mAmutCe9pAmr/z6UQDYTh/85KBELAtdihcp7bjlMrGk+srfX
 oHmJY77X9AaFQsu0kvsF368wumZCuzdwNPsColPLId5eF38VYkW55y77Z4ZLY7grtUg8s6Fex6Q
 UhPM84Tl4bPe+6+fHzitT3hCW+MPAXwhsMnfVBTkmAtHTVTlU1H57RnnBIaqv5/MqUByuvhSyjv
 mczXLSnAYwxvOxzl76GrgtMCcy/K+jJitD8hoKA0XcyGEQWFNf2CG1k78gB06uzNNC2/UzC/gEA
 qz7nq+VAcD/R2D7UzNE9G9EfDGkqukiSgV23+bp5Dj83tO9Ux6v9xaZ0MSfVjx9irvUCPyUvthA
 CJl7UvQT3W2a5kjbP2QkHgnDDxzo3wIEyNpvdxA1Cd9xq1m6bD/wh57pxVR8sY4zPsRfNFC4kIr
 wzCM=
X-Received: by 2002:a05:6a00:b00f:b0:8e0:75d3:12b5 with SMTP id
 d2e1a72fcca58-8e93bb02047mr3861345b3a.1.1797165130289; 
 Sun, 13 Dec 2026 04:32:10 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.32.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:32:09 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v9 7/7] drm/msm: Hold the VM_BIND queue until the end of the
 ioctl
Date: Sun, 13 Dec 2026 21:31:30 +0900
Message-ID: <20261213123131.1149-8-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() takes a reference to the submitqueue, and hands it
over to the VM_BIND job that it creates. Once the job is pushed, the
scheduler can run and free it, which drops that reference, but the
ioctl unlocks queue->lock only afterwards. If userspace closes the
queue with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE in the meantime, the put by
the job can be the final one, and the ioctl then unlocks the mutex of a
freed queue.

Have the job take a reference of its own, and the ioctl always drop its
own reference at the end, once it no longer uses the queue. The submit
ioctl does not have this problem, as it holds a reference to the submit,
and with it to the queue, until then.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v9. msm_ioctl_vm_bind() has unlocked queue->lock after the push
since 2e6a8a1fe2b2. The update of vm->last_fence from a2c546e13376, and
the creation of the fence fd that patch 4 moves after the push, made the
window longer.

When the put in the ioctl is the final one, msm_submitqueue_destroy()
runs in the ioctl. A job that has not been freed yet holds a reference
of its own, so the entity has no jobs left then, and destroying it does
not wait.

 drivers/gpu/drm/msm/msm_gem_vma.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 6a8386a0d41a..f3136e531415 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1137,6 +1137,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 
 	job->vm = vm;
 	job->queue = queue;
+	kref_get(&queue->ref);
 	INIT_LIST_HEAD(&job->vm_ops);
 
 	return job;
@@ -1842,14 +1843,15 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		 */
 		if (ret && !pushed)
 			vm_bind_job_free(job);
-	} else {
-		/*
-		 * If the submit hasn't yet taken ownership of the queue
-		 * then we need to drop the reference ourself:
-		 */
-		msm_submitqueue_put(queue);
 	}
 
+	/*
+	 * The job holds a reference of its own, and once pushed, it may have
+	 * been freed already, so drop ours only now that the queue is no
+	 * longer used.
+	 */
+	msm_submitqueue_put(queue);
+
 	if (!IS_ERR_OR_NULL(post_deps)) {
 		for (i = 0; i < args->nr_out_syncobjs; ++i) {
 			kfree(post_deps[i].chain);
-- 
2.43.0

