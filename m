Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279CE606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RP/Y06vp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8599B10E02A;
	Wed, 30 Dec 2026 18:51:57 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BD1F10EDCB
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:51:45 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso53419165e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656704; x=1799261504;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mXLmn07nY3sWOEPMPaeKHQJ4kuxYL5z5soLHFNSoVR4=;
 b=RP/Y06vp9OqtqPHPf1bkpqXb0i1auLOckPOC6OGOysV+r3qaTSEHZa0NV5HHGtnOwd
 2s1NoS0mmwDUVDuGzsjEebBSCKHkCSXqGUkWldFZ9TxXeWBHvEiJMoAnWQMXT1EQKQxc
 Ck/eNoKdiTMdLEkDFz1XVDzIT8wGf58OHWxoSQVmCGl5v8eX9cB6bcV7h28CINbj/L/j
 6XZtt2cwFYKJmHc8escOioCkltheZlt8G7Ew0DwtVKa7k25TxB18t5/GNTjsf7DisOhn
 c3OpW56Po+hJ5bHbHZG1O+8H036Z6QFJ29D3awzlu1rfn8ycveBVAdFVJBllWepzd/SX
 IwZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656704; x=1799261504;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mXLmn07nY3sWOEPMPaeKHQJ4kuxYL5z5soLHFNSoVR4=;
 b=Uwtml5lRH6Mvik9SFddb1Yn6Xj0nDiQA+v2hWUykagnOuJs4qnusIAUBCE9IxErGg+
 TUosAL7tubT9MopveFtryjXhAl2hHAbBVsPbN8kbmjKGdu9BrdaSjS7fwFgY7GvadJCV
 OgYkkDS+PM81ltOt77IdRJ+ORFwHW/CyIKrSJE0QfRr7JbUHnQ073ZxA9uOhPLUqFii2
 H+/TnstICvOgwWUOCYw1BzxelqYHNaoLvNHD9eOlRMT/JnaL6DjsQnoWgTsCID2FR3ls
 4WEsQucbxNpceoY9yFtZeIhKoG0BQYXaCl9D9EZSaYdilJ+wSgLDwfHHcANsUbh5dVnu
 RhbA==
X-Forwarded-Encrypted: i=1;
 AL+hErGLeThGZGiEP9b20i2WO7TGU0AQN7q52wta08CUBiLaOg8eEzOmjfbHotc+hjejKA6K/2wt8WqYvYA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAZIxVgKnL7sFms3Jeu8PgiN8ODkUG7MLNMZCGERdshfWiP6wT
 yzZv+f5BXYrrEEoAHq/Ej/4jydh2QkAFlF1t0dUdVDKQhdHLUYt6Dsz+GndvNl4tmA==
X-Gm-Gg: AZFdTZd4Qf2D6Zdw/HIBaWAKgevAdJCv+THjVTq+FYYWiICY0EBhJKHxkTAx+FO5aDp
 94E8G67ntV2WQ/CfV2Gd9o1SPWnsYH8syufkdWzYkZNWHmDOQeDWhCVjiQE7t51REaMtX+n+GDW
 jlDpFryIfnG5fkRWo34Iz6IOoDUw6v1pONEYQT4cbRihOisqpYs6NfUKi2kiKBuVuGGxRRYyxTe
 SzEA0v4ELU63/s236ONGjCCpe87nWphlg8W5gOBud0mklFc29RGHbR6J8R+OpumBzFKpZE84M/3
 AHwZAogCa4nIAqdZX/lyRSeGsIZuAXrKRwtp2lptScwsd4EH3axXyqPaH7HZkmMRLh9C0gQOuWs
 ZPt9bejI7IsT2tVUeHWDqq+9LgwCQk+coeUsYj/iaTRCNljOtFggBb01OWhCYwLEbmbeNyPaj/2
 oSxS9A3jZb5hhk8lIJEsVEIPw31G+zUDxWP9Vc8hgKKv6Rfgf1hdHZ166Y8ua3W4E9JF+nIKbmD
 TFQ9pI7tVg14sJJ3jYCg+W5RceYuUpj0pw5NH9018tP30lrsXcJRxr/BgW4uq5g+9Mo7FlNDPHs
 GGW7YaELNb0w1Gxmu12iG0Ttblc5iWaYRPymIPdx6EQcqz7PVEtHUoQqiS2GeknWGYnE3OCVybo
 GjRw7fjMpJWwcPF2JfOMVIg==
X-Received: by 2002:a05:600c:37ce:b0:4bd:81b8:d7ea with SMTP id
 5b1f17b1804b1-4bdcf8da812mr507794435e9.27.1798656703592; 
 Wed, 30 Dec 2026 10:51:43 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:51:43 -0800 (PST)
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
Subject: [PATCH 1/2] drm/msm: Restart hangcheck after capturing a GPU fault
Date: Wed, 30 Dec 2026 18:51:22 +0000
Message-ID: <20261230185123.155823-2-mike@fireburn.co.uk>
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

adreno_fault_handler() stops the hangcheck timers before it captures the
crash state, and only a new submit starts them again. When the fault leaves
the GPU stuck and everything that could submit is waiting for the stuck
job, no submit comes and the GPU is never recovered. On a OnePlus 11 this
froze Android until a hard reset.

Start the timers again once the state is captured.

On an Adreno 740, a job which writes to an unmapped address and then waits
for a value that never comes was still pending after 30 seconds with
nothing else drawing, and the phone then hung while shutting down. With
this change it is recovered in about a second. Tested on 7.4 with commit
ee76c7bb34db ("drm/msm: preemption aware hangcheck") applied.

The cause was found, and the fix and this commit message written, with
Claude Code.

Fixes: e25e92e08e32 ("drm/msm: devcoredump iommu fault support")
Signed-off-by: Mike Lothian <mike@fireburn.co.uk>
---
 drivers/gpu/drm/msm/msm_gpu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 1fa22d3d185a..2b4c760e138e 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -462,6 +462,13 @@ static void get_comm_cmdline(struct msm_gem_submit *submit, char **comm, char **
 	put_task_struct(task);
 }
 
+static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
+{
+	struct msm_drm_private *priv = gpu->dev->dev_private;
+	mod_timer(&ring->hangcheck_timer,
+			  round_jiffies_up(jiffies + msecs_to_jiffies(priv->hangcheck_period)));
+}
+
 static void recover_worker(struct kthread_work *work)
 {
 	struct msm_gpu *gpu = container_of(work, struct msm_gpu, recover_work);
@@ -642,14 +649,15 @@ void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gpu_fault_
 	kfree(comm);
 
 resume_smmu:
-	mutex_unlock(&gpu->lock);
-}
+	/*
+	 * The fault handler stopped the timers.  The fault may have left the GPU
+	 * stuck, and no other submit need come to start them again, as every
+	 * submitter can be waiting for this one.
+	 */
+	for (int i = 0; i < gpu->nr_rings; i++)
+		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);
 
-static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
-{
-	struct msm_drm_private *priv = gpu->dev->dev_private;
-	mod_timer(&ring->hangcheck_timer,
-			  round_jiffies_up(jiffies + msecs_to_jiffies(priv->hangcheck_period)));
+	mutex_unlock(&gpu->lock);
 }
 
 static bool made_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
-- 
2.98.0

