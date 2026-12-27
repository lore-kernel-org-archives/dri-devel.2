Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490EF606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0OrnuPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF25510E9C3;
	Sun, 27 Dec 2026 16:14:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E202710E9C3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ED51360109;
 Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798388050;
 b=gU1G+C0hi9MgaKcaMWfIgCrsm7pZGbArYCrSL8zuoK69WhigR4/reLjzJDN9lxx5UTWr
 e5J9Lw6cYyaWU2LEYavUQjRl2laBma/t0gh9fu3b8mh4scYA1KgBSc65oXHah9zg68mSY
 MlkZAREJxnw4/SWENrPXXIppWAHyoP1tn7M3bG3bkSELgrteqj4+k5lQQQVV4FxJxBZE7
 KOJpNoJ6p1Dcd5IV5D0IveBkWAjPrjAMTx0WWcLIYPIvd4GFg1mYgh1U6vkDrL7jpFMGP
 WA0QtVPC7vi8d5Io+VjsqA5tq8BJh/NehEogZf3zOu9a9IFtibuKfKxlVOOUw7UP7LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798388050;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=1Y3WrFknVlUJgTxUTl8tE+spVym7J1sGRPlTtZX8nf4=;
 b=ltpW6NOctW6jTmbdXmMK79JhH+x3Y6OCrXw91wdKT3k2JRQfIEE6x/zevG95LtNhEolP
 lgFBc5g3/+8J3j60h6nV2sIRi0RyhrG5GHF0FcFmA1hbgBQmTHThTp3auUi5/sIxu+XZE
 /0Ek8VYA91KUX16c4cbTO8GCWAKP4yauLWeJyf+bNiiCRlEhl+WeIWtVTRnnX24awX5MD
 55pRInwJWkmrCooP+Fu5FiYwO27fuhhQGoZdpj5i2muFFXvodnkfh9cdceBhLZDN0IOd8
 WTiK006ZYfxnLIqFGu7P40wpC8tMgKEz+ARSLXjmpyzFzLHHLOQ95u9qOzDsDXAILkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2A7C31F000D9;
 Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798388050;
 bh=1Y3WrFknVlUJgTxUTl8tE+spVym7J1sGRPlTtZX8nf4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=T0OrnuPRAGZeFdqWIuBLj0a7pNOzAQvyh9gC356OISEzOYe/aWsNgXjqoBOx7mms0
 VzGTEmpIp+7JpOP6rNiK4YWO65OseHxQfbIDX/glwG5wWG7UUYDJCFOlHH+y5v05IF
 1pq72TL7zuaS3jHharEnyA8fXNnR5mzNDReg9l2v+qHyhmqGaPx7Icwt2Uv3QeYua7
 pIayzq6MzJdkSleRpV/JOGz4kLOBZicDwDgsY60WFY1K5wTHw4boEHEfpCPnNkK1GP
 OXn0+YllLUbmDq+S0qpXvc6RfEBITO2tjadF2bE5cqMS3Bvth/Dti+/1fAAtaFLfb2
 0iB3BSSNuX4PA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AE3E95813F;
 Sun, 27 Dec 2026 16:14:09 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v2 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Sun, 27 Dec 2026 16:14:09 +0000
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFE5MWsC/5WOQQ7CIBREr2JY+w0QK40r72G6oPCx30RoAIna9
 O5CPYGLWbzkZWYWljASJnbeLSxioUTBV5D7HTOT9jcEspWZ5PIkpFQwRm0d5Q+UMEtAb+dAPkM
 NRqdN84GL/mjl2KtOKVab5oiOXtvKdfhxeo53NLlVN2OilEN8bzeKaN5/i0UAB+yd7DgK4YS62
 HpeH0x4sGFd1y89LAPC6AAAAA==
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=2665;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=qHzsrurOkyHpcqyGdH/bp/e20mE+TqWnMUhyDbnqdd8=;
 b=U6nxPXgNl1xNJtD94TFEK+Uo4go/1viWLm5I2aTjp0rAHeB9E2Xclcri2TmD79m+93pDm1Sq1
 DHtiD9vXpcFAkTDGppKDOK4DK1X//gsGrI4kyb7Nsolj+Hkn+CsHvFj
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two related pieces from bringing up HDMI on a NanoPi R3S (RK3566),
whose board dts ships the port disabled with no endpoints.

Patch 1 makes the vop2 binding require the output interface id on
video port endpoints, so an accidentally miswritten zero reg fails
dtbs_check at build time. (Which is what bit me while trying to write
an overlay until I wrote patch 2 in the series, leading to mysterious
port mux timeouts that look like a VOP2 timing bug.)

Patch 2 adds a new NanoPi R3S-LTS board dts, because the
original R3S has no HDMI port at all: only the LTS revision does,
per FriendlyELEC's own revision comparison. The shared dts is left
untouched. HDMI video and audio from the LTS wiring are verified on
hardware.

To: devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>
To: Sandy Huang <hjc@rock-chips.com>
To: Heiko Stübner <heiko@sntech.de>
To: Andy Yan <andyshrk@163.com>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
To: Damon Ding <damon.ding@rock-chips.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Changes in v2:
- Reworked the NanoPi R3S HDMI patch into a new NanoPi R3S-LTS board
  dts, after review pointed out that the original R3S has no HDMI
  port: only the LTS revision does, per FriendlyELEC's own revision
  comparison. The shared rk3566-nanopi-r3s dts is now untouched.
- Added a rockchip.yaml compatible entry for the LTS board.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
Brad Fitzpatrick (3):
      dt-bindings: display: vop2: require the output interface id in port endpoints
      dt-bindings: arm: rockchip: add NanoPi R3S-LTS board
      arm64: dts: rockchip: add NanoPi R3S-LTS board

 .../devicetree/bindings/arm/rockchip.yaml          |  5 ++
 .../bindings/display/rockchip/rockchip-vop2.yaml   | 18 ++++++
 arch/arm64/boot/dts/rockchip/Makefile              |  1 +
 .../boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts    | 66 ++++++++++++++++++++++
 4 files changed, 90 insertions(+)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577

Best regards,
--  
Brad Fitzpatrick <brad@danga.com>


