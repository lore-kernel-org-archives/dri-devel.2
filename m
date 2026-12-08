Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B30D606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNXNtYu2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BADE10FC60;
	Tue,  8 Dec 2026 15:45:00 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2EB10F8CC
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:56:45 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2ed3df47bc7so13832905ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 01:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723805; x=1797328605; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JQRoIxM2MTT0BEHoxkwRvbz8wNqVnafacYgQdDKxJo4=;
 b=gNXNtYu2pleRNHKqGEdevybFcgp6ndZqPXdo1EI5kWORlI8t+l5nIJiy7jgrVxyIu/
 kiHEhsAGjKF/blbcSF7QW+BlLo+UFeF8CQlkJjxZtKkYWuR0enb06TnN+z87gxe7gIhC
 GdlN6HnsUNl7T3w+DB1jNTVyim6meIz4M+wcjf78H/3jlq1TQ3BIA+0xf+nZkGicLP6p
 TJ3sT/RTnwxLoFeeD+ZueE73TPo/O6QfOFlnQUlaIUSTUUF0ns8Y+dpsv29XFZxP1lMF
 qDSc4sNPGcd8Pmy44E63hXwPZ9It1hMc/xPXoxOJXefga3GuhKV1bM32ZqxZZHuL2Z3w
 Z4Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723805; x=1797328605;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JQRoIxM2MTT0BEHoxkwRvbz8wNqVnafacYgQdDKxJo4=;
 b=nOntck952+FlmPMYdFR+AOSxMiBWHc2wxOjNLV7rkXmJqFZj4dXtJjXz2cJ+ZcGAnc
 7z81atqgZvzt0tfedyLuSCdRlDeKIa3yfWuIlDLStkaDUHsp36t9jQZL5QOAfvoNZrRD
 tP2m4UyK9eoAyn+n/G/Df2aWN/L+VsErdwuKC6CB6dKT40+dDWCP9l+6WBYjhAN+MuGb
 WaSps41T1OjZVjhKx2ciaW9Ao2CTus8/jMCDnQEvmOxMafLSRB2WZhWGKnnztaD16dg3
 HTpKz8OfqXuQXopZiM1+eYFP54dpqrk4IrP2smgs1tPLez0YaHATRlI8T/rxnFBodxEx
 yt5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFs6V+kknxxB8CAudknmpPittl7zrLGKkgVgA4DWVnj9T1u+m063Ir3fInMFF/iRIYV3GY5MYCqYaY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFli+HrNi7TS00Ntu54D2+RxazVoqkBo9DTALXJ1GikqDXXtmek
 IO39Wq3ZqWrCRWKT/+nxMhzq4sWHMxN+5z0moVQyDPrGC9soL11PB0wEm2nJil26vV4=
X-Gm-Gg: AZFdTZeTcU3Sbx0onGDgwy4ugwqAkYGUfL7IB7hVgjfI1RDRmUpCAnTMZjfwMXLKNng
 Wh1q3RVHFNrC6Ed6VGiKfST0v/zsCgThobPalDTUkbEipLA5sZMxDNIPstil7dzMfzKEZVMCbGU
 /Hpujfdc9/+Hh72ehFt+UwPTSGdZ/wshQrYUwGntcNHPDnb0QXXy4GtVQ6Zb5A2cLdPRg3qT+Dy
 blrdkz9q0pL1NtCmPnBB9skD9VXY3B6rhxv+R01KsRH5ueSUkhWOmcUiABprhD2XeSpJ3unkCCO
 wy+C8xbs6izWRzBxtL7lQcwThxsj54zdodUmo5UHkqcL+Sg+5Zag1YYNuBeo1LhdlMa5NwAIPDF
 t1Nckfg9BA9rwtKpFItrQsmQp3qfViYBDoyM6IkuVj5VPBCaPy1PWHMun+tghci296asFp66T0K
 UQQA6/qngWGEb4lAGC60xlzkzdSZYRnrZR+ICkY7LyM6UDb+xB+tqRcNW+CD51D6VGySbCwUZ7u
 MEB/qu8AU0U7wqZRrpdm7PCK9Lvk0sSS9QctOJwB9Q2Z1AH0JbhBrxd4junQ2e6GCz9csELghTU
 0kZEEMZP7FpmKj6s0V6mchbpoQ==
X-Received: by 2002:a17:902:e751:b0:2ef:da10:beaa with SMTP id
 d9443c01a7336-2f1e81bfa93mr188537075ad.1.1796723804857; 
 Tue, 08 Dec 2026 01:56:44 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:56:44 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH v2 2/2] drm/lima: fix integer overflow in error task dump
Date: Tue,  8 Dec 2026 17:56:33 +0800
Message-ID: <20261208095633.2973963-3-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095633.2973963-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() accumulates the error dump buffer size
(size, task_size, and mem_size) using u32 arithmetic. With a large total
BO size and chunk header overhead in submit->bos[], the u32 accumulation
can wrap around before kvmalloc(), resulting in an undersized allocation
and a heap buffer overflow during the subsequent memcpy() calls.

Similarly, dev->dump.size += et->size can wrap around u32 when multiple
large error tasks are saved.

Check all u32 size additions with check_add_overflow(), skip saving the
error task if any addition overflows, and pass __GFP_NOWARN to kvmalloc()
so >INT_MAX dump sizes fail cleanly without triggering a warning.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 17c39ff7c..03ab6060c 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -4,6 +4,7 @@
 #include <linux/hardirq.h>
 #include <linux/iosys-map.h>
 #include <linux/kthread.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/pm_runtime.h>
@@ -281,7 +282,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u32 size, task_size, mem_size, total_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -304,14 +305,19 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	/* buffer chunks */
 	for (i = 0; i < task->num_bos; i++) {
 		struct lima_bo *bo = task->bos[i];
+		size_t bo_size = bo->heap_size ? bo->heap_size : lima_bo_size(bo);
 
-		size += sizeof(struct lima_dump_chunk);
-		size += bo->heap_size ? bo->heap_size : lima_bo_size(bo);
+		if (check_add_overflow(size, sizeof(struct lima_dump_chunk), &size) ||
+		    check_add_overflow(size, bo_size, &size))
+			goto err_overflow;
 	}
 
-	task_size = size + sizeof(struct lima_dump_task);
-	mem_size = task_size + sizeof(*et);
-	et = kvmalloc(mem_size, GFP_KERNEL);
+	if (check_add_overflow(size, sizeof(struct lima_dump_task), &task_size) ||
+	    check_add_overflow(task_size, sizeof(*et), &mem_size) ||
+	    check_add_overflow(dev->dump.size, task_size, &total_size))
+		goto err_overflow;
+
+	et = kvmalloc(mem_size, GFP_KERNEL | __GFP_NOWARN);
 	if (!et) {
 		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
 			mem_size);
@@ -387,11 +393,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	}
 
 	list_add(&et->list, &dev->error_task_list);
-	dev->dump.size += et->size;
+	dev->dump.size = total_size;
 	dev->dump.num_tasks++;
 
 	dev_info(dev->dev, "save error task state success\n");
+	goto out;
 
+err_overflow:
+	dev_err(dev->dev,
+		"fail to save task state from %s pid %d: dump size overflow\n",
+		task->pname, task->pid);
 out:
 	mutex_unlock(&dev->error_task_list_lock);
 }
-- 
2.56.1

