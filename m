Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9DC606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=on71pFUx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE20010E9E9;
	Tue,  1 Dec 2026 16:35:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDE9910E667
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:35:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ED27760D28;
 Tue,  1 Dec 2026 16:35:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796142908;
 b=eOpd0UwlyfiJPZdQASdAQXJ9713493W6qB3smAD2st5PIbY4NQCO4N++2sDHYLqxCPUG
 xK0yZUIQeoOsZ6j4cEmSzy7GM8qLBVjuSy6E393MlvuCwsD/ghmNnLtO+ezVhnU1AiUkr
 QZZt3Moz9iQfxW2sm0opHAgpa4tzsduCxGk+mX+amqU+UONh6oLfC40FjO56cH22eUSpC
 zPTKZbkZVKYOLbfdBETlt6E/8Sh2zKLOkog9kFGFGXF3KLQi9kaBllhV3k6o+4t390jc0
 B/6rEXhPqEy1EfglZX7AQmzJts3cfGf/bOcyuW9w8sh06QxRbHhyjabtib5lF11PPpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796142908;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=36BBBS3mtCI+gEAfXQfiMJ6hugqLZsz7er1Gn30RB4c=;
 b=NRQenRauC+yjFrHk8AprvlItmrxwjL3m1dvAo7x7h1O81AG+7OmIOhL5dGO0I+wAstWv
 qj2UmepgdSu8/Q1zfDFwzuA78BMVb/4N/VeV5mIWmv9Fgpt7cadLLmmTgBjLuqa04Xhmi
 t4W7P5Bt9hf+6OhCkET7MCubGYUyT2SNUWoKJVtvCs0OiCopPZFadOHZu2UElgkiJlfAa
 uFXJ8fjeEPIVqa+q7pc40rZRQRdOAHBv200PtyvHAyzDb1BvISrPInf6c83srQoDGwFG+
 Oa6bIDm3QnaNnQP+9DmW4+5wKvjf81TVy+MDWTi6dSnqc3H6RankaFjFc79KZiHZHAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0F3E51F000C1;
 Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796142908;
 bh=36BBBS3mtCI+gEAfXQfiMJ6hugqLZsz7er1Gn30RB4c=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=on71pFUxmkY4NjcbCFi3zpmD14lBJxAxt6Z7KPWG42lKsQquR9KKPcv3laRPm8U6A
 9uy6SRpSRG+HOiuwZUp2mUz6mPf/F5wp05VB6vD7vbYYo7HzpEM0KzNYk66w8+0kQn
 /Nk3Vl0H5cSw2eaPB1DPqoxneMbHTyz5c2g+1vffnLn225hoemos+ovXQcMLiIEZO8
 TFX7ktGuHtrc2QAT6NrB0qptqCC+hYik63CV5GjbkSI30sUh2gBv6htaeFr125fLMW
 UGXL6xqlXSEeRCM5AaFqLRVnzz9dAqXNAEz7kMu5UmSWOQ1z6pA8x8VLaCgcaqwdEN
 xKWOTk8B5C8Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7C0094EEB0;
 Tue,  1 Dec 2026 16:35:05 +0000 (UTC)
From: Joachim Eastwood via B4 Relay
 <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX
 V58 board
Date: Tue, 01 Dec 2026 17:34:40 +0100
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4V07Zg+UMSV/2GIKe1Ax8jDtqKG8
 O8CxqXLk9x7zsgCesLAjsnIPA4UqGtnkJuEGafbGoHszExyuRdC7MA+wdmG4N5D6cnWeNExauN
 AK5OnSqfaKMXme++xoteqPhdfDo/yiiYuvmXhKMTOv9f2IJbdL3P4nxkEcECV8Vzy0mSVOtWNp
 tvWdA0rpmn6AAx/PWjSAAAA
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=2705;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=YHAr1y6ySvoiYuSQ4+4h3mjMQY277Zb8BkR1adQTSWA=;
 b=IqWaQKbTCvXs4KbPhG9w3m9opMVtpKba2hlYS3sxCsdMsrXNXJs5kAyIYT33gBTZzjhSX+UaJ
 WzrzCXs8+MXBinFVybO5N4rRKpFAQo+qBn+vWc4Uv0kSAXen7jc7z7w
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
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
Reply-To: joachim.eastwood@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID from the connected monitor. The root cause of this is
not known. I attempted enable pull-ups and lower the DDC speed but it
makes no difference. So the solution is to use a i2c-gpio driver on the
same DDC pins.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case, and
Armbian have had a similar workaround for this problem for some time.

Patch 1: Propagate bus format to the bridge input. Without this the 
	 output would be disabled when dw-hdmi-qp attaches to connector.
Patch 2: Attach dw-hdmi-qp to next bridge in the chain. This allows the
	 driver chain to use properties from the hdmi-connector. For
	 example the ddc-i2c-bus needed by H96 MAX V58.
Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.

I used AI assistance (Claude) to write the two first patch so please
give them a critical review. I am not very familiar with the DRM subs
system. So please provide some guidance if this approach is wrong.

Patches tested on both H96 MAX V58 and NanoPi M6. No regressions
observed on NanoPi M6.

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on drm-misc-next.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
Changes in v2:
- Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
  probe defer (Sashiko).
- Rebased on drm misc next
- Link to v1: https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com

---
Joachim Eastwood (4):
      drm/bridge: synopsys: dw-hdmi-qp: Propagate the bus format to the bridge input
      drm/bridge: synopsys: dw-hdmi-qp: Attach the next bridge in the chain
      arm64: dts: rockchip: use i2c-gpio for hdmi ddc on rk3588-h96-max-v58
      arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58

 .../arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 30 +++++++++++++++++++--
 drivers/gpu/drm/bridge/synopsys/Kconfig            |  1 +
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c       | 31 ++++++++++++++++++++++
 3 files changed, 60 insertions(+), 2 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>


