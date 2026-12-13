Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22B7606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 06:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HP5ECFPd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B30710E297;
	Sun, 13 Dec 2026 06:09:55 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EABA410E297
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:09:48 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-387609bc451so1953903eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797142188; x=1797746988; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i0okFtXlJ3uskVq6+Q4nx5FoVhPJMjOo0OASBRPU8VQ=;
 b=HP5ECFPdVBnFJaVTWPRHjkk9XhHF+FQku9SMJwp8IMuS1Ju7jL89PILwOW6p/F04le
 b+8n94KcbHdIwMR4K82ysvzSNyMxY8/AixF1UQ1g58e1iJz4W2IEnD2JwTwmRXrKS8ES
 F8kmmqIBuKCu5+VLmuxqs4OgoI9BhqqXRDCsjDh+mg9J2rzdiJUETOOGdiBS9bNrTGJy
 OLPyeOf9V0TfM0r9Hcr/FtZ0vJxz0UG1/4lwaPGO1wxE/BI1aVIXEaOLBDefPsom2HUT
 SE53TvYlhoSPEI417Ybg/CFzs1l9mrSY7/o/JVHmsENlISv9VEmnmUttMg7tvFzmun1L
 ZzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797142188; x=1797746988;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i0okFtXlJ3uskVq6+Q4nx5FoVhPJMjOo0OASBRPU8VQ=;
 b=goyNJKucbCTUkdqymCdaUlmRB9Ztnn6Ggvf86PGrexls66Dm7hTet4p8qjCkwIuZ1g
 K+9bGmeKI/IaLNzs2Ynffg+W+5QDbIP6fuZXOuGtG9e4KmgG2L6swhV9Lm4A+x+r4StS
 BtekcnWu6hmsYxQbm0Ni19q+POdjPui+AmoquuSEyT1GlvHXXEmJd6QlcV912Xk8JZHj
 mmMBHdFyCWOZaPnHhJx5lqg2Qk6/OcEwoAkfk4FMXiJyJ7LaSRwyIc7eq1oLIQ+XRORA
 HYBEJ4FXi6+HUXYD8cGHKk/iHDsE/gMMFcQazmHYguh5DJTaHsL0riHfoxg3qdn1znxd
 8Ouw==
X-Forwarded-Encrypted: i=1;
 AL+hErHXiMC7mX7mQTKRKpjbcM8cwfn9toYmK91eWlDbKPFYPb4CiIm5ohdQ9bwGKzoIq6O/mgthCM10GL0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE9eWLrUnyvrNGbsGQbv7S225oXwVgtm6ED44qF40hutiPs1+fR
 drr075MigMjfv5QXykTthQy2Y5EO3/6IYWm522vKVsTf1uWTgYFfq9Mj
X-Gm-Gg: AZFdTZdzcy/5dKnlF5D/nlh6V9aZpdQP3nZKkeQ+FoiRHill9kawOs1zoAx197N81SN
 3ZHg0/LEn1f/5uQrqrkrpdOlZ+yfjnH+UjQMlp2OkXm3Zi/A+jDjUgwvNrg1v8wzZTJbWgUN45O
 GnBOpmtaq9pHN78c7aiHvWG4k477dJXMyOc1QNw8Ln51LmotKgD5c9Wt3pFGJ/zs/5BOlfSaTw/
 7Lxeq5fnF4p+/mpQDftf3Dd7RUPnfnfSt0FcrlJaACjbdFfnongyAv/q/A6Fgv1fFgbl4AGCYYv
 wt7VBblMT+6vMZTvV9WHLZe7NJW17BGJW7I+pNNaBbO1I93EG18nFJbSCLc1am8VABgCm9sAN/2
 VdTFVZR3CcV2NRkse1qDVtfTC7fZ2My1Y985LQO97jXyIAeK3OajhbgCIB0GORJF79t9eeXAXSa
 rXm4qOfb+3mRuAjRxEV+wx08+hXfnXbHEIX19THK73FW6C97syMRapXNC935FWfmAmA+odNLrQd
 y+tU+ig09Epj1hqYflaGaEziEf5ycsHzR/lL9Z2ZyMtrhv7F0v1sl8cP4ZevbvEv67NDULLk5tZ
 wAYJ4AL3JiKWUrdwbKJJVcIfzkTCcPib31qFlfjsYY9Esz0qGyd6XjYdLXl/71xdJdkkYyfhhVJ
 y9i+Z+4eioLyBGLwxXnGpNJRXISHQtdGQca7cDviIKS7Oioqh3y4KizHyslROs7HfnG/GiiXI2T
 SQTcQS9GiVgCJpa1EDZWILbGJMNDOv+HxqQFvrpPEPwZKZ2r1nGJaYLD0N8oU=
X-Received: by 2002:a05:7300:8182:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-389f4c73cf8mr5044758eec.10.1797142187997; 
 Sat, 12 Dec 2026 22:09:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 22:09:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v3 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15
 dGPUs
Date: Sat, 12 Dec 2026 22:09:42 -0800
Message-ID: <20261213060944.3251741-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the S3 suspend abort reset was enabled for dGPUs, an aborted
suspend or a pm_test suspend leaves a Radeon VII (Vega 20) with a white
screen on every output and dead HDMI/DP audio. The reset undoes the
vbios init, which nothing redoes, and it clears the config space of the
HD audio function after the PCI core restored it.

Tested on a Radeon VII with 7.3.8 and

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Without the series the display is garbage and the audio controller
reads all ones; with v1 both work and the compositor keeps running.
v2 and v3 narrow both fixes to full resets and are build-tested
only, on next-20261208.

Two problems on this path remain open; I could not find their cause:

- After an abort before the noirq phase (pm_test=devices), UVD
  interrupts no longer reach the IH. Every UVD fence completes only
  through the fallback timer: the resume takes 4 s longer and VA-API
  H.264 decode of 30 frames takes 9.8 s instead of 0.13 s, until a
  reboot. UVD0 shows INT_OVERRUN in UVD_MASTINT_EN, and an amdgpu_iv
  trace has no entries from client 16. An abort after the noirq
  phase (pm_test=platform), whose noirq ASIC reset comes first,
  leaves UVD working. This happens with or without this series.

- After a pm_test=platform cycle, whose resume-time reset fails with
  "psp is not working correctly before mode1 reset!", the next
  pm_test=devices abort fails its MODE1 reset with -ETIME and the GPU
  does not resume.

soc21_common_resume() and soc24_common_resume() also reset the ASIC on
an aborted suspend without posting the card again, so they may have the
same problem. I have no hardware to check them.

The analysis, patches and messages were written with Claude Code
(Claude Opus 5.5); I reproduced and tested the fixes on hardware.

Changes in v3:
- patch 1: also skip the post on original Raven, whose
  soc15_asic_reset() skips the reset; the v2 comment said so but the
  code did not check it (review).
- patch 2: no longer skip a runtime-suspended audio function. Keep its
  runtime PM off across the reset, so that it cannot be resumed under
  the reset after a direct-complete resume, always save and restore
  its config space, and request a runtime resume afterwards when it
  was suspended, since the reset left it in D0 while the PCI core
  still records D3hot (review).
- Link to v2: https://lore.kernel.org/dri-devel/20261210042709.270006-1-rosenp@gmail.com/

Changes in v2:
- patch 1: post only after a MODE1, BACO or PCI reset, and never on an
  SR-IOV VF. A MODE2 reset keeps the post and original Raven skips the
  reset, so posting there is wrong (review).
- patch 2: save the live state of the audio function before the reset
  instead of restoring the PCI core's saved state, which may be the
  one from enumeration after an abort before the noirq phase. Only
  touch function 1 when it is the HD audio function of a display
  function 0, only on a full reset, and skip it when runtime
  suspended (review).
- Link to v1: https://lore.kernel.org/dri-devel/20261209040158.12894-1-rosenp@gmail.com/

Rosen Penev (2):
  drm/amdgpu: post the card after the S3 suspend abort reset on soc15
  drm/amdgpu: restore the HD audio function after the S3 suspend abort
    reset

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |   2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 100 ++++++++++++++++++++-
 3 files changed, 101 insertions(+), 2 deletions(-)

-- 
2.56.1

