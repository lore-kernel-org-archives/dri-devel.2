Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1DB606A336
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwZ1RmaA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E99B910F141;
	Wed, 23 Dec 2026 08:48:44 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FD8A10E5C8
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:55:39 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso863907f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797976537; x=1798581337; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
 b=UwZ1RmaAQ5JHc9H5lab1AcgG2H1gBLapN7E8xOqHNHtwjjfUK3pYKhps5FPiYKAdAq
 KqZSmurBZpugO3N/7EEXL06oBZP2dDNV2QCki7bafb6g1I7JpvjZLpRrtKJIEW1Q1Wq8
 k4eYF1rE3ihbMceJ56HQSrqCr3G+uvAHGACGll2pwgTBGgjP7T249I6n181v+K0vCgAr
 JWFiVDl2dEmwHQC00Fp8x+nNsEXxO26sGqD9+2feUK6rdPlM5viWsGNDeT8NsPWYYR07
 H20+tNWozcunO5x0dwwYg4lCVD2oHWAUSlrAMIFbm7BCvAdFCBctsPpLEYmaPQuYaU4+
 rOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976537; x=1798581337;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
 b=f9wjbft47uRwjeXSMp63512r78AzKhXX5TcEL8hFO+tkU/yDeHtKnBNjxDlwZYdFM8
 odqX/9l6Cn89Y7wsMIfvXOvoSov3VhxuN7vj8dzNXxi5qrAujX2i9rjMotJQjIMVOh2r
 K7q5KH2QHZLydjhUm8lNoJlbvPC3w9iYu/QHHHYFXMrzNPSyzF7HyCL82wik4Jg7dnuq
 C9Kh/Y77OumA0dlH/6QQIrlZGxeUpDRa2p0WqEwOVLRAR/3iMs2n2uV3DA5GYqlL/UDd
 nNT1Uth7vF1wxE0yX2rZFipNT6srZmPMlKYKuyb0qwCpAPYQ8XrSKtRXl3BEyhZjXtzX
 Udgw==
X-Forwarded-Encrypted: i=1;
 AL+hErHAxAdJhLaNhbDMiDveV5sgnZI2JHvRGDkto4zKTgUzydSpLrMZ22PXCXPj9aDKzo4D51P+UNbe9Vw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHtgwH4Ndl/jvVvtk/b4WVJN7QNENzOEcj1PPCsypEtDOQusYUO
 lps39shIrJ/p32QJQo+GbnNnXMnZDShHZQAtWIZm3KmxJ1LqgS33oe8=
X-Gm-Gg: AZFdTZePvRmkspqjk+ZbEAK/oXqQIKeiSru71nG17OlEPGUf0ua3m5kJfGrF5AWJOos
 SgCcIBhjQd5jzshx7/D5vd/g87nsnzchk6BKgwaaYAYMoKc9XouEex8eic5exL0KXMSu85X80w0
 1jS/YBEqFIar2njsV0omd4L0r+uBgIIPM6zsFRpwA3Yy/L2cab3PK3TwHUOYjyQPENNAKPHiup1
 /889YlAuflQfOC+YkjJd6lIimS2UHFia9S/TQjLxoT143HzbGCHYprNv0n+fJUS85P377yZIbQx
 f1KvwfFg3RmZY5u7US2E8t4JJeibajTCPvH+vkq5jIjnp6WGRqwvuXcyhbS1Vfds+gOd8Of87Ic
 pPjMw2XRPSDJ25psKMl0Qn6A9JoVfsG1T8uK3rKl8NkLQLvH3VtYgllXxXm468CNzBKnSyOb2wk
 ge6BSaGzichzzUUKDlhDlirCuVivLj/pKPXiCBRljW9pZPs/y2z1mCihZwd8l2/qQOpb7LjqyMZ
 qXFKx1QOSUBtnqoJQFn/YooKOiyj/6+DAXn323nvi43yaw29Yvf+gsPq1ZRLVr1CLNNI+NTsmTV
 TDoPbPP3pF7fmT7hVDyEm1hicvaRGXxuhTUg/RNzpEAsxEbatmqfZsv3TwctsR7rUW6yxHk8SEg
 ohbzJiaZQX3MbHjyVel6u0BL+nUlZYNPSOY9uT76W/c2O9JdiwZqcnHOrQsWYuseihijRXpE3pX
 q2tyh6Ji97U3WOUIYPHRVvaQwm6qSN7Kw=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id
 ffacd0b85a97d-4f00dbfd842mr6776464f8f.18.1797976536979; 
 Tue, 22 Dec 2026 13:55:36 -0800 (PST)
Received: from sulf.tail786eaf.ts.net
 ([2a02:2455:84a1:4000:beb0:f7f8:dfbd:609e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm5189479f8f.55.2026.12.22.13.55.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:55:36 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lukas Wunner <lukas@wunner.de>,
 Theo Andersen Carton <andersen.theo@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: skip the suspend state guard for a
 switcheroo-parked GPU
Date: Tue, 22 Dec 2026 22:55:29 +0100
Message-ID: <20261222215532.1231420-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_pmops_suspend() refuses a suspend into another state than the
previous one. Since commit e6d737e50a16 ("drm/amd: Apply the suspend
state guard to dGPUs") it does so for every dGPU, also for one that
vga_switcheroo has powered off. On a MacBookPro14,3, with the Radeon Pro
560 switched off through apple-gmux and the panel on the Intel GPU, S3
fails after an s2idle in the same boot:

  amdgpu 0000:01:00.0: [drm] *ERROR* Unsupported suspend state 3
  amdgpu 0000:01:00.0: PM: pci_pm_suspend(): amdgpu_pmops_suspend [amdgpu] returns -22
  PM: Some devices failed to suspend, or early wake event detected

The guard is for a GPU whose S3 attempt failed: it does not come back
from an s2idle that follows. A parked GPU is neither suspended nor
resumed: amdgpu_device_prepare(), amdgpu_device_suspend() and
amdgpu_device_resume() return early on DRM_SWITCH_POWER_OFF, and so does
amdgpu_pmops_suspend_noirq() since commit eadb85cca111 ("drm/amdgpu:
skip the noirq suspend reset for a switcheroo-parked GPU").

Return early in amdgpu_pmops_suspend() too, before the guard. in_s0ix
and in_s3 stay clear, so amdgpu_pmops_resume() returns early as well.
last_suspend_state keeps its value: a GPU that is switched on again is
still guarded by the state it was last suspended for.

Tested on the MacBookPro14,3 with CachyOS's 7.4.0 and the Radeon
switched off: s2idle, S3, s2idle and S3 in one boot, all suspended and
resumed. Without the change the S3 after the first s2idle failed as
above.

Fixes: e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
amdgpu_pmops_freeze() has the same gap: with the GPU switched off, its
reset fails with -EINVAL and the hibernation is aborted (seen on 7.3).
That is not part of this patch, I have not tested a fix for it yet.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..30d253caa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2665,6 +2665,13 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+	/*
+	 * A GPU parked by vga_switcheroo is not suspended at all, so the
+	 * state guard below must not refuse the system suspend for it.
+	 */
+	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
 	 * Don't allow going deep first time followed by s2idle the next time.

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
