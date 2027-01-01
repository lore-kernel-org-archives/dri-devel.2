Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FDA606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK79nTJV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C71F10E4BE;
	Fri,  1 Jan 2027 15:24:32 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8E5F10E4BE
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:24:26 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so4313848b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817066; x=1799421866; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
 b=SK79nTJVtCxKuMz8Sq4Y48S1YzbB7g1HokNhLIuMuuvo5MUtaxqPtWvP/GC0v8FZPS
 2yfWr4AHmUPLyPmJfCJNB6Pu8I4ok4jkAt/vmYOG8VEAewPtpvDeMAfGsiHxN5JAcywL
 qjtFZchfG1O8FK7FMbJZmSQw9PLIB4zKM4+ouA2+Ogr6Hqf3LxUu4ygPHWVehllSeA3J
 WichLDU05X0+RWFAArd7ssaz+nOeQ1ru0uUmvVCZv+o3a1zBYP/Izcl+yCSOO1Ifr7ZT
 aOcub+EmxJ+fsapeI//x1FYhogEWpSKl0/rXIvtGpxigpNb/ER64Dq/EgxyxQM11TVFB
 26DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817066; x=1799421866;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
 b=e/7cL3NmiYKXZO7784xyn5VcNh1WdCJ+hDygMdfj02Qd/0/ylRsD5MzT7Ucwlnqijd
 z2pcopi+DAZmRhUFuIKgS25cqnlmjGEE1jyPSRQoQbc/OE7P+iFiPc0qhS8alLdd+OG6
 96P7bOwi8WwUk1AmXgDbhLhRse2BkLIcfN1vkWfk9QgWAlyTpIkxaKTKittVwm2wMHKJ
 L67KsY3oaeth8U1bBF1re54QO9mi1qqZ3Qo4C5p9TlsABChlqaBTOuLZUn4mfH1ZTaTP
 elrpQF9DgmWKUcQzl1Q4z8D9Dtz8mBlXlQxwKCfOidjn0IGfzUnppaumTzzTVuyIyjVK
 hWkw==
X-Forwarded-Encrypted: i=1;
 AL+hErERrQtqa2eUKQgoRRb1FNO8+TTWlD3npGGReKzmX//OBL/M9e1qOVncbUzzMn/MHCtYAcd3Cegk1rs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvv7875/d9nDlddnEehDrr+RcNQqGQTsMP7OWlEln/QySud1f+
 6hWmJpJCQKvi2U+KICZD7bU9ZYEavy826vysXb6SqEd7iGDmw/fZuJ/Sgn9R
X-Gm-Gg: AZFdTZfgqEMEUsv4TW7A5WDBhv7i5ITzjO1/0ARaGj8t6qRe0kCI1dR+ucwaCVLmB8d
 sksCdz82XrquWyLNBAJfpFFmnkY7ZoUhfZitiYZ3Q96vuohSLXhPKtN+SLNb0ptGkMFr/gaDV3c
 +K9lh21tupOBK2qxuhs7iU3hNhkEYqZ/4jqC5GyH3lt839ZE47zq3v8TICT1emCUgTlkeLQS7dC
 2n8iFj1SHlop3W5Jw4cR8bEbz+BLWq/0CIH29eYVOcW4BA1h4wAiAph1SCSnoB21zuj9fQjOJJL
 wKDtFbDSXu18g3lXef0BV597wU0I9okHHFlvH9tSSsXT4/JHB1xzSw71GPFc0kO+/7XIQ8xGTDl
 FqCbE2TzRVNpMgK39/RCTti7GPIdknsOgh21w3boaYfYh+h6swew6nRZfwrbbnEL1B8FfD2l88Y
 8vBEZKLE5Xx0fyPuYh+jJYhfA8QH2lcvnEX+CyCgVP0JDr7Nq0k4ivUCcRdiWhBLBR/KVS5HSy2
 ReJvawBZPfOgKS/CSacESYwd6Xy4A5z6UyU7tc4U0KTM4ibKQ4sr5Q178DSVSG1iGbdTCjV6JoE
 Zvl0O2Ms6f51Zmitk1O4dvL+bGkVWuZ/tXM/xB1nbB6AoeVxl+l4YaE68zmugQ==
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id
 d9443c01a7336-2f772395c9cmr236720785ad.37.1798817065964; 
 Fri, 01 Jan 2027 07:24:25 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:24:25 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and
 completion
Date: Fri,  1 Jan 2027 22:24:13 +0700
Message-ID: <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Pause the scheduler, wait for the IRQ handler, and return early if the
job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..003a1329e5d0 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,14 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now. Do not let the next one start. */
+	drm_sched_wqueue_stop(&dev->sched);
+	synchronize_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		drm_sched_wqueue_start(&dev->sched);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -310,6 +318,9 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
 
+	/* A late IRQ must not complete the next job. */
+	synchronize_irq(dev->irq);
+
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
 
-- 
2.34.1

