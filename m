Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BC0606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7Qecyzp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E05E10EA08;
	Wed,  2 Dec 2026 12:50:26 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A68AD10EA08
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:50:20 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so124085885e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 04:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796215819; x=1796820619; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=74MWq3jaEGLMP+j55Mh6G4iNAcLJgauclBFiMNIyKQ0=;
 b=S7QecyzpO7Xa+04WaaSObUilv26L61XzucwHM3UaJIAESD/W5exT8+/q2K1luMsqFh
 kUXKBx2OHp2mFcxO9HRKksCG813hELlk+n7cme7Y05JRXpP5deSY3B1nFIvqjXTm7a0N
 iFoo7pE+eUetwVme2lbxNquoAvCS31cbR87eIZWkq8TuFurrY1vhIR6E4c2wcWB/Hz4z
 jdw96YIB/fWglltzQDwAjJRHqyvxbXttdFiIrmCEuqf5H667kpocHK5zk2eG6f7BSDde
 +VtDJWCj6Dq8bYADA3zq+jzAMuHGLmeIqbegFagoo/Q0mTRcir/s2SVSEhZ9uj/2M91Q
 RpPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796215819; x=1796820619;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=74MWq3jaEGLMP+j55Mh6G4iNAcLJgauclBFiMNIyKQ0=;
 b=Fy/LDtYE7APMSvmNyBJfkmyQ43QJcuyr27DMIJXF6R/6htpDU7nboIDTkVNHXDU/xK
 g/acupmx6zJ8NhhfhYv13XWFhfu2dyzDp95XQFv52VP8OUwZ6zS4dWSzZ3FQUD6b3Pot
 qgSNjsrO+BtCsPclGBq4pnTHItLoI/Gwd2fEI2edSzvI8ut7JrFGFLab6giUgDqlgtP6
 YBN93TnOGMj/eLsxlTw2mre1a0XNxLWXZD/A40hzJrrq8/lBTvTxWjZ0Oy+6oTfir1JB
 Yy+ADSO1ifdM6E3bX7YOo5AYL+aC0JSnmnVtfUSrQGH29T+vrp4MnS5CEiGuZW/OiCDj
 Z6HQ==
X-Gm-Message-State: APuU4Z8G9o1bYoPRPSccUhlsaM0ERgGVeYvjOG8HOQxT+AwhfPP32LHI
 8w87R69E2baczAH8Z6uUSRCkxHNmdJyJ35OiH87uekw4Kprxf1XPZrsZ
X-Gm-Gg: AZFdTZeOGOf6EiIy5aixojsO1YkpAdyzt6XUDUJvk3+vp/dklW4rwyZoDtweQ2CCRNI
 xYhzDMzBtpUiWmBsJygeM/Z7ONMsc8Bt38e5brtWP97614Fp3WC7xvC4w06F5t0MnqC2SU3DTjA
 AAhll58ObmL5vu6GXpyD/wHrMdwEKpiPpbG9wLNksC6MaQ80NMQdCFMsQNb57HrOaWgcDqgr7R9
 PDYIGON+ASqWvU2QX2cqBKkmTzZ5bI+39Z9dcAqrnvos0FOCQd6CksxuZ3qIOWTSNiHef1roDuA
 /dvIl3K8v+qNeVSws0/T0IuuxykVeNpO5GsqdJnugPz8bqhWKnXWHAQVQIMrYnBzqjmsn5d2tGs
 k6EM4le5+j4T5wi0ENeFXBgF8t03kH/qp0sp0ic/jVCjjGDQlIMJLyp5H4kgGptvyYUbyLEfW1d
 oI9Wvjs7bmiK/fuJkKrSG3CIVidjQSoqbfolEVJlafJ4DVI3f2nPCB2e+jJStVNWZIlVxlK/Y8B
 j8NzI5j3dttPdG+TEPbkhmhkCIUqYI4PGTiqDbIZJtttH3CMD+mV7R3MdRJkA56/+mqqUzuLknp
 xBUJkGpoHmGV0PGL9MWnKzEvKFh0FAAIlhquPA==
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id
 5b1f17b1804b1-4bb8894283emr798764795e9.35.1796215818764; 
 Wed, 02 Dec 2026 04:50:18 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm53198070f8f.54.2026.12.02.04.50.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:50:18 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 13:49:52 +0100
Subject: [PATCH v2 1/2] drm/ci: re-enable the vkms cursor CRC tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-vkms-cursor-ci-v2-1-210aae7dd3d7@gmail.com>
References: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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

The skip was added after a panic in compose_active_planes(). 62 of the
63 subtests pass in vng on 7.4.0-rc2 and on a cloud runner; all 63 pass
on a real machine: 55 SUCCESS, 8 SKIP, no FAIL, including cursor-suspend
and cursor-dpms. cursor-suspend keeps a skip for runners without
suspend/resume.

Drop the skip, the three expected failures and the panic blocks.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   3 -
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 678 +-------------------------
 2 files changed, 2 insertions(+), 679 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..83346e60e211 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -1,6 +1,3 @@
-kms_cursor_crc@cursor-rapid-movement-256x85,Fail
-kms_cursor_crc@cursor-rapid-movement-32x10,Fail
-kms_cursor_crc@cursor-rapid-movement-64x64,Fail
 kms_cursor_legacy@basic-flip-before-cursor-atomic,Fail
 kms_cursor_legacy@basic-flip-before-cursor-legacy,Fail
 kms_cursor_legacy@cursor-vs-flip-atomic,Fail
diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
index afcc09d1683d..c9cb9428952a 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
@@ -2,160 +2,10 @@
 kms_invalid_mode@int-max-clock
 kms_invalid_mode@overflow-vrefresh
 
-# kernel panic seen with kms_cursor_crc tests
-kms_cursor_crc.*
-# kms_cursor_crc@cursor-rapid-movement-32x10
-# Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 0 PID: 2635 Comm: kworker/u8:13 Not tainted 6.9.0-rc7-g40935263a1fd #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1c7/0x4e0 [vkms]
-# Code: c9 0f 84 6a 01 00 00 8b 42 30 2b 42 28 41 39 c5 0f 8c 6f 01 00 00 49 83 c7 01 49 39 df 74 3b 4b 8b 34 fc 48 8b 96 48 01 00 00 <8b> 42 78 89 c1 83 e1 0a a8 20 74 b1 45 89 f5 41 f7 d5 44 03 6a 34
-# RSP: 0018:ffffbb4700c17d58 EFLAGS: 00010246
-# RAX: 0000000000000400 RBX: 0000000000000002 RCX: 0000000000000002
-# RDX: 0000000000000000 RSI: ffffa2ad0788c000 RDI: 00000000fff479a8
-# RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffffa2ad0bb14000 R11: 0000000000000000 R12: ffffa2ad03e21700
-# R13: 0000000000000003 R14: 0000000000000004 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffffa2ad2bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 0000000000000078 CR3: 000000010bd30000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x490
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1c7/0x4e0 [vkms]
-#  ? compose_active_planes+0x2a3/0x4e0 [vkms]
-#  ? srso_return_thunk+0x5/0x5f
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x1f4/0x6b0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x350
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 0000000000000078
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1c7/0x4e0 [vkms]
-# Code: c9 0f 84 6a 01 00 00 8b 42 30 2b 42 28 41 39 c5 0f 8c 6f 01 00 00 49 83 c7 01 49 39 df 74 3b 4b 8b 34 fc 48 8b 96 48 01 00 00 <8b> 42 78 89 c1 83 e1 0a a8 20 74 b1 45 89 f5 41 f7 d5 44 03 6a 34
-# RSP: 0018:ffffbb4700c17d58 EFLAGS: 00010246
-# RAX: 0000000000000400 RBX: 0000000000000002 RCX: 0000000000000002
-# RDX: 0000000000000000 RSI: ffffa2ad0788c000 RDI: 00000000fff479a8
-# RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffffa2ad0bb14000 R11: 0000000000000000 R12: ffffa2ad03e21700
-# R13: 0000000000000003 R14: 0000000000000004 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffffa2ad2bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
+kms_cursor_crc@cursor-suspend
+
 
-#kms_cursor_crc@cursor-rapid-movement-256x85
-# [drm:drm_crtc_add_crc_entry] *ERROR* Overflow of CRC buffer, userspace reads too slow.
-# Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 PID: 10 Comm: kworker/u8:0 Not tainted 6.9.0-rc7-g646381cde463 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1c7/0x4e0 [vkms]
-# Code: c9 0f 84 6a 01 00 00 8b 42 30 2b 42 28 41 39 c5 0f 8c 6f 01 00 00 49 83 c7 01 49 39 df 74 3b 4b 8b 34 fc 48 8b 96 48 01 00 00 <8b> 42 78 89 c1 83 e1 0a a8 20 74 b1 45 89 f5 41 f7 d5 44 03 6a 34
-# RSP: 0018:ffffa7e980057d58 EFLAGS: 00010246
-# RAX: 0000000000000400 RBX: 0000000000000002 RCX: 0000000000000002
-# RDX: 0000000000000000 RSI: ffff977987aa5c00 RDI: 000000001b43a85f
-# RBP: 0000000000000001 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff977981bf0000 R11: 0000000000000000 R12: ffff977989622590
-# R13: 0000000000000000 R14: 0000000000000001 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffff9779abd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 0000000000000078 CR3: 0000000109b38000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x490
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1c7/0x4e0 [vkms]
-#  ? compose_active_planes+0x2a3/0x4e0 [vkms]
-#  ? srso_return_thunk+0x5/0x5f
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x1f4/0x6b0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x350
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 0000000000000078
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1c7/0x4e0 [vkms]
-# Code: c9 0f 84 6a 01 00 00 8b 42 30 2b 42 28 41 39 c5 0f 8c 6f 01 00 00 49 83 c7 01 49 39 df 74 3b 4b 8b 34 fc 48 8b 96 48 01 00 00 <8b> 42 78 89 c1 83 e1 0a a8 20 74 b1 45 89 f5 41 f7 d5 44 03 6a 34
-# RSP: 0018:ffffa7e980057d58 EFLAGS: 00010246
-# RAX: 0000000000000400 RBX: 0000000000000002 RCX: 0000000000000002
-# RDX: 0000000000000000 RSI: ffff977987aa5c00 RDI: 000000001b43a85f
-# RBP: 0000000000000001 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff977981bf0000 R11: 0000000000000000 R12: ffff977989622590
-# R13: 0000000000000000 R14: 0000000000000001 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffff9779abd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 0000000000000078 CR3: 0000000109b38000 CR4: 0000000000350ef0
 
-#kms_cursor_crc@cursor-onscreen-256x256
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 PID: 1913 Comm: kworker/u8:6 Not tainted 6.10.0-rc5-g8a28e73ebead #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x344/0x4e0 [vkms]
-# Code: 6a 34 0f 8e 91 fe ff ff 44 89 ea 48 8d 7c 24 48 e8 71 f0 ff ff 4b 8b 04 fc 48 8b 4c 24 50 48 8b 7c 24 40 48 8b 80 48 01 00 00 <48> 63 70 18 8b 40 20 48 89 f2 48 c1 e6 03 29 d0 48 8b 54 24 48 48
-# RSP: 0018:ffffb477409fbd58 EFLAGS: 00010282
-# RAX: 0000000000000000 RBX: 0000000000000002 RCX: ffff8b124a242000
-# RDX: 00000000000000ff RSI: ffff8b124a243ff8 RDI: ffff8b124a244000
-# RBP: 0000000000000002 R08: 0000000000000000 R09: 00000000000003ff
-# R10: ffff8b124a244000 R11: 0000000000000000 R12: ffff8b1249282f30
-# R13: 0000000000000002 R14: 0000000000000002 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffff8b126bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 0000000000000018 CR3: 0000000107a86000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x344/0x4e0 [vkms]
-#  ? compose_active_planes+0x32f/0x4e0 [vkms]
-#  ? srso_return_thunk+0x5/0x5f
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x350
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 0000000000000018
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x344/0x4e0 [vkms]
-# Code: 6a 34 0f 8e 91 fe ff ff 44 89 ea 48 8d 7c 24 48 e8 71 f0 ff ff 4b 8b 04 fc 48 8b 4c 24 50 48 8b 7c 24 40 48 8b 80 48 01 00 00 <48> 63 70 18 8b 40 20 48 89 f2 48 c1 e6 03 29 d0 48 8b 54 24 48 48
-# RSP: 0018:ffffb477409fbd58 EFLAGS: 00010282
-# RAX: 0000000000000000 RBX: 0000000000000002 RCX: ffff8b124a242000
-# RDX: 00000000000000ff RSI: ffff8b124a243ff8 RDI: ffff8b124a244000
-# RBP: 0000000000000002 R08: 0000000000000000 R09: 00000000000003ff
-# R10: ffff8b124a244000 R11: 0000000000000000 R12: ffff8b1249282f30
-# R13: 0000000000000002 R14: 0000000000000002 R15: 0000000000000000
-# FS:  0000000000000000(0000) GS:ffff8b126bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 0000000000000018 CR3: 0000000107a86000 CR4: 0000000000350ef0
 
 kms_cursor_edge_walk@128x128-right-edge
 # Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
@@ -260,534 +110,10 @@ kms_cursor_edge_walk@128x128-left-edge
 # CR2: 0000000000000018 CR3: 0000000101710000 CR4: 0000000000350ef0
 # vkms_vblank_simulate: vblank timer overrun
 
-# DEBUG - Begin test kms_cursor_crc@cursor-rapid-movement-64x64
-# ------------[ cut here ]------------
-# WARNING: CPU: 1 PID: 1250 at drivers/gpu/drm/vkms/vkms_crtc.c:139 vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Modules linked in: vkms
-# CPU: 1 UID: 0 PID: 1250 Comm: kms_cursor_crc Not tainted 6.13.0-rc2-ge95c88d68ac3 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# RIP: 0010:vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Code: f7 48 89 f3 e8 d0 bf ee ec 48 8b 83 50 01 00 00 a8 01 75 15 48 8b bb a0 01 00 00 e8 59 05 95 ec 48 89 df 5b e9 50 05 95 ec 90 <0f> 0b 90 eb e5 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90
-# RSP: 0018:ffff9fb640aafb08 EFLAGS: 00010202
-# RAX: ffff8e7240859e05 RBX: ffff8e7241cd6400 RCX: ffffffffae496b65
-# RDX: ffffffffad2d1f80 RSI: 0000000000000000 RDI: 0000000000000000
-# RBP: 0000000000000000 R08: 0000000000000034 R09: 0000000000000002
-# R10: 0000000047dd15a5 R11: 00000000547dd15a R12: ffff8e72590cc000
-# R13: 0000000000000000 R14: 00000000ffffffff R15: 0000000000000000
-# FS:  00007f0942ad56c0(0000) GS:ffff8e726bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 00007f0942ad0008 CR3: 0000000118d1e000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __warn+0x8c/0x190
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? report_bug+0x164/0x190
-#  ? handle_bug+0x54/0x90
-#  ? exc_invalid_op+0x17/0x70
-#  ? asm_exc_invalid_op+0x1a/0x20
-#  ? __pfx_drm_property_free_blob+0x10/0x10
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? vkms_atomic_crtc_destroy_state+0x10/0x40 [vkms]
-#  drm_atomic_commit_default_clear+0x137/0x2f0
-#  __drm_atomic_commit_free+0x6c/0xb0
-#  drm_atomic_helper_update_plane+0x100/0x150
-#  drm_mode_cursor_universal+0x10e/0x270
-#  drm_mode_cursor_common+0x115/0x240
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  drm_mode_cursor_ioctl+0x4a/0x70
-#  drm_ioctl_kernel+0xb0/0x110
-#  drm_ioctl+0x235/0x4b0
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  __x64_sys_ioctl+0x92/0xc0
-#  do_syscall_64+0xbb/0x1d0
-#  entry_SYSCALL_64_after_hwframe+0x77/0x7f
-# RIP: 0033:0x7f0943a84cdb
-# Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
-# RSP: 002b:00007fff267d68d0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
-# RAX: ffffffffffffffda RBX: 000000000000005a RCX: 00007f0943a84cdb
-# RDX: 00007fff267d6960 RSI: 00000000c01c64a3 RDI: 0000000000000005
-# RBP: 00007fff267d6960 R08: 0000000000000007 R09: 00005619a60f3450
-# R10: fe95a83851609dee R11: 0000000000000246 R12: 00000000c01c64a3
-# R13: 0000000000000005 R14: 00005619a3cd2c68 R15: 00005619a608c830
-#  </TASK>
-# irq event stamp: 57793
-# hardirqs last  enabled at (57799): [<ffffffffacba3e4d>] __up_console_sem+0x4d/0x60
-# hardirqs last disabled at (57804): [<ffffffffacba3e32>] __up_console_sem+0x32/0x60
-# softirqs last  enabled at (45586): [<ffffffffacb17980>] handle_softirqs+0x310/0x3f0
-# softirqs last disabled at (45569): [<ffffffffacb17bc1>] __irq_exit_rcu+0xa1/0xc0
-# ---[ end trace 0000000000000000 ]---
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 0 UID: 0 PID: 119 Comm: kworker/u8:6 Tainted: G        W          6.13.0-rc2-ge95c88d68ac3 #1
-# Tainted: [W]=WARN
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffff9fb640efbd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff8e7241926000 RSI: ffff8e7241927ffc RDI: 000000000b7fb767
-# RBP: ffff9fb640efbde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff8e7241b09a80 R11: 0000000000000000 R12: ffff8e7241cd6200
-# R13: 0000000000000013 R14: 0000000000000000 R15: ffff8e7241b09a80
-# FS:  0000000000000000(0000) GS:ffff8e726bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000118d1e000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? srso_return_thunk+0x5/0x5f
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1a3/0x760 [vkms]
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x320
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 000000000000001c
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffff9fb640efbd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff8e7241926000 RSI: ffff8e7241927ffc RDI: 000000000b7fb767
-# RBP: ffff9fb640efbde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff8e7241b09a80 R11: 0000000000000000 R12: ffff8e7241cd6200
-# R13: 0000000000000013 R14: 0000000000000000 R15: ffff8e7241b09a80
-# FS:  0000000000000000(0000) GS:ffff8e726bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000118d1e000 CR4: 0000000000350ef0
 
-# DEBUG - Begin test kms_cursor_crc@cursor-rapid-movement-128x42
-# ------------[ cut here ]------------
-# WARNING: CPU: 0 PID: 2933 at drivers/gpu/drm/vkms/vkms_crtc.c:139 vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Modules linked in: vkms
-# CPU: 0 UID: 0 PID: 2933 Comm: kms_cursor_crc Not tainted 6.13.0-rc2-g5219242748c8 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# RIP: 0010:vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Code: f7 48 89 f3 e8 d0 bf 6e d0 48 8b 83 50 01 00 00 a8 01 75 15 48 8b bb a0 01 00 00 e8 59 05 15 d0 48 89 df 5b e9 50 05 15 d0 90 <0f> 0b 90 eb e5 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90
-# RSP: 0018:ffffa14cc08b3b08 EFLAGS: 00010202
-# RAX: ffff9b864084b605 RBX: ffff9b8641ba4600 RCX: ffffffff91c96b65
-# RDX: ffffffff90ad1f80 RSI: 0000000000000000 RDI: 0000000000000000
-# RBP: 0000000000000000 R08: 0000000000000034 R09: 0000000000000002
-# R10: 0000000047dd15a5 R11: 00000000547dd15a R12: ffff9b864099c000
-# R13: 0000000000000000 R14: 00000000ffffffff R15: 0000000000000000
-# FS:  00007f4f437ab6c0(0000) GS:ffff9b866bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 00007f4f44c3cd40 CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __warn+0x8c/0x190
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? report_bug+0x164/0x190
-#  ? handle_bug+0x54/0x90
-#  ? exc_invalid_op+0x17/0x70
-#  ? asm_exc_invalid_op+0x1a/0x20
-#  ? __pfx_drm_property_free_blob+0x10/0x10
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? vkms_atomic_crtc_destroy_state+0x10/0x40 [vkms]
-#  drm_atomic_commit_default_clear+0x137/0x2f0
-#  __drm_atomic_commit_free+0x6c/0xb0
-#  drm_atomic_helper_update_plane+0x100/0x150
-#  drm_mode_cursor_universal+0x10e/0x270
-#  drm_mode_cursor_common+0x115/0x240
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  drm_mode_cursor_ioctl+0x4a/0x70
-#  drm_ioctl_kernel+0xb0/0x110
-#  drm_ioctl+0x235/0x4b0
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  __x64_sys_ioctl+0x92/0xc0
-#  do_syscall_64+0xbb/0x1d0
-#  entry_SYSCALL_64_after_hwframe+0x77/0x7f
-# RIP: 0033:0x7f4f44960c5b
-# Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
-# RSP: 002b:00007ffcdfb0b560 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
-# RAX: ffffffffffffffda RBX: 0000000000000060 RCX: 00007f4f44960c5b
-# RDX: 00007ffcdfb0b5f0 RSI: 00000000c01c64a3 RDI: 0000000000000005
-# RBP: 00007ffcdfb0b5f0 R08: 0000000000000007 R09: 000055c3a5801a30
-# R10: 3107764f00e1f281 R11: 0000000000000246 R12: 00000000c01c64a3
-# R13: 0000000000000005 R14: 000055c38b7e42c8 R15: 000055c3a579aab0
-#  </TASK>
-# irq event stamp: 58747
-# hardirqs last  enabled at (58753): [<ffffffff903a3e4d>] __up_console_sem+0x4d/0x60
-# hardirqs last disabled at (58758): [<ffffffff903a3e32>] __up_console_sem+0x32/0x60
-# softirqs last  enabled at (47324): [<ffffffff90317980>] handle_softirqs+0x310/0x3f0
-# softirqs last disabled at (47307): [<ffffffff90317bc1>] __irq_exit_rcu+0xa1/0xc0
-# ---[ end trace 0000000000000000 ]---
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 UID: 0 PID: 11 Comm: kworker/u8:0 Tainted: G        W          6.13.0-rc2-g5219242748c8 #1
-# Tainted: [W]=WARN
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? __kvmalloc_node_noprof+0x3e/0xc0
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1a3/0x760 [vkms]
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x320
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 000000000000001c
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
 
-# DEBUG - Begin test kms_cursor_crc@cursor-rapid-movement-32x32
-# ------------[ cut here ]------------
-# WARNING: CPU: 0 PID: 2933 at drivers/gpu/drm/vkms/vkms_crtc.c:139 vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Modules linked in: vkms
-# CPU: 0 UID: 0 PID: 2933 Comm: kms_cursor_crc Not tainted 6.13.0-rc2-g5219242748c8 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# RIP: 0010:vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Code: f7 48 89 f3 e8 d0 bf 6e d0 48 8b 83 50 01 00 00 a8 01 75 15 48 8b bb a0 01 00 00 e8 59 05 15 d0 48 89 df 5b e9 50 05 15 d0 90 <0f> 0b 90 eb e5 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90
-# RSP: 0018:ffffa14cc08b3b08 EFLAGS: 00010202
-# RAX: ffff9b864084b605 RBX: ffff9b8641ba4600 RCX: ffffffff91c96b65
-# RDX: ffffffff90ad1f80 RSI: 0000000000000000 RDI: 0000000000000000
-# RBP: 0000000000000000 R08: 0000000000000034 R09: 0000000000000002
-# R10: 0000000047dd15a5 R11: 00000000547dd15a R12: ffff9b864099c000
-# R13: 0000000000000000 R14: 00000000ffffffff R15: 0000000000000000
-# FS:  00007f4f437ab6c0(0000) GS:ffff9b866bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 00007f4f44c3cd40 CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __warn+0x8c/0x190
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? report_bug+0x164/0x190
-#  ? handle_bug+0x54/0x90
-#  ? exc_invalid_op+0x17/0x70
-#  ? asm_exc_invalid_op+0x1a/0x20
-#  ? __pfx_drm_property_free_blob+0x10/0x10
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? vkms_atomic_crtc_destroy_state+0x10/0x40 [vkms]
-#  drm_atomic_commit_default_clear+0x137/0x2f0
-#  __drm_atomic_commit_free+0x6c/0xb0
-#  drm_atomic_helper_update_plane+0x100/0x150
-#  drm_mode_cursor_universal+0x10e/0x270
-#  drm_mode_cursor_common+0x115/0x240
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  drm_mode_cursor_ioctl+0x4a/0x70
-#  drm_ioctl_kernel+0xb0/0x110
-#  drm_ioctl+0x235/0x4b0
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  __x64_sys_ioctl+0x92/0xc0
-#  do_syscall_64+0xbb/0x1d0
-#  entry_SYSCALL_64_after_hwframe+0x77/0x7f
-# RIP: 0033:0x7f4f44960c5b
-# Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
-# RSP: 002b:00007ffcdfb0b560 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
-# RAX: ffffffffffffffda RBX: 0000000000000060 RCX: 00007f4f44960c5b
-# RDX: 00007ffcdfb0b5f0 RSI: 00000000c01c64a3 RDI: 0000000000000005
-# RBP: 00007ffcdfb0b5f0 R08: 0000000000000007 R09: 000055c3a5801a30
-# R10: 3107764f00e1f281 R11: 0000000000000246 R12: 00000000c01c64a3
-# R13: 0000000000000005 R14: 000055c38b7e42c8 R15: 000055c3a579aab0
-#  </TASK>
-# irq event stamp: 58747
-# hardirqs last  enabled at (58753): [<ffffffff903a3e4d>] __up_console_sem+0x4d/0x60
-# hardirqs last disabled at (58758): [<ffffffff903a3e32>] __up_console_sem+0x32/0x60
-# softirqs last  enabled at (47324): [<ffffffff90317980>] handle_softirqs+0x310/0x3f0
-# softirqs last disabled at (47307): [<ffffffff90317bc1>] __irq_exit_rcu+0xa1/0xc0
-# ---[ end trace 0000000000000000 ]---
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 UID: 0 PID: 11 Comm: kworker/u8:0 Tainted: G        W          6.13.0-rc2-g5219242748c8 #1
-# Tainted: [W]=WARN
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? __kvmalloc_node_noprof+0x3e/0xc0
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1a3/0x760 [vkms]
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x320
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 000000000000001c
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
 
-# DEBUG - Begin test kms_cursor_crc@cursor-rapid-movement-32x32
-# ------------[ cut here ]------------
-# WARNING: CPU: 0 PID: 2933 at drivers/gpu/drm/vkms/vkms_crtc.c:139 vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Modules linked in: vkms
-# CPU: 0 UID: 0 PID: 2933 Comm: kms_cursor_crc Not tainted 6.13.0-rc2-g5219242748c8 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# RIP: 0010:vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Code: f7 48 89 f3 e8 d0 bf 6e d0 48 8b 83 50 01 00 00 a8 01 75 15 48 8b bb a0 01 00 00 e8 59 05 15 d0 48 89 df 5b e9 50 05 15 d0 90 <0f> 0b 90 eb e5 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90
-# RSP: 0018:ffffa14cc08b3b08 EFLAGS: 00010202
-# RAX: ffff9b864084b605 RBX: ffff9b8641ba4600 RCX: ffffffff91c96b65
-# RDX: ffffffff90ad1f80 RSI: 0000000000000000 RDI: 0000000000000000
-# RBP: 0000000000000000 R08: 0000000000000034 R09: 0000000000000002
-# R10: 0000000047dd15a5 R11: 00000000547dd15a R12: ffff9b864099c000
-# R13: 0000000000000000 R14: 00000000ffffffff R15: 0000000000000000
-# FS:  00007f4f437ab6c0(0000) GS:ffff9b866bc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 00007f4f44c3cd40 CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __warn+0x8c/0x190
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? report_bug+0x164/0x190
-#  ? handle_bug+0x54/0x90
-#  ? exc_invalid_op+0x17/0x70
-#  ? asm_exc_invalid_op+0x1a/0x20
-#  ? __pfx_drm_property_free_blob+0x10/0x10
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? vkms_atomic_crtc_destroy_state+0x10/0x40 [vkms]
-#  drm_atomic_commit_default_clear+0x137/0x2f0
-#  __drm_atomic_commit_free+0x6c/0xb0
-#  drm_atomic_helper_update_plane+0x100/0x150
-#  drm_mode_cursor_universal+0x10e/0x270
-#  drm_mode_cursor_common+0x115/0x240
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  drm_mode_cursor_ioctl+0x4a/0x70
-#  drm_ioctl_kernel+0xb0/0x110
-#  drm_ioctl+0x235/0x4b0
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  __x64_sys_ioctl+0x92/0xc0
-#  do_syscall_64+0xbb/0x1d0
-#  entry_SYSCALL_64_after_hwframe+0x77/0x7f
-# RIP: 0033:0x7f4f44960c5b
-# Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
-# RSP: 002b:00007ffcdfb0b560 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
-# RAX: ffffffffffffffda RBX: 0000000000000060 RCX: 00007f4f44960c5b
-# RDX: 00007ffcdfb0b5f0 RSI: 00000000c01c64a3 RDI: 0000000000000005
-# RBP: 00007ffcdfb0b5f0 R08: 0000000000000007 R09: 000055c3a5801a30
-# R10: 3107764f00e1f281 R11: 0000000000000246 R12: 00000000c01c64a3
-# R13: 0000000000000005 R14: 000055c38b7e42c8 R15: 000055c3a579aab0
-#  </TASK>
-# irq event stamp: 58747
-# hardirqs last  enabled at (58753): [<ffffffff903a3e4d>] __up_console_sem+0x4d/0x60
-# hardirqs last disabled at (58758): [<ffffffff903a3e32>] __up_console_sem+0x32/0x60
-# softirqs last  enabled at (47324): [<ffffffff90317980>] handle_softirqs+0x310/0x3f0
-# softirqs last disabled at (47307): [<ffffffff90317bc1>] __irq_exit_rcu+0xa1/0xc0
-# ---[ end trace 0000000000000000 ]---
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 UID: 0 PID: 11 Comm: kworker/u8:0 Tainted: G        W          6.13.0-rc2-g5219242748c8 #1
-# Tainted: [W]=WARN
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? __kvmalloc_node_noprof+0x3e/0xc0
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1a3/0x760 [vkms]
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x320
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 000000000000001c
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa14cc005fd20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff9b8669626000 RSI: ffff9b8669627ffc RDI: 00000000348d6c39
-# RBP: ffffa14cc005fde0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff9b8645650eb0 R11: 0000000000000000 R12: ffff9b8641ba5800
-# R13: 0000000000000028 R14: 0000000000000000 R15: ffff9b8645650eb0
-# FS:  0000000000000000(0000) GS:ffff9b866bd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000108c14000 CR4: 0000000000350ef0
 
-# DEBUG - Begin test kms_cursor_crc@cursor-rapid-movement-128x128
-# ------------[ cut here ]------------
-# WARNING: CPU: 0 PID: 2898 at drivers/gpu/drm/vkms/vkms_crtc.c:139 vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Modules linked in: vkms
-# CPU: 0 UID: 0 PID: 2898 Comm: kms_cursor_crc Not tainted 6.13.0-rc2-g1f006005ebf8 #1
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# RIP: 0010:vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-# Code: f7 48 89 f3 e8 d0 bf 6e e1 48 8b 83 50 01 00 00 a8 01 75 15 48 8b bb a0 01 00 00 e8 59 05 15 e1 48 89 df 5b e9 50 05 15 e1 90 <0f> 0b 90 eb e5 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90
-# RSP: 0018:ffffa35c4082fb08 EFLAGS: 00010202
-# RAX: ffff8b02c1c0f005 RBX: ffff8b02d4509600 RCX: ffffffffa2c96b65
-# RDX: ffffffffa1ad1f80 RSI: 0000000000000000 RDI: 0000000000000000
-# RBP: 0000000000000000 R08: 0000000000000034 R09: 0000000000000002
-# R10: 0000000030f11ddf R11: 00000000f30f11dd R12: ffff8b02d2528000
-# R13: 0000000000000000 R14: 00000000ffffffff R15: 0000000000000000
-# FS:  00007f4b071ab6c0(0000) GS:ffff8b02efc00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000055f7f8384b48 CR3: 0000000104ef0000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __warn+0x8c/0x190
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? report_bug+0x164/0x190
-#  ? handle_bug+0x54/0x90
-#  ? exc_invalid_op+0x17/0x70
-#  ? asm_exc_invalid_op+0x1a/0x20
-#  ? __pfx_drm_property_free_blob+0x10/0x10
-#  ? vkms_atomic_crtc_destroy_state+0x31/0x40 [vkms]
-#  ? vkms_atomic_crtc_destroy_state+0x10/0x40 [vkms]
-#  drm_atomic_commit_default_clear+0x137/0x2f0
-#  __drm_atomic_commit_free+0x6c/0xb0
-#  drm_atomic_helper_update_plane+0x100/0x150
-#  drm_mode_cursor_universal+0x10e/0x270
-#  drm_mode_cursor_common+0x115/0x240
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  drm_mode_cursor_ioctl+0x4a/0x70
-#  drm_ioctl_kernel+0xb0/0x110
-#  drm_ioctl+0x235/0x4b0
-#  ? __pfx_drm_mode_cursor_ioctl+0x10/0x10
-#  __x64_sys_ioctl+0x92/0xc0
-#  do_syscall_64+0xbb/0x1d0
-#  entry_SYSCALL_64_after_hwframe+0x77/0x7f
-# RIP: 0033:0x7f4b0815ac5b
-# Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
-# RSP: 002b:00007ffd726f75e0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
-# RAX: ffffffffffffffda RBX: 000000000000005d RCX: 00007f4b0815ac5b
-# RDX: 00007ffd726f7670 RSI: 00000000c01c64a3 RDI: 0000000000000005
-# RBP: 00007ffd726f7670 R08: 0000000000000007 R09: 000055f7f83e30c0
-# R10: 2b16893c03bd381a R11: 0000000000000246 R12: 00000000c01c64a3
-# R13: 0000000000000005 R14: 000055f7dbee72c8 R15: 000055f7f837bab0
-#  </TASK>
-# irq event stamp: 58921
-# hardirqs last  enabled at (58927): [<ffffffffa13a3e4d>] __up_console_sem+0x4d/0x60
-# hardirqs last disabled at (58932): [<ffffffffa13a3e32>] __up_console_sem+0x32/0x60
-# softirqs last  enabled at (46140): [<ffffffffa1317980>] handle_softirqs+0x310/0x3f0
-# softirqs last disabled at (46135): [<ffffffffa1317bc1>] __irq_exit_rcu+0xa1/0xc0
-# ---[ end trace 0000000000000000 ]---
-# Oops: Oops: 0000 [#1] PREEMPT SMP NOPTI
-# CPU: 1 UID: 0 PID: 1657 Comm: kworker/u8:14 Tainted: G        W          6.13.0-rc2-g1f006005ebf8 #1
-# Tainted: [W]=WARN
-# Hardware name: ChromiumOS crosvm, BIOS 0
-# Workqueue: vkms_composer vkms_composer_worker [vkms]
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa35c40c43d20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff8b02c52c8000 RSI: ffff8b02c52c9ffc RDI: 00000000fa4761c9
-# RBP: ffffa35c40c43de0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff8b02c1c87840 R11: 0000000000000000 R12: ffff8b02d4508800
-# R13: 0000000000000021 R14: 0000000000000000 R15: ffff8b02c1c87840
-# FS:  0000000000000000(0000) GS:ffff8b02efd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
-# CR2: 000000000000001c CR3: 0000000104ef0000 CR4: 0000000000350ef0
-# Call Trace:
-#  <TASK>
-#  ? __die+0x1e/0x60
-#  ? page_fault_oops+0x17b/0x4a0
-#  ? srso_return_thunk+0x5/0x5f
-#  ? exc_page_fault+0x6d/0x230
-#  ? asm_exc_page_fault+0x26/0x30
-#  ? compose_active_planes+0x1a3/0x760 [vkms]
-#  vkms_composer_worker+0x205/0x240 [vkms]
-#  process_one_work+0x201/0x6c0
-#  ? lock_is_held_type+0x9e/0x110
-#  worker_thread+0x17e/0x320
-#  ? __pfx_worker_thread+0x10/0x10
-#  kthread+0xce/0x100
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork+0x2f/0x50
-#  ? __pfx_kthread+0x10/0x10
-#  ret_from_fork_asm+0x1a/0x30
-#  </TASK>
-# Modules linked in: vkms
-# CR2: 000000000000001c
-# ---[ end trace 0000000000000000 ]---
-# RIP: 0010:compose_active_planes+0x1a3/0x760 [vkms]
-# Code: db 4d 89 fa 85 c9 0f 84 32 03 00 00 4d 8b 24 da 48 c7 44 24 60 00 00 00 00 48 c7 44 24 68 00 00 00 00 49 8b 84 24 48 01 00 00 <8b> 50 1c 44 39 ea 0f 8f f3 02 00 00 44 39 68 24 0f 8e e9 02 00 00
-# RSP: 0018:ffffa35c40c43d20 EFLAGS: 00010202
-# RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000002
-# RDX: ffff8b02c52c8000 RSI: ffff8b02c52c9ffc RDI: 00000000fa4761c9
-# RBP: ffffa35c40c43de0 R08: 0000000000000000 R09: 0000000000000000
-# R10: ffff8b02c1c87840 R11: 0000000000000000 R12: ffff8b02d4508800
-# R13: 0000000000000021 R14: 0000000000000000 R15: ffff8b02c1c87840
-# FS:  0000000000000000(0000) GS:ffff8b02efd00000(0000) knlGS:0000000000000000
-# CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
 
 # Skip driver specific tests
 ^amdgpu.*

-- 
2.56.1

