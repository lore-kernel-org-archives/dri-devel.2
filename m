Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB97606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=je1Lpp1t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC2C110E4E8;
	Wed, 30 Dec 2026 18:51:57 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87CF610EDD9
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:51:47 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so48696305e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656706; x=1799261506;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZoBFHsSKHppgjUifxdJx0kOn1pFJWtn6NM3wUN8WVDI=;
 b=je1Lpp1tsAOUA1ARoUyVNckaLXXO6Hs0OtIa7RiObWVVVwKzHtER/7iTmE0GNqXKrX
 NA8vGOpSR2OhUEdTMHpiFbbG5WGuPSbRmxsS3XbpGqUZAHPnLiVqB5g05jgBnbPcGqbB
 /PmsaHdf0xL/HK6M3VFvvFD25wEVp+ITmu+YFVA59z4IMpzQng/zh+alKPBc7W+VNzpl
 PwvUdoNkwohvidUHgSObtZr5KbNX1Iqe/HNmNxFkRq1YReSYdgEnLBpWS6su1Ct0GfyA
 ABb00OeIuNsk6yVPChP14SDmhcnuyLAL1FdruohGm2PPZZxoSOqDEu/Sc4FLVu+IACFd
 4jrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656706; x=1799261506;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZoBFHsSKHppgjUifxdJx0kOn1pFJWtn6NM3wUN8WVDI=;
 b=mTzMVFjPHEyvfdufOfRuUQc9AJlkGeUWpC5QRTm0x04JdlVCD1CBNND7OFbgKcvix0
 1ZbK0MonpCwLzW/wTwuIR6rbHGWFp+DJZuWn/LsEVigHxvyaWvnuH6oBXZS0WdQeDtpO
 M3cNK5Idx21GIy09ScOtmZXNuabuFpKw+APktfG2CU0RL+WroWY3nBLkdh+hDxpZg6i/
 fLFUXAog0/2Ms2oYKbuJb+Yct8zY9gHHcOb47DCVHuUAiO9SHl6HthK6zVlxXXPoP9Hc
 8qM8AzlCUsT9J7xJLQevbMuLzZ41Gqzx9p/RV5Cgm7snbfI+nRJafdzeIk+fWYAzxJn1
 6P2A==
X-Forwarded-Encrypted: i=1;
 AL+hErHabZCqSyOKTPF0RpkmFY1FrT5aDRvCXjTjFY24q4eE3Tj/uVtVnV7nD+9TUnx9GISRxjQJNUrxqMU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG2ITPU6qedhsPlaIos9zrKoXSGjNo9pRtw+WFT/nT4B0BKpeXH
 EBHX+9KjKlWYLf70pdQodJUa1dWEgHhm4KzK3IjFdn3TJAFDc0f0La7oWIt3igLdFA==
X-Gm-Gg: AZFdTZfMuG8CJ5NfpC5+p1zrgSezXKwf/sMTkD/1O4KH0MpeDgx81zNPqJuEjtrBwYV
 Z+DcdqDL3/EKl9Al+9fo3hr7jPSISg80iCq62+C9LaiWUDuRCjRbgD09kpL9WwI4BE4ndN5vVHy
 PzfdpI2BTui7WL4259Rf6ZAx7Pbzd0GbFuYhfbRKAvVSjk/yP8Ozg7bOH3fB9Lc9EoG1hzqEohL
 Mk30jBSmeDf60oo2ZQna2Hvp7ewdcJS7oqm5TjWY3BQMHUCxygVrFgotwRHzHTBxMpmdz4vB5eH
 NMc3DIPpLk0TtMOlDO97IzmuPKwCLQ4OPnA89gq7wNwDAoJIry0tYjqz3imLhusiFDZXa2giLw5
 rDCdftRPeF7LC+EnHmu72tpF69yLBiYdeNULX30bjdtB94ITtk9JASqEQYkAwKFFEUGZrxjX2Lr
 b+y698+SRhyXnoJcZEYv1c0/cLMMcqZeJyDQIM0C/WOAsF80zLsYgnYzTajY+AjLH/UUFi5oOv4
 FFPMhtUx9ih3MXd5AK0OlCOe2ewEsDaWF8K/OPiBECgTTwqpIwYlejiu/nRUrqhZf5AXQi6XNc7
 pEQZwmXZuiiSlNoWk5Nz6dw/9ZRaauqllEtQrq1uWeTXQuP2zBrqbTPa2uTbE+3aqmGAGkxAdHr
 SMID3t9w4T2h51Luus/yuTw==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id
 5b1f17b1804b1-4bdcf8b89fdmr448537945e9.29.1798656705844; 
 Wed, 30 Dec 2026 10:51:45 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:51:45 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH 2/2] drm/msm: Restart hangcheck after a recovery
Date: Wed, 30 Dec 2026 18:51:23 +0000
Message-ID: <20261230185123.155823-3-mike@fireburn.co.uk>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230185123.155823-1-mike@fireburn.co.uk>
References: <20261230185123.155823-1-mike@fireburn.co.uk>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_trigger_recovery() stops the hangcheck timers before it queues the
recovery, and only a new submit starts them again. recover_worker() runs
the remaining submits again, but does not start the timers. When one of
those submits is stuck too and everything that could submit is waiting for
it, the GPU is never recovered.

Recoveries started by hangcheck are not affected, as hangcheck_worker()
starts its timer again itself.

Start the timers again at the end of the recovery, also when it found no
submit to remove, as other rings can still have work.

This was noticed while fixing the same problem after a GPU fault. It was
reproduced on an Adreno 740 with two processes which each queue a job that
waits for a value that never comes, and a test only hook which calls
a6xx_fault_detect_irq() in place of the interrupt. The second job was still
pending after 30 seconds. With this change it is recovered in two seconds.
Tested on 7.4 with commit ee76c7bb34db ("drm/msm: preemption aware
hangcheck") applied.

The problem was found, and the fix and this commit message written, with
Claude Code.

Fixes: ac1b5ab41131 ("drm/msm: Add A5XX hardware fault detection")
Signed-off-by: Mike Lothian <mike@fireburn.co.uk>
---
 drivers/gpu/drm/msm/msm_gpu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 2b4c760e138e..7981ea909df6 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -606,6 +606,13 @@ static void recover_worker(struct kthread_work *work)
 	pm_runtime_put(&gpu->pdev->dev);
 
 out_unlock:
+	/*
+	 * msm_trigger_recovery() may have stopped the timers, and nothing else
+	 * starts them again for the submits which are still pending.
+	 */
+	for (i = 0; i < gpu->nr_rings; i++)
+		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);
+
 	mutex_unlock(&gpu->lock);
 
 	msm_gpu_retire(gpu);
-- 
2.98.0

