Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF395606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTxZziOJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1542B10F173;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com
 [74.125.227.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF87F10E08C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:30:20 +0000 (UTC)
Received: by mail-pj2-f10.google.com with SMTP id
 d9443c01a7336-2effa00323fso38019235ad.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 21:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795930220; x=1796535020; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IWCQefgF3C0dqW0GrC5nlMJQqORgP8aj0vRQq4BIZyo=;
 b=DTxZziOJTmwS7OkxjCkEXEhwM1c9K8opp9WxlQyBBgQTNdpMWxLjCC7aQN/Am9UUh9
 4klOarQglgJzhue1uS+VXvJnnc4MTs26c7xtynNE/VPto12UZvFT+jNDcl4HmrwkrQQ5
 0ds/birjZsm+aDmlKP+7Jq87j9eW8GNr64CjVfnCP7f6L8ko8RMPVb9UlnFydk5FrzSR
 rrE82S8nw8AQJqcd/8KOnNxac9Vw9dlf3yE21BRu6s2iYzkzWAoLVNGnuBk3tPggD15L
 THOCVXaPEW0rxRQtrdpa+E1xWdSOhHop6j2ptTjgqgeMvt2i6XJR5Pm0Jgut36wFGvUa
 qXmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795930220; x=1796535020;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IWCQefgF3C0dqW0GrC5nlMJQqORgP8aj0vRQq4BIZyo=;
 b=eMmGb7BP7kSkZzVsGnkDTPX5hah00Dk04m5Zwas0/vE62tsLZb+tdJqYmTzQW3koSV
 5Rn3OSfY82j9Dr93FUN0xBq4BJ5u6ElM+P7n8SRIxlSFAP6gfkxNyqSwl90LGOquw34v
 cvccy3sTZR2CLG2xfMXPNDt457GSWW8f2I/AYgk1zCfINszLkD86hvgKR/SLqLncoLe5
 2JT2T8v6epa5yIdYImjvjN5HyQA6pgetUwiA+x3CQWU6WkmAjl/sZH6VuaCUyNmr7Gze
 MyWuiHqA4YqKRPBRn60Dtt7HfZFwT9Wg9EEidQ1bpx2137u3GLcimX1Fxs2fNsc35oia
 /w/Q==
X-Gm-Message-State: APuU4Z/GwDjhU0sMxbVALwRbRvObdGtdCkApTaejV5R+4RqhPX/XLIij
 dkpZbnQALBictw6jSg76VdTYoAEHHFzsQFEy5AfsENenPYxdpA7whbsT
X-Gm-Gg: AZFdTZcRrlgs9q8ZVEszCLDtG4QwDSsDKpI+Z/oRJhayZQwpY/eyQPhMn8W4FIqeIbM
 OrC46O1CQk+E5xuz5WIbmZGq8t0re6MdRTIRPERGcSIQQN7WInOnuftb4tDAGmlncjRtUWbTfJY
 tNd+8Ng0n1AUPKbrG+/XPkPnjlX84y1HqY53baVnQo0W8nYaohs8wxgkGbHgwYXnpWKiah2Qd0N
 yBRugzJGPQduaxyeiefWe9zX02U17i6vEgDyAXhh3T/9Tmr9/HKuZ2lLSEsEJslrfMUos3EC2Tz
 +hIjlm7ll5dU+togo5lo1X+Lqnuo9CaWhbHtIgux5mVHA1IkDMljtHSZ102Kg8CJYc08a+xjOSi
 lmAF7uTBzk7xcFU7TwKQOgkb5UzsGpRjOsUvwQGx/JzQPUCPWfbWNpLufkSASjsGfxeLvdOeMap
 v/gsWwQR+6Lctc/SaS9pAywtR4BWf6l9dhMc7jUEFJCNaekZtBAzo5vbcVm2fWi06yiN3yjDXFa
 F/uMJUHozQM7g5H/yc7J4HEKzD7vdaI9mV8ivWjvJoKGk7v6vTKcb+u5VIlNxyzOyVuTWYvoDRc
 BHLkl+UyxMU2KJWS6fvJ8TicrwVQKK/TBbMAIrnZl3tU+z0=
X-Received: by 2002:a17:902:ea0c:b0:2f0:3123:899c with SMTP id
 d9443c01a7336-2f03f0c1f37mr287938635ad.5.1795930220102; 
 Sat, 28 Nov 2026 21:30:20 -0800 (PST)
Received: from AERO17.orionisli.com ([64.118.142.212])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1a8asm143959965ad.24.2026.11.28.21.30.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 21:30:19 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 nouveau@lists.freedesktop.org
Subject: [PATCH] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
Date: Sun, 29 Nov 2026 13:30:08 +0800
Message-ID: <20261129053008.70733-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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

During device initialization in nvkm_device_init(), nvkm_intr_rearm()
iterates through all legacy subdevices and calls nvkm_intr_subdev_add(),
which in turn calls nvkm_inth_allow() -> nvkm_intr_allow_locked().

nvkm_intr_allow_locked() directly writes to the hardware interrupt
enable registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask the
subdevice's interrupt, and nvkm_inth_allow() then restores local CPU
interrupts via spin_unlock_irqrestore().

However, at this point, device->intr.armed is still false because arming
is performed only at the end of nvkm_intr_rearm(). On platforms where
the GPU interrupt is level-triggered and directly wired to an interrupt
controller (such as Tegra GP10B using GIC SPI 70), any pending interrupt
assertion immediately triggers the top-level interrupt handler
nvkm_intr().

In nvkm_intr(), because device->intr.armed is false, the handler bails
out early and returns IRQ_NONE without reading, acknowledging, or
masking the interrupt source:

  spin_lock(&device->intr.lock);
  if (!device->intr.armed)
      goto done_unlock;

Because the interrupt line remains continuously asserted, this causes an
immediate, tight interrupt storm (100,000 unhandled interrupts), leading
the kernel to disable the IRQ line with "nobody cared":

  irq 142: nobody cared (try booting with the "irqpoll" option)
  CPU: 0 UID: 0 PID: 361 Comm: (udev-worker)
  Hardware name: NVIDIA Jetson TX2 Developer Kit (DT)
  Call trace:
   ...
   handle_fasteoi_irq+0xe0/0x180
   gic_handle_irq+0x3c/0xc0
   _raw_spin_unlock_irqrestore+0x18/0x40 (P)
   nvkm_intr_subdev_add_dev+0x6c/0x88 [nouveau]
   nvkm_intr_rearm+0x138/0x1f8 [nouveau]
   nvkm_device_init+0x118/0x290 [nouveau]
  handlers:
  [<...>] nvkm_intr [nouveau]
  Disabling IRQ #142

Fix this issue by:
1. Only writing to the hardware allow/block registers in
   nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
   device->intr.armed is true. While unarmed, only the software interest
   mask (intr->mask) is updated, and nvkm_intr_rearm() will program the
   accumulated mask under spin_lock_irq() when arming the device.
   
2. If an unexpected interrupt arrives while unarmed, explicitly calling
   nvkm_intr_unarm_locked() in nvkm_intr() to silence top-level
   interrupt generation immediately.
3. Marking ret = IRQ_HANDLED when unhandled interrupts are blocked by the
   IRQ storm mitigation logic in nvkm_intr().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/core/intr.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
index f31aca949..0397a630a 100644
--- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
@@ -91,7 +91,7 @@ static void
 nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] |= mask;
-	if (intr->func->allow) {
+	if (intr->subdev->device->intr.armed && intr->func->allow) {
 		if (intr->func->reset)
 			intr->func->reset(intr, leaf, mask);
 		intr->func->allow(intr, leaf, mask);
@@ -120,7 +120,7 @@ static void
 nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] &= ~mask;
-	if (intr->func->block)
+	if (intr->subdev->device->intr.armed && intr->func->block)
 		intr->func->block(intr, leaf, mask);
 }
 
@@ -172,8 +172,10 @@ nvkm_intr(int irq, void *arg)
 
 	/* Disable all top-level interrupt sources, and re-arm MSI interrupts. */
 	spin_lock(&device->intr.lock);
-	if (!device->intr.armed)
+	if (!device->intr.armed) {
+		nvkm_intr_unarm_locked(device);
 		goto done_unlock;
+	}
 
 	nvkm_intr_unarm_locked(device);
 	nvkm_pci_msi_rearm(device);
@@ -215,6 +217,7 @@ nvkm_intr(int irq, void *arg)
 					nvkm_debug(intr->subdev, "intr%d: %08x\n",
 						   leaf, intr->stat[leaf]);
 					nvkm_intr_block_locked(intr, leaf, intr->stat[leaf]);
+					ret = IRQ_HANDLED;
 				}
 			}
 		}
-- 
2.56.1

