Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAD7606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLUPdEBh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C5D410EC81;
	Fri, 18 Dec 2026 08:10:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E70E10E479
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A508B620E8;
 Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797581398;
 b=X7+86cmKF0W7RtCVY9xhCCM8sWudgtxAknNEdDkNOiXRqa0KpWOoJrdbDEj+gMAsi3tb
 g0eDBUd8uEEhUFOK/5PMNdKzRJr2un3BJhSqpfayq3SN0ma3YbORG/Q3AzFoyolNLWBtE
 8VrYIt6O5KJOmqm1LFvpsx6onjxAlcU0qgwDv4rVFUVKMZwQtXYdVC97wdk/YfTMuJxHx
 uAvUww3kAJDOd6IjW7cdLfpoZZbj4v3mnjmkXPkyh+Jk3RC/x+gL5zQOh7ouu7Qc6xUuj
 tj7dnShTCWSCtA5wdFu6nSjloyA5eZ4qqLPalUMGvkI3sSKsRORL/ree+f6KmebHp+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797581398;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=/6s89k3/Og5181zfoZ0WWdhBARn8HCAPzp+axFmMNnE=;
 b=As0+pQVHX11/FSmRPsFh2eJL3WdfgCtuulZeEGYGwLZK6s7R/UuBXmw8KmzpKOXTOJyU
 w0q7+ElGhrSdUlP+d21PsEkrsQyupnzSXQp2q0dQudfNThGN2Gvae8+ZNDuxl+D8sFS5/
 mttcwzYLOQwk5zfoUlWkawF57eAerVSW1zJg3vj6+mLuK5GrQ0p0pggSljzcHYJq5lGC1
 lhQ/GW2ocFrWRzJZ5LnpFytCx450u/vjtWNX1KNZfpN1+AxUcezoKMZAKpgP9gFnY5D4Y
 MnT8MULRN64w4tCerJixAFf1mcP8vNVZmRU3rMUEtkAFS7upjGLQGatZOxgYHDOu1Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D91EB1F000DC;
 Fri, 18 Dec 2026 08:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797581398;
 bh=/6s89k3/Og5181zfoZ0WWdhBARn8HCAPzp+axFmMNnE=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=XLUPdEBhxPcwGFmYRkLk+Cq9AEB/YcLQAQmU7Zmyqf031PCntB2gULNbR9Z7wr8Zc
 zt2r+6UcsMFCqzrbwYPYc7RjqjYzN3HPqE/EhaTBx8g/pDsJr+lGCm5RUQUls8DHtV
 Rnu6KQ9oe3YW4RlicW5dJ3B+fbHkB4mUTrivFZ7137gxRWJVLzYWZLU16WLm/3rfHM
 jFpK3tyl0XvADi31IwMIw+3yXMS5vnOXOVf8jOiuA8s8o4k/xn5UjicUshdtSGjO7F
 RhmCYYL27MaWyFbQKkPFQnFI3lAt0LbSzY10Y498mRjUlrGhmRhuWgvChmf9pENTFF
 oncfv/2oioBQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3CE2A4969E;
 Fri, 18 Dec 2026 08:09:57 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Subject: [PATCH 0/5] drm/meson: Add RDMA channel support
Date: Fri, 18 Dec 2026 08:09:53 +0000
Message-Id: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFLqJGsC/x2MQQqAIBAAvyJ7TmiVIvpKdDBdaw9qKEQg/j3pO
 AMzFQplpgKrqJDp4cIpdsBBgL1MPEmy6wxqVDMqXGSgkqLMLhjpu9BoSU8HQg/uTJ7ff7btrX2
 tCXKhXAAAAA==
X-Change-ID: 20261218-meson-rdma-f12131ce35b1
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=1482;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=pB0iKC48pPIDWuevnewzTBJxODyAIevXk5kCir5nXiI=;
 b=rB8TEyDfp72MDbYwXzCBy72MmxI41DTETZw3i860vI8ZZhearuEaGOxrn3fM926UvaZszgvnd
 HcCq9p4+FC/CaMmVqUjBcNpAOtRCGRExUJ8y2ufTDh40Pk/UHEisF8z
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


