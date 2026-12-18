Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13656606A339
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9WaMXDm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5A0010E3CC;
	Sun, 20 Dec 2026 11:04:06 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D540110EB38
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:42 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6bcbb79c939so3162765a12.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797630701; x=1798235501; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
 b=X9WaMXDmv3zmFMq2bgOScE40+7OD3KgoiDxBjprS10PfELLcOgmq+xpGgQiE7WvMyX
 5hi3DEWY1OfFU9ZtGQwa5qS6BerfETAYA5QEIATF37YIcCXdMM5q1IUHYLcNNIqe3K15
 +6Awu3lHbW8oQIWmXN4Q8PHXqTi5G86ZL8+rQqDnHQm6sbr0nW1MnkIUDYp9XaIVjd7R
 HoKhoBCgl+EcIgygs4CMkO7ww7hmdPto/2KdvXlP3IP8DCfTvu4yy3+fV6Q5lbVEJmkh
 rcQkCSiwfoWgOkHcfXK3w8SdMC/jSPkBWaIM51FPVGzfcGrcDONe2fjjudT3mBOCRtO2
 6fSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630701; x=1798235501;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
 b=TqLAXOZhB8VaGPu66IV1Zba5v9Dlwpw0D6nZqOCn+PH3qcaeImdyYR3PvY3i4gT4gW
 nMFR3DQnPw2eV/NATePeP2fuqIsiXtfq5FfkOUQpsLMYq3tGkjWQEZseKjAxTZyMF8RA
 dchl+mvhHmiQhIXXzqAu5NIQ5u5b3fK3YQSrxXfcS8IS1EsW+TuXqVjLh6JpGBKSq3Ub
 WnzaMGnqQN5Z8566yXDX6/isNso9e1VBPFVHQRB/rg2uzSf/7P2rSoX/49GYHc/EMMq8
 spHzfwPVlxCNVm3LO5o2BTYCwOjjwX7zjuSNmmuQbrkSCHamQrMV/WXAwyIlQ2HioHnQ
 Bg3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEDmn/ydL+6Eih5dtWto1gl41d5uKYO6fTRQxFFqt9yTiffFTt/cWyn43LcMgIlTM3xjzorpcbnYWw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHWBPDkTZE2I/VfK0GBLM+Yz3w7ONbCnLcqMkE0TYjo9RaIGI9H
 Azv1Ear7FZiCNo8X2Ba5eoJKcL6lzDiYofUopqvd/kmVoImRw7KDoanA
X-Gm-Gg: AZFdTZcqsbXEe5jaaFrMVPHPZC0yBMfOi1Bs13+m1ivx1D/r33lH88q2l9Trq6MeWZz
 bJWrbTDM4j6UUnL5GRUPqmnU5HNOBZH20jGamyyoGze4EDhSkW/GNI3iz4PtZPHu6B6x/tSWRKt
 1sYtLoO1gOPKfP8kOeVQeJGr5i2NHuv7TXjxG0SoQaLhypxMdnPcgD0CIYjRnbZDRdb8IH6SBbH
 tiOJhn91Z6uq95blD0MPte41jiJYGEdlN7ufDegUwrFsvXu5U6vRDcSrkBw1vENDCrJOLQ/dfMR
 ib7NrTVRxHw1OqC0M0sHc+zNV0fRKNTSncCnhORrZnpCxctHgo0Ef4widnJjukdwuahO8GM6HWd
 bVG5MQbK7IOAbB7uXNt4/jwR1rFXtlJv4g17uTzsazx5iJQCEknqfFB/8VxiP+ComouVSKb22v0
 FjauRu5Q4M5HLEMuQ7G0XoyS78hhtORdsbPZtxeqScNYhbWwWe/QBVLCHCSv/sB3wyctrl6pDBZ
 7QXWYL9E4ua4Fo0TKOVvFXhCqk5pQZhZ6TjHjQBKmPHWT2fzVTK03bmx+Pfru9Eacd/lffgc2d5
 ORx66+1VYDFKnShh3PbcRqq6Fcowvte6giBY4KhPVu80TNWG4A4ZOXEaDgLsAgY1lm7/NoolnxW
 d/NxjklKHV5IgtKTO6UUON8AGY22MjYGLFM/B0op7RxgWSbcxDxhPNi9SgbNPUqX2uGSuDvmktZ
 gSvVHnGl8puv36ZrxalPxjLoT8bwOcLwo4qA==
X-Received: by 2002:a05:6402:c70c:20b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6cb345d7894mr3106021a12.20.1797630700942; 
 Fri, 18 Dec 2026 13:51:40 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:51:39 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 nouveau@lists.freedesktop.org
Cc: Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@redhat.com>,
 David Airlie <airlied@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thierry Reding <thierry.reding@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Timur Tabi <ttabi@nvidia.com>,
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Jan van der Lugt <janlugt@gmail.com>
Subject: [PATCH 4/4] drm/nouveau: add job_timeout_ms module parameter
Date: Fri, 18 Dec 2026 22:50:27 +0100
Message-ID: <20261218215027.21486-5-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

The DRM scheduler timeout for nouveau jobs is fixed at 10 seconds.
Compute jobs can legitimately take longer than that, especially on
small GPUs such as Tegra's; when they do, the job is treated as hung
and the channel is killed.

Add a job_timeout_ms module parameter so the timeout can be raised. The
default stays at 10 seconds.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: llama.cpp prompt
processing hit the 10 second timeout ("job timeout, channel killed",
followed by a device lost error); with job_timeout_ms=120000 it
completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_sched.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_sched.c b/drivers/gpu/drm/nouveau/nouveau_sched.c
index 680ddffefca1..7bc9267dc5ad 100644
--- a/drivers/gpu/drm/nouveau/nouveau_sched.c
+++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
@@ -14,6 +14,10 @@
 
 #define NOUVEAU_SCHED_JOB_TIMEOUT_MS		10000
 
+static unsigned int nouveau_job_timeout_ms = NOUVEAU_SCHED_JOB_TIMEOUT_MS;
+MODULE_PARM_DESC(job_timeout_ms, "GPU job timeout in ms (default 10000)");
+module_param_named(job_timeout_ms, nouveau_job_timeout_ms, uint, 0444);
+
 /* Starts at 0, since the DRM scheduler interprets those parameters as (initial)
  * index to the run-queue array.
  */
@@ -411,7 +415,7 @@ nouveau_sched_init(struct nouveau_sched *sched, struct nouveau_drm *drm,
 		.ops = &nouveau_sched_ops,
 		.num_rqs = DRM_SCHED_PRIORITY_COUNT,
 		.credit_limit = credit_limit,
-		.timeout = msecs_to_jiffies(NOUVEAU_SCHED_JOB_TIMEOUT_MS),
+		.timeout = msecs_to_jiffies(nouveau_job_timeout_ms),
 		.name = "nouveau_sched",
 		.dev = drm->dev->dev
 	};
-- 
2.50.1 (Apple Git-155)

