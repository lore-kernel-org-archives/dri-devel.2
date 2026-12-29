Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7273C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFyA7npc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8341A10E9BC;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EC7C10E6EB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:24:09 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f7c08fa3bdso19253695ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798557849; x=1799162649; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sZ6vzZrLz2OUwdVRD7he4O7gbtye41L+BhOVNFT0vGg=;
 b=DFyA7npcpGUCDGWzLCfTtt8ZvUOLJ6TLZjavj7h5SwGdvlD2RevX8uv0Oji+jti0Tv
 ugwoi6k0ybS1FRd++7MuH6BeIN44Ol2cL9q237ZfJ+yiGk2949Ag4UM1JNHYt1uq71yg
 Ya4DfUDXqEheopm7pbYbejN5FCBiPn3UzAfcgcqykCEfEfXN6EIHoU3+pux6rK4N8slq
 negVgW0dNNiBYbfh2Y/877lllX5hylScMDqjkQStjjPGPJ4W+qPpRwyzQ5d6ih3jouWn
 A8lK3AhXoLPbc/xHTbW1XFlVAU3Hhdg+QuZ+iwZKKRYuy3jR+a7wxZWS3UCzCtM2p7H/
 9lpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557849; x=1799162649;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sZ6vzZrLz2OUwdVRD7he4O7gbtye41L+BhOVNFT0vGg=;
 b=w3NpDzE467xPWbDsr9NbX/JMLzzd1OYRUfKe+a+lgTHOWXln3GfEZKpZKs430RWdvF
 ZO11Wom4AZc3mYv4G3IfUKtyRtRGpM/yrfHdVZ6YWM0KrF5b0t19rtjV+pBL9jQ0EFVG
 2In0mKGAx/DbUpyBbOlRmOhzmZIx4tgw6APvd+pJPb9gtbgms3yBcvyW8M6XS8C6StD7
 QuxXRwx/KG97Wek2gnBYY30ZqZptUyt5YT/OqPdX6T4gE90WWSYm6m+FOkdq3xdQ3Hyc
 BEmFna+vs69ceBphzj9Mi8NjAl5snfORmezjvqeZ9iGMshfqR39s7bBMyACAAjxCdqFk
 WJOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGiIGLoWrSUFYRvmFgXuIS1QhCBLNNPDHIgOMwk4uuFv8Vl+Z0yjNXVAhy3tZOGLhq3R0t6XZNoeoc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhAT/XclbSSL9oXeFfALSsrfBWRWA0942JHEMlrSLxLVwkeUlq
 DB7Pq49AnC0LvyeTRWlG+NHTgY8VLYug4yAbdmXfVzmlDv7ExdHfnOJI
X-Gm-Gg: AZFdTZcMjD1LOS8YEqsYLVX4CAlhzoKgJ3JRmlT/Ynl77vTwVTTah2KqELXwm12bRAC
 rOXGqv6qBmFJQWfAt2oEqLq4hY/qwl0V9eBOQvRLm0c6I3aUm8/6UbBerbtX1e1gYWZZPmzQDGW
 gGhH5nK3/0G/n2ehAfqpaK/8h9dvO71+O/RYCkA0/gxzoCWH+5gAgAIyGlCNfDgzHtulOC4BB+K
 2cyoVSCtq4PMLhnIvtSAF+tgDvcb12tIqocttmJOXLbVVsVEZEbQ7AkZkEsio1JVSI8kj7tC9FR
 yGdd23hA8uExMqcGRdEkFuMQcg+mTZlk2rXg5E5y+6BlEXsnsKLZ12lUrO3+47aUDKrwFycCetO
 CXdMFBk4rLXuFIoQQsL39ff5n/hODJLuJH3lZ6v0kfqjuFc7kyGM/0OVgpKhs6dlgZpjyuSSAbg
 nKwd2GwfKZVFiMCSZwkaDDQAIXYhIy7TRP6+xQl2tuZF1I8JWrNVmI+JpeDspMjFMagC95selZa
 4uJhKzs+hSV4P3gAm8Ad37uLo5Q3MoAithrmnHhGEO2BzTpUVhnAbV3hHgQ2lI1tJ/KFncyPsJI
 S+4ZInfxaAhM7YHm02VnuvFCh15I4rYuBxTLf0UHyB1ucA==
X-Received: by 2002:a17:902:cec3:b0:2f5:3a4b:e059 with SMTP id
 d9443c01a7336-2f7722e8adamr197962045ad.19.1798557849003; 
 Tue, 29 Dec 2026 07:24:09 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:24:08 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/bridge: release leaked OF endpoint nodes
Date: Tue, 29 Dec 2026 22:23:57 +0700
Message-Id: <20261229152359.1561993-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes for OF endpoint device-node reference leaks in DRM bridge
drivers (both from of_graph_get_endpoint_by_regs() lookups):

- Patch 1 releases the port@0 endpoint node in sii902x_probe() before
  reusing the endpoint pointer for port@1.
- Patch 2 releases the port@1 endpoint node before returning from
  samsung_dsim_parse_dt().

Both patches were found by code inspection and compile-tested with W=1
against drm-misc-next.

Cong Nguyen (2):
  drm/bridge: sii902x: release endpoint node in sii902x_probe()
  drm/bridge: samsung-dsim: release endpoint node in
    samsung_dsim_parse_dt()

 drivers/gpu/drm/bridge/samsung-dsim.c | 1 +
 drivers/gpu/drm/bridge/sii902x.c      | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

-- 
2.25.1

