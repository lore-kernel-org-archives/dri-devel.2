Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3B1606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUzFw/fB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B447310F1D4;
	Mon, 30 Nov 2026 15:18:43 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8C2E10E081
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:44:39 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdeaf4ea5e0so2319279a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796024679; x=1796629479; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dsyt52EiekOtNyTr7WBtevWRWNRF4AdMBCLB3rftKnw=;
 b=TUzFw/fBJMThtvaFOQHMjooIRFyeMP7lqYBSRVYiWF4Jm+wVG+K3BA7RqjTvRBVdTo
 qsEk2griJVqfJ+YpqFOzVnXPGxJhbcfyDdQnqoPel/H1Ujbg5mGMJEpC94lkWzxkgs43
 QEPC2Yo6cRHtIc75R2qTCt8UEapeIH4+ijWKnYccmGc+UpHn0IsdcJ06RWTy25KCTmQw
 5vAsq1y2J98QqYaxvRCAnlL3kuPjoEbOfg28PiNzQOTqZYg1mHpu6mwOMKNFEZZUp+mD
 D5gYmTI66RALpLTq+j51r/ZUvNlESojM3ljAQEyavE1tGASEkAKf+1blw1q8IgpgmuVp
 sGOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024679; x=1796629479;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dsyt52EiekOtNyTr7WBtevWRWNRF4AdMBCLB3rftKnw=;
 b=Kapi/3t6ZitTnnZqnJgWZbRgV+GnY9FlfLatpKZyaPsb7UDGqtcVQvXZBlmrwpl3X3
 ALrR83jtHxFPsjAwtFT3gkAff6rUJx9MLPBvgZAO40XCGIS/vpeVqqJzVu5dV4ANKM39
 DBp/lzy5J5UO6pGuw35o1rGb1t29wbYK91t2bnvkesGyScgoNUy9p/PuKTGPz2OcDWPp
 rs913YIQaBB68tbkcpQ3xpx+EnckrMovU2Mx9ES3/KROKEueiiqqUYX50rPzixu7bDg7
 N4OT6SKcMBkIQJiZvFDz5EwUUG6qRDqON/bPSJO/kXl/xUh3f0MO0rjGOsyU0dGa+wAN
 dweg==
X-Gm-Message-State: APuU4Z/V+6J+4NwF6+NivjEDHNeB0i5xQSVjSjREAQoPX44iItvVcmsr
 WBRntrshFduglbn1PMIP6E0vRsaArhyUYzcjJzUp/DKWc2D/HzuufPmkswIlHi2Y
X-Gm-Gg: AZFdTZcJgJYRpvKSMqtpPohDhoAwVg+iA2V/XJj3DlUGamH6imaalpwENPJ8I4KX9+w
 +ne8fuSjLCpoFyPnNdfSJ2kc5STaQOpXVeIF4xp2lFv9WheeCCgo41zdsOkTRGlKFGPHEaoD/OL
 9iPRH3n+h+6Lz3/U3QGNGMwIfgjA5G/jXGZF+0/6hyNwSLHiLZx28oT0ojOGbs3o2e/csb/vFrv
 II7dFxVYNZWipcvvEYJZi9RC1VDexXu32lRIyTtqf9nWwFaOpUhg9uhlsSiT85no11B4n/L3Oi9
 n3dNI3NvuDV6nYzB/kReaEL8L9sZQdR4DWn1heG1pVKTCRQrMs5kJW0fMMSokWWXvky76UFr/P5
 /FpUz5YA6USh5kJSq+qKPh+sAlJP6kfdlYDv3VLU7gdmZFKvlS/9fOKGbcCjVBZaOIOJch6biKM
 VdrBMFYUX0beWkhlqkXdXYwe22D0TqFgncSexVAFdeBWoSUg9vCWodeHLdICt4t2dyb7Rr6Wr78
 wD0W4xpvI8/q/aNioCdGxGu84nLz9nzi9U/RPF5R12l9OTx3xpqSiWVVHAeTeuakq31w65Whahr
 nNW77TmxEhDqQtATBVzn4tQ4Dm90ghadIv5joTFChy/PHX52T/u17fzcHffWdWAPF71kWXLck1J
 LGeNTHRJwRIA9JKVWD/t2Vz8=
X-Received: by 2002:a05:6a21:6f89:b0:3f1:fdd4:5742 with SMTP id
 adf61e73a8af0-4014ca44afbmr23208734637.9.1796024679299; 
 Sun, 29 Nov 2026 23:44:39 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f83dsm17267692b3a.39.2026.11.29.23.44.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 23:44:38 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 0/4] drm/bridge: fix DSI node and device lifetime bugs
Date: Mon, 30 Nov 2026 15:44:28 +0800
Message-ID: <20261130074432.98185-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I found four DRM bridge probe paths with DSI node or device lifetime
problems.

The LT9611 patches release stored DSI node references when next-bridge
lookup fails before the normal probe unwind can run. The TC358775 patch
keeps the DSI host node reference until the later host lookup is done
using it, then releases it on probe failures and remove. The ICN6211
patch switches the synthetic I2C-created DSI device to devres management
so it is unregistered when the I2C device is unwound.

AI assistance disclosure: I found the bugs. Codex modified the code.
I reviewed the changes.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

Zhiqi Zhang (4):
  drm/bridge: lt9611: put DSI nodes on bridge lookup failure
  drm/bridge: lt9611uxc: put DSI nodes on bridge lookup failure
  drm/bridge: tc358775: keep DSI host node until detach
  drm/bridge: chipone: manage I2C DSI device lifetime

 drivers/gpu/drm/bridge/chipone-icn6211.c   |  9 ++-------
 drivers/gpu/drm/bridge/lontium-lt9611.c    |  5 ++++-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c |  5 ++++-
 drivers/gpu/drm/bridge/tc358775.c          | 17 ++++++++++-------
 4 files changed, 20 insertions(+), 16 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.54.0 (Apple Git-157)

