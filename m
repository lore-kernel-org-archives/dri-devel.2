Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C69606A33D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8Li9U6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A738F10F06A;
	Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44F7F10F05D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:17 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b92245c36dso5504397b3.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970816; x=1798575616; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
 b=h8Li9U6yWInXGwnyjwK/l5r5HIXVzQcZpiYACRX+fezLpzhj3HHT9QbVJiaZrTrL6C
 uW80upk6MmTsPzETYa2LY5aPzwekmJXX24OW6VEtLMpHPCbwJPupXL4Qzc4Hw/thVMc+
 QUDgezNq2ry7E2vQCafZfRpcUcOvYNV/TKslRiFKHLElbV9rcKcfOMfv+J3xDjpU+Ph/
 oqYbkLuowppEeDN/Xevld4tIy3EIWKIk4jcbRtO7/7YCQV/mRjg/SGdhhVFKy3tDC2b+
 56hsO3G6tvopMl8Fifyfix0ylxnZgFMElCqJkKMS/JrqnXzZB74d17DlBiMlY8OnByBi
 7sww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970816; x=1798575616;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
 b=vVIll1XPOG+4Mi/N2lM+cvoJtXyCmf5gnbBdk27QU6u9sGmnM2VY5EQa9UGKpFCEZQ
 kw5UepSj/IbgoOiCaECZY7bWSGn7pJgGz0oPyCPHLsHfga45pXprmvK3wuCfkcNc+ciV
 9qfBzCTWa5ZqFWvC10IIOgDEt28e+zgrkZgi39fWAuX60tZA0KZZd3en9WxTspMvWMdR
 SYqmGvcOcERTfGQnp05KDNP0fTyXSagzmw9lweR9zEQ0i5mZAZ836YNrnq4x4nUEw2Mg
 0TzdUsjM0OBBOCKPLWFRM4FLUTc5yL+7PuLQRoaBxe37yQStsFeD2MDTvshv9+0bLJ0/
 HENA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7gCvgzby4IAiRC6q3lhPi+gEz5hGmQiAtAsfSPbXIfnPXJefKecTJtK0TCU3kWPZYztF81TE3Xm0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzDkhg9Zp05CtRkkjUlpH2OfQCmKZXLJNgVRlLbCTiY+tzm9Oh
 3vVMj86F4V892Eyc2sflHzN7t+8za8p63rpAuXCeLVak8k5qM/+7dUoh
X-Gm-Gg: AZFdTZcri0jQxykiApIbtjeJ7IFK4wdtLg7PuRyuuDIUIg/gJXes/LGLsmiOvb6IHKP
 uIehANf3Bf+yU6UrsUdj9tUut7LktS30qTlybq2OmCndODwxA86GimBhJWF01AiUIsBiiV5/TUw
 zevyt/PmBGsCXZumRSOgqSgmzOb7rjkNgTGzLmMK15XON/7owArrZn/d7erYCEDZYuy/J9z5bil
 fpefUkr0AcbZs4rrxXdwhvWZUUQnqgFbCf00ITS2HsGvEW05d6/HkPKbVqgg7eZhluW5wOOrpuC
 Dvg3LrD6KRavrHCn6ZCsQtKZhqzG7Np/ksYzSkljlHadbvKt4+cNuutF7KMyz/Lc8n5KZEFrXS0
 wk4X5lHHS65JEonZeXPrZafwEYLdiIqzeXsUABM8n/LJB284u/P9mrVjtMn35rpmCUgRhUlbNRk
 +oGcJEWAMHeNR5+gcJhqRdALiqbZbQu9OpUGfnedEJDk1mMb9Pl2dizItLrzu5CwBESoo7vgn9M
 ZKFVhKQLXysMtDAAhB1AtOf3UYR0J0Iro8UNJ9sm3pGrg3b4YuDY/W3tuS7IFS8q/rpai0MzjtR
 TBU7YCS8OFpOGNEG9Dg/j1EG2TbQX95RtRZBdikol2YZXP38JQL985DUBpN5TKp/BNqLvyyjNAr
 TlhvTixBqVjnweC85PZ9SGo+dpqSAO7D91qbu0RibwZP4r7/7bJxHN9xwFQtA1rw=
X-Received: by 2002:a05:690e:11c3:b0:67d:bbf9:11f9 with SMTP id
 956f58d0204a3-6820eb5ecfcmr1223812d50.41.1797970816116; 
 Tue, 22 Dec 2026 12:20:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d941910esm4545881d50.2.2026.12.22.12.20.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:14 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:12 -0500
Subject: [PATCH 1/5] drm/radeon: use the PCI bus address of BAR 0 as the
 VRAM base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-1-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2732; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ojKf6aVMXKXylIxvyVWWf45DB9HH1FS8DiVUItDs4S8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfs8lzPedaiYlK4+LEp99QUpFd/0tyulbrMIbzj1
 amH1pGzOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU325g+F/0LGUlGsbNGruRYtOdDt69OYErnK5bSsP/3mhstBoRwBPEiPDjbaPh7Z
 PnPryQx2L69vPgazbTP+ZFsjYTHBhbvr7aw07KwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

r100_mc_init() and r300_mc_init() put VRAM in the GPU's address space
at rdev->mc.aper_base, which is pci_resource_start(), a CPU physical
address, not a PCI bus address. On parisc the two differ: the host
bridge maps 32-bit PCI memory at 0xffffffff00000000 ("F-extension"),
so on a C8000 a Radeon 9100 whose BAR 0 is at bus address 0xa0000000
gets

  radeon 0000:40:02.0: VRAM: 128M 0xFFFFFFFFA0000000 - 0xFFFFFFFFA7FFFFFF
  radeon 0000:40:02.0: GTT: 512M 0xFFFFFFFF80000000 - 0xFFFFFFFF9FFFFFFF

MC_FB_LOCATION and the CP only take the low 32 bits, which hides this
until an address is packed with other fields. r100_copy_blit() builds
its pitch/offset dwords as (pitch << 22) | (offset >> 10), so bits
22-31 of every source and destination dword are set: the pitch field
reads 0xff (16320 bytes) and bits 30-31 select macro- and micro-tiling
(RADEON_DST_TILE_BOTH). radeon test=1 fails on the first buffer with
"Incorrect GTT->VRAM copy 0", and the data comes back interleaved in
16-byte units across 256-byte rows, in both copy directions.

Use pci_bus_address() instead. aper_base remains the CPU address,
which is what the ioremap and fbdev users of it want.

Fixes: d594e46ace22 ("drm/radeon/kms: simplify memory controller setup V2")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested with radeon test=1 gartsize=256 on a Radeon 7500 (R100) and a
Radeon 9100 (R200) in a C8000. The r300_mc_init() hunk is build-tested
only.
---
 drivers/gpu/drm/radeon/r100.c | 2 +-
 drivers/gpu/drm/radeon/r300.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 533215d6e9cb..7febfe689868 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -2864,7 +2864,7 @@ static void r100_mc_init(struct radeon_device *rdev)
 
 	r100_vram_get_type(rdev);
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index 60a784769120..c7144f537451 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -488,7 +488,7 @@ void r300_mc_init(struct radeon_device *rdev)
 	default:  rdev->mc.vram_width = 128; break;
 	}
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);

-- 
2.56.1

