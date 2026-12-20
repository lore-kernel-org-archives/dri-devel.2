Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3D7606A332
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2KOSyIP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C490610ED1D;
	Sun, 20 Dec 2026 22:13:24 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCA1310E90F
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:18 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4efa69d4cc1so444426f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804797; x=1798409597; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
 b=w2KOSyIP/sA47AZv+d8ZeWxQA7o1CTIJeeBcn525G6YMVo9CCWYYs7FRLZYwrxlXzp
 eylyLLN2EstOdOpC6aXtyOKY0HSzLoZVYb0eY34BxkYJjmRZqXLiI3zyrcK6Qi3o0mOP
 iE/mc18roMpdL2LgzXv3cy0EqC/3AEW3qbSYXq3rUzDo4O2LU+oAM6jnx3pTjBHh5g5a
 q4i642rssBwjoPHbl4dXlgiI1+Xc0WayC7TBD/p0Z+BA69RuygoTS2UYlg4zaLs/6+tQ
 5KW/fxtD7aA1GLiw/jrCf8aHEb9CgvPDFy6u63zjZ131V7VUsjSI73a7lWsvC7EEilf1
 hkYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804797; x=1798409597;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UnwQBKiQdf7/UGFKhmnkgglEtEfRsUHrVtRohgERBdQ=;
 b=yjTXVcE5LkRyKM65dueLVQlqA8JqeZMWlU17IN0LQKFECEFzp/8yfRwugeqhQ2lzJh
 /RhSHOqrFGfZ+fZMSihyOOjw7mQ5t0eIwYEquE3VJRDyFcfCXkGyXQrEYd/hlPUXeENS
 LLvgsQBnZzDmB3lMREBS5TqBrwj+gyb05XcjxDpjIQk5s1MlM4EWIs3XIWQ8UQDEoO/O
 4jB384ZPgYlvtfixRJGN8shlmgsGzmORF3Q+YbwuFgJvbraVyKrznG+8LIfnLBcpkuMT
 UxElNfF83/u2kV2zI6DrSrTHvFE1fgXMdjc+jvjlg+twWs5E2WQmsW5y6EqUFiRYuPUq
 avcw==
X-Forwarded-Encrypted: i=1;
 AL+hErECouzAKuqVWDfBKF8XV2uvF4mm7mlw5+mM/zmwJKFHn4yO0ne+9lgCMgVMqVpOcr2fCd1AxQ2vpPw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvD96lXiuwShYD54RYJFVdnlr7LnbRwuhJzvRTURPeGxp6TBmN
 bZZI6V/IVFZIidSznMIqZvvQcskVf4b9rLQkMn47jGJuiId2iPHvirXg
X-Gm-Gg: AZFdTZd2Ok1N9FbgzVC1xQQIJexjly5wsjtv9T53Wxw/UkR/9f/idEXKScQalRz2/IC
 eukC7lWBiSq70s0c+obPpONc3mrRl6EKlqho6MssMfAcpAjq4Jh5+UGOXPwfZ2WJUmbwhvY53w0
 9ED5ptrHszohd5H2fsKkIkzCduSQtpMA6+/HmHbzKuJZRjo4AmymIEm5dyihGiSMAbtnwno+BrP
 R4MTMV3FqMyoX62hGvWZ0vAgjJOkfFj7U24lYOxaZm7Osabt4LEEGO2CsYqUjBwaki8nNRqYLo8
 wT+l8ZkKpDd3fmxYh5+i4Fm6rMwv3mO8nZJmeFGzOQDGVg4Yt2SLZ8GJgruJupzc1yA+aqfEPgF
 L6kJj7f1xVRMHD7L51nW9U/s8qE8yQGtOwkhdUXUAN0wdtS2sMZwOmXxbPboBD/sfxGdg/ALC6z
 FBa0BFCZ4TgMV8kyqYfAUaQdPBI2Fqf1IFL2BanXEQLVAc0C+lxwV9etRj4Z4ZM52ET4Fj83EgJ
 GxVy+sPi04iQHLLTJ2JO+ljQX6hBYoX5ZbPmn+uMBcaOwoVIUauddCvz9zb7XEb0tAtkSu6TNTg
 VwhcXquQ1NbnI/FWMaXEDi9YIO7uH1ehLEOW+JZEKgp9BKgiHtO+SZzyXpeKPyJkEYsB4nuZnFJ
 HNJKC8KRGf2UQZDoLJDybN69Qx4RDskGmHqY4B9vc3jhN9usXNdEKg6MRjXiJxxPMGf+00ORk
X-Received: by 2002:a05:6000:4509:b0:4ef:d34c:b815 with SMTP id
 ffacd0b85a97d-4efd34cb9f3mr1265891f8f.31.1797804796945; 
 Sun, 20 Dec 2026 14:13:16 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:14 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v3 0/9] drm/etnaviv: Report GPU clock changes to userspace
Date: Sun, 20 Dec 2026 23:13:10 +0100
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTQ6CMBAF4KuQrq2hw1905T2Mi9JOYRIFbEujI
 dzdgibEBcs3mfneTMyhJXTsnEzMYiBHfRdDdkiYamXXICcdM4MUSiFEydF3MlDgzTByY/HJvZU
 KeQGYg6gzU4Fm8XiwaOi1wtfbN8flMfp+G7bkfG/fa3kQy/TXA+leTxA85XleGFWiVFqbCzXyT
 vKo+gdbzACbA+K060B0MlVLjE8XooI/Z57nD3+bLjkaAQAA
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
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
patches fix the event handling and the cooling device:

- Patches 1 and 2 fix the error path of the event allocation and stop
  the IRQ handler and the sync point worker during hang recovery.
- Patch 3 fixes the GPU state after a failed init and after unbind.
  Patch 6 uses this state to decide if the clock can be changed.
- Patches 4-6 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 7 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 8 adds the trace event.
- Patch 9 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Changes in v3:
- New patches 1, 2: fix the error path of the event allocation, stop
  the IRQ handler and the sync point worker during hang recovery
  (Sashiko)
- Patch 7: the cooling device only stores the new scale, the next submit
  queues the sync point (Sashiko)
- Patch 8: compute the FSCALE rate without rounding (Sashiko)
- Patch 9: limit record_size to 4096, always return the oldest record to
  a reader that fell behind, document the order of jobs done in one
  interrupt (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com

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
Christian Gmeiner (9):
      drm/etnaviv: Fix the event_alloc(..) error path on a failed runtime resume
      drm/etnaviv: Stop the IRQ handler and the sync point worker for hang recovery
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
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 209 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   6 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 158 +++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 +++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 ++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  49 +++++-
 12 files changed, 511 insertions(+), 45 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

