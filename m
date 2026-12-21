Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3581606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwv9Mo9E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39D6910E359;
	Mon, 21 Dec 2026 10:16:54 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3641C8935C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:16:48 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f45de3b78eso9097925ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797848208; x=1798453008; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wmprdgaAM4e8KgXPcAdfU7QGzG+HjVKpn/LNftc2XTI=;
 b=cwv9Mo9EhY2StXACx1ubNj4a83Oo05jWiwoXa+aXPixnivE1vTbXKIJggE+rTX/kPg
 2j4a1aHT/dsPfwxSiSbKHU9tctr7aZBYE7kw3M2/eFCXFBt0EkL6WrnPggSXi7QcLsCS
 Ql3bP7TY6PxUpph3VlgS16beoS4KFL0mTnSNk7qz8wz8YXsID7SO+3ppEvlBX0+e2B93
 52x4ToLv6nU07GA/l95lxSlNvpb/XtLRnGWvOtsYB+iVd/J5lSADOrU3moF8/WMhA8OO
 wdWiXID8mexJKxjVOtp++UztyOzitEXTUmyf5fMe4Sb1seEaIsW6lDTQ4ZcMtNgRRMG5
 DMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797848208; x=1798453008;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wmprdgaAM4e8KgXPcAdfU7QGzG+HjVKpn/LNftc2XTI=;
 b=gK77rqeIqS8hgQ9TvpJ9DL/VY3v6SE6S/VmzwXiub19gWuvtSWfgQVHu0aLCW7JPZe
 tiALph3k+mPQ5f4ViHYQa3+NkbsTKgNBjO38KYSdh+HuEumnfqhJIvtvuQyNrCILl6/h
 Mann3gNtid0cU7TMAH4w9ILEpDLBzq4gIkzSyvFNm9S1TIhB5wwYYKnx3zRNTTMlJqcB
 i0sQdoFq3BhOpRMbgHGm8xkRlMF8qLwXXXnu3Ng2Yz3EPpsHNA1VMDmABQOSIAyzlWEu
 QeVXycBCxE+z1rtCgYndbanHQ+2vgnHmZBmmWvfFlwh9CD1RVPgyBtmbf2TZGzI66b73
 f2Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErHVSwTPsXVGqjA5cygPWXOVrEF3U6eVRiAd8TajWFk68M3eQh1OUurn2L1Y4ScknsBi5xD2RHOX5xs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH8m0rkCsPcAQGSpDfA3lI7t4ohZQ7BKgwi+RXe7mUgzoIKiBiV
 ozr7F+gcGU8ICnMfoD5Z+rzacU4nsjo5GkLtBi6Z9n7VtUfw0HwTGH8t
X-Gm-Gg: AZFdTZeFA/BeVKOpO6JKVO+6d1V1Fain+CfFsIXgYB2Y0KhZY0iUJYDZUoDwGGbshkD
 vKcwmfGiS9Itz5QkauQVTl7M7k+qeOByHa8bCTPJfXq5zVj4sipH+hNPG/vptfIcNGkQRpAD6Gj
 HChFKCsLoUW6kQwX6u0fZEzD6MfBBHe5G/g4OU1EjdWbi0hfPl7qFSKjydGNZnISap1AE1D0iaG
 y3Z/dWG3q7I5d8Pbv+CzmWgdweZaIGSI0Ou5DfQEXOAlU8CIaX10Hh0pXB1Cd9DbXyJ1wEAiwwu
 Q7eIax951CgZDsp24LaKS5y3BfjOc9Ca9ak0MsHTZT4k90VB1oe8XzuoMhkbAKzg1pZh4iC4Ove
 oOBV79G4MP/Uf7rEeZWRVumLoq7q/ScXfhq26kdILCTeb6hjrD82SR8X7rG/Fbz3gPLQOnsGDaA
 eWfcB2bC90TfCpLnD4Qh/KKMBSQ0PP+uswqMkEauU0gyMSjHgtDU82AOYFWrjhRlyCeQwPRPLmR
 W8bPuiySpMoYAWBnt1qcrXXg/tw2aChdSgcA+KB58VNU/1kFR3qMwFb9l6tGtrYaEjKFCS+FHwM
 qfSabZGIAW8J5e9qp7J2vzzIvEJdJuxpe18h+sPoe2cmtQ==
X-Received: by 2002:a17:90b:1843:b0:3b9:8f5a:9b2a with SMTP id
 98e67ed59e1d1-3b9b38958demr8010098a91.1.1797848207610; 
 Mon, 21 Dec 2026 02:16:47 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afba3asm11810922a91.6.2026.12.21.02.16.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:16:47 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for lima_sched_build_error_task_list(): patch 1 stops it from
dereferencing the (NULL) scheduler entity, patch 2 fixes an integer
overflow in the dump size calculation.

Changes in v5:
- Patch 1: initialize vm->pid and vm->pname in lima_drm_driver_open()
  instead of lima_vm_create() so empty_vm created at driver load time is
  not affected (Qiang Yu).
- Patch 2: pick up Reviewed-by from Qiang Yu; no code changes.

Changes in v4:
- Patch 1: move pname and pid from lima_ctx to lima_vm as suggested by
  Qiang Yu, avoiding per-task submission overhead and the
  lima_ctx_create() initialization race.
- Patch 2: use u64 for task_size and mem_size and drop the
  dev->dump.size check (Qiang Yu), keeping a single INT_MAX bound at
  the kvmalloc() call site for arm32 size_t truncation and arm64
  kvmalloc() WARN.

Changes in v3:
- Patch 2: compute the size in u64 and use a single INT_MAX bound
  instead of several check_add_overflow() calls.

Link to v4: https://lore.kernel.org/dri-devel/20261221044404.1858030-1-wirsbf@gmail.com/

Compile-tested drivers/gpu/drm/lima/ (x86_64 gcc and arm clang, W=1);
not tested on Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++--------------
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 19 insertions(+), 23 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
