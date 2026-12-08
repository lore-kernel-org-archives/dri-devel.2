Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DE4606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYWyGSje
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CA4E10E1FD;
	Tue,  8 Dec 2026 03:55:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A84410E1FD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:55:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE7F7452E3;
 Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796702136;
 b=RsKqUIuDSu2TNQbDq/LUA7OwBPqFic/qTjQpvQQEykqKX69o4H1+QHtAVIcqlrnHf6oG
 W3Kfa+ljVHSqBL8omZWtUfqhb6waWBkRxjeder/e9j6FBzmFbVMPRHA/VkZFwZiH/cL+o
 khLP26Th7qhlZ+O4Ws61tX/zmIxVG0zynJ7mtxEu+fDtzK8wlrZ3Dm//oEXXB4PSJmKg8
 W836urgAH/AP8m1yFf6lx0JgE15EiKdyiFBoPZAmgLpZ7ln6OdGYm3B13Mbja3v3JZMwQ
 78RB2y3G8AQQuxDB00UVIkjPiAbrlW7stJq5LWoG6QZUTBe1r9XzPEKd7f0MWTfRY7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796702136;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=hlHDGnkqqBv3kfy478r0Gcs44GKzGJcWr631rcAPzFc=;
 b=Ak8hxvwYfDZZBefhL8qe5LD2XkyYhehjM5Eu5g0zyOL0Il3WLPZxjPkJYqOBrOnTvge+
 SzvjqsY0y7j4XTW7sLaK+63haq1oAe7HQK1vmzCX6Pnw8WCNMujuoXn4OrcDR0AV96MG/
 Fz1E9hThZAB/0NomOv7cfsW0K7kUCbZJiKNC/EuX03OFWs+JhvP7nmvKYy9LM9vQfn0Gv
 b917diJQUQxGEopJ3PZfSCMfzd2smfXfNRJtLdy6KvPTlm2wHg3JtGt4DfQtsuV54fzRm
 58z9MCVdkmJqxkOIwHxVYHWAqRJXvDdh9QuboDbjo0YaPIx51n9TkI9LAPSWbQbtPRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A1A5F1F0092B;
 Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796702136;
 bh=hlHDGnkqqBv3kfy478r0Gcs44GKzGJcWr631rcAPzFc=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=dYWyGSjeqdq2RO14849HHAF1eIpxXI4i9+CL14Qor+Zsy4BvQiu+L231Nle81aiqC
 ZwaokfFLBr/3Y6UqwCvk9hW7JFRlLLv80+kGDrlGE/xC1xG0wN7zaxxIH88r0BALTM
 D4/IQxA+W1NfwtbVK4QB7ETDpj31tOPOilcjt6vnR5NQw9vaIzbwqtQi/vPXAnWdkw
 gfbJ1i424jgZ13L5XliCrkwJOobL7JNpKFTk7ql2O99iDb57MoYcTGRGnitQTfr3mW
 WXgMtAspaShN2GsXTnVBoC0S6BUSdn8bT2GBd+9wV34mhtaL6UxG6iDWhWFl2xvVQu
 ihM4ClIFwPUew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 333C251113;
 Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay
 <devnull+thesnowfield.sakurapi.org@kernel.org>
Subject: [PATCH v2 0/3] Add Rockchip RK3308 VOP and RGB LCDC display
 support
Date: Tue, 08 Dec 2026 11:55:31 +0800
Message-Id: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALN/F2sC/yWM0Q6CMAxFf4X02SajIBF/xfiwziLTOEiLxITw7
 276eG7uORuYaBSDc7WByhotTikDHSoIo093wXjLDOSoq8l1yC3qs2ncCddpxtCTO/JQC/UtZGd
 WGeLn17tc/2xvfkhYSqQ82Jsgq09hLNPL2yIK+/4FLNCTDYoAAAA=
X-Change-ID: 20261206-b4-rk3308-vop-c9205bf1e294
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>, 
 Yuanpai Zhang <ssp97@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796702133; l=1367;
 i=thesnowfield@sakurapi.org; s=20261208; h=from:subject:message-id;
 bh=2A8LYGUYxlY6XlNPrvmX1bcfUAByPdj+DLMHp1xcTKI=;
 b=QRkoijXoFyFwaVqCP5kH4d9Hxw8PYTG9/EEFW94UTeqWjWuXo/cex7pY7Zq4TFBO3KCkGrIki
 FugiUVM6BSYDuWH5ox+PdEq7OFD/xXiLwI3p+za3+2LW1evf1G3EGyS
X-Developer-Key: i=thesnowfield@sakurapi.org; a=ed25519;
 pk=Dqfco+7n8ei1aHjpgdKFE7199peEjAWgpdn1VbeKKCI=
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/20261208
 with auth_id=1787
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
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
Reply-To: thesnowfield@sakurapi.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Video Output Processor (VOP) and internal RGB LCDC display
support for the Rockchip RK3308 SoC:

- Patch 1 adds the "rockchip,rk3308-vop" compatible to the rockchip-vop
  devicetree binding.
- Patch 2 adds RK3308 VOP support to the drm/rockchip VOP driver, reusing
  the shared VOP 2.x (PX30) register and plane definitions.
- Patch 3 adds the display-subsystem, VOP controller, and LCDC RGB pinmux
  nodes to rk3308.dtsi.

Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
Changes in v2:
- Update RK3308 VOP max_output resolution from 1280x800 to 1920x1080
  per Chaoyi Chen's review feedback.
- Link to v1: https://lore.kernel.org/r/20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org

---
Chiyuki Akatsuki (3):
      dt-bindings: display: rockchip-vop: Add RK3308 support
      drm/rockchip: vop: Add support for RK3308
      arm64: dts: rockchip: Add VOP and LCDC pinctrl to RK3308

 .../bindings/display/rockchip/rockchip-vop.yaml    |   1 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           | 102 +++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c        |  40 ++++++++
 3 files changed, 143 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-b4-rk3308-vop-c9205bf1e294

Best regards,
--  
Chiyuki Akatsuki <thesnowfield@sakurapi.org>


