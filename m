Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4271606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYAmK7Un
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B55CC10FBD3;
	Tue,  8 Dec 2026 15:43:44 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5305310E68C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:28:07 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso6055145e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796380086; x=1796984886; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
 b=xYAmK7UnzBxh5sSzNGJcHy3QT+Bc2CWgqMytuDJqqskkwAS8mVjkIREmN9jSE4lQEm
 Rrw50a7NpxS1Kw7VIvh2XDwgCzUpvW8hs8rEjmJm/5nfoIUhKvZAfK+a53ny+vMa03cn
 rJriCVRCEbgG1FC1y/9mX482lKwIyVLVVOKVtY2vDS2E4MyzMwwwowFPBrQrR9NNe2UE
 EHypbIWIvZEJEkPXgykhDEo7b3wgVpVK4Q3h3xUkZWmpayGNNccOV4EhpqGTQ/EQfaSv
 otOjCUmvtLp4GTxZgQglf0/VtSZEfg1R5wa7OJDQ8GFoONmt4g6amw6O67+uEkVq2m55
 jgEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380086; x=1796984886;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
 b=Ladb3+G86aN4wNkP5DKQWiP5DpB+m4dpnipbmIUzULlhWvHL9cKRGWNl/+Yq4Vel1G
 Yd6SNJrrgzt5kx2sjaC6SCjT1NGZI2VbVBZCn2f2iaKOYG2mQr/nIxG/IKkbCY2N3ubz
 c1LDpWLjFwopCa6u0iKvmz/OA+dfE4gzVMqnd5aZ0kv1TU2GYcZ1hGXI9meRFUy1WQmv
 Blpg5v64dgiyIYxlemRWVaEtMlQpwaBsN4KbDMvM2J8kNizAmcmm3t6YrSk83u/PiUMs
 jKkTSmFgvC+h4tXANktp+nflec85C9E51EFgyxeCECr8mb/Ou1Bfg2ZYjWWzSbccHHk1
 Tx3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEPVwq2PpHrsUkTRCUz85zuXr2//hokg3Tgnb+ziMDWrZ5lfAx11Rg7tlb71Ok6uzQeSUSElUdHTKo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9gsCtxtinjFGspXghItumHK4Etqq1RFhWHAdzfpPnZ9MmMw2ww
 vcN0zqEnv0wSdiiXIHqAOJHtViQywGscoU+ohnC5nIKCddBRCGc+gu0=
X-Gm-Gg: AZFdTZc6Q4YDakAIxArSjV6qs9Jon7NfIpbLaONJuSdZ7Hd7GOjEa1w0Q95B7LuTvjU
 bgmV3BDjvEDSxfSM090+TVhgCuuUTbpx/pY5xWOE6K0dGpAVEZAiBZVUR03SQW5Csy9FKs4oHNh
 1vxCaNm37NtqNujAdCt8Hp8a67G3wqDIONbltM8mTBEWDYSww/EbO9ccolTOv9EO8i2iKkDCXGx
 2b9LkJvA8ei2Xz3HKW3gsZoyqim3L6wuz/As3hYwtXSPr+WtTRi7NLcFTkZaoupxUb6yAmlKFFG
 ow0OkWhGJoIzLrsJCNY78Cai5TQp+wamb7GKzWV0w9zXnlMqtQ4PMSijgOfniCeCcM+WjaT2cEu
 4QmvkiwaYH9OZfHuJnSe18d67mrVouM2dzDXra9pMQSQFZt5b7vdHkYgZrZpmrXPkZpAq4u7D0X
 z4RFIjgEkpAZK/tU71mhGxeOX/JOHEh3UqZcVNBrT+trbQv63dKb1wiVDh1oKWwgyRiCj2N1U6x
 qAGucXNsb8ZtCxqjAewFvIgxaFUBmcwqwaj/jx/dfNC/aV5dm83GzLAfSKWCVq/VrtzbAIroWVu
 J9xu3O7xzUj7olKCQTlpoVwupdH9hCRPpFMIsKWSCpW/X5+73oP7MNq5hl/MZVdVlv2qsNo/7yY
 z23ol2Z68fxhpAx10
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id
 5b1f17b1804b1-4bbeb8cf4eemr28408735e9.27.1796380085367; 
 Fri, 04 Dec 2026 02:28:05 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 02:28:04 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 0/3] rockchip: keep the bootloader framebuffer mapped
 behind the VOP IOMMU
Date: Fri,  4 Dec 2026 11:27:50 +0100
Message-ID: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Hi,

This series keeps the framebuffer that the firmware leaves on screen
mapped while the kernel takes the display over. Patch 1 makes
rockchip-iommu report the reserved regions from the devicetree. Patch 2
lets a VOP2 node carry memory-region. Patch 3 maps the same regions
1:1 in the DRM driver's IOMMU domain. Tested on a ROCK 5B+ (RK3588)
started from EDK2.

Changes since v1:

Patch 1:
 - Drop a direct region that does not fit in the 32-bit IOVA space,
   clip a reserved region that crosses 4 GiB and drop one above it.
   A dropped region is reported with a ratelimited warning
   (sashiko [2]).
   I did not add range checks to map/unmap/iova_to_phys: iommu-dma
   allocates below aperture_end, the DRM drm_mm covers only the
   aperture, and the core direct mappings now only see regions below
   4 GiB.
 - Shorter commit message (Chaoyi [1]).

Patch 2:
 - Commit message reworded, it overstated how long the mapping lasts.
   The binding text is unchanged.

Patch 3:
 - Keep IOMMU_RESV_RESERVED ranges out of the drm_mm without mapping
   them (sashiko [3]).
 - Round in one helper, with the smallest page of the domain, like the
   iommu core. A direct range is mapped as the core maps it, so the
   head page of an unaligned region is not mapped. Every range is kept
   out of the drm_mm rounded out (Chaoyi [4]).
 - Merge overlapping ranges, so the union is kept out of the drm_mm
   and each direct page is mapped once (Chaoyi [4]).
 - A direct range that overlaps one with a different prot is not
   mapped, with a warning; its hole stays reserved.
 - Drop the comment above the collect function and shorten the commit
   message (Chaoyi [4]).

Test, on v7.4-rc5 with this node added to the board DTS by hand (not
part of the series):

  reserved-memory {
    fw_fb: framebuffer@e6810000 {
      reg = <0x0 0xe6810000 0x0 0x00e10000>;
      iommu-addresses = <&vop 0x0 0xe6810000 0x0 0x00e10000>;
    };
  };

  &vop {
    memory-region = <&fw_fb>;
  };

With the node, v2 had no rk_iommu line in 2 of 2 boots with the fbdev
client off and 3 of 3 with it on. The VOP group lists
0xe6810000-0xe761ffff as direct in reserved_regions, and there are no
warnings. I watched one boot with
the client on: firmware logo, console, desktop, no lost picture. The
rows without the node were not rerun. In v1 they had errors in every
boot: v7.4-rc5 3 of 3 and 2 of 2, series without the node 2 of 2 and
2 of 2.

Not tested:
 - No devicetree exercised the new paths at run time (reserved-only
   region, region above 4 GiB, unaligned, overlapping). I checked the
   merge and rounding logic with a small userspace test and by reading
   the code.
 - 32-bit ARM is compile-tested only, with clang.
 - No 16K or 64K page build.
 - VOP1: only the VOP2 binding allows memory-region, so nothing is
   collected for VOP1.

Limits kept from v1:
 - The direct region stays required for the life of the device.
 - The mapping stays until the domain is freed.
 - A late bind as a module loses the power domain of the VOP.
 - Nothing in mainline writes the node.

The questions for Robin in v1 [5] still stand, except the 4 GiB one,
which patch 1 now handles.

Checks: W=1 builds of rockchip-iommu and drivers/gpu/drm/rockchip are
clean at each commit, on arm64 and on 32-bit ARM. dt_binding_check was
not rerun, the binding text is unchanged from v1.

The patches and this letter were written with Claude (Anthropic). I
ran the boots on my board and checked the logs.

Thanks for the review.

[1] https://lore.kernel.org/all/e725f663-43ab-4011-8635-f59eb016d148@rock-chips.com/
[2] https://lore.kernel.org/all/sashiko-outbox-249243@kernel.org/
[3] https://lore.kernel.org/all/sashiko-outbox-249247@kernel.org/
[4] https://lore.kernel.org/all/2e35a072-45ff-4438-a5d9-cd67cf8d1424@rock-chips.com/
[5] https://lore.kernel.org/all/cover.1796334467.git.pavone.lawyer@gmail.com/

Francesco Saverio Pavone (3):
  iommu/rockchip: Report the reserved regions from the devicetree
  dt-bindings: display: vop2: Allow memory-region
  drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

 .../display/rockchip/rockchip-vop2.yaml       |   6 +
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c   | 227 ++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h   |   6 +
 drivers/iommu/rockchip-iommu.c                |  32 +++
 4 files changed, 271 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

