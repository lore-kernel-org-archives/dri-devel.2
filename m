Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1A3606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an6JQUj7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E239110E5DC;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54ADE10E78B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:51:23 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6c93c3accdaso1281454a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797630682; x=1798235482; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
 b=an6JQUj7/fUkDYg6JbDnpOR6s7kp3asCc56kCoa/Y1l9Bd4e7fKpHjmoLg1gkmvkef
 3ppbj9BnJtH98IMo6JE0IwTBtp8wLxN2gua70Vs3lBhVfJr/6d9GzKwHpxefciPquQyr
 s9FdRMP0YrfbRGrcaEzz46ElAv8W7/xugOrYoGpdMgY2vBU+Kgnp0KARF6f2pW25Q+ug
 uosEV3T9cUV1pIW0eKd92HAe/Jr/w9k+x9dSH0wsKUdxDYZDXEyODHEJFfUJWEXsF4bo
 KRNzX70qXKjJoTyzpJbTrSZk2LPZut655e8Dd/wdqNZv841UeBPotz3dGGt/2SX7ZN6g
 UqjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630682; x=1798235482;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
 b=OuSBBX4B+RLpVjJXKA7YZI9VKVLqGorB1zTA4cDxgbpG6pytlYmp07pul1mcIFr//D
 fB8VoWtqVWm3Dzzxh0ylUAa2CyQeUstsV4YMzOTHcpQ0dAIXYGYBY3vIVpUlSIWzxmv/
 DgD+yo9HqfpjQxC3NIFPNzzW76f1CjUDSjI7ClOc8ojNAB+zm64OXlsa42z9TadGLhvc
 5K5llBPU468QR/1R5ONWQNWsezkFNCA96SeqfIoXaCPDQVgRPUm9gueBtc+HTOhN/rCq
 UM4A9CkRxDlmP63gzuETeOat6sHMaA49bvEgFZTmJi6xsTgu962o5TuiLIhwTvCSex5X
 +8+g==
X-Forwarded-Encrypted: i=1;
 AL+hErHq+a37OFeBYuE/HD5AT4yds42dBoJoe/kl7sxKsVQB8dxRUbyzkeGsH4ahNaWj9ByHU93SRO26rHE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcY5qCndpN2HYPLoqaLleHDL9YYvDdhXla/0LQ4++adyxJ0wJx
 oU1bgKenvVqCBnlPf6u56Pk8Hzs8eMJ90CdL55q1dBOoVevyWQ0m4MVn
X-Gm-Gg: AZFdTZfQjOyFHpyMX8sYDb+aAR4RAL7U+yWpp/KxJInfvZYro/FpyWFhs7hVjN1pc0O
 HnXfV+fXfe42PDSWcPUy6A3m3sIeAj3zTqLP20211hpXSc8DPaRf3EO8oN9q42+yw+5sEbfZrsd
 T/C7NKZimx53d08p4ZMD2ePpvjaUgxNO/KCSZWZ9KHcqiEq3x8QWRA1TDSKAhUq3BwA/7gXpCBX
 46WEdRMykQEmXQsblys473JQ+ldc+HqD24ekAFZ9WiF9FVbQ2d5QF74Q6g2Z/b8IyNK/NLp8B+F
 6eqCFWd+z/iQyz9S5FhApFmM8qOd2StH2bwijKZ2tkRvUHKJThbHw7sR/5S/C08dRBFEEb/vrpM
 Cr82NLnN1imhXL5owweBKKJQYpI7JQTMHGbut+OnLG+S2njOOB8WKdRYq+FDF7Ym/khsHYVYcJG
 wQOqSEuiGR6XDwjFKfKgnrwNmoCT8mHacBSONILAX6mtkFxfhAR/lPLwVitjuslTnsCyoVLk/O1
 C9QRVXy9hOWgNA5zgBqL+y7WqPCstxf9sesrplJX5vpftWdedfsyJPgECyB5Pxr5qKV/k4GE/iu
 pDnHjIO+Mw2+xngbh3f4juploJVbd8V9k3Qz903BCI0T8uJHIcFdhIxOByGaxowzGkakGCRO0MI
 RWgDNny07f8PuO6WBzobNIrSsjUyBhkguAozhDvAtGCq7wG3K+s3hQJH3GdRlfUsaZXll+dEQBu
 uc2fuIbv2koqtSFX41Notxej9CUh7WLZXqIA==
X-Received: by 2002:a05:6402:5165:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6cdb6856794mr585518a12.10.1797630681361; 
 Fri, 18 Dec 2026 13:51:21 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:51:20 -0800 (PST)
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
Subject: [PATCH 0/4] drm/nouveau: fixes for Tegra186 (Jetson TX2)
Date: Fri, 18 Dec 2026 22:50:23 +0100
Message-ID: <20261218215027.21486-1-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi there,

I've been trying to run a mainline kernel on an NVIDIA Jetson TX2 for GPU
compute (llama.cpp with Vulkan backend). These four patches were
needed to make that work. I'm still working on making the performance
competitive with the latest L4T kernel for this board (4.9). I can contribute
patches related to that later.

<AI>
1. The channel semaphore that nouveau uses to track GPU progress is read
   through the CPU cache, which isn't coherent with the GPU on Tegra.
   With many queued submits the ring appears full forever and the
   channel is killed. This is a regression from v6.16.

2. GETPARAM GRAPH_UNITS returns 0 to the first process after the driver
   is loaded, because GR hasn't been initialised yet. NVK then sizes
   shader local memory as 0 and shaders that use it trap.

3. Buffers that share the VM's reservation object (NO_SHARE) wait for
   all GPU work in the VM whenever they are moved, even when they are
   brand new. During a long compute job, allocations then time out after
   15 seconds and userspace gets an out-of-memory error. This isn't
   Tegra-specific, but slow GPUs hit it first.

4. A job_timeout_ms module parameter, since long compute jobs can exceed
   the fixed 10 second job timeout. This one is more of a feature than a
   fix; I'm happy to drop it or change the approach if there's a better
   way to handle long-running compute jobs.
</AI>

All four were tested on a Jetson TX2 with Linux 7.3.9 and Mesa 26.1.6.
The patches are rebased onto the current master. I didn't re-run them on
master, but I can do that if requested.

AI disclosure: I'm not a kernel developer. These patches were written
by an LLM. It's been a back-and-forth, where I've focused on minimising
the patches.

Kind regards,
Jan van der Lugt

Jan van der Lugt (4):
  drm/nouveau: sync channel semaphore before CPU reads on Tegra
  drm/nouveau: start GR before reporting GRAPH_UNITS
  drm/nouveau: don't wait for idle when a BO gets its first backing
  drm/nouveau: add job_timeout_ms module parameter

 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_abi16.c     | 16 ++++++++++++++--
 drivers/gpu/drm/nouveau/nouveau_bo.c        |  9 ++++++---
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nouveau_sched.c     |  6 +++++-
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 6 files changed, 45 insertions(+), 6 deletions(-)

-- 
2.50.1 (Apple Git-155)

