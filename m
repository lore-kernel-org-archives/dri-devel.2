Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCFB606A689
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyjmV9eh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DDF710E44F;
	Wed, 30 Dec 2026 09:29:33 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1709610E735
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:29:28 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f76f7542edso49748555ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798622967; x=1799227767; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
 b=TyjmV9ehMEGbHNJgvC3sxOs5tY9wssGDRMn2AtiUL9ngNoaFOFilAN6bCCFtJBWBCU
 g42GZa7VENQURMxeGgIeQn8CNVR72wdCo5ewUJP6ar2H/7K6I7yBQHOb+nkZ7Dfup+Zi
 GqIyzxImZkIHvpSKoyj53+8h/nvlQFV2mGroT4CB0p5COpOl+Y/E5ON3Lc5gwqOXP6WI
 cx/PXYg5l42ihNUiKt9bUkKMdsLqV5emmTjHNKj/EeSDSQ1b5sZzCHUyHE33n3wySZpX
 CwXnCVnqE/YbThQM/ycp3aanfUPCHQdIdgyOkes5UfdWFOkxc1pGVwpII+zDsZzfXxTq
 vq4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798622967; x=1799227767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
 b=Zrz2Hkg9av0LNZHDVuMxyU6yWqTsEuP7h7xf5VcBb+0tp76DPfcdRYwVuzVj4K1SEn
 Y7zki9rax8cIHNjCMgOtfihxOGGU2ckAnoAngZ7kEsJJ5Jt6gVTA4KWwRN4KIM/d6ywh
 wPvczqFlHe+gjwOgtU0pUc+JGnW/4zv4kDU7nWz60q/nbIeKMk6prqK9AzO14oytiFBW
 9SVXZMErttqGv6sm4yN+bUER8b7qE9awk8Q9YjlTBxeHtu2r/5f6IrkgVR6ki5zNqG7G
 MH5hfcMc5Enz5u8sKp6MRaoC/k32Qfa58vfcAxOKvpMJ06MV/P+z1E8j4wN04zKKQvjW
 LRLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQuNVCMYet5J/FMSCek+jcIzxC9Ky/dnKdpg2REnzeH0lWOSpUPfMu0GdY2rSwwjlqfMcyn9LoE2Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEyB2/RyoVnjCYbXIuyS0t1LILSWBFX/WzLAppDQxsjJecICjOT
 QKEC+Y7mzHZ6Un2EZt/U/gc6I1pp9PTNdsN4pwLyidsdA/9yOn36b5UT
X-Gm-Gg: AZFdTZdURdIq67SYmgLX4VFWG1/CkrR8Q48fJONS0CbGUURPo30PA8S05lzsv7gOOtq
 5T7iZfOWKeBRN8EKvAuxjmlqNK7IFYOB2uQn6JoTUmOUjXqCbd5D4VMXDKpqDjlK+qzrNHCZMJp
 Bs+SJxtextsCnXB79PSIy2yL+C7Z43bEaoo50Q5YKrssnSbdnldFME1AyxngwuCEe53ypXHLDrz
 uptahCnsJXu/9SiHBUCObJdx1jynMLZW/YUOsqVW+nvgqZLD9V+WG4YKUW0/LYuqQFBcytrK29C
 XyQVWy7wuajfqreKs+qQTXDRR2mWyiA7koPhKKJ1ZFHOnHIG31pIdvGD2Wi3HOd/QKsukwVNd6X
 idwKxQ+McHLXHeZKr0FnaODpGEEu3sd0z6Ph63/ztcjwDnvhlpbKVpXLBfBOOEBg3dzpOk0QY2g
 3bH2/wlHitHI/RP22VXR6d1+tBet18W6s7ViYhtA5qvr7szaIueP1aGyhb931jXqwWgqYQA3qPR
 aHc33GBcDAkOMvVbChpyd4RfpA8R1MoVGy3KUzoDvWIo62A4J4FKIlW0N5rzGRcYs9HDCdBVR7q
 fZhC0IjZQEzjnb9cFdHfVgHKj8UcAiJQTkO7t4hQzhm8NUBohBUBD9XL
X-Received: by 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id
 d9443c01a7336-2f7722f9702mr218829625ad.15.1798622967429; 
 Wed, 30 Dec 2026 01:29:27 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7b3cb9493sm123382715ad.27.2026.12.30.01.29.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:29:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
Date: Wed, 30 Dec 2026 17:29:21 +0800
Message-ID: <20261230092921.1506308-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292404@kernel.org>
References: <20261230064426.1395786-1-0xbeac@gmail.com>
 <sashiko-outbox-292404@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. All five findings are valid and will be
addressed in v4:

1. [High] irq_handler() racing etnaviv_gpu_recover_hang() on
   gpu->event[i].fence:
   Valid. Adding dma_fence_get()/dma_fence_put() on gpu->event[].fence
   introduced a double-put / UAF race with irq_handler() during hang
   recovery because etnaviv_gpu_recover_hang() does not disable gpu->irq
   and irq_handler() does not take event_spinlock. In v4, I drop the
   extra event fence refcounting and leave etnaviv_gpu_submit(),
   irq_handler()'s fence path, and etnaviv_gpu_recover_hang() untouched;
   with the scheduler workqueues stopped before quiesce/abort, pending
   fences stay pinned by s_fence->parent and are signaled/freed by
   etnaviv_sched_cancel_job() during drm_sched_fini().

2. [Medium] etnaviv_gpu_bind() runtime PM cycle corrupting gpu->state:
   Valid. Re-introducing pm_runtime_resume_and_get()/put_autosuspend()
   in etnaviv_gpu_bind() regressed commit 448406eaf6c2 ("drm/etnaviv:
   avoid runtime PM usage in etnaviv_gpu_bind") and could advance
   gpu->state to ETNA_GPU_STATE_IDENTIFIED before etnaviv_gpu_init().
   In v4, I remove runtime PM usage from etnaviv_gpu_bind(), move
   enable_irq(gpu->irq) to the end of etnaviv_gpu_init() (tracked via
   gpu->irq_enabled) where the GPU is already clocked and initialized,
   and reset gpu->state to ETNA_GPU_STATE_UNKNOWN on unbind so rebind
   starts cleanly.

3. [Medium] etnaviv_gpu_unbind() racing event_alloc() before sched fini:
   Valid. An in-flight work_run_job could still be inside
   etnaviv_gpu_submit() -> event_alloc() while etnaviv_gpu_quiesce()
   and etnaviv_gpu_abort_events() ran, causing PM refcount underflow
   and leaks. In v4, etnaviv_gpu_unbind() stops the scheduler first
   (drm_sched_wqueue_stop(), synchronize_irq(),
   cancel_delayed_work_sync(&gpu->sched.work_tdr), and a second
   drm_sched_wqueue_stop() in case an in-flight timeout recovery called
   drm_sched_start()) before quiescing or aborting events. I also keep
   etnaviv_gpu_rpm_suspend()'s idle checks active until gpu->irq_enabled
   is cleared in etnaviv_gpu_quiesce(), and use cancel_work_sync() in
   the suspended fallback path so sync_point_worker() cannot run with
   clocks off.

4. [Medium] etnaviv_gpu_isolate() breaking ETNA_SEC_KERNEL reset and
   rebind:
   Valid. Writing ISOLATE_GPU | SOFT_RESET unconditionally skipped
   VIVS_MMUv2_AHB_CONTROL_RESET on ETNA_SEC_KERNEL cores and left the
   bits latched on platforms without an external reset or power domain,
   breaking rebind. In v4, I drop etnaviv_gpu_isolate() and rely on
   etnaviv_hw_reset() and etnaviv_gpu_hw_suspend().

5. [Low] Unmarked gpu->state write in irq_handler():
   Valid. In v4, irq_handler() uses WRITE_ONCE(gpu->state,
   ETNA_GPU_STATE_FAULT) to pair with READ_ONCE(gpu->state) in
   etnaviv_gpu_quiesce().

Thanks,
Yuansheng
