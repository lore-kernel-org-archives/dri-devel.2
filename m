Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD618606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUMK1djf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 934C810FC3D;
	Tue,  8 Dec 2026 15:44:25 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A76CB10F84E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:51:10 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f11b4d6484so5933315ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 00:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796719870; x=1797324670; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pdpgAJ7QE1JnXkHZObPFibnchB/IFrJ/sdSDhNF3tg4=;
 b=pUMK1djfqwHnzTGpRBMisn5E3W/SrXeRSjvg4i6rFBsYXvqHvpfOCw0pd4/CwN2/b6
 Dyvc8oSqXBAvyQhvZa00w+buiU6oBLtw2sEn1/sbbUy5vf8izyfYnoRUXs6DQ98pUee+
 o4GtS//7a8r04hiQJNeQzAp1d2b0n3YSfZMR59tvOdHokSPT2egra6zkHe2t6FSPhD/y
 5zdG2Ph0hMCla9tDiZ3cWgufJvHLzJgU2cqyYjNGtiKtLiTlf9aDJKqX2VTMHesjzv/B
 xzRhT4OB/pbAiRSxys4+Gsjd1rd/QMVYgW93PYxqw6GsvKvf9CP1GHqwZIQj2YHwvwLk
 xNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796719870; x=1797324670;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pdpgAJ7QE1JnXkHZObPFibnchB/IFrJ/sdSDhNF3tg4=;
 b=X/9WNCxOzvhGUXlp/ZRI/J5Sy4dhks8iGrYgo0ECM0B/Z7Pjfz1F45WsR5GyLa6x6d
 Plbkh7v6+tBxtLOz6Wr4EitXVJ0eWsZ0BuvJ5LNsdmIf7MjMCTEryiYWLJkO+oaPiSSn
 lhEmFMUlwtOyDb128HELAg2w7ZTOzFNhhlu0nK/3ilFPB0AWsbsxMZhWKabDb1zbFoUW
 OxTS9W9DCh7Y+w2YV5vA/cpSXcbV/QFTCAgme/HiHosZ8JFKw8Tejz2y9qoSNuogXrT4
 Jkinj0wRQWLGd1cMqYicQv1oPW7lrhdmMSRZeTxweIuxhFxgWGJ8GzwE668RxxtZh5Xs
 Q04Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG4HOTEfODFPvyBhqaRWComVjAmTI8pkN03Lsd5GnVF5CyE9YblXj/s4y+oX0SohSfrxLC0y8zb0zA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXUq3eowbv1yhYT7wdX3xZbuAWbBVLVHP4QN4cLSZhj51BMKs2
 Ot5eZl7tcvJKEYRdx7xIn8H9KsAC/ZeW/r+I451nzGAOXiYSjjBqvRTd
X-Gm-Gg: AZFdTZfFtPs4t9WOOEqyPIwlnKHnsR3qdDkpx2XjuURlmkMuI8phOvG02WRApod4LQC
 VziUzv7XtrCWGscI1vfnJSRIqD2hTB4TLEV/g007/krd4wE2Mr174TeLyfnQNF/dWCs7c4Mydch
 +YRH6AN9EfrP8U91+pwzLK/3KDDaM68J9ImkwTwlNVsvS6VYHM13ow2Q6HhVTiezyq19RX8zfpX
 X9jF3lc5LbmTya0mYV7l5Fnuj8doTEXvv1ZGSKAUKzdA4VywwrJS2YJysrL6Yf04GO0TMhY9+7p
 FG8JHoxS80ovf0CFkoBrTiut3bUuTdaueewqDvDJTBQ02owQBIvZR4uxQIoYb6xg+9Zs8z5b7J0
 Hn1AWs6BF/att9JXe15RVMSUGDXEHZAehUpze0x2QVbLJDc8VSc7ISenXb8VXHUASothdK5AmA9
 NU/n5eg66ZwX47HD2sHKA5Sh7Jaaqr0KKNxeigii/o3AMSKPAOoE1TVoupow6iFkOKdcHj0XLME
 hwhDP8qmU+r2flJ1XSXxsrVmNcA/seX/Dz67/BCFOg0lS7Ey3zMIzL+khnBvE0TaSUBShHFeBtv
 A8rGzoImhn9msOJhj+VeLZPwCQ==
X-Received: by 2002:a17:90b:2711:b0:3b4:22d:e072 with SMTP id
 98e67ed59e1d1-3b612489f37mr15681976a91.5.1796719870071; 
 Tue, 08 Dec 2026 00:51:10 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bda893fsm3218292a91.7.2026.12.08.00.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:51:09 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/lima: fix integer overflow in error task dump
Date: Tue,  8 Dec 2026 16:51:04 +0800
Message-ID: <20261208085104.2881023-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() accumulates the error dump buffer size
(size, task_size, and mem_size) using u32 arithmetic. Because
lima_gem_submit() allows large BOs and duplicate BO handles in
submit->bos[], the u32 accumulation can wrap around before kvmalloc(),
resulting in an undersized allocation and a heap buffer overflow during
the subsequent memcpy() calls.

Similarly, dev->dump.size += et->size can wrap around u32 when multiple
large error tasks are saved.

Check all u32 size additions with check_add_overflow() and skip saving the
error task if any addition overflows.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..f5063f7fe 100644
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
@@ -286,7 +287,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u32 size, task_size, mem_size, total_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -308,13 +309,18 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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
+	if (check_add_overflow(size, sizeof(struct lima_dump_task), &task_size) ||
+	    check_add_overflow(task_size, sizeof(*et), &mem_size) ||
+	    check_add_overflow(dev->dump.size, task_size, &total_size))
+		goto err_overflow;
+
 	et = kvmalloc(mem_size, GFP_KERNEL);
 	if (!et) {
 		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
@@ -391,11 +397,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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
+		ctx->pname, ctx->pid);
 out:
 	mutex_unlock(&dev->error_task_list_lock);
 }
-- 
2.56.1

