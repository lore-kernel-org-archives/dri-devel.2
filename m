Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDDD60A381D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTu/AxG5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E109910E065;
	Fri, 18 Dec 2026 13:48:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C693C10E065
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6868B42ABA;
 Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601678;
 b=w/NP00FhOY+7u0wOwXGbqrzojgAMWdYPkrOcFPwMg9/zUAZwULYBjS9K/RBAF6TFiQs+
 VD9FWV9l3d7BZUnRpuz9RM5rQl4mui+tuBSElqYCxzuxN4zfQqxZZhwtpVpG5T+pcz928
 VcWfz6e2KwEmauCaquOlNBw26o82Apmy69h7bS82Wi65WXTujkmNzIrHi2RwCLGgI8EqT
 RbsmFkMRgfZDKf5oAT4fplFLoRDFiUS/IWkw+3Xc8VUAp9X+wMJiC4zjxMaIXm9WvZomv
 yIumAx2nAicOoduUGw2ykPQDuXYwQCmkaA6aqvuluLlHHy36pppD4WqLYtj7CPCg7uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601678;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=GzmOyLAJ0oo4rsEpTO8NVMINPEIsizTHd9r6L6t09B8=;
 b=eMNk9q5y71V3p5K0cuVmO3Yv8rngcD9wDho9fDyZJA1ski6nuLpEinPMZA6Lj1cbphoS
 xwZ624wsjcBKDqPPeA+IimJ+Gy9NJFiqeWZqecuDWiyFvgz36rYoEbAm7dce9ki050drw
 +3Uev62GMoQtuCOfQRpL5Z3w6xqxZhmNLFxwzB+BQBTj8slVZ66F3kx6BbSklrRzRj9Bt
 nR/8BlBUui6yZ3eqW0b+xwz3mSV7ewCbSH6+KixKIJm7wSIk155tvH+UIe/Zs2YyMT6bd
 Wam3viZlrqCjoWg3KBzvHGG29QtTsaPQFlITPOCnqI9J8Frw+JywYlwI6hW5WjhnW8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9DB8E1F000DD;
 Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601678;
 bh=GzmOyLAJ0oo4rsEpTO8NVMINPEIsizTHd9r6L6t09B8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=XTu/AxG5jAKjtIdGgqRMhg2s8w8iPM/541D6YlCYjcWzKziIXSnL6GWHO0EvMzhu0
 kSO+fqeVyNYaJ+9anL7Yjqq2CIEO/VfFmoLp7/CtTtErR88oBGcpzNo8ejUu2txu6e
 BS4xDsYnDRzJdOsRqQUWdj9CbEpHhPqGqOS3Xq4PErP+LGW4AUEKq4MafH2zYBeITh
 lsI0egKzQsjD0c1Xiqv+WPV1JNf+OU3DDMQF2rOIFUv2iNabiNHemq5G3KKw6KspgX
 tVFOWC0yPKjExWMZdBch+EGMYkmmv2xPAXQ1ITA3U3bo9nkq7PaIKAc/CyR5G/c55h
 h+cHfcznvw68g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EB33A55307;
 Fri, 18 Dec 2026 13:47:56 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Subject: [PATCH 00/20] (no cover subject)
Date: Fri, 18 Dec 2026 13:47:51 +0000
Message-Id: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIc5JWsC/yXMQQqDMBBG4avIrB1oEijSq5Qu2uS3jmgMmSqCe
 HdjXX6L9zZSZIHSo9ooYxGVKRaYuiLfveMXLKGY7M3ejTUNj9Ap8pJmTpIwSAS7JiA4671xjkq
 YMlpZ/9Pn67LOnx7+d55o3w+aB3zedgAAAA==
X-Change-ID: 20261218-meson-vpu-pipeline-38ded32cc133
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=5741;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=k6Q00ULYotd9h5Sf1PzzTO7E9Sg6+j7LKiSBqoZJ/CU=;
 b=DCbaY9mmg3q2f8yjEA28WdfU08u9GtNetS5o+cGJSLiYXAQLBR4heUl1VhdnqJzSNrt5txRYv
 ujDbikJcIXHCF5t2VStMAwfqGEu9GcrcJJZFgKcXk0eskPGOatren/a
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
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
Reply-To: ao.xu@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series refactors the Amlogic Meson DRM driver to introduce a
block-based VPU pipeline framework.

The existing driver handles VPU hardware configuration across several
large source files, including meson_plane.c, meson_overlay.c,
meson_viu.c and meson_vpp.c. Hardware-specific operations and SoC
variations are spread across these files, making the driver increasingly
difficult to maintain and extend to newer SoCs.

The goal of this series is to separate hardware block implementations
from pipeline management and SoC-specific hardware descriptions,
while preserving the existing DRM atomic interfaces.

Design overview

The new framework introduces four main components:

1. RDMA
   The RDMA implementation is refactored to provide a more generic and
   maintainable register update mechanism.

   RDMA provides the register update mechanism used by the VPU pipeline
   to synchronize hardware configuration changes with vblank.

2. VPU blocks

   Each hardware block is represented by a common descriptor and
   operation interface.

   Individual blocks implement their own initialization, atomic
   checking, configuration, enable and disable operations.

   The initial implementation covers OSD MIF, OSD AFBC, OSD scaler,
   OSD blend, Video MIF, Video AFBC, Video scaler and VPP
   preblend/postblend.

3. VPU pipeline

   A pipeline describes how hardware blocks are organized and
   coordinated for a display pipeline.

   The framework manages block initialization, pipeline state,
   atomic checking and hardware updates.

   Block configuration is performed according to the pipeline
   topology, keeping the hardware programming sequence independent
   of the DRM plane and CRTC implementations.

4. SoC-specific descriptions

   Hardware capabilities, register offsets and pipeline topology
   are described through SoC-specific data structures.

   This separates SoC variations from common block implementations
   and provides a foundation for supporting additional Meson SoCs.

DRM integration

The final patches integrate the framework into the existing DRM driver.

Plane atomic operations populate the pipeline state with framebuffer,
source/destination geometry and blending information.

The CRTC manages the pipeline state through its atomic state lifecycle
and triggers pipeline atomic checking and hardware updates during
atomic commits.

The legacy plane and overlay hardware programming paths are replaced
by the corresponding VPU block implementations.

This refactoring aims to improve code organization, reduce
SoC-specific conditionals in common hardware paths and make future
hardware extensions easier to maintain.

Comments and suggestions are welcome.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
Ao Xu (20):
      dt-bindings: display: meson-vpu: allow RDMA interrupt
      drm/meson: Add RDMA channel management
      drm/meson: Add RDMA register buffer management
      drm/meson: Add RDMA channel hardware configuration
      arm64: dts: amlogic: add RDMA interrupt to VPU nodes
      drm/meson: introduce VPU block definitions
      drm/meson: introduce VPU pipeline definitions
      drm/meson: add common VPU block definitions
      drm/meson: introduce VPU pipeline framework
      drm/meson: add OSD MIF block
      drm/meson: add OSD AFBC block
      drm/meson: add OSD scaler block
      drm/meson: add OSD blend block
      drm/meson: add video MIF block
      drm/meson: add video AFBC block
      drm/meson: add video scaler block
      drm/meson: add VPP blend blocks
      drm/meson: describe SoC-specific VPU pipelines
      drm/meson: integrate VPU pipeline with planes
      drm/meson: integrate VPU pipeline with CRTC

 .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
 drivers/gpu/drm/meson/Makefile                     |  10 +-
 drivers/gpu/drm/meson/blocks/meson_block_common.h  | 240 +++++++
 drivers/gpu/drm/meson/blocks/meson_osd_afbc.c      | 426 ++++++++++++
 drivers/gpu/drm/meson/blocks/meson_osd_blend.c     |  87 +++
 drivers/gpu/drm/meson/blocks/meson_osd_mif.c       | 265 ++++++++
 drivers/gpu/drm/meson/blocks/meson_osd_scaler.c    | 254 +++++++
 drivers/gpu/drm/meson/blocks/meson_video_afbc.c    | 177 +++++
 drivers/gpu/drm/meson/blocks/meson_video_mif.c     | 233 +++++++
 drivers/gpu/drm/meson/blocks/meson_video_scaler.c  | 324 +++++++++
 drivers/gpu/drm/meson/blocks/meson_vpp_blend.c     | 143 ++++
 drivers/gpu/drm/meson/meson_block.h                | 135 ++++
 drivers/gpu/drm/meson/meson_crtc.c                 | 736 ++++----------------
 drivers/gpu/drm/meson/meson_crtc.h                 |  12 +
 drivers/gpu/drm/meson/meson_drv.c                  |  98 +--
 drivers/gpu/drm/meson/meson_drv.h                  | 104 +--
 drivers/gpu/drm/meson/meson_overlay.c              | 738 ++-------------------
 drivers/gpu/drm/meson/meson_pipeline.c             | 315 +++++++++
 drivers/gpu/drm/meson/meson_pipeline.h             | 113 ++++
 drivers/gpu/drm/meson/meson_plane.c                | 458 +++----------
 drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
 drivers/gpu/drm/meson/meson_viu.c                  |  97 ---
 drivers/gpu/drm/meson/meson_vpu_data.c             | 202 ++++++
 26 files changed, 3906 insertions(+), 1915 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-meson-vpu-pipeline-38ded32cc133

Best regards,
--  
Ao Xu <ao.xu@amlogic.com>


