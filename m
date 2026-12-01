Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBCE606A335
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmfDTRDs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2439E10F75F;
	Tue,  1 Dec 2026 10:25:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAA1610F75F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:25:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B30B361262;
 Tue,  1 Dec 2026 10:25:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796120714;
 b=cANd2nYsNAHB2MPwpC+qC4gQcUQVIsCxxaiX6VCKjeQqn77gFL2K2L+tTl1Roy1bZkol
 khSP/0N5oqvr0SGmkH2pzF14jHlUUhJWcF7pLgS6eDNvhtxEk216NDHn5lhoCRWLF0sic
 wEVrmbEjxsQIz7SwxYl5xUwWXu8XN4DO3jvt7fR2E06r5bbnz2DyGV3l8RIMKXGwcLIsW
 qV1ktyKmyWJwAOuSVTnBU10T7aQwnYk7J8kKf2lBYMpok2hdrcGCVif313S43z+RXvozD
 gD8D7bLoLtIJkYSE6TbR8HxFdEu8dPv5VkbFug9GPQUrD8GLVeS4sVwmbvtZtTdyQgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796120714;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=TW4FnCOoQTtjvzrgHMNi5Il5QFNx48mZdjlUAicsxRc=;
 b=wDeeQkhjR4Fk0OzPZisKnrPWQyAqjO47+N//gOoBEpDUj8uiHthS/vfs4sly1qyg2NTB
 Nc2EoshTC4F1Mvs7BkfE3qL3EidTbSL/RbYbPOXhCaN/pHK6slVJrITvQ7AArxeXlwOFm
 a02hP2DIW8c6rnd/yhYyrn403lPHG6UtW3m93G/yEW5bfAaXJqvTQwRdr3Qt97Vf3E4HY
 h7o2J3VUsHMcnjEdTGtc5zm1dzK5tQlzxby34gRqo4QktFoIkpUsXMTvBLNeBRfs/9g6o
 pty/jVnVRhTvbIzY4DtHCjRXGo7IsNRBQRuenfc/fsooBO3675lPHZoTvvUqyF8glmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A9D591F00898;
 Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796120714;
 bh=TW4FnCOoQTtjvzrgHMNi5Il5QFNx48mZdjlUAicsxRc=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=EmfDTRDsjuDy3yYnO0Ce8acmZsnjWqR2ik0zIYVii2Bil45eWSJewPlAE3hfOJ+Ko
 nRssq5ZKwX1FkgOtAqIXdv3RGChC0ZT795hlBWz7/V77BOFdTn+KTLotwdWxHBxN0W
 HzAGJoWWdLg+A7A3o+jbD58/fIlf9AxZVdLMBAk6wK+SmTpB9kfWehIQvDyfXlrs6q
 ig0N2QsFtNyyoGprzlIuFg5h5Jec46aM0x74wslUzxyId1O765gx74WjWK9lxercNB
 6zl7fteje744JRxF246xmergli59kexPBQJq+odZ+E9WkBGfwnNzWUJZ9wA76RQTXb
 +fMvtsa36qJPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0895D4ECF6;
 Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH RESEND 0/2] drm/rockchip: RK3588 HDMI interlaced modes
Date: Tue, 01 Dec 2026 10:25:08 +0000
Message-Id: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNPQ+CQBBE/wrZ2jPsnZI7KwtpLbQ0FHgssMiHu
 UOiIfx3AWvLmbx5M4Inx+ThEIzgaGDPXTsH3ARgy7QtSHA2Z5ChjBDRCPdQe60Ftz25OrUkbIQ
 m1LneqTyDefZ0lPN7Vd7gEl/j8wmSX+9f94psv/gWsmTfd+6zfg+48v9vBhShMEZJlKS0sdmxa
 FKut7ZrIJmm6QsWRHKuygAAAA==
X-Change-ID: 20261119-rk3588-interlace-c61908f843fd
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Dmitry Baryshkov <lumag@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120708; l=1148;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=rWMOAPyHTK8ix1504Np16U7qq/JEbdfdwTvAwcMnlM0=;
 b=HZnDGei/5/UW0DwSFNGblhjobW6vN/ULg/lf/22ePrjnoW6tOGyerQ4GJtYasil5032D6Q1uE
 ttxYhY4zSDCCa7ewmIiYn712Rklle/e5ueR/nD5XOPwlyugJxHUUyxW
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 rejects the pixel repeated modes (480i, 576i, 240p, 288p) that
RK3588 cannot send. Patch 2 lets dw-hdmi-qp keep the interlaced modes of
the sink; VOP2 already generates the fields.

Tested on an Orange Pi 5 (RK3588S, 7.3-based kernel): 1080i60, 1080i59.94
and 1080i50 on an HDMI TV show a correct picture with the right field rate
and AVI VIC; 1080p60 unchanged. With an EDID override listing 480i and
576i, both modes are pruned. RK3576 uses the same bridge and was not
tested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Resend with Dmitry Baryshkov, Chaoyi Chen and Damon Ding added.

---
Arun Iyengar (2):
      drm/rockchip: vop2: Reject double clocked modes on RK3588
      drm/bridge: synopsys: dw-hdmi-qp: Allow interlaced modes

 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++++
 2 files changed, 6 insertions(+)
---
base-commit: fac7a5f16230779cfb0d50ca49e9467cc94a2ea9
change-id: 20261119-rk3588-interlace-c61908f843fd

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


