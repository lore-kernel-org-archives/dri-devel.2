Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC385606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGalWm3L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1122810E0BF;
	Fri,  1 Jan 2027 12:23:39 +0000 (UTC)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9323510E0BF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:23:32 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8f2ca837d99so3135102b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 04:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798806212; x=1799411012; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
 b=ZGalWm3LKSq+zjXhaT6V30PaYCdFvghd5WxeHzS+9Qm9ilLR1nED3+t8jt+dKOYyE7
 cUi6+GM+jE12/kcVdHOpFtUGmK6NjIfy+dVbinoWoLsLZgNDBq8U1sTHHsPR+tAOtpWr
 AtQCqxKc1M+yKBcw82ELcxPSAH5Nr+PdQ1mDOUInc66rCTvyM6bPH13YBU+EgKG+lp73
 uAfwedvJK0KJexAgA01wHkkjJ5zNADpGgdSWmwaPK9vhsb143bM0nPJTSlBfL/9BMmMT
 Jtuzlz3vTEoV6TkL8KbXz22UcVQPEMCkiZlveqk6+QTh7988Y+lmqDgAlRkH3q4VjESP
 7FQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798806212; x=1799411012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
 b=vabKGIXf2kVknOy6v7019TMbjU3ecF6CDNaBjE3XQFqIl8KohnyEdyFuOTz/t2I3aU
 9IeDG5Ma0rWSMb8Vxm/K7hr6iigpjlv2nt8mngROJUHC2JiCFvEC3e4guqXVcgNjqLxN
 SjMsycYYSIAAtJSR9Ji/TdnGthbUvrxRn3Wf2NfCoxLHJHbU4ukbmUZ/idxnutKB7yFD
 pmVYV7K66DjcARRp6BaC+ImKmwtNdPLZy2hugeYHHRGHjT6/NtY0rhb307ZxlkrdO3cS
 nKyt/w5Yv5hawU51/3LgwTXSMBQPCikFYOvUyX4NqXGrPufcBGG195ZLzAKWVC+CkGvc
 vh+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHCDSRBNYw+m2VlIuvtY60bfNUNTEJdxI1dndle0Kwd1g0UYwquvhOEhmnTviHVktjwrjc9Mh1cIX8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkRX9jLhgM+qkdICjMPReJngcaiWLZL5gEd6w5rSLrZZ1BGsYh
 rSh7ZGTmv0INZbZzzVEx1eQejWrpB9mPKFdf15OgyBKYttGtIGJyC7E=
X-Gm-Gg: AZFdTZez+s9EqvxdIUDYMfxFjZH70cytGTqDLabp3clwurqIOxWByQeuqaDnsA3YNQ0
 zOIeFRcB69dABL+kUNS37bY5VeoEsQ17tKP7wINgL8Ipy5cICmxcz8un1ryrsMFM2BnPQRbakVz
 /IKvZ/rN6zL4CmIt3hTkry97CzASjdhScfRgMgOktgvwG0jeZJefp2PMyMopHTTGbvSEjov7MRT
 GIMO9cMPC/UfSuncTRi1ugfij+wRkUJ84hum6ADlRM2JACMUVlovlXEsaqdsZgl4yZ8liNzvPfT
 aOfGtkfH6sxm6KFLP77M43dl8yLAg1uNJpBz8jORhLm25bP7w7byhcKf9//MOg04aUggBw56TVq
 at1JkK9b3HkBcRG2G9Wxj7KJN9MbSfH2jRiaWz53/HdQG80NDgv553/4D9Q3kzqcEtONg+dQIMX
 +mSLlA0UUIp8TdTA808HdHoBUReMytlyhCkAB46dxHLrkZolP0rkgYn6d8tbRTeFIxYbqc/9Kca
 usvUImvHAMzxYc5iNmWxwq9M3lm9CMD7fhEKIFD5X92LIswg62fEi+H50RUvD8RrrPap2yKW0YH
 nWuoIlvUBQHREyYmBAFtE4UaRP8mfhlIqgfjbjhehWwqriX+/AOrauFZ4dgNwg==
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id
 d2e1a72fcca58-8f274c6bd15mr26283980b3a.19.1798806211988; 
 Fri, 01 Jan 2027 04:23:31 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 04:23:31 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 19:23:22 +0700
Message-ID: <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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
index 9d9542021456..8886e15bdc3c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -313,9 +313,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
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
 	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
-- 
2.34.1

