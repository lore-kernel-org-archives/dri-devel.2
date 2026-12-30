Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393C9606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Faq04z8n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D62710E283;
	Wed, 30 Dec 2026 16:15:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFF9D10E070
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2BF1E6198F;
 Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798647301;
 b=Xv8yZsx3cawfWi8qjQbmUKaj80GkrzUTEcv8TSXvGX8w3H9Mk+a9q+tCESZ3qUb3o42h
 4JoJliZW3IZH9ASCtArRWSbIumrOn9y2zdFWGiJdeAn0a+zpFk0yZoKKs+kGr2XdTNLqM
 u6+nAxSO6BQKPq0ugoYWNIUH6ndI60I8SkzxBxtc5Ce+8z0C6x+6osUYk2L4K4dfocWgA
 o4MwRjmJ1nimMjDJdveqzUA2Xdaser3X7NvqLsNGBnF0ZGDOucAGk1i7ERariMU959S+8
 qkBJkGGThKnk6sT6YySyVwHU48IyvSfVlJIGe89Jsf1r/pSZQOFVpijfIA393waFQrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798647301;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=iE/AKOL6ZJA1elLhVhsSO7KuwSmS6Uv3txGEcEY54JI=;
 b=MIzo3OeQU2uPw8J//0d6SLmjekb9j4Tvb3Z1DG8nSpZFopM0h6CcYbVlNLmIImt7PjPg
 yosZxuAcJNM3rRoi+z4+2r6K9YsIxRUJMvHpZEfO+MZcZoJW9NTjUfTyZVfrmsnoEr8Q0
 THzu2PZbedAaEQeMpf56d7hfPGNR8GeSlmMlnfSNDnThjYCGJdcAltc4CCw9x5v5Y4eEk
 NUgeV8S/SEZwA9lfIrbHlsmiSPZE3YQufCYWZ/4mmQlexKvG3Q7Y6b2i0vaQ+enHO6GSR
 J/xiD2SfgG1JI6aJWTgcrxIEPgGLTrCx0M2hZm3hj3ggzfUUmW8BcXY1u+xjxTq5QOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1A3131F000D9;
 Wed, 30 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647301;
 bh=iE/AKOL6ZJA1elLhVhsSO7KuwSmS6Uv3txGEcEY54JI=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Faq04z8nKtNc3xXyxVINvdzd1SFsdIM18AiflGNDtvmN09toio1nHsotqEKAW+ocC
 jnyWZaqk2un2Dr2MOOvOAc9vTzG4YbJDEKZ8VkH+6nbC8Zcp1OwH3Hxcb5s3DSRR/J
 Tp/ltoJYKlZFo6d+4wstBAVKoiaDjn3/UxwCEaBD/BvOozqd+p7kKcQX4evQZbGQBj
 rKiXF8fBhdC+Ifr0IKpUE0NHbr8WudAvvR9r/8F3oyFCEYUY9fK+JYC2ndhSPgfvT9
 q1SGkjz6Q3w2OuZLJV80/lzjHxYOuYoWCdluqUjxU5jy4zcdqZCXbXf/ObVDbvkWIl
 nvv0wb5s7AyGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6914858BBF;
 Wed, 30 Dec 2026 16:15:00 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v5 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Wed, 30 Dec 2026 16:14:59 +0000
Message-Id: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAMuNWsC/53OPW4DIRAF4KtY1MFiWFhIqtwjcsHPEBMpywo2y
 Im1dzfYzcqVnWKKJz19b86kYI5YyNvuTDLWWGKaWpAvO+KOZvpEGn3LhDM+AueK2mx8iMsfrWn
 mFCc/pzgttB3mYFzvUwZaeG61kkqRJs0ZQzxdVz4Ot1x+7Be6pdO9cYxlSfn3+kaF3ntusQJlF
 HXgkiFAAPXu2/Nm79I36YuV/8PkzZSWobbBKAdwbw5bUz9mDs1UAFoZYdkw6ntTbM3Xx0zRzFF
 De9R7K+SwNdd1vQCEZJNw5AEAAA==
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
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647300; l=3158;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=ZJySYPT3Y/dbGwy8Tamc0sJA5JBOCwA15CfrlTh6FrY=;
 b=dkHA6FC+hiPDKRoXvmLPiw5vK8oaGVBcWZwHmcZROtzQpzoAGfggFx1XdPSiAMceM09dqjP1K
 3zFjgYMnwURBMtPBQL0bPIWXh68nidKIEPcHdQACL+QqTxgwglYiNEV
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes in v4:
- Restored the Signed-off-by dropped from patch 1 during the v3
  rework.
- Carried Krzysztof's Acked-by for the rockchip.yaml patch.

Changes in v5:
- Reworded the endpoint reg description to describe the VOP2-side
  hardware port, and dropped the dtbs_check verification note from
  the schema patch's commit message, per review.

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


