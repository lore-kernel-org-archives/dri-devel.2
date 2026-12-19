Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54501606A33C
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSJP2F81
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B41910E771;
	Sat, 19 Dec 2026 21:39:28 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D57010E708
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:22 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so17081035e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716360; x=1798321160; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
 b=BSJP2F81sztCZpHNtPoiL8LUO4bYRS2hH+sxfHvoKDIRDqaUOxfgnYmSzKR6NTTt+Z
 w2/HZ1ZsPCLQj2IAJVoSzUQqHc0OKRCJFugIRW1F/c9/SVMWb/IZSJQHSehmjTCmh9oG
 yJ0c2+gXZAwfAMiGdoUUaibBcYPxDr1REus0k00nlKPDU+ZqmGdm/WyVyKak5KMzq8d4
 BIaACYKyRMm2y0e94TrwglKvEDHqKGcIpt2InabaqgON9OT4W1V8ga1TKpXraiXrLnGr
 ksE41uk1Cmf/CpVFov0HwBiStnpboJNQiiTCMr9vPXNYDB71vG22PhP1Dr0y8z06T3kS
 nZ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716360; x=1798321160;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
 b=rU9QC6s5kNnIcdxz66oLKyAjev0JjQ4b4b7Dw3TxeI+H17x7BVJyuacz3IOqrIYvdS
 nZe5ju88pRoxbXeEbBH56K12SpopNxOpCsu9O2+KcCFAt3bEov2QBUZcWemWoYgNeIoV
 3QAPuUmtYZKlbXpCWVA0whK6PeUR+Fo+ffKHNlC5J8uAbWTNDW98VSBkPQk+KqNdlFeb
 4IJv9Ke6VtbFGAk9TldJ/tdCIUkAZlwUn35xMUnnxFNOFMn6Gkgo5VC6XNZqldYY+nZ9
 j1lrroRfYfxbAPKG0Drag/aq8sGGSm+CHqfUIS3WOyzfj8nYFqh0U+JadKMsjgxMMWJe
 uXjw==
X-Forwarded-Encrypted: i=1;
 AL+hErFSTeRe/8s2y3Jw6WpNLrWIgb8dee02dWJly/pzjUf9kHdlQx3Jq0eauTjAn47tTNs62b652LksiLw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGghyyDmQ9633+jo3WJHfdRpbqPMl7+tdxkDKP+6bjiZ5WRy0Z2
 87fedNogjyZCGKnRGQjPJW6rFkvivsoKra+DoRIy2hbn0f6ZMEinCqj1
X-Gm-Gg: AZFdTZf5/ysvbapwixIZc5vA3+6RHbMWYyoT3JFZBvhyKC7fA1iEIF91PcGA1rswSwM
 aos49F2CWX2lIGUfR/CbMkLeBwi8U6t5VNMGZk48rNan/eMqCEmCM6HZ1bV7Fs+OJ+Y21dD4hDm
 Atkasal7iqiopAH1BmuGcccBE8Nf0JxCeTLloQhx+sONJqct2uZWoGtzOExe2c0PwsDPnCKiChv
 xjFDl6DJuj8UfZ9IjgPnfek12AxOTxNC13u345z9ritZbjsO4aBRa0ybeXAzgRgKe89H3848JUB
 fcdj4MTY+47jkg/Nx/tynLzu6c5AQTew+RKg+ktujqrPOLHYlre8j/QuOWTvc7vgJVC454764K2
 C4jRCBFv7L0q/T1lyV8J4eG8zwpt9BFImsQMd/teRambg3nFvpHbZssN4t41959/ks3NAQdS1XH
 2On26qsjSyPwqGzFW5TgJ4wER/ZgFRv6YiwIQBlyQioZf4z9fuSjL25lOaCNIrh67KdQT4DvR2b
 HtchNxzxtHMsVNz0Tal8Av/bXWywvPiQJkfgjAzS4xm7bRTfRlEJqP9610o9j2DKhNNm3s9Nka8
 I228mA5o9t6Ww2FDGLiHyYef5WZY38Q9U+A/a89eOWr6AS4oOF8SmHC818j+ouRs+QncilwyUXL
 rE9ksA4pYmieel80+8fWU1vOZvC92EQuYeYSuLnalPFH7V27j4oTaV2vckrQgTXt+PUF+sOgt
X-Received: by 2002:a05:600c:34cc:b0:4bc:6f51:e8cd with SMTP id
 5b1f17b1804b1-4bdb24eeea0mr43854965e9.1.1797716360312; 
 Sat, 19 Dec 2026 13:39:20 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:19 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v2 0/7] drm/etnaviv: Report GPU clock changes to userspace
Date: Sat, 19 Dec 2026 22:39:11 +0100
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TV0BUw8+R+GQ223sImCtqXRE
 P7diiaePL7JzLwZAnvhAIdiBs9JgoxDBtoUYHo9dIxiMwOV1CilGuQ46CQJu9uEzvMdo9eGsSa
 uSJ13bk8W8vjm2cljPT61H87lKf/HX9hLiKN/rvKk3unXQ+U/T1JYYlXVzjSsjbXuKJ2+iN6a8
 QrtsiwvMqid6NIAAAA=
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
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

Userspace that converts GPU cycle counts to time, like Mesa, needs the
core clock rate a job ran at. The thermal cooling device can change
this rate at any time, and userspace has no way to learn about it.

This series adds a JOB_HISTORY ioctl that returns the last jobs of a
file that are done, each with its fence and the core clock rate it ran
at. A trace event reports the clock changes.

For this a job must run at a single rate. Today the cooling device
changes the clock while a job is running, which can also hang the GPU.
On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
glmark2 runs and got 25 hang recoveries in 24 runs. So the first
patches fix the cooling device:

- Patch 1 fixes the GPU state after a failed init and after unbind.
  Patch 4 uses this state to decide if the clock can be changed.
- Patches 2-4 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 5 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 6 adds the trace event.
- Patch 7 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Changes in v2:
- Patch 1: treat the GPU as in an unknown state after a failed init,
  compare the states with > (Lucas)
- Patches 2, 3: add the R-b of Lucas
- Patch 4: take gpu->lock for the whole init, for the hardware suspend
  in the runtime suspend and for the unbind after the runtime suspend
  (Lucas)
- Patch 5: change the clock in a sync point instead of holding back
  submits (Lucas)
- Patch 5: the perfmon sync points drop their own submit reference
- Patch 6: drop ETNA_CLOCK_BUSY, move the flags out of the uAPI header
- Patch 7: replace the clock history with a per-file job history
  (Lucas)
- Link to v1: https://lore.kernel.org/r/20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com

---
Christian Gmeiner (7):
      drm/etnaviv: Don't set up a GPU on resume that is not initialized
      drm/etnaviv: Register the cooling device last and unregister it first
      drm/etnaviv: Skip cooling requests that keep the clock
      drm/etnaviv: Don't change the clock of a suspended GPU
      drm/etnaviv: Change the GPU clock between jobs
      drm/etnaviv: Add a GPU clock change trace event
      drm/etnaviv: Add an ioctl to read back the clock rate of jobs

 drivers/gpu/drm/etnaviv/Makefile               |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  21 ++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h          |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h          |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c   |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 183 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   5 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 152 ++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 ++++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 +++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  48 ++++++-
 12 files changed, 486 insertions(+), 36 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

