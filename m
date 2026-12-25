Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D098E606A68E
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=hao/Lopr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425DE10E4E3;
	Fri, 25 Dec 2026 11:09:13 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E83CD10E4E3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 11:09:06 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3bba3c1e0ccso1296398a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798196946; x=1798801746; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NXQCGmEj9tUDYP27BgfWBzK7eKTTtV46oweoasRD3ds=;
 b=hao/Loprp6/dJJUSFyrfxWgIbo2pLcqxf4P1AHTxOe7nT9FVQ2+oN1cIYtyjXoX52O
 lJ8H7IdstFip1NaeMztoi1CLkyfIdAw3iO96MSQbN2efoRqGZfbraXGCQWbDocu2IP8u
 AXr7FkCHRG91BAqn3xGgM3OJc1VzB10eEoCQFlBTmYKJjQTb1azPf79xOfzTMzyCiifJ
 XOATwKie8yT5VzZkWvzUA8QqKXNp0ZI5Gu/VJX6U1M2rhtvRcXVu8LepBQ2qEU2/YFtl
 VpNGKimMGYOAFjYFjrhp34v+4UIPpy6YNnQIjo5HGvaAYh60/W9IxpSk2KCrpDsDZGi0
 IXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798196946; x=1798801746;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NXQCGmEj9tUDYP27BgfWBzK7eKTTtV46oweoasRD3ds=;
 b=QwJ4FWiiZrPCUcYb7XuiqVLJ2Oer8ImGTcEeQBy9WbunJkpHkpPqWNTwASTVh+9v61
 +Nxwg/5qPcugmiIf4O2h9cD5xQJGV80N39JR0Fg58E4cFdaRuNpRo8uw5gJveN16p8Ox
 40b6lWmMJtu7EnppFx0osdAz0Eol07y1r4S7OaRBuliymjvhmAEM+CfvdqtOA2LY0Ca4
 dnAR/C0Widm3CHZ9SjRL1WHrvy/HynNabKm0MF9vxm5iPsJ+a+sOtXV7f9b4xLLXXxgf
 cP4tAt/9+O2RB/FDpSQgyFkvYiH6gUbVtRCQBu0j4IzVZLa0JoGOBOiGE2ZAOENh08Zk
 lxxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLW0dBMCol8dBc0C3aYKJH5HWvR/9QLZqEwwrhtuBkpqo4yuok1DzmLgbGTgydAz5Z1AzsdmI7S7E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnC3eqbBW/zsgAHxxDoLTC13BXDrcb3XvTdZPYlJMTUaXWf5Vj
 SxwvJDL71atQCFqrT9HwhJVnoSFDmXwl0SAi/RYJZ9X6ihRHjFo/86teqE5wJpEWdHw=
X-Gm-Gg: AZFdTZd9X7Gbq4HYBfZwLjOdZSM7ion0ho+ggzPG37fqdGtqHmCf8sGM0B+n1cJEETK
 UfNMeyWTyHyMVEwCaPhiAL/MF+ANDB59uaB9iajMIFYjLyzsHYO5UnVSiS7o0nBsTj8gIUOuDzf
 9crP+jfQV/LVS6Oj4RKnVLo8GrZ8AsxGn9gXRnsJXDhxyiWi45rV13UA/zBgEsMxFTOE0ZP3shd
 68L18QgjpeXeVgeUlGwuKFw5GCNoLZSj/ZWLE3kYCkra2ouezU9u6WikJWw2Nf0dtcOVKNS9MAE
 KLo2s4RKnC3KkQ+p3+zvUr4hZMXjKVR3KyZQ9ewgEKCyTmUHueD0972tjJ6vTbyz4DbKx9gLAmE
 n/05RM/la9egOCegREEWMnMpBqH9UXl4T6qmQ5hS/fPuAzItlV4nA8AOhjVYpVeNYk9dm8naWvS
 EyUCLNzDy6HSpWnbT2hvlfjJ0si+8lJlZZywDWZ4g6x9hBRcSoPseKae04zJ0c2KpT7o6b9F//S
 livRAB1OJrZ2MVENnu0OWJ6znPhjQ/spfRMRW6s55bWaEjHgNafaPSWd51CAiYr7dNA3+8LYymg
 Pfy2CgJWYtnuWeOgUd4+ER+2w0SlRkKjqoJBnJac1B4S047B5lNxnry6AfIC9P3IhKqnjjJaplQ
 0aQLcK9/exFx5HIcCvuCv45bIndkqkvp2F+ucREkaZFwx1e54/w==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id
 98e67ed59e1d1-3bbf479e3d6mr7772041a91.8.1798196946374; 
 Fri, 25 Dec 2026 03:09:06 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au.
 [112.213.188.224]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.09.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 03:09:05 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Tim Huang <tim.huang@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] drm/amdgpu: Skip the noirq reset when the device was not
 suspended
Date: Fri, 25 Dec 2026 22:08:46 +1100
Message-ID: <20261225110847.37243-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225110847.37243-1-8@tle.id.au>
References: <20261225110847.37243-1-8@tle.id.au>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_pmops_suspend() returns without suspending the device when
neither s0ix nor S3 is active, and amdgpu_pmops_resume() returns without
resuming it in the same case. amdgpu_pmops_suspend_noirq() has no such
check: it resets the device whenever amdgpu_acpi_should_gpu_reset()
returns true.

The two disagree for an APU without IMU when the suspend target
is PM_SUSPEND_STANDBY:

 - amdgpu_acpi_is_s3_active() is false, the target is not PM_SUSPEND_MEM
 - amdgpu_acpi_is_s0ix_active() is false, the target is not
   PM_SUSPEND_TO_IDLE
 - amdgpu_acpi_should_gpu_reset() is true, the target is not
   PM_SUSPEND_TO_IDLE

so the device is reset while it is running and is not resumed afterwards.

Return early from amdgpu_pmops_suspend_noirq() when the device was not
suspended. In every other case where amdgpu_acpi_should_gpu_reset()
returns true, amdgpu_pmops_suspend() has set in_s3, so nothing else
changes.

This was found by reading the code. It is compile tested only: I have no
machine that can enter that state. The check is also needed before the
reset decision can be used on kernels without CONFIG_ACPI, where neither
flag is ever set.

Fixes: 980d5baeb25c ("drm/amdgpu: allow more APUs to do mode2 reset when go to S4")
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5bd34ee2717b..5e64119ac739 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2723,6 +2723,13 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	/*
+	 * amdgpu_pmops_suspend() did not suspend the device in this case and
+	 * amdgpu_pmops_resume() will not resume it, so do not reset it either.
+	 */
+	if (!adev->in_s0ix && !adev->in_s3)
+		return 0;
+
 	if (amdgpu_acpi_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
-- 
2.98.0

