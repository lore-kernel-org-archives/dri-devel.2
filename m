Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE2606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKesV9O1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93920112D6F;
	Fri,  4 Dec 2026 08:00:17 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 538F51128D8
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:24:23 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so2249005e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796365462; x=1796970262; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2lppYAAK9w0VpOSI6NPBhMAeE06J2JhCezctDOYzHLw=;
 b=FKesV9O1UWxd3AhT9Pw58+VBskVIuGCxX2y/7Bcuz4vZTHHiQQihZwTJojZf4dJ7QL
 7i6Fa94ryUWXikvFS1dpZWJR8OrS6Wz35H7tH/g66sx5P6loIMUcCImzOhNs4N2K4G5M
 IzFPj9/Pr0ibhl2ELeKN/DWswe9Jj1R3n4w0oPNcuVOIWZ6yRyDQuGRHcZ7tVDDmTu96
 UpsnbFslSi8wM87FiUgkXJJrcVn15dScjKQbxOHUVCO6NAgFcj55CD/6ghad6wwNnbYG
 0ggbTwBCi2F6eRntWZHh9x6v3yzEVcFGnj500NQMitV5nyl8tlW3dzL38/HncYQNOPyA
 PMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365462; x=1796970262;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2lppYAAK9w0VpOSI6NPBhMAeE06J2JhCezctDOYzHLw=;
 b=LgmSNj5KS5XouhssCAsEktAJHmZXi6GMoH2pocztFD75mC7xY2iNCkn9AeH3fZVU8w
 zph6HiAykDUBdU/eMu7UTANsMgJkQPLvFv5UskFauOWZc/1JXuA9mkzGD31Z0VW9Vc5v
 lIVJAg7JuvaYgaGjwUfPyQCHQ7nYiKVkv3TE8SyZRllwh3buAqg+zCeq0nYGMQ3kUYzf
 uONmpDyf3IaSE9AZo6F2E6QgOsWBwwaqnyfxR/7yAeh7jrCXnYKiMNORjPDlbTcyy228
 kduiGCPVGZV4FfOYFxH6gxfTkWvfJ6dx5URGq4QDy7h3wI51sa4uU+ka+Wwf7N774YQ8
 RkdA==
X-Forwarded-Encrypted: i=1;
 AL+hErGtTrr4BwRWithJKx2641v5dIp67Aufzxg6anHJCbdZQrZw2/mp9PGA3w9vQEm1Sk8JZtTExpwvYZg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9XY1JVGBSu8kSvuIai187B502h8rgWuibPdLSIuoInQZxIqtEh
 gGmCqtsdje/8wjApjJk5RSb6kJwfcIBJxUj0mIP0jG+7vRXYMWgpOjk=
X-Gm-Gg: AZFdTZfPqVjlp734//7f7P4fiRxXey/6LU+mC+gF0CNEqUYG8UN3tJ0C2gLgchAfOCK
 d8zFzTKa5ip6XqzvyAJ4byxbAwJn3uZ8p5NKReMjxiWLbt/wIvTkPTTnict+4JuKLWo1iooDIon
 wxZCHWn+AxhVHciEss7iAl5PTJ2g/H48QBNWHzRVIqrcPftwnhI9NYqF0ZSX1tieyztAZKFo92Y
 NwR2bIu3+2ZjIlbKqvvIuxy2Zkl6iwRy2B1ZGqb9CL4cxt3vUopceno2uc9rWoZgbm/kOWuRhLd
 wDrpdvDzJZwap6RREarAEj36xFRsjNjxK5W1iBUqLogZA7HUsQ0PYa7r54icbH57wFcRzGSbvgd
 Mi8cC6UQw558EQDnEUCUg/3l/8qd2P5ZCrAhi4+RvKnL0UHH3yZSlVMcX6KjB7F4ytcvtFPMWPN
 Hxdhi0lycGdnB568nVVXciXT8yVKWdRvA2FbNLjGAxNZ4PZ9A4QQ2Thp0yTai2s1F9u32WBXXhg
 cAcWvdqR5jHSC/PeTjlp+QIjHINjt1XwEocE/hU/KdHMPakocQT6blBsWv7sM/sHNxeiqm3r14y
 k6BtesY3GtNJqjHqS+kp3O59H1615y97I76RZs/S1WM3Bage8f8kVvQd2+6CS8b6TTK8q5JU81u
 YzNTStaZrOwU=
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id
 5b1f17b1804b1-4bbeb8c4879mr15642085e9.23.1796365461529; 
 Thu, 03 Dec 2026 22:24:21 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 22:24:21 -0800 (PST)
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
Subject: [RFC PATCH 0/3] rockchip: keep the bootloader framebuffer mapped
 behind the VOP IOMMU
Date: Fri,  4 Dec 2026 07:24:07 +0100
Message-ID: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

This is the series Chaoyi asked for in [1]. On a ROCK 5B+ (RK3588)
started from EDK2 the firmware leaves one VOP2 window scanning out of
its framebuffer, and the VOP MMU faults on it: first when the default
DMA domain is installed with an empty page table and, with the fbdev
client on, again when the VOP is moved to the private domain of the
DRM driver.

Patch 1 makes rockchip-iommu report the reserved regions from the
devicetree, so the core maps them 1:1 in the default domain. Patch 2
lets a VOP2 node carry memory-region. Patch 3 gives the same regions a
1:1 mapping in the DRM domain and keeps them out of the drm_mm.

Tested on v7.4-rc5 on the ROCK 5B+, with this node added to the board
DTS by hand (not part of the series):

  reserved-memory {
    fw_fb: framebuffer@e6810000 {
      reg = <0x0 0xe6810000 0x0 0x00e10000>;
      iommu-addresses = <&vop 0x0 0xe6810000 0x0 0x00e10000>;
    };
  };

  &vop {
    memory-region = <&fw_fb>;
  };

Boots with rk_iommu errors in the log:

                              fbdev client off   fbdev client on
  v7.4-rc5                    3 of 3             2 of 2
  series, no node             2 of 2             2 of 2
  series, node                0 of 4             0 of 4

The two "series" rows are the same kernel image with a different DTB.
With the client off the errors are the two "Enable stall request timed
out" lines at 0.2 s. With the client on the same two lines come back
when the compositor starts, in all four boots, and there are one to
three page faults on the firmware buffer (0xe6810000 and up), at 0.4 s
and in two of the four boots again at that point. With the node, the
VOP group lists the region 0xe6810000-0xe761ffff as direct in
reserved_regions and the log has no rk_iommu line at all.

I watched one boot with the series, the node and the client on: the
TV shows the firmware logo, then the kernel console, then the desktop,
and never loses the signal.

Robin, on the points you raised in [2]:

 - rk_iommu_probe() does not touch the hardware. For the default
   domain the page table is first loaded from the runtime resume, when
   the VOP resumes through the device link, and by then the core has
   already created the direct mappings. rk_iommu_enable() still does a
   force reset first, with the window running; I have not changed
   that.
 - The switch to the DRM domain is different: it happens with the VOP
   active, so rk_iommu_attach_device() turns paging off, resets and
   loads the new table. Patch 3 has the region mapped in that table
   before the attach. The logs above show no fault across it, but the
   reset with a live window is still there.
 - The IOMMU starts runtime suspended and I found nothing that resumes
   it before the consumer link exists. On suspend the driver turns
   paging off, which for a 1:1 region addresses the same memory, and
   on resume it loads the same table again.

What this does not cover, and where I would like your opinion:

 - Patch 1 uses of_iommu_get_resv_regions() directly, not
   iommu_dma_get_resv_regions(), so that patch 3 can read the regions
   on 32-bit ARM, where IOMMU_DMA is not there. On 32-bit ARM the core
   maps nothing (the default domain is the identity domain) and the
   ARM DMA mapping installed for the VOP is empty, so until the DRM
   attach nothing is mapped there. Compile-tested only on 32-bit ARM.
 - The region is reported as direct, so the core keeps it as a
   required direct mapping for the life of the device. Is that
   acceptable for a buffer that is only needed until the first frame?
 - The IOVA space is 32 bits. A buffer above 4 GiB cannot be mapped
   1:1; patch 3 skips it with a warning, patch 1 does not check.
 - Patch 3 calls iommu_get_resv_regions() from a DRM driver, which no
   other driver does. Should this be a helper in the iommu core?
 - The mapping and the hole in the IOVA space stay until the domain is
   freed, because the driver does not know when the old buffer is read
   for the last time.
 - The power domain of the VOP is switched off as unused when the DRM
   driver binds late, as a module. The picture is lost then, whatever
   is mapped. I saw that on v7.4-rc4; not retested with the series.
 - Nothing in mainline writes the node. The address depends on the
   mode the firmware picked, so the firmware has to add it, the way
   the exynos7870 boards describe theirs for the decon.
 - VOP1 resets itself and turns its windows off at bind, so I left
   rockchip-vop.yaml alone. Not tested on VOP1 hardware.

dt_binding_check is clean for rockchip-vop2.yaml (dtschema 2026.9),
and so is CHECK_DTBS for the board DTB with the node added.

The patches were written with Claude (Anthropic). I ran the boots
above on my board and checked the logs.

[1] https://lore.kernel.org/all/2148a630-6aec-40ee-9c82-3541c65e87bc@rock-chips.com/
[2] https://lore.kernel.org/all/2ea06ad1-779d-47fd-aa7a-20aba129d14e@arm.com/

Francesco Saverio Pavone (3):
  iommu/rockchip: Report the reserved regions from the devicetree
  dt-bindings: display: vop2: Allow memory-region
  drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

 .../display/rockchip/rockchip-vop2.yaml       |   6 +
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c   | 121 ++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h   |   2 +
 drivers/iommu/rockchip-iommu.c                |   2 +
 4 files changed, 131 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

