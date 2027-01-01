Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF906606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUvWGOqL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4344510E183;
	Fri,  1 Jan 2027 15:24:35 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30AA310E183
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:24:29 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f717c964faso70600745ad.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817069; x=1799421869; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
 b=TUvWGOqLFOA3hoM6RHra4+BbvwP/9ZU3Y3qyobho90nNafmHmcPA9MBIy1gdd8k7nv
 SdfE5SA/HUAEfCxTMPj3LP7JQIa3dq6s6DJgf0aS+bbtEaSxNbDzCNQTQyPy8TUB3GvZ
 AmKGYnRSqT6PaeLIYPnnnJIXByNnAgohW7tyNk551s/dDqSQgn7DglyTlZ/QPleaFkwl
 Ms5gFhEe2yr56PBugI1JApaijHgo1bnAujeTqaHxRvSc5r9N5esccVTaU5/SO2OG9PYP
 AaZYIUdgn30HPcxiFEvDZx66ev4p9SX+1fx5GbEmhWTWUOoNkjZe/WgYg0n9U7cu1cyV
 y18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817069; x=1799421869;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
 b=LSZVDJUQoCx0QQJ/d6G0f5z62jiqjyBNkGLWvKvKEyrHW0Ma/u+CUkprRqk10DTA+H
 EF4witYkbVz0j6d/XHYnMj+SQTK3w1vlczMAyJHrH+yRs3c61napB2nrLw4ggzoEqeiH
 Iq9Q86NRpLlMu9pPIx0Ft8a+0BFRUan7wA9PfCtTS5nDanohOHjIUs9zvLlJ1RrjUHlN
 7Jw408GhIQRTl0VSajSBzH7N4CCWZhXGFXqN9SFNQ8YtvTbgsQW2kEVFf0UO+v72GZiQ
 SYcEvcWNncDQlmCZyRWeXGci/iOqB102nZKGtFFF+2ugEAlXAuuK672vW12/wMhAIgsd
 2hkA==
X-Forwarded-Encrypted: i=1;
 AL+hErHF+Tn2xldJM909OLV7HygliUh4vhDCB6HlP544ezIrpJ4kSRg8lypSeqQeAA0ruyYVL/1YzqWwedw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHql2XQDrT7OlevyIEOalZsYo5O+fiD/AJbqTchGqjLxS+GN+pv
 VXjE+t0b2u5AvcamcJCHECvj7AcubR2aXk8/ZPZuWMn0vgqBXGQMASMslGeE
X-Gm-Gg: AZFdTZdf/uvNUIKKweLrgyWo1MMTJ8KAxD2YpWKh10XlI+kAsO9PkLeCJE9szCTIpUH
 HeD9DX9V6A3BkpjR+/rWXXsY/Y/hVWJTPv/Ndz6e9PNQzaRu0G/GS0Cw4IDrhJgq8XKozHk0roi
 A/YT1aeI3Q0XHtgEqHzMwbvf1E7xCcjESOzc8U7Z8Oyf/zwm8z/7oESFxvpiHjttSGy+wpVp8Hr
 HjeHYIguOKfX5uCCDI8/zi2BpNvlI+gCbN77jiahfj9S6xyMiYCtYXI8wCyi+p8RrA+5e2RVh9t
 DsGAPkspPiwRQaZQ2kyxIXtQXyQeqY/pg9wUbR+2pJS7wrdX7WCToeCZ3bOGuk207MbD4SydYGp
 Wt5swMvOp/8VkK5IslhXil+eabD5+E7x1GlMlVDSDubHF1VwBhbPXAo8hPxPBbhiGqegp/D4NN0
 Rxh1j+h0qpcYr0MUGX7Ovkhcb3SNO/2+lGJ6F9UHkEP3XUovRq9WoMpFbQldxRV7edNNq3w7oCW
 EiK07qkQfuUZQw5KChk15GLEICrNSpSddKKmSCLF/Xg91M7jxDowWIFN+5pCeK6z/TqqiS/NSlw
 OFvI53Lquqe8WuVL1XDEFwwiH5ENKUESfual8JuhVefKEqJ/KRcxMWV5sH1M8Q==
X-Received: by 2002:a17:902:e747:b0:2f0:6b8c:deac with SMTP id
 d9443c01a7336-2f77210ddeamr311530545ad.4.1798817068606; 
 Fri, 01 Jan 2027 07:24:28 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:24:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 22:24:14 +0700
Message-ID: <20270101152414.685388-3-congthanh.ml.2509@gmail.com>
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

The timeout handler power cycles the NPU while it may still be running.
On i.MX93, this can hang the whole SoC. Without CONFIG_PM_SLEEP,
pm_runtime_force_resume() is a stub, so the NPU also stays off and later
submits can fail with -EACCES.

Use ethosu_reset() instead. According to the Ethos-U65 TRM, a soft reset
waits for all AXI transactions to complete. Only power cycle the NPU if
the soft reset fails.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 10 +++++++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 6ae941ebb956..3e6c787368ad 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -216,7 +216,7 @@ static const struct drm_driver ethosu_drm_driver = {
 #define U85_MEM_ATTR0_CFG	0x00000000
 #define U85_MEM_ATTR2_CFG	0x000000b7
 
-static int ethosu_reset(struct ethosu_device *ethosudev)
+int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
 	u32 reg;
diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
index 2193bc51d425..6d2e2afddfd2 100644
--- a/drivers/accel/ethosu/ethosu_drv.h
+++ b/drivers/accel/ethosu/ethosu_drv.h
@@ -49,6 +49,9 @@ struct ethosu_perfmon {
 	u64 values[] __counted_by(ncounters);
 };
 
+/* ethosu_drv.c */
+int ethosu_reset(struct ethosu_device *ethosudev);
+
 /* ethosu_perfmon.c */
 void ethosu_perfmon_get(struct ethosu_perfmon *perfmon);
 void ethosu_perfmon_put(struct ethosu_perfmon *perfmon);
diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 003a1329e5d0..b5b22f522c2c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -314,9 +314,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
 	WRITE_ONCE(dev->in_flight_job, NULL);
 
-	/* Proceed with reset now. */
-	pm_runtime_force_suspend(dev->base.dev);
-	pm_runtime_force_resume(dev->base.dev);
+	/* Stop the NPU before the buffers of the job can be freed. */
+	if (ethosu_reset(dev)) {
+		/* Power cycle the NPU as a last resort. */
+		dev_err(dev->base.dev, "NPU reset failed\n");
+		pm_runtime_force_suspend(dev->base.dev);
+		pm_runtime_force_resume(dev->base.dev);
+	}
 
 	/* A late IRQ must not complete the next job. */
 	synchronize_irq(dev->irq);
-- 
2.34.1

