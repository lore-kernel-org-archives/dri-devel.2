Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D0606A322
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=WQwlsRiY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD53910E1B3;
	Fri, 25 Dec 2026 11:09:04 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA1AF10E1B3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 11:08:58 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce1b586179dso1898597a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798196938; x=1798801738; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
 b=WQwlsRiYezkEEkb/c5t98iLbGYmBDqRFQBo/4SHjGCTcX/ssKFS+GdNBxTh5nmrL6b
 mcay4yLI+jx1c8WFi3DRZibu918ioJ6fBdDQ9hPWYx8ONGab/dqJDGwXcxR9eUMDGAy8
 hp0GEXiZ+HSY7ZI4EtQsTnoDIzlw3OF99SbKMFYfEu+GIHIh8fDlQIOArDfc6PHq5CM9
 MS3HiMQee8nCj6vnH4mpSMIpNx40EEo4+Ljo7aQcUGwl+c01B2ZBEfkuUxg8o/6q6eMQ
 MYbbyWIMd32MUtgQS+JWURfrMXTc/mk9bWA/ma1xV11HYldH6h2vUzxxrgnimhVbi8DN
 wcyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798196938; x=1798801738;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
 b=cLDrdGHuvAwWe4YiwEKua72//G2l9kru+o0zCb9JwtfZu26qrc5hJ8v7gkqgH1nksW
 8uQWSeTL5/o3kxpTRE1bDy9MifBlyfujhWCJftPpDs0amHZjnd87gMkhlLzYFcOmP0jr
 6NL1BrAv465wkPXXLk15/fnfGewpGjM5y6e6dryCJqpO7q4ez4tQI5BnUDpej1tHAEbW
 MIl3KnDiEPayMQfVsPMYrGxg5BySBtHaq9/IqSZ6kPoa+6e6e11nO/zejsgMOgB8GyvJ
 YC9cXWlfAk4xsTPUJRZFJpOlCIeCW+b4/IVPOWeW1uJO8dKZvKID4ceBPwnIaMgNeyar
 1cbw==
X-Forwarded-Encrypted: i=1;
 AL+hErEViy7B7SY+iHC7O7aAsnh4pbktIFWDki6sHf19sn3U4vy7oknvpMsrsLpBcRyggiw2eObuIwbJW4o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHsmbQ9SkZ2Ok+jM6j608VeQ/Z9uykFV8BVbj1x4BwrDIYUQpGw
 9hhyX6CbkjR5axYUdpqCY2JVtLT1hjAysAo1uNaWhHy+XqISoE0tPCGxAVLLSGN//2w=
X-Gm-Gg: AZFdTZfMlxqCyvul1+mpb/x8qcq3hOsz4xiZZ+yVMDsCJkpbA6W4RylpKuF8r10gEXw
 GGseSg75d7baUsKPMjICjTn1KiOooUG44hy6eSn/WOdPcz9y3PyXBySrzgebEx1wdQ3wBfUyPjN
 8d6PYvCQWRgOVLw4iWlvD9Af6E4hgSInuj8rGZwijOLEGAplgYqfPn5xTAxfXo05gAC2eEIpuxm
 /KGbt2+CArUXBlQ17VallOAocOpw/vH7XrbeM3DbBz0JjiXp0BPq34a26mP6hcEGbqAKY5xWer4
 YvOKyOJCZEdGzugNmGhdI6A2pIkR1+AUoPPnYnXnzXjHReY2jhpJCA7SsC287iojqEcRIMnkuVv
 v84ka6yLEaetICufSe6YhQFpcVvifioB6C4svHKNL7J21EzjAYyYRu0pTAA7IWMqUW00/FU8MrD
 eC1jZ+caN2j4thC4aqG163twc4SmFys8RPSPaZsn8LbTtrJkXOhYVjrikOJpBp6/XjgDB2l5SCi
 XbXX0Z2kmfYwz924Mk6LZLgjyoAL3Jlj9OJ93dM2f1YykEJZDPiky7njFjWXTgq0MDgvpjI/ntF
 7DHDoGxFlfC7Quaza8TrpR4wd8YwQlEmORX4yvaLTLpVa7MRrPuU9qOszktyqtzrk0KqfZAL3P8
 01XOG+Sft/v6pDdXodg43Su+4OdRSiotOSb6Lx5MCLgC8G5+1zw==
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id
 98e67ed59e1d1-3bbbaead447mr6999841a91.4.1798196937929; 
 Fri, 25 Dec 2026 03:08:57 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au.
 [112.213.188.224]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.08.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 03:08:57 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Tim Huang <tim.huang@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] drm/amdgpu: Reset the GPU at hibernation freeze without
 ACPI
Date: Fri, 25 Dec 2026 22:08:45 +1100
Message-ID: <20261225110847.37243-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a kernel without CONFIG_ACPI the reset that amdgpu_pmops_freeze()
does after suspending the device never happens: it is decided by a
function in amdgpu_acpi.c whose non-ACPI stub returns false. On the one
machine I have, a POWER9 with a Radeon RX 6600 XT, the driver's restore
callback then fails in SMU resume and the device drops off the bus.

Patch 1 makes amdgpu_pmops_suspend_noirq() skip the reset for a device
that amdgpu_pmops_suspend() did not suspend. With ACPI that changes one
case, described in the patch, which I found by reading the code and
could not test. Patch 2 needs it and must not be applied without it.

Patch 2 moves the reset decision out of amdgpu_acpi.c so it applies
without ACPI too. With CONFIG_ACPI it changes nothing.

Out of scope here: on a kernel without CONFIG_ACPI the device is not
suspended at all for system suspend, because the stubs of
amdgpu_acpi_is_s3_active() and amdgpu_acpi_is_s0ix_active() both return
false. The series neither fixes nor depends on that.

These are the two amdgpu patches mentioned in
https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au

Tested for hibernation only, on one machine: a Raptor Blackbird (POWER9,
PowerNV) with a Radeon RX 6600 XT, v7.4 plus work-in-progress patches
that add hibernation to PowerNV. The unpatched driver was only run
through a pm_test "devices" cycle, which failed; details are in patch 2.
I could not test a machine with ACPI, system suspend, or an APU.

The patches are against v7.4.

Trung Lê (2):
  drm/amdgpu: Skip the noirq reset when the device was not suspended
  drm/amdgpu: Make the freeze-time reset decision independent of ACPI

 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c | 27 -----------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  | 37 ++++++++++++++++++++++--
 3 files changed, 35 insertions(+), 31 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

