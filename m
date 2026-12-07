Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311BF606A33A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNUJGu69
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89A8110E212;
	Mon,  7 Dec 2026 06:53:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE16C10E35F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:53:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BED7161D15;
 Mon,  7 Dec 2026 06:53:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796626402;
 b=GlnljSx5OeXho+3OJljPhSUSEYiSclIzO3DyzGcPL4/8A2VrgWX+b/9RoLq/S9V7kt53
 1PLxTB9fuqhqNA+ONB/1O/I8Tka1tbkVApFjD0Vs3cGvFrbtqBZDS3X44UgkTqIpj8FKt
 hFrV884KFULoXS1AE9ZxTA43cI8sfa4uRt/IcJFpAQR5kirH/UAqJh9ZNshu0C2ED+kJR
 VvHr3YqtHVCdkIsHX+3xM3kFELWuQs4+boDpHtWmcQWf6l0i4cSP+M1B10sS6za5NzQmn
 geps3Bc3Nk1I3RvuhU99Mltn8I43Hi6THbgSDRDg32uMWeqqIfI9RdnvdP0es4aX9mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796626402;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=ntZaZe+NJenpwiH7pe8mUNjc/ldozuD0BFnqxDFK9qI=;
 b=wMPG1BYndyPUFE0sPQOtB6fu10GEX7xdqpvK6RmIHB2RQnN3eyE0KELT3MB+2ZcY1nzJ
 ARCnetJk/1yRH6tBpROOmH5y5oxHf0OwZKQ4eA9/7gLxHJPXR6kf/uuC6zvZR/t0j02DZ
 Al241C2bFJf91DwxEKFU8ODZ8JooWUHvx+WLD1MOjxLwh0tKLDLUjotkKo7TVYHf7s5vN
 sIXYq6/DKPa2yle3X18EFh4/jow2XducF23oXUdTT+x811hEZJy0LaVJDs5kXSkbYAaDk
 HYH5KIRxrhUTJCNXDf1A6+KoU8QmqzdXPpAReqrz6OJ/WdNGEVsANITUMbD9d6Jcu+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 02E541F00A10;
 Mon,  7 Dec 2026 06:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796626402;
 bh=ntZaZe+NJenpwiH7pe8mUNjc/ldozuD0BFnqxDFK9qI=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=DNUJGu69QXA1kbKqSxvOiZuQ8QcEsuhNrChZaKGCjDxv/j7pH7WHiDnqg6hKtW8gZ
 gaZgwueCbHw3qWD87D6dwa5xexz5TM52PxorXPd8oRzn22EMdeuz6d8+1ky6sgdio9
 CFmYbH2664dLteKuzv8fSJFCgWoSirj62XKam/hJOQ5MWCA8Yr5pt+nysI/JIin9lm
 TnPqwPbwJiDBh15fEmu/QqvSDfqUk2Wz/T0skdeLJejyIRG3yS19weOxj6mo3SKGF9
 wXQVmGCuRGVXZsnMWaCYDJsRCXdMDBgQ+tHDFudiPEPdNDuPYF1ti0N8ArLLnr6t0x
 MeUKS2thb5p5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 882F550B3A;
 Mon,  7 Dec 2026 06:53:21 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 0/2] drm/virtio: fix teardown workqueue UAF and unplug BO leak
Date: Mon, 07 Dec 2026 14:53:18 +0800
Message-ID: <20261207065318.514-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626398; l=1883;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=UWjtrn4UZaX+ZYCTk96Dvz7L/YPsFOREaxlZGSDJHWE=;
 b=TMvZDnTwPeyMs7Mz9g1CgEyzWdH4Kdno757rWmZEcroGV7KXSNh7VWan1kZxzCwt8l4wRKh7r
 A4KSQ1YXHjcAHG1sD/XVZf4k6c61rWDxcRq4Ds2pG++/SXJL43M+fOS
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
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
Reply-To: luob87709@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes two device teardown and unplug bugs in the
virtio-gpu driver discovered by static audit and reproduced in QEMU KVM
with KASAN, Lockdep, and DEBUG_OBJECTS enabled:

1. Patch 1 fixes the teardown ordering in virtio_gpu_deinit(),
   virtio_gpu_init() error cleanup, and virtgpu_freeze():
   - Reset the virtio device before stopping config_changed_work,
     ctrlq.dequeue_work, and cursorq.dequeue_work so live interrupts
     cannot re-queue dequeue workers after flush_work() and race with
     del_vqs() (KASAN slab-use-after-free in virtqueue_disable_cb()).
   - Flush obj_free_work after ctrlq.dequeue_work has been stopped (not
     before), because virtio_gpu_dequeue_ctrl_func() schedules
     obj_free_work via virtio_gpu_array_put_free_delayed().
   - Manage vgdev->obj_restore_lock with drmm_mutex_init() instead of
     destroying it in virtio_gpu_deinit(), and guard virtio_gpu_notify()
     with drm_dev_enter()/drm_dev_exit(), so late GEM object release
     after device removal cannot lock a destroyed mutex or kick freed
     virtqueues.

2. Patch 2 fixes a GEM object array reference leak on control-queue
   submission failure paths in virtio_gpu_queue_ctrl_sgs() and
   virtio_gpu_queue_fenced_ctrl_buffer() when the device is unplugged
   or vmalloc_to_sgt() fails, eliminating the resulting
   "Memory manager not clean during takedown" warning in
   drm_mm_takedown().

Bin Luo <luob87709@gmail.com> (2):
  drm/virtio: fix teardown ordering of workqueues and device reset
  drm/virtio: release vbuf->objs on control queue submission failure

 drivers/gpu/drm/virtio/virtgpu_drv.c |    6 +++++-
 drivers/gpu/drm/virtio/virtgpu_kms.c |   20 ++++++++++++++------
 drivers/gpu/drm/virtio/virtgpu_vq.c  |   28 ++++++++++++++++++++++------
 3 files changed, 41 insertions(+), 13 deletions(-)
-- 
2.43.0


