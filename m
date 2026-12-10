Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203F1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=uJbENtLQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90CE910ED1F;
	Thu, 10 Dec 2026 02:21:19 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EDEB10ED1F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1796868419;
 bh=CCMZhrw8KV6hbFjtbkwep1QwNnek+WwJXUcDRnpif3c=;
 h=From:To:Subject:Date:Message-Id;
 b=uJbENtLQRBnge7jVnFBTJ8+IuxiU8aAaEdvhqQsw8yDP9+mE1OY7erP9LKgkxuInp
 N70tMqg4dY35q3ijSD0uK0GaYSa4tmlgmmi0+36THoRvhNQndXVcykCkLYhEXc8Iid
 mJOXKcQEbqFFtVPC3h1W1SG3/qAMoPPSAQ/9nzK4=
X-QQ-mid: zesmtpgz7t1796868417tbecee2e0
X-QQ-Originating-IP: P1mORb299IpdApxhNLk3BykiOepw5Sx16Rh23nXRTr8=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 10 Dec 2026 10:06:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 929752949652369488
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Simon Xue <xxm@rock-chips.com>, Tim Surber <me@timsurber.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: [RFC PATCH 0/3] drm/rockchip: Move the VOPs to the IOMMU default
 domain
Date: Thu, 10 Dec 2026 10:06:48 +0800
Message-Id: <20261210020651.167-1-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M3ziZXKDk+iOsA1Io5b23T8grIc9zcWFmwQZ5iX46h/dGfaRiD3GOdsM
 gqH70RJWIy6Kk8ZZs5gx2h+gmOnecrmyZ4ngsudwjBzMvucrixT8JRdthVdYfs8rb8pA33s
 iSRlF6IXaBgntFZuBeUne0vnDzHIcL46/6ZpeMmhmVm4rS2nsIJQpKr9C+qamAETNN4uhgr
 S4WUOxjQ4THZ0ZKET4idXwbtI0kHo6FJ+/o/jGX1QtQkuuGAVjqmHXN+PBXH5/7CxUWnJ5Z
 7XG4qonl5BxGXk07MmC5f2f6iu2QqstYaIqZPGrMIvLYcNQieEdBr95YCov6L3DUPZo2xxv
 /sMyTb5DexdaqQtCrK6ZuhWQ4jPPEZsZSGTBB8lVcKQ8nidbqpCA2Xcvc6rmeEBDz4cldM3
 c0DeoHtCw8PEkeh6ISB8c/quj2EIX7b+ul0UTPNkU87Yw9ik5dJckSYemfD3OUsrvhKlPPX
 +tqw/dJErNOYd6n0N6BSA0BOFKnaujze9fw/GXGo25Wkq5uQTyKR2BbRNruzWgrMNmHCVoV
 b/C5EHNIeZtGtz8BO6zk+23gJH8+/aR2fOLJlvFCCPlN4fIewO0XgbHpfcLCnjMBYiLDvOR
 hNwgFSQkuBXROO4AW8bi8VE+yqZDtVKMiMP3hnLQ6k8HuxDmrz0wqWR/QNVmRBr16aFk/+C
 j7umQWWRSwI9CPU7xVLlCShhsaBlGjtFzX5cdtDYlhZyWp+j2uzPnxDiE2U+ayv113w1FCj
 Y2ElCQ+JlQ6S4IVLWJ8nSO3p39UyC9YwhK7EthEker4450Xb9T1vZAu8ozF054m8youqycw
 f0vxsUNjY82mbCaI82IvAJdZZ2PJNPoyyqKfeCoA0sUkNV5t72tZQDyVTYn23Pf+JgzHF8G
 9ZKOLEko8B3nb71GjvxmT0wWpQdgLIiGBhDtNK6Qhs+JAe2dRS492L30W+MuY4CpGtTPbnA
 vWMghWSr2+O8m5rGWcK0JwrVDRWLFg8RVcjthQz7HayhD0JFK7neirG0gTi8pfVtwMMeCf2
 BivkCjUgFQ+atz5oVF
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

This series is based on a suggestion from Chen-Yu[1].

Its goal is to convert the private domain used by VOP to the IOMMU
default domain and to replace much of the custom GEM code with the
GEM DMA helper.

To achieve this, we have three patches: 

patch 1 follows the approach in drivers/gpu/drm/exynos/exynos_drm_dma.c:
keep the core-owned default domain on the first IOMMU-backed VOP via 
iommu_get_domain_for_dev(dev0), set drm_dev_set_dma_dev(drm, dev0) for
allocations, and attach any remaining VOPs to that same domain with
iommu_attach_device(domain, devN) (detaching on unbind). In addition, 
we drop a large amount of custom GEM code.

Since VOP always in the IOMMU default domain, 
rockchip_drm_dma_attach/detach_device() is no longer needed, so in
patch 2 we removed its calls from the VOP1 code.

One more thing was left unresolved in my discussion with Chen-Yu:
the VOP2 AXI reset also resets the MMU. Since the MMU is unaware
of the reset, we need some mechanism to ensure that
rk_iommu_enable/disable() is called at the appropriate time.

IOMMU does not expose a direct interface, so my idea is to adapt
rockchip_drm_dma_attach/detach_device() accordingly. The key point
is that iommu_attach/detach_device() indirectly invokes
rk_iommu_enable/disable() when switching domains.

This is what patch 3 is intended to do. It introduces an empty paging
domain, so basically the flow goes like this:

- rockchip_drm_dma_attach_device(): empty domain -> default domain
- rockchip_drm_dma_detach_device(): default domain -> empty domain

Therefore, we need to carefully insert these helper functions that
explicitly control IOMMU enable/disable around the AXI reset and
vop2_enable(). This looks a bit ugly, but I haven't come up with a 
better approach for now.

This series works well on arm64. If arm32 is used, some
additional patches are still needed[2].

[1]: https://lore.kernel.org/all/CAGXv+5FnL8HXNSmUSws6Lzzy0nMV8kj2Vs3yZ3EAh=ScmizCuQ@mail.gmail.com/
[2]: https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5561288e22@nvidia.com/

Test:

I performed the following tests on RK3588:

- bind/unbind() test
- enable/disable() stress test
- resume/suspend test

And basic GEM functionality, including:

- Panfrost GEM -> Rockchip GEM import
- Rockchip GEM export -> Panfrost GEM
- dumb-buffer dma-buf mmap/vmap, userspace mmap

Please let me know what you think.

Chaoyi

---

Chaoyi Chen (3):
  drm/rockchip: Use the IOMMU default domain and switch to GEM DMA
    helpers
  drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()
  drm/rockchip: vop2: Restore DMA domain after the AXI reset

 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 187 ++++++++----
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  13 +-
 drivers/gpu/drm/rockchip/rockchip_drm_gem.c  | 305 ++-----------------
 drivers/gpu/drm/rockchip/rockchip_drm_gem.h  |   4 -
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c  |  27 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c |  28 +-
 6 files changed, 181 insertions(+), 383 deletions(-)

-- 
2.53.0

