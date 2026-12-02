Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFAE606A687
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeGV9BwK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 638AA112597;
	Wed,  2 Dec 2026 22:36:23 +0000 (UTC)
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com
 [209.85.128.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C673112595
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:12 +0000 (UTC)
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b2d14968c9so132926997b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250971; x=1796855771; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=950kHuTl9YaQOepDya9g9f1mpbTKNfSorY+yzeWAukM=;
 b=JeGV9BwKiTw2Vx7htiGmHcYg80pp6kXI2pq9GPPBVLY0aNVwS8r4yD444UCCWm1BWn
 AR6pvvmWkBv3DBZlrVhtjhm9etZ4ykJ/TAawxEnHZBUxI0zPJ/RrY9UaFkdhDo/nswCt
 qi17R7pLGyonVmNcyMJLMDKIWWkdof6x7T/a3Ywkqz+1Ab1m0N92GxmZ2xh2tufP53Lo
 Q84knmQTfdBj+A+x1h2HubexEjC/HF1RpbLLxjA5DabCSw118xFpQZyaepBQ1bVOhLgI
 Ofk0x1z1Am1VJKCBvQxcrZKosu0l5A0BIlG/A5mf9HnBfr3YUvbIFfGGo9wM5OJ0tE1P
 TVZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250971; x=1796855771;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=950kHuTl9YaQOepDya9g9f1mpbTKNfSorY+yzeWAukM=;
 b=QQYMGXchiVB0B/43+3Sar6f2hNi+5QRyKgbEqE4tVTW5f6gLrUM467GYcPJi68OSx/
 PzE0Gva0Vfy9s2ur7Bc47prk2McPCgij8IiUdvTnRrNq6lKvaXXgF7g5Y0OVIfONPQoL
 1hkOd/ci+ebULQHTVDj1xFxYJjCA6NrzkSwl9IZ2W6QENCgXkTcqjNz4MNrsAP0RS97F
 6iqf8WbW4YUEak/Z+rujmXs8JkCCVGPdsfJBoe9fC+kr17pM0P7m4OMbgHlMY1n19Yna
 A8lI0MRM8LM1gXZOWTXN2wZcAK3sFT3LBjqSDpm94wb1uVERB310yPlD8++YH3PsKL8v
 nViQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2tgQ9+3qRO3gyEeCZ7mOEGnAY4zkGSxyyRkm0l6bw10nx7vBJR+1QCItXOLV/zrVfFlb84ZyOhP8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/BfHLHDOmkRAvjlQYa7DD+o8nyKU/9u1zVvvZI00tSPP4vPPvD
 3i+c4IXNe+RriECeEHN0HeYmVTqNfTUvKtoj4Vc54Y2Z3A3l2QWkVGpH
X-Gm-Gg: AZFdTZcTCDBNT+eAeLIeOc0GWf5Vr67CfA+oDiq8UyUFfy3SxoIbWv6nz2izYzPahFR
 Il+sJPnZJ3vo2mDrCdoEplVzV9Gwq2TdwHr1hT+iGESVFF+bfyn4QQosQ64PGtWWHJCU6jIx6Ps
 ejFL70Npqh+qQSkdTXgJHkaNDtXPXg1f15HPz2xxlWoT6wk4oMM5DJ36Cgrii0a2hpj+lauswP0
 EcFXwXJEWEHlqlpaTfrBrV0QFfBPM2CVnRs28Iz/hh0OlX33Fr+abKlAMaCS3QkXxgFRKCyDIce
 /al9/6a43Q8c9zrdKWeE4tljxNvNja1QfUcjioKXGCx0RHUUAY7DDnKbzYVVYTcts79CvMBPxEI
 p4GzwK6ajQuiEubpQTnuzGWyMrPERVdzUQwfGMmS3tLj6TJUin35CxGZ0cShDvMa18b7fkJrobB
 96mMsTJgWc2KSbyYi3j4ld2OAkDz/IrLwxwndSvZw2t8L7jHZWgL6oml4ICwJLEA/GhR8PpVVn2
 LUOgjj0SxoiEDOmhk4OIgtbjZiClSEN1kq/Y70eKx/WcBgQDle3KPHtdfbZeZY6ySkzA8M4uy0t
 XthGSh/wRMxMKu7ZW+p4sUULjMdF4mxYYRor0QMeNXO5K6W0b5pDn2sWXkM3TyL7LFZwOHSCUlJ
 6AembumvfnFFKVg46l3eEbdpdzjABGqOEIXsPXMlRMFXW+jaAdXHkrdj2RuYJ8Xxd63yKgGHuJb
 Rbn0UUBG4YQiuD2aWoBndjb0E8EeIWZ7DP34byrzg=
X-Received: by 2002:a05:690e:438d:b0:67d:b9c2:3d39 with SMTP id
 956f58d0204a3-67df44556ecmr9588402d50.97.1796250970769; 
 Wed, 02 Dec 2026 14:36:10 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df31fa7afsm18302013d50.1.2026.12.02.14.36.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:10 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 00/14] drm/amdgpu: capture more of the hang state in the
 devcoredump
Date: Wed, 02 Dec 2026 17:36:06 -0500
Message-Id: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OzY7DIAwGXyXyeZFwSMDkVVY9EGMaDvlZklQrV
 X330lZ72+NInvF3h11Klh2G5g5FbnnP61IBvxrgKSxXUTlWhla3FhFJhTlet1NFufFaJJ7zplJ
 0wRsmpwWhiluRlH/f0e9L5THsosYSFp5eqf8K7/OPWuTnrDOOjw9bOHiqI4YmdYnE94yuFe7sy
 EI2dUHTqDWiYyckMToDfy95ned8DA2ZvqfEiQyzRxTtvW0lVIXIhBh7b521rOHyeDwBnEWJDBE
 BAAA=
X-Change-ID: 20261118-amdgpu-devcoredump-fd7a93c870e1
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4809; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=n2QVQePMaaXA/2TjyWcouesizDFoaruQ0t5c26jSHdE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kZcvz9T6rDOIjVDT4uSoiuqUa9PPW2+sGkmg2XJ5
 Jk/S0tTOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaa1AMM/4yWf43fXZ
 +2U2/y73ViundqNkbtucjbJLCqb8W+J+JBt24wMmzTiWPtvxWeFbD70KU7T0zE75d/j+u+6v+qi
 2ulMndOFj8A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The amdgpu devcoredump often doesn't have enough in it to tell why a
job hung, and some of what it has describes the wrong moment. The IB
contents are read from the coredump worker, which runs concurrently
with recovery, so by then the process may have been killed or VRAM
lost, and a later hang or fault can replace the IP registers and the
VM fault info before the dump is formatted. Nothing in the dump shows
which part of a ring belongs to which submission, which BO an address
belongs to, or what the memory the IBs point at contained. When a dump
is dropped, nothing says so.

Patches 1 to 5 fix dumps that describe the wrong state or are missing.
An XGMI hive dumped only the requesting device, and dumped it again
after suspending it, and every device in the hive was given the hung
job. A second hang could overwrite the IP registers while the first
dump was being formatted. Resets done by a reset handler produced no
coredump. The VM fault info was read when the dump was formatted rather
than when the hang was detected.

Patch 6 adds CP_STAT to the gfx10, gfx11 and gfx12 IP dumps, and the
IB2 progress registers to the per gfx queue dumps of gfx11 and gfx12.

Patches 7 and 8 copy the IB contents before formatting, and then from
the job timeout handler itself, before soft recovery or a reset can
change them. That path is a dma_fence signaling critical section, so
everything there is trylocked, allocated with GFP_NOWAIT and read
without the slow MMIO path for CPU invisible VRAM, and at most 8 MiB is
copied there so as not to hold up recovery. What can't be copied is
retried from the worker and marked as such.

Patches 9 to 12 add the submitting thread of the hung job, the
unsignaled fences of each ring, a count of dropped dumps, and the VM
mappings of the hung job.

Patch 13 adds AMDGPU_VM_PAGE_DUMP, a mapping flag with which userspace
asks for the contents of a mapping to be included in the coredump,
subject to size limits. The RADV side is
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47015.

Patch 14 bumps the coredump version, since the format has changed.

This series depends on "drm/amdgpu: fix IB content read in the
devcoredump" from the "drm/amdgpu: devcoredump and reset fixes"
series, and not on the other patches there.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (14):
      drm/amdgpu: dump the IP state of each device in an XGMI hive
      drm/amdgpu: only give the hung job to its own device's coredump
      drm/amdgpu: don't overwrite the IP state while a coredump is formatted
      drm/amdgpu: take a coredump before resets done by a reset handler
      drm/amdgpu: copy the VM fault info when the hang is detected
      drm/amdgpu/gfx10-12: dump CP_STAT and the IB2 state of each gfx queue
      drm/amdgpu: copy the IB contents before formatting the devcoredump
      drm/amdgpu: copy the IB contents when the hang is detected
      drm/amdgpu: record the submitting thread of the hung job in the coredump
      drm/amdgpu: dump the unsignaled fences of each ring in the coredump
      drm/amdgpu: report dropped devcoredumps
      drm/amdgpu: list the VM mappings of the hung job in the coredump
      drm/amdgpu: add AMDGPU_VM_PAGE_DUMP to include BOs in the coredump
      drm/amdgpu: bump the devcoredump version

 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c           |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 980 ++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  74 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  31 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c          |   3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c           |   9 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h          |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c        |  40 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h        |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  57 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |   5 +
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c           |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |   5 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c           |   5 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c           |   1 +
 include/uapi/drm/amdgpu_drm.h                    |   6 +
 19 files changed, 1096 insertions(+), 155 deletions(-)
---
base-commit: 83558fcf83cc911e09962ea17c883add596766c0
change-id: 20261118-amdgpu-devcoredump-fd7a93c870e1
prerequisite-patch-id: f4f8e95c172ec46bce86f4a08b00117c7e8edd73

Best regards,
--  
Matt Turner <mattst88@gmail.com>

