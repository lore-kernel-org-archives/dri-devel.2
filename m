Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B92606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQbebyFL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33B1C10F275;
	Mon, 28 Dec 2026 22:25:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5667810F275
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E8AD642A01;
 Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798496750;
 b=ij9sH/q7SWFKSJAY2ZU5x9tvP1hUJ6NrYJJMqTlrqJZUyA8DfCUsPLLMrM2mjM1R/lWe
 xK2kmMJiBGjBh5P/DqrJ+X3L0fq1ojiKvrVfIaHoQNNShbPr9YDmO0DBCVgVUBT9YJt2m
 7Cgon+PLQex7rRVVd3lVhTCXqZQnd/sR7ZbzqGoBfNWI+YdvSjAR9X1xcgPVfOrq2lcZY
 bN7rgRtbFPuHKgIMdx9Fhu5HD9NUNET4Y1K6FIDS5Q/QQxChHtwv+vBg1slpqpZXwVx6n
 b2crTFBmT0WdXK4ZaCaeDCVqZzMaVmE1wjs80Mi+/PmpQpDoAn2H3i9YicUN/aAj6mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798496750;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=S9tBS3Cy6EN4kAMv3Gc4EGRv2Um4RqCR6QMkMqHmra0=;
 b=eu0dCJLKiMSfiwHk5ooCfJD6VELiTrnQYoJxNdOxJV535sFtQQR4H7QIl5AMYJD+OnxU
 rveNLnlbsI8yKTGZNcm4Y3EODEmMSyYX9Q8S40upof9Vk4dC8KAVcVakf3edz48Nwc13z
 AkB8/e5/1rCRV3FSWNyTp/F3T4UXlJedS94nIeMhtFZCxNgiqhKixAb7Y9BX48uuP4TXs
 ixoEdrgOffvam95A5yRNeYvbbFaaK0tUtVjccE1y/u5FNEU5F3C0HvoijvTmjBMpg/Agh
 Mf570rm+jl861gyc1N2AS+nTmvrMB2NIal0Jkd2qxJIjrNsxKTJYU7eLtp5WCnsTUjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 315CC1F000D9;
 Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798496750;
 bh=S9tBS3Cy6EN4kAMv3Gc4EGRv2Um4RqCR6QMkMqHmra0=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=YQbebyFLSI+nRB4cWsBLHinkuCsc/Dpni4iMESYCv10sMbqKsbpvdZBzH/VBQFiJQ
 NQxCfSj5ZVBYr+RZkUdTuVOCWdxEt3xdSl1MyY55GslJAI3KdLCcsgXfich8Orc6PJ
 ELZYfWIuDcmkGQsx3muJD0XvarBPjK7WMJ6KZMT1H81hmA3rcpgDmIbwDT/29gB4W2
 Qxy4fcktl4vAnkpz6nV58WtnkZpIdSA4wwkCk4GoRBadWQW1Wa4hM2XySMbiDg+Pzm
 KXQ7j1NBdVbQS1QKVJyzeOegtHxrB0ikQs5rIj/gFiX9Xm8XMmZz9l0UVvFjVXUSQK
 xGj37IwGV2ebg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7D495584B4;
 Mon, 28 Dec 2026 22:25:49 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v3 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Mon, 28 Dec 2026 22:25:47 +0000
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOzhMmsC/52OOw7CMBBEr4JcY+RdCI6ouAei8GdNjEQc2cECo
 twdOzS0UEzxpNGbmVii6Cmxw2pikbJPPvQFtusVM53qL8S9LcxQ4B4QJddRWefHF89hQE69HYL
 vR15C0SlT+1xAu7OoW9lIyYppiOT8Y1k5nT+c7vpKZqzq2uh8GkN8Ljcy1N5vixm44NQ6bAQBO
 JBHW86rjQk3Vhcz/uHE4my0oFY7JQ3At3Oe5zf1cEj1PAEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=2800;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=08Dc3P/21YKUJE5l7fstt8bqz1unqfQpfqsvjpSLCMc=;
 b=Xuaw4BM4qm0XcAwVhB9j678SMzPt8lc3dVgZfkWMrm6YN5f6Mh0V3KQeoM5q1fhlQ6rJQDEYL
 tE/uvNXAY/aBMch6dn85EV+6qpWQkBEqwOJU6+awZXlWQspvsti+rB2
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes in v3:
- Dropped the verbose explanation of incorrect endpoint reg values
  from the vop2 binding description, per review.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
Brad Fitzpatrick (3):
      dt-bindings: display: vop2: require the output interface id in port endpoints
      dt-bindings: arm: rockchip: add NanoPi R3S-LTS board
      arm64: dts: rockchip: add NanoPi R3S-LTS board

 .../devicetree/bindings/arm/rockchip.yaml          |  5 ++
 .../bindings/display/rockchip/rockchip-vop2.yaml   | 13 +++++
 arch/arm64/boot/dts/rockchip/Makefile              |  1 +
 .../boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts    | 66 ++++++++++++++++++++++
 4 files changed, 85 insertions(+)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577

Best regards,
--  
Brad Fitzpatrick <brad@danga.com>


