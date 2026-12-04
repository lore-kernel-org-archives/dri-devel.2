Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DB8606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAaFWg+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD57010FBA8;
	Tue,  8 Dec 2026 15:43:17 +0000 (UTC)
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FD7B10E7C2
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:34:12 +0000 (UTC)
Received: by mail-oo2-f2.google.com with SMTP id
 46e09a7af769-849c2965b9eso295379a34.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 03:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796384051; x=1796988851; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+7glOZ0zLYIMnCZAObc0ag89dZNgFfouVZnezYuJbEQ=;
 b=GAaFWg+5I6vhXnw5t0eDTQAeo/wzzECZxZ2GDdiUwU1kdfsOZ3cL8vvV3zE8zZ7a/X
 npCVp4NeraM2Y6FWEqHJqaUAGWKJH/Pm5wSs2h2qda/rk4fOzEDQCR/1RqRkBTVPtQCZ
 wiTy3F53x/gZDInvE34pgfc194bhvAlnJOnePvnL4q4lBI25Hc6lp0aedB60jEgfo/6c
 N/cp0GprXAH2x8iO+NIhuKXGSE9rrieMhgro7hTrn95T3c+1TnNIoVo1gWdA+XGv0J7n
 sjEjBEUUxVWbn3NpuCsLaSgdKN33PjySBCkCzfY1MlMaOmQqpYPs/Z+s9IqIVGq2lpOu
 P6zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384051; x=1796988851;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+7glOZ0zLYIMnCZAObc0ag89dZNgFfouVZnezYuJbEQ=;
 b=hdKUoiOjk9GZLBRbDgaHDQ1/Fs5i0mW2rOwHbF/gvs0ygCWifPK4oNz52MJvSrw+VC
 mDlfgUe0nLYuD3KiV7Xp9ORgWODsiCnyPn5kgGWae4ZX45u5RPZ4X0vxyNWUQTMR4TN9
 dBmf3wTtOSewTqOCooSNbTx4SSsvb7dhauCMTX7lsYHRw2b3ntp+d/9/9yo17SKXBJQe
 VsNvuW+AssW13bU8OTNSrNCMxFQQAGJRwMsNfqhaQQpEpxRnw5yMpSuNir2bMD993IhH
 dstZIf6ASRe2g03KkwD3v8rzUAYMDhp9ZwzMubh6RnOgcEJzu4OO8BVuQ6PDagVGcdY6
 6Edw==
X-Gm-Message-State: APuU4Z92Dudfe6sHCkm9WuKZcEzgQRzzCnKImqoJeR3L32LDoMM8U+UF
 71LoZ0zZGLNk1BoEfYYgbXEL6CLuTCu4PYYd8UHYizuvxJKYDlRocNCN
X-Gm-Gg: AZFdTZf1XBqbH0xYQGiEywn6tZEEVufubnV3DsWxpXI9e6IsoSSIFze4iOT09iHIOeC
 huetkg3TVMrX1yOxZl3ROvFhsBhz/2W1i1hlK1VJjGumaGB3lyCX2MAdCkxkRT+ZhYxE4FCmxsw
 sm331r+wg39deKah2xiptw5PYxPtKJu9BI5qByj9gwJkqhMQFpRcM71f5lwktm/k43fjebyQdtI
 5hcA9/svMiu/y06zuB+WqTB27V7+VtGl4z0gpaEViuNz+FOJ/R5q0PXjBlDp33BRgd2YTqbEXoH
 g3sReG0nl+I2L9NxDzgBS+anh22BmL9JWqRcnzpiZU1LGZx7katRfS4TleL380t22sN0caGrAJv
 zARF/3DMcDYWGOSvL+jDOTNx8+4sV8OTUfoORy3sBGypjhC4Xd0DZeNd4P5F1ORmFemas2D2/w1
 nRBcIVB3cT2djuxnMmK5Yho8RdNknP03RVHD/L4gcZQq0XRfwVDS/AyJu1nsTqK0RYa0OB9FZ8Z
 4Y+CQkJL8GglpOmc3BhIvSWV4Ny8X93Q/wSyGb0oyyRtwyhjorh1EJ8cf4WBA9h+8V31+qJFIVd
 kZHstkW6J4D9zwUXVqebVL6NCltQukPL7Pl3+MHWT8GcdA==
X-Received: by 2002:a05:6830:2303:b0:862:ca2e:91a6 with SMTP id
 46e09a7af769-863f89caf14mr1835596a34.19.1796384051076; 
 Fri, 04 Dec 2026 03:34:11 -0800 (PST)
Received: from AERO17.orionisli.com ([2604:a00:101:c:216:3eff:fe2e:ad51])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8312e24sm1928955a34.17.2026.12.04.03.34.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:34:10 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Lyude Paul <lyude.paul@maintainer.cc>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
Date: Fri,  4 Dec 2026 19:33:58 +0800
Message-ID: <20261204113358.191974-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During device initialization in nvkm_device_init(), nvkm_intr_rearm()
iterates through legacy subdevices and calls nvkm_intr_subdev_add(),
which calls nvkm_inth_allow() -> nvkm_intr_allow_locked().

nvkm_intr_allow_locked() directly writes to the hardware interrupt
allow registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
the subdevice's interrupt in hardware, and nvkm_inth_allow() then
restores CPU interrupts via spin_unlock_irqrestore().

However, at this point, device->intr.armed is still false because arming
is performed only at the end of nvkm_intr_rearm(). On platforms where
the GPU interrupt is level-triggered and directly wired to an interrupt
controller (such as Tegra GP10B using GIC SPI 70), any pending interrupt
assertion immediately triggers the top-level interrupt handler
nvkm_intr().

In nvkm_intr(), because device->intr.armed is false, the handler bails
out early and returns IRQ_NONE without reading or clearing the interrupt:

    spin_lock(&device->intr.lock);
    if (!device->intr.armed)
        goto done_unlock;

Because the level-triggered line remains continuously asserted, this
causes an immediate interrupt storm, leading the kernel to disable
the IRQ line with "nobody cared":

    irq 142: nobody cared (try booting with the "irqpoll" option)
    handlers:
    [<...>] nvkm_intr [nouveau]
    Disabling IRQ #142

Fix this by only writing to the hardware allow/block registers in
nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
device->intr.armed is true. While unarmed, only the software interest
mask (intr->mask) is updated, and nvkm_intr_rearm() will later program
and unmask the accumulated mask under spin_lock_irq() when arming the
device.

Fixes: 3ebd64aa3c4f ("drm/nouveau/intr: support multiple trees, and explicit interfaces")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
Changes in v2:
- Drop the nvkm_intr_unarm_locked() call from the !device->intr.armed
  path in nvkm_intr() to avoid BAR0 MMIO accesses while suspended in
  D3 and racing with nvkm_intr_dtor().
- Drop setting ret = IRQ_HANDLED in the unhandled-interrupt storm
  mitigation path so spurious IRQ detection still works on GPUs
  without intr->func->block (such as nv04_mc_intr).
- Add Fixes tag for commit 3ebd64aa3c4f.

 drivers/gpu/drm/nouveau/nvkm/core/intr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
index f31aca949e..ff9f1c36f1 100644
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
 
-- 
2.56.1
