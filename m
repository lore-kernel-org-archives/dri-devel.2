Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45688606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HwxqVQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B146E11267E;
	Wed,  2 Dec 2026 23:55:29 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CF8D112660
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:55:23 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso96838495e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255722; x=1796860522; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
 b=0HwxqVQxwE7SJHeOPPLSxXaMu/9OVpv9k18X9jBeL/2HA4dJTIQNAPV7AcfPBbCble
 SFmacgtMC26qJFVcaZLgSnlK48/9ro7yaJe3G6zUV/4qz9MO+u4ehHunTZJI82Ezo3si
 8Y26h63+gasws0eV293qEbMVhBIxImPeScvfwPQQ0Gpri3VIpGtdejGK0tljwUFTuw26
 6wD98emoVQcLghoZAMv0HTOvaRSVVE00pa0qs9+QjQ1n3wcmRceOEedIkhJYlVjUTDdv
 uxI+fgMsG0JB462bus/co5gizfAmz2fYrJv+CaWFv2OzP9RElQi9wMRZ3HBdncOr8vil
 Rz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255722; x=1796860522;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
 b=yj5TdaN4D17+ZvID0MzAQMRUUzT1HCvHWpOe/s9OzwK/IBYbxBFSBTPed8fc/PD+Tg
 6Fn55h7uzhr8GYdrsPTucwYOfNnnsM+F9IeESomH1qnN1hf9SAP1XF9Q7Jk492ea3snd
 HzDWTjbe8uEmO8E16LtxMXfnF4kxB8FR/l8QpWVQOQ+s5y3ubWlt6r5Vh1o4RspFmrgS
 91Xl08TaqhyWlQMDMf3Zh6T7+GtsmGz2vAye/7FUrtgxkz7Ax35z9NxRX3pqfw1DKAmN
 l/ZNv+XnNlZpLgcVakKKHb+NkrIutDBIYx+UhrIsparOWIECcHp/EFoMCfZaJF/sUB42
 EuBQ==
X-Gm-Message-State: APuU4Z+qZhl8J4DkayIKha/aQgHQ245RoJKEoqDdZk4gZq46MX3lJQTv
 zCjVf5LVhlP+zGqh/PS65yttUjE4Sf6n4tN0zuURFE8+oQocnelk5/o=
X-Gm-Gg: AZFdTZexW2iCl5K+xDqaMFulfeaEZlWkz+SUKylmSBJwufG+12wyP4lLgXAXqpFflqH
 OtZyNicXeyRs1sSvCCH62LToHuMy1nvB2BkdkC7E9FzdRfxe/YDm63zVfSJPIoVfrAH3Te9w85O
 DDd/ja66bUprvDssyS/Ebw/eExJ7XHI/161WvZX17rBLlzMmlDDzEX+ZdDml/1cVCkIYC6DRBX5
 28U0H3azNqtQZSz/wbjHH2TtqwrRdKpW2QPgGhwAiZ6dRwOBliG2fsXNUnJlAlboePnolLsVyP/
 PDsJVUC8JNojHcEr9Fn+5vpHg29wkDueQp62uJE/DPRlMsbLWZze4kdeDkdJudv3LqNX8y/QWw7
 5D8UQRKB6aXWEzyfu0VBgNPwNDTyf8D8upq7v/3R/TmbcAD6dud5egRfETnVH/6pDc2dt01YH+l
 aKi5blqyIUe91Mw7e49Dds+JGcE0k+chI2AGdUnFXbvWj+QErdg4pSn5cHZYPo5i8UdmeB6T+RU
 S0EGEjGOrlgvNSbnrXIlXsRuF+EVQbRGstpP7j8bgKxgYzYMt+GBB8M2SSRlab8Pgm0iOSnkdwZ
 crbZA4uv6/dB8zoLE3wRAiQ2cajQZcMoTUzvEXA+ZzM5/pG0TGQaZCYFKHkfAGQMTuqrLMhg0De
 eWvmmpXnopuMwTmjuPmMvoIkBFquOfZWaXs/H
X-Received: by 2002:a05:600c:6383:b0:4bb:c0b7:6cb4 with SMTP id
 5b1f17b1804b1-4bbc0b76d82mr250541835e9.11.1796255721676; 
 Wed, 02 Dec 2026 15:55:21 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm25105385e9.13.2026.12.02.15.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:55:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Lontium LT9721 HDMI to eDP bridge
 support
Date: Thu,  3 Dec 2026 00:55:14 +0100
Message-Id: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree binding documentation and a DRM bridge driver
for the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge chip.

The LT9721 accepts an HDMI 1.4 TMDS video stream (up to 3.4 Gbps/lane) and
drives a 1-, 2-, or 4-lane eDP 1.4 output at RBR (1.62 Gbps) or HBR
(2.7 Gbps) per lane, controlled over a paged I2C register interface.

Patch 1 documents the "lontium,lt9721" binding, including power supplies,
reset GPIO, OF graph input/output endpoints with lane/polarity remapping,
and the DisplayPort AUX bus.

Patch 2 implements the atomic DRM bridge driver, registering the DP AUX
channel (supporting both Native AUX for DPCD and I2C-over-AUX for EDID)
and populating downstream eDP panels via devm_of_dp_aux_populate_bus().

Hardware-tested on an NXP i.MX8MP-based platform on a v5.10 kernel
(driving a 2-lane 1080p eDP panel with dynamic EDID mode discovery over
DP AUX), and forward-ported and build-/schema-tested against linux-next.

Changes in v2:
- Use of_drm_get_bridge_by_endpoint() instead of deprecated
  devm_drm_of_get_bridge() so bridge.next_bridge holds an owned reference
- Fix off-by-one byte count on partial I2C-over-AUX writes in
  lt9721_aux_transfer_i2c()
- Set DRM_BRIDGE_OP_DETECT unconditionally so fixed panel detection
  overrides upstream HDMI bridge detect ops
- Use designated initializer in lt9721_i2c_ids[], switch to
  devm_mutex_init(), and drop unused client field and headers
- Link to v1: https://lore.kernel.org/r/20261124191803.283266-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Lontium LT9721 HDMI to eDP bridge
  drm/bridge: Add Lontium LT9721 HDMI to eDP bridge driver

 .../display/bridge/lontium,lt9721.yaml        |  169 ++
 MAINTAINERS                                   |    8 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/lontium-lt9721.c       | 1637 +++++++++++++++++
 5 files changed, 1831 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
 create mode 100644 drivers/gpu/drm/bridge/lontium-lt9721.c

-- 
2.25.1

