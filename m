Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67DB606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04E40112C00;
	Fri, 18 Dec 2026 08:34:37 +0000 (UTC)
X-Greylist: delayed 301 seconds by postgrey-1.36 at gabe;
 Fri, 18 Dec 2026 08:11:04 UTC
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5628F10F09C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:11:04 +0000 (UTC)
Received: from [127.0.1.1] (10.18.11.241) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 00:05:57 -0800
From: Ao Xu <ao.xu@amlogic.com>
Subject: [PATCH 0/5] drm/meson: Add RDMA channel support
Date: Fri, 18 Dec 2026 08:05:51 +0000
Message-ID: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF/pJGsC/x2MQQqAIBAAvyJ7TmiVIvpKdDBdaw9qKEQg/j3pO
 AMzFQplpgKrqJDp4cIpdsBBgL1MPEmy6wxqVDMqXGSgkqLMLhjpu9BoSU8HQg/uTJ7ff7btrX2
 tCXKhXAAAAA==
X-Change-ID: 20261218-meson-rdma-f12131ce35b1
To: Neil Armstrong <neil.armstrong@linaro.org>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: <dri-devel@lists.freedesktop.org>, <linux-amlogic@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, Ao Xu
 <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581156; l=1482;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=pB0iKC48pPIDWuevnewzTBJxODyAIevXk5kCir5nXiI=;
 b=x2xw0L2P8vpmODR3tsOOjCWOEVmJNCj1J2l57sCyhbVgVKFtfQjJLtR8MikUBe0JfnezqQ9bG
 TgfYlLx/iQ3CUZ4G3MAqZDBNw7qj5knmfO2nFvW8flfD0ZFmLbIlzUw
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds RDMA (Register DMA) channel management support for the
Amlogic Meson VPU driver, along with the necessary device tree bindings
and DTS updates.

The Amlogic VPU embeds a Register DMA engine that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
interrupt (SPI 3). The current binding restricts the VPU node to a single
interrupt, and the driver has no infrastructure to manage RDMA channels.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
Ao Xu (5):
      dt-bindings: display: meson-vpu: allow RDMA interrupt
      drm/meson: Add RDMA channel management
      drm/meson: Add RDMA register buffer management
      drm/meson: Add RDMA channel hardware configuration
      arm64: dts: amlogic: add RDMA interrupt to VPU nodes

 .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
 drivers/gpu/drm/meson/meson_drv.h                  |   2 +
 drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
 6 files changed, 652 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-meson-rdma-f12131ce35b1

Best regards,
-- 
Ao Xu <ao.xu@amlogic.com>

