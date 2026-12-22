Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8061606A687
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhsYVGF8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2394D10EC2D;
	Tue, 22 Dec 2026 22:32:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0377410EC2D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C708F43E53;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797978750;
 b=R+u6rbmwNunWYJDEA/4zRu8GvO4D43NkWjQyebd2UBQ8XFD4GxtSxNn58kQT6bFJ0dEB
 XXyUJXoufEXbBddHYt/cJvNUrOXrNo9aJ6YXeeISaGq3tm3Y7cgrB0iUb2tP7H6r8bZkX
 a/n4RPsq8SVyjMehLJAv9iD1XSfltiRKHDEIX/UQcV0mxv1Q6izMbgMnSidEYd1vmQ2tt
 9u/9CrUSB8ftvyojHMWh2VJ+jNwEtJoxxcHTKXRMmPLM61iGDEur0bbbuvHn6CtboX0Jy
 zvccPMOoRRAzl65oL92/tRzAAuuRyZ0F6yZH8kHS5+BYaahgA4bpYPoxTvo5nsGzXZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797978750;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=qBE7WoCwGZzQDtDKM4Y7w99sjyEHtBUo54HTCa7dNSk=;
 b=Ux5RdGYktfoThTDaBGE18TVTXE4CBgWxzWOLCD2zjqlUhjZ4kGw3dv2Cw2u5waMUSLZj
 1SM3q0aup7/omgi7tIe7PVJcPA7Z1TIMPNHhmmC2ywF+0RW3RqrAk7ZBJgGqUzkqouhIF
 LzwYivR6L1htKgokzL2t1Wj3Lvru51VWjYT2eR514c3tibKSKdZNc3cFYsiKZrtRnru2m
 4y9lxDOouRdUiTJnLtbWUOQcHJ4nRoejs/mtR7YtNOvmUA4epYDkgb4cNfbq0nIYuhjoc
 y9GOM/MaUMJzUeTnmx34lNf7hu7i45aITA5cjzW4bkRrASVozbbY3tw7Cs7XuXq1+FQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 165251F000D9;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797978750;
 bh=qBE7WoCwGZzQDtDKM4Y7w99sjyEHtBUo54HTCa7dNSk=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=UhsYVGF85N2F/JXVibmI2pKXKwcJYcokPmf3cdGnfcsujrGNvUYv6GmxWB5NfvY9R
 tAokcvr8lveLNL/l0iqMndWGI8KC1YdX3zBLb7K/CZF/esD6Av7yCwXVGz+Iry/85Y
 8MeleSTtPO7+nwasdi8SP701F1KOmW0tR3xyHHrYlI+pMpGeOEGkg3JdRqPUNFRHCP
 FAzZAUz9yP+8V/Xj1o3semVvHBFDR5FheUtt0kMQXIduz7sy0u3tPo/Fu+nnTEme5v
 5fC4nNr6VpUA5hsXvgKGDXaLY/VLJkJlZaDP3zcI0iO2BLzAQ7X1zgQ3W5DjCusq6f
 tGrCvnXsq7bxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 822C356BB0;
 Tue, 22 Dec 2026 22:32:29 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH RFT 0/7] drm/meson: convert video clock handling to CCF
Date: Tue, 22 Dec 2026 23:29:49 +0100
Message-Id: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN75KmsC/3WOzU7DMBCEXyXyGUf+SRqnQqgnHgBxQ1W0dtbBY
 MfFTiukqu+O21Sc4LYzmv1mziRjcpjJtjqThCeXXZyL4A8VMe8wT0jdWDQRTGy4EIJC8HRMgS6
 RGmNpKzVXjeW6F0DK0yGhdd834Bt5eX4l+9XMR/2BZrmi7rGEX8dSt9yzAXOGW922elzbOKPFj
 fNQmGCWmIaZnhrKqOmNYko30MG4K4Pi5ExtYni6ov8ArbOHg/eD8dF8rhQE2WLXsU4xuQPv0Nc
 2/YPgTAguVCPrMksywSmnAdLi5lr7Y8A5l3PyuynGyWMA53/3aMhIiwhu2VbQ6N52nZBm7Dcam
 eqZQm1lLxRabI0EJVulGrK/XH4AKlmpppwBAAA=
X-Change-ID: 20261222-aml-drm-to-ccf-53b184f1b92a
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4908;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Cu+GMkAYG9d9ZgX+Un6YnUO7Xz/e9+/D7lLIBAbR+qY=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr4IX7nb/nzSmbX9XPan135Y8k47vj3/we68/Xs35i
 nX5LTWnjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAic5QY/kekFO49VLHjYJH/
 Yzf57/+/TdizmbX+h9+aRY/YZSZyyu9gZHhjfcpw903+lU6Ts/+tbno/zXeR4ZyWn/capF/LOU2
 f/4MJAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The meson DRM driver currently programs the video clock tree (HDMI PLL,
vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
through raw HHI register accesses, including open-coded per-SoC PLL
setup sequences and lock polling. These clocks belong to the clock
controller, which already exposes them through the common clock
framework (CCF).

This series converts the driver to the CCF. The VPU node now describes
the clocks it uses, and the PLL programming is left to the clock
controller drivers. The VPU interrupt clock is also handled through the
CCF instead of poking HHI_GCLK_MPEG2.

Device trees without "clocks"/"clock-names" (downstream or
bootloader-provided) keep working: the driver then looks the clocks up
in the clock controller node and warns once. This also keeps the series
bisectable, since the DT updates come after the driver conversion.

Patches:

 1: updates the VPU binding.
 2: acquire the clocks.
 3: fallback for old DTs.
 4: converts the driver to the CCF.
 5: describe the clocks for G12A/G12B/SM1
 6: same for GXBB
 7: same for GXL/GXM.

Tested on GXL Khadas VIM1 HDMI.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
Ronald Claveau (7):
      dt-bindings: display: amlogic,meson-vpu: add clocks and clock-names
      drm/meson: add clock enum and name table
      drm/meson: add legacy clkc provider lookup for old DTs
      drm/meson: vclk: convert to CCF
      arm64: dts: amlogic: g12: add VPU clocks
      arm64: dts: amlogic: gxbb: add VPU clocks
      arm64: dts: amlogic: gxl: add VPU clocks

 .../bindings/display/amlogic,meson-vpu.yaml        |  48 ++
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |  24 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |  22 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |  22 +
 drivers/gpu/drm/meson/Makefile                     |   1 +
 drivers/gpu/drm/meson/meson_crtc.c                 |   8 +-
 drivers/gpu/drm/meson/meson_drm_g12a.c             |  30 +
 drivers/gpu/drm/meson/meson_drm_gx.c               |  30 +
 drivers/gpu/drm/meson/meson_drv.c                  | 127 ++++
 drivers/gpu/drm/meson/meson_drv.h                  |  41 ++
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         |   2 +
 drivers/gpu/drm/meson/meson_encoder_hdmi.c         |   2 +
 drivers/gpu/drm/meson/meson_vclk.c                 | 702 ++++-----------------
 drivers/gpu/drm/meson/meson_vclk.h                 |   2 +
 drivers/gpu/drm/meson/meson_venc.c                 |  25 +-
 drivers/gpu/drm/meson/meson_venc.h                 |   2 +-
 16 files changed, 519 insertions(+), 569 deletions(-)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261222-aml-drm-to-ccf-53b184f1b92a
prerequisite-message-id: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
prerequisite-patch-id: e57efd47f102c875c1352d2ab7f4bd41abaf5dc9
prerequisite-patch-id: 4c7b6eda67e0586be7749f290843130a569470ce
prerequisite-patch-id: 10457a93fc1d0697698a612e70c9b07e8e41abb8
prerequisite-patch-id: ae0b6b910f2a9b4adbabbd557f1e4c5fb8cedcae
prerequisite-patch-id: 0b9b30d61296fd0a1047374e5b66ce6ba96138e6
prerequisite-patch-id: 124aa654c0709a75b6fc50a1f9eb90a7c1354b73
prerequisite-patch-id: 7f372817cbf0f5d102cd9a82403bb05dbd8e5c6e
prerequisite-patch-id: ea484ab10644ba2dd2f16399e844450b0719117a
prerequisite-patch-id: feae7bf27ca4812891f3a182989a9f8213aa77d5
prerequisite-patch-id: 056fa6c49de3d5c912458601951cb358ce3a02f4
prerequisite-patch-id: e5d0dae078c94167be3811886c67293376fc7a1b
prerequisite-patch-id: 0f7331fe5205cdb163dc20cdaccff4a027648139
prerequisite-patch-id: 338a6cfcd47632de0c7e41fdf2df90527be36ad5
prerequisite-patch-id: 1c25b6602fce7aa5e8ccaa4ca57510551ca775c6
prerequisite-message-id: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
prerequisite-patch-id: 6a50055860927886aae02d59a3b38debd4a15eb9
prerequisite-patch-id: c1798c8d7269c21caec2d80538777179ae1291c2
prerequisite-patch-id: f930eb6c0343971d130e1d7d42760dea7fad0f5c
prerequisite-patch-id: fc82b70773eea5ca58075749e3b96a63d1117961
prerequisite-patch-id: 7da6f023776349a8966f78284277e652c48283c4
prerequisite-patch-id: c386e0cef3ff284be6d89b37822b380c8cf3e039
prerequisite-patch-id: c11e17b606fdaa14f165942b7cdb11a07aacc339
prerequisite-patch-id: adb20cc26790c292a8e05e3d53ec3c7e0c79065d
prerequisite-patch-id: 3145dc3ada1aca8ddae51feca5df4ddfbb7f53fb
prerequisite-patch-id: 55d496638cdede9f3cb2cf9ac87f56d7e277dc2a
prerequisite-patch-id: da21a1211096ab39fa385d265bebb80fdb92c0a5
prerequisite-patch-id: 31f97ec829f8c277cf030a03ff6420c654eff570
prerequisite-patch-id: 2e3f1cec283bdf32ddfc0225e45003d64942e457
prerequisite-message-id: <20261102212843.1213021-1-martin.blumenstingl@googlemail.com>
prerequisite-patch-id: ec580b7e05f7cda2e89a86f9feab1963a57765d1

Best regards,
--  
Ronald Claveau <linux-kernel-dev@aliel.fr>


