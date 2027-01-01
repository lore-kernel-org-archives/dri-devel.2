Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978AF606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ8WLIsE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A62510E42B;
	Fri,  1 Jan 2027 12:23:36 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5AA210E42B
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:23:29 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so6012451b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798806209; x=1799411009; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
 b=JJ8WLIsE+jr5XVvtH1yKbXZrq/N6OBR/wq7g9OO3TbYeTX/UMYQCh+dCnoy4eSzb1m
 Q/GYJZFVFHiGiwIh99eaWTqmOEcwmmKvF1AbuErY3U2cisbzjMtF4Eu9Z1EVupuHUgwl
 Wpt8Yw7D0Z0oB8wLWcDmQPVQ1mS0lbb8So81WVkcv5EkqU1PAD5RETXDu2EVK/V+VkYo
 k2UMRdjhg81TNe4pza0MQwMqyuZKwJPFcw2TVkbwWM4aWuZhJCIbuj0rjWsZnaZnwBf4
 A/RYU8FfsxAOS4kfh032HyIl7B0phhE2R+A2MaryynlCI+HuaJAPXjYacceqi9Pn93/R
 6dXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798806209; x=1799411009;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
 b=JvNQ1xq0DCL9WnnGdgMg+FlDZmNpCG0JCPnAc2IlBVAT8nvTwrY46ZmGA2D7Nbhs3i
 iB4h4HzVkkV2cLtMtCzPiJzYnY0OfIhmLVxV/vPjkzBC9B/y/JrjMQNVc/egnoq7nm+r
 rweZVMHOthzIIHhpL4bSgEZovqndYmQTkObtsLlY/M6ubs9CQItf4gqo6KKxS7DY9gHa
 WgiagxwLngvoTDfvI/pFaiDfdG80GEsFp57rlvH4t9qy90eyASnY/jpKvLM/CAT1xQsI
 fonfxg/uvHuP4ycxUEsgUMrSlLyUGCFYz6JNgPhfcVEltZNRxb22chIww8gcNOWX1sKB
 0TPA==
X-Forwarded-Encrypted: i=1;
 AL+hErE4MQGDrxp82m3uv01VWxQjN3rNjQG8ZB+oVncVPFAvJlBAshSx9RqO/uJsS5UtGaEDqeypi/NoYyo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFNIIoJffnCQetcBg8HptjctJbe5JOYJj+CAyOAOkhyAF4V+DJz
 0cGY1pNlO0kg+hDwOvQYEMPFy3XnFrW/7DciaJ9EzJmBOxMw2W0jnG4=
X-Gm-Gg: AZFdTZcoQZemIxImIy/bSIWK1tVLsyVd5CpRTR5LIkgaBbCNUqusp383zTo/Ll8uDQY
 NiGaw5NiGZy4xvJC0V2NO3AvQ2SQZq9ktaAQ+YOGGUhE/cJQz/38xerMR5YUyKLcYixspLgofhb
 Ww9wuMhVOxBj87FZLfEH8rRvnf34KzavWdMXmBqzjdY/ntnuDV4Gt6bhdtsHbon8r5fI62f8R8P
 p6csVFTDhUvh8omkemuiThs/14++MmOpau1g8BIL72N0Yk3kL9xRgU0UdK8EAKdU+JWh2/iOPOL
 QWuaQzSyvQ4hNKNgrg6mK+qCcq2gtoIXhxX1iis8jSl471FmFSQhL65h3aObdzDWiu838JMwpbB
 sxXlpOLapmy9DoGtbhcAMvN1OBJOnSBhg1oxdxShCQ/nbVHbGOrFtmBa6RWbfWfX5X/fJcG4XIz
 y9wUBq76jVjT/NCafBHIkghK5k3xcUY5/r9Twa51FWdENetob/S3d7U7QwbC/iroxbqralqBng8
 XByXdSlHZmf35zrovtEA6OnmebnQzXXS+sNCPpv0ThHsCvbbB5BIqoMBjZd+xm//ZKFhYQIwPSP
 R0PYtnxybXy/QJkqJ/fAKaNPuF45qS4e4xHuZ9rV+OXx91HnToGikQY+HKr/wg==
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id
 d2e1a72fcca58-8f274da3718mr25261730b3a.17.1798806209156; 
 Fri, 01 Jan 2027 04:23:29 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 04:23:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 19:23:21 +0700
Message-ID: <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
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

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Disable the IRQ and return early if the job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..9d9542021456 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now, and the next one started. */
+	disable_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		enable_irq(dev->irq);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -309,6 +316,7 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	/* Proceed with reset now. */
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
+	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
-- 
2.34.1

