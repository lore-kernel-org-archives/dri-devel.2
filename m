Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B629D606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwOJr+dX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FCCA10E0D8;
	Sun,  6 Dec 2026 03:08:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B847110E00A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D668A6021F;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796526515;
 b=YVsauzhi9K8NTlZ9d2w8itSei+ekdztFXvErxHeRkXDV7HB27r2kNY7l7fBopD97xDZ+
 4+RvpcONmylutl5sRe0HzSfgamAFKl0C0IqxmraAnjb7dyiFEQMl7EmMTnWSJsrqkcX9q
 maEQNnfJdtdixbsaew3I9GRvJAMQAq2vMPOf2+NDOV+uPHytohALCtBLOIhkFXy+jY0o+
 0u292mLrWpSU+O8vCLqKctkTTVUxKia2+0zQo1M94Dlrro6PpeC8JpwJdvbOVdHBpKyYS
 KkUIxrDUE21rZs3AJXoXnNm9d4Exe7vKTLqVM02c1qqc+lpE/VKXTs4F23JhIsUNdEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796526515;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=9bNmEcz7syZ99FQxiwFTXuY0kt7VxTN8y0oH3h7OPig=;
 b=fuSQb4R52tRzI4Fff8WqL7xfQkhqegsxH2rbgYacsqrNtz2/uudg0XsL1cpRw8hWgsL0
 UGw+2MuxohHegYR3L9WHtbNZr4Vh3LeEk/y9s33vPo1jzFyccu9qLe0v1C4GDms2LWSCD
 pvP5jNtXyo2ZJ2G0c7p3xVOzEh51Ho2JlEs8LhZCDfgXKesNg5G4FVl4m8u/ebJnIeA9H
 h+kiD/wFJL8Yu7CZm6FjafBfxCHi610NCn+icWrNiID2FUPgDDVoczqQ/02VUZKxO6c2P
 gihlm5o7f6Mtjh4/WHyrYWhEq45o4JHaXpxBtnUgjb4q4bGw6cY0L25t1rzbp67p+jQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 167191F0092B;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796526515;
 bh=9bNmEcz7syZ99FQxiwFTXuY0kt7VxTN8y0oH3h7OPig=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=TwOJr+dX8SrnRErkGC5V3Do7ZvuQ/Hhv+v8G5XzHwjXfkzL+q4Lr5fBTWz/227EFo
 aUOScCOLJzxjA6g+rSaDogH5//5LE4UzjBZKDTPBnUbiXPKNpnm8AVwECCYIWCLq93
 ++hOX1ggqkdrgmO3Y3TAXqC/NPpOT/U8CzEz3seW5WzWP93FiVpyWJsG98RAeI+qRj
 0lMgpud4eXFSnY+cn508WmGhArTbCNhKbNY78+hqghjGTscu6quIgcUNFOS+M3MPhf
 HAr6jHw327JY0WrEJNyYqrgyKZ7KrUA3Ic21nsznP8jfJwZcUtSwY3yFuapzeVOqs3
 /Hbaoa2Gq4Tyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8521B50584;
 Sun,  6 Dec 2026 03:08:34 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?=
 <devnull+matemolnar88.gmail.com@kernel.org>
Subject: [PATCH 0/5] drm/rockchip: Add RK3126/RK3128 LVDS support
Date: Sun, 06 Dec 2026 04:08:31 +0100
Message-Id: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAK/RFGsC/yXMTQ5AMBBA4avIrDVpK6pcRSz8DAZBOohE3F2x/
 BbvXcDoCBmy4AKHBzEts4cKA6j7cu5QUOMNWmqjtDTCjZHSVkxHwyKySZyatrSxkuCL1WFL53f
 Li9+8VwPW27uA+34AEG3z6m8AAAA=
X-Change-ID: 20261206-rk3128-lvds-387596fa8510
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
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=2383;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=LYY8S8Sv0XsFJ+zsBIMuRX4mfXtNPb2c3ugxLN6wsUU=;
 b=tkgxyRoNP8lCXuUHWG2hR2AZvWhDBolKHbzA0ogpeVeYiPwz1SXfQDD3F7aUIvK/a+GplyblI
 U8leuTPedH7CdpIMTsfJckB+Xi/uMjsFkrCal6g0rRzce4kZKtBMfaY
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?=
 <matemolnar88@gmail.com>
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
Reply-To: matemolnar88@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds LVDS output for the RK3126/RK3128. The LVDS serializer on
these SoCs is part of the shared MIPI/LVDS Inno D-PHY, which is already
supported for DSI, and the remaining setup is a few GRF bits, so the
encoder side is close to the PX30 one.

Patch 1 is a fix for the existing driver and is independent of the
rest: since the panel reference handling changed, rockchip_lvds keeps
overriding the panel bridge funcs while lvds->panel is NULL, so no one
powers the panel up any more. This affects the RK3288 and PX30 panels
too, hence the stable tag.

Patch 3 matters on its own as well: the RK3126 VOP has separate LVDS
output enable and dclk polarity bits, and driving LVDS through the RGB
bits leaves the LVDS dclk non-inverted. The panel then samples on the
wrong edge, which shows up as stray dark pixels at 0x7f/0x80
transitions.

Tested on next-20261201 on a Denver TAQ-10162 tablet (RK3126, 1024x600
LVDS panel, panel-lvds) with Phosh on top: without patch 1 the panel
supply is switched off as unused and the screen stays dark, with it the
picture is clean. The board DTS will follow in a separate series once
the remaining pieces (AXP192 bits, touchscreen) are ready.

I used an AI coding assistant (Claude) to find the panel bridge bug,
draft the patches and commit messages, and run the hardware tests; I
have reviewed and tested every patch myself.

---
Molnár Máté (5):
      drm/rockchip: lvds: Do not override the panel bridge funcs
      dt-bindings: display: rockchip,lvds: Add RK3128 LVDS
      drm/rockchip: vop: Use the RK3126 LVDS output bits for LVDS
      drm/rockchip: lvds: Add RK3128 support
      ARM: dts: rockchip: rk3128: Add LVDS node

 .../bindings/display/rockchip/rockchip,lvds.yaml   |  5 +-
 arch/arm/boot/dts/rockchip/rk3128.dtsi             | 31 +++++++
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c        |  6 ++
 drivers/gpu/drm/rockchip/rockchip_drm_vop.h        |  2 +
 drivers/gpu/drm/rockchip/rockchip_lvds.c           | 99 ++++++++++++++--------
 drivers/gpu/drm/rockchip/rockchip_lvds.h           |  6 ++
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c        |  2 +
 7 files changed, 114 insertions(+), 37 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261206-rk3128-lvds-387596fa8510

Best regards,
--  
Molnár Máté <matemolnar88@gmail.com>


