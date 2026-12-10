Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F89606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aUY1L29
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C69F10E214;
	Thu, 10 Dec 2026 04:27:21 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D62C510EC68
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:27:15 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38747f42472so2731178eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876835; x=1797481635; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Psd04mNn5bTkIKMvsOWBeZV5/WqhG2rHcx1jy6NyBh4=;
 b=0aUY1L29L9AS/Cb4IFy6XW1704V9inOIpCi01fVdfmQrcoxHaIDj2ovs39csvoZz/Z
 nFZUGUCb0tnyoXVrcL6aaHFCg5O9GOGkFW8zennB+phtXOgeyu7XSKwnUYv8IOj8lz5F
 bLj27MJihLMqcat+nCtJeaEySLM92sbXvYYVSCkPv6VaIH7wt3VnWgTFRgMlz0roTy9L
 fOxu+7uAF0MaAb9cqS37n3+vTXCzFpvYuF9I22O6F5vRnvl5t/wMFhNU+6wiEdWKt0sw
 mDQyBJzoyopWWyczV8dqXdDnOl5yBOs9Ua/vEpBJtU49zcUTYVV3WCA9MKFHW9TtThCE
 ++9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876835; x=1797481635;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Psd04mNn5bTkIKMvsOWBeZV5/WqhG2rHcx1jy6NyBh4=;
 b=DFhMpfacMG8FSmQB2kQpL+RqTQ5pt+UFfsWmIdLBFVYF3MJFPs0JQhuwsapqILVC95
 QyJvdeoM2BT9BTLW1mrmb/VpP9SPtUhd/DCEzMe+qHoHgfBKBzYHtCOYKXQ6Q6EP03Px
 hoaBKIOQ9ffxcaQfdDW97i1DZZSjkKegGK74H4Aremq1EmjLBMJxHa6Z6cBvMmE5j5JL
 UkJF4TzE0T5XUY+8tfK5hEO+Oev14963UVNfeI0IqhXNsDEkaUCugLDU5cLg6qKGBMxm
 Stp7DCpj5yKQCKF7Bf83yj59+YFt5+WA1t6W+N9cI7d28loCQXG4ZNxWPeB8F5kTgFt8
 JIBA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGqdHdM9Wi2n8tI6PAA1pierc/IbYIfXglXKOZPG6f3ZvkssUEeK0mXeu+kCuAjpBKkTiJY1CpxJA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEq9U8PHaT9xoay8tshYVWVSfCzkOlZHWKAqo8B8HQwofXx0taj
 QOs4YDIYZ/i1N7oA5YUgoBtpwjXRw+HjKi9J5tWZ+F1wpIHP5AVohGQ9
X-Gm-Gg: AZFdTZeEog4aKUXCKttV4kru0Q+xzVwUVZlO3jd+I0dosmqRG7KUVONJ3ZLH+vxY+aY
 ChHZuK0nLSv0tgeslGa5YOKWhgZD+9oRhm+zwLXd6fz0Fd0E2PtAkFFDZz8lv8uTFPjDJR+xRko
 8L+SIMDZnaOA8TtTbJxKaIMhgV4GGjG2yViYU/jL5DkPrBDFR/3LnvWacTdc5OwDJwPsCKBwn4V
 ekeXiuL2Q7ICje6uKZTRBY5TnIqEhxtH4YghKmi4HlkXHfnbL3LlbF7WBbpRAwqtNAFIDipOJWq
 EZn1okpjCMG0VSVgn2i8c5HCkD+4y4fYbEpojMysaHOc5xmWt3odluyaqoGehbzVtamTJpmMz8Y
 mGPOwssba8WMFweV59/DCIWh2Pyl/1OnyyazCIqwnqjfUZ99ekoLLtPBR2Sv/RogzbCOuqbczig
 Bn+8wLTm2adZs6UynQoLOs2wTg2Ab2qoffVNlG0p4ntycB/jmOKSrLVgJBGKSqCt86CvIMyBK0d
 KGOG0yNFBIlmYxtXqjYxbKd4WUftMoPBzMha2S4IYlqV2t5khHa/Po6q+etIpC4uplOVs0/7Q1J
 PVHADBwwwumU6S2db6x8LO/oOIx+5BqM5Ua823k2J8I9QlKBLqh9RGLAHWjeZOYa44A5wuya3tq
 HtSXseBhVXqHaAUivRu+bpOUBiebwwWNb2M+Y0nvMkj8OcK4e4rzKHrnt6uXTnOVgXQZw+HSLS0
 gC6g==
X-Received: by 2002:a05:7301:5091:b0:386:a93c:a637 with SMTP id
 5a478bee46e88-389bc39d46amr5031619eec.34.1796876834815; 
 Wed, 09 Dec 2026 20:27:14 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389be5382fcsm13015162eec.0.2026.12.09.20.27.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 20:27:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15
 dGPUs
Date: Wed,  9 Dec 2026 20:27:07 -0800
Message-ID: <20261210042709.270006-1-rosenp@gmail.com>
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
v2 narrows both fixes to full resets and is build-tested only, on
next-20261208.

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

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 83 +++++++++++++++++++++-
 3 files changed, 84 insertions(+), 2 deletions(-)

-- 
2.56.1

