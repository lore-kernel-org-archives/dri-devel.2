Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F967606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi4PgqDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89CA4112576;
	Wed, 16 Dec 2026 08:37:43 +0000 (UTC)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com
 [209.85.215.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E665110E0AC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:27:35 +0000 (UTC)
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-ce1a838a5b6so713314a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797398855; x=1798003655; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=evcOy5OGC/Zmi5HMGUCMNm8YHd2X3Mb3O3cDMTFtWO4=;
 b=mi4PgqDrecvpETVYuQ+UTUTG4EBGShql2NiVv0NOX30a4hbO8seD0lO/TgQOw8PWfb
 QP6gFD+/Wcwn/DwLmJtm+1csztOlQx3Pz0yzeosZ8MmfZ1bZdIbmPuZ6nKw83Y+sKMyo
 7Q+IBjRPYc1o+LAmztFS/FrNkmqVPV+sjNO3RVjGP82HfIlS73YctdbDqhGocNPHzjAx
 2wN9rTtHPo1AhNPMveUx9WgAbaEB52VJnIdgAMP6mvVYT5EKISxqwjjw/w372XfpJF2S
 rWMt4s8Pqp5GcqON781gQXFww5QI4GXf+AKXRQhLU4x/sMBHueBcv2s6j4nT08Er8TXd
 IJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797398855; x=1798003655;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=evcOy5OGC/Zmi5HMGUCMNm8YHd2X3Mb3O3cDMTFtWO4=;
 b=l/YDeqaOuqTdVI8IbxaWJ2IG3ll90l6vYLLdV2uTtLtiLDV9DszNroHLpkOGEhVq0k
 O1AtlKx6MBTPSYmnToAalYzWAheE1rJf+G+n2iMMsnN49eNwb696UjXlHHFZvnnjbuEX
 +fdfGKlIi1dT+gcqU/OiHgS4FKGo1oX+UGEVe1uT+sEFzx3oXwc1+zO5nqdlG12qOrIn
 tgqQjJRIPTqY+n5RuQr7dBMZvByYigLHh4G44ttSTLL6F6ky03EjcOpyy7U+cLZCJJ2f
 SvtWoeRp+5H1v5pfwthTGFt9didAnldzximOJ2D3WN4QUxJCHfLOpRuTNid7JOqXw3FP
 OWZw==
X-Gm-Message-State: AB4q+uEQvcAUepE2JwptKqaAkBvs9ZChxnyGehVcAk+ZHtX+f9gnZNFF
 BUB4Sh6bGwIu+ZqMKN3j/jaQThkNir21GSWmi5MsFFakL6PJyJw2DD8y
X-Gm-Gg: AZFdTZcupHpNH63qxo/jeB2sL33mhrEm7dvASuK0x3cac3rNUT0eM85e3HUcj5Z4YwL
 Db6NynSIlrpPxhdDJyslXsrU9OhRFr4Vk069brBGGP5F9ze//JrejrTaNaaCUNxjvIPsx4UnIvg
 PQ03n2XO3HfdhSD91mEzYhnqkpierz2e9dL4Q8/jjokCdx+TH4LH5MK3ZXROrk40yBN3MRc3ZNd
 Vov8PN7aWfOHOW1ijZI7e6we1vh1R1ZJLAO46T8u2Ct5kClvmvlJF3WDnSJmxRdkPVu/wj5JHVt
 D3LKxLcSydGVGFnO2Kki5xzyTxxGft/sLZqorXiAXO23yd/2FyZVnpGNSyseB0+1ZKKA/maAwIB
 XB0BJETM2ZSkfZ5AgnSXvsGTBEbD22kiqMkuL8CkxXJNMPPPf4uUwpkkP8hdz6YcFBILaLiOfKy
 eSXn5UmGkRiONlGNr1beD8pGToF5EzPQgY2tfBSIHePDLa/p4AUDOwy7QlpiFiqh59i4EP4UT/T
 SoTPy+GzxVyHXaVbpfUDOzKPYFbT9MjNM0TjWw6ZvI3DrrRYsOrVZoEbn/5y0jmsQYGag65Y46u
 pTahiKEs04ci3dOxSCUCkxBEJikwjqpf9Optr7PTn2vmZawos0EkMdjdBhsGspNSD/Duivc26w3
 yvLLEtZWqlVsYFynE
X-Received: by 2002:a05:6a20:98a3:b0:3f9:b55e:10bb with SMTP id
 adf61e73a8af0-42831bce0f5mr945147637.87.1797398855226; 
 Tue, 15 Dec 2026 21:27:35 -0800 (PST)
Received: from localhost.localdomain
 ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 21:27:34 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline syncobj
 support
Date: Wed, 16 Dec 2026 13:27:00 +0800
Message-ID: <20261216052702.79263-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Panfrost's existing DRM_IOCTL_PANFROST_SUBMIT interface only takes an
array of binary wait syncobj handles and a single binary out_sync
handle, so userspace cannot submit jobs with 64-bit timeline syncobj
wait or signal points directly.  As a result, panfrost has remained
without DRIVER_SYNCOBJ_TIMELINE and Mesa panvk on JM GPUs (arch < 10)
currently masks out VK_SYNC_FEATURE_TIMELINE and emulates timeline
semaphores in userspace, while Wayland explicit sync
(wp_linux_drm_syncobj_v1) also benefits from native kernel timeline
syncobj support.

This RFC proposes a minimal, incremental DRM_IOCTL_PANFROST_SUBMIT2
UAPI modeled after drm/panthor's extensible sync_op design:

- Patch 1 factors out BO lookup (panfrost_lookup_bos()) and job
  allocation/initialization (panfrost_job_create()) from
  panfrost_ioctl_submit() with no functional change to legacy SUBMIT.
- Patch 2 adds DRM_IOCTL_PANFROST_SUBMIT2 (0x0e), struct
  drm_panfrost_sync_op (16 bytes, stride-extensible via
  copy_struct_from_user()), and struct drm_panfrost_submit2 (48 bytes,
  reusing panfrost 1.5's jm_ctx_handle), unwraps container wait fences
  via dma_fence_unwrap_for_each() to preserve drm_sched deduplication
  and pipelining, pre-allocates dma_fence_chain nodes before
  panfrost_job_push(), bumps driver minor 1.7 -> 1.8, and advertises
  DRIVER_SYNCOBJ_TIMELINE.

Relationship to the 2021 batch-submit series & RFC questions
------------------------------------------------------------

This builds on the motivation of Boris Brezillon's earlier 2021 series
[1], where submit queues (4/7) have since been superseded upstream by
panfrost 1.5's JM_CTX_{CREATE,DESTROY} ioctls.  Rather than bundling
multiple large UAPI changes at once, this RFC intentionally keeps the
scope focused on timeline syncobj submission while keeping the struct
extensible (sync_op_stride + reserved flags).

Before sending a non-RFC v1, feedback on two UAPI questions would be
very welcome:

1. Is a minimal single-job SUBMIT2 ioctl (reusing jm_ctx_handle and
   panfrost's existing BO handle list) preferred for JM panfrost, or
   would maintainers prefer per-BO access flags (READ / WRITE /
   NO_IMPLICIT_SYNC) and/or multi-job batching folded into SUBMIT2 so
   we do not need another submit ioctl later?
2. Is bumping minor 1.7 -> 1.8 and gating Mesa panvk native timeline
   support on driver version >= 1.8 the preferred discovery mechanism?
   (Note: if another pending series claims 1.8 first, this can rebase
   to 1.9.)

Userspace (Mesa panvk)
----------------------

Companion Draft Mesa MR (2 patches: drm-uapi sync + panvk/jm SUBMIT2
and threaded QueueWaitIdle support, preserving legacy SUBMIT on
kernels < 1.8):
  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47491
  Branch: https://gitlab.freedesktop.org/Dracen-W/mesa (main)

Testing
-------

Tested on Xiaomi Redmi Note 9 (merlinx, MT6768, Mali-G52 r1 MC2 /
Bifrost v7), Arch Linux ARM aarch64, Linux 7.4 (base verified
byte-for-byte identical to current drm-misc-next):

- Standalone DRM_IOCTL_PANFROST_SUBMIT2 UAPI test: 30/30 passed
  (driver 1.8, DRM_CAP_SYNCOBJ_TIMELINE == 1, 16 negative validation
  cases covering EINVAL/E2BIG/EFAULT/ENOENT, and 7 hardware Bifrost v7
  NULL job submissions covering stride=32 forward-compat, duplicate/
  out-of-order signal dedup, timeline chaining, and HW DONE status).
- Standalone Vulkan 1.2 timeline test on debugoptimized panvk
  (assertions enabled): 11/11 passed, including wait-before-signal
  triggering VK_QUEUE_SUBMIT_MODE_THREADED + vkQueueWaitIdle(), 0-job
  multi-wait merge + point-0 skip, mixed binary+timeline+fence,
  VkEvent trailing empty cmdbuf, and 50-iteration stress loop.
- Wayland explicit sync rendering (vkcube, vkmark, 1080x1080 fifo,
  glmark2) verified SUBMIT2 (0x4030644e) + SYNCOBJ_TIMELINE_* active
  via strace with zero dmesg errors; unpatched Arch vulkan-panfrost
  26.3.2 verified backward-compatible on the 1.8 kernel.

Note: Patches were prepared with AI assistance and manually audited
and hardware-tested on Mali-G52.

[1] https://lore.kernel.org/all/20210701091224.3209803-1-boris.brezillon@collabora.com/

Dracen W (2):
  drm/panfrost: factor out BO lookup and job creation helpers
  drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE

 drivers/gpu/drm/panfrost/panfrost_drv.c | 461 +++++++++++++++++++++---
 include/uapi/drm/panfrost_drm.h         |  98 +++++
 2 files changed, 514 insertions(+), 45 deletions(-)

-- 
2.54.0 (Apple Git-157)

