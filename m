Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F70606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwUYN8CF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 868DB10F272;
	Mon, 28 Dec 2026 22:25:05 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B72FD10F24B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:24:58 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so3595006f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798496697; x=1799101497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0ARmUH1eQ6cCqVIJ74kclxsPi7CQXM2AYE3owpy86xo=;
 b=hwUYN8CFn9nMqYbFPSuxAHin4KopT7uwA+vfkqYbWQONh6dofYAbzRYxTVWrENUKL0
 k0BsLMBTOwNmXbC/J/ssmo95Zmqs8/AkrKFmoT28UlTgu2TmQKj3RO4nGMHljocWENat
 LTKjRl+J4aOf7Otgkp09KkyYSG/qx9JwFIlfluncI/9BbJUbvX0hdZ8iDnLOi3hgmXcm
 E0q8rPLDl7WkP6IDKoCPyO+ZELJM6+eYo1TQX/F3xhXreehNcEbAWlAxBNNRrcQEuZHg
 c+FcHcshn3BjwEt6zd+DgQ/0XCGFn1g6QsRqUk3+7BW+BP/RcpszK6ZzS9/hnDKxgDyW
 dDAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798496697; x=1799101497;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0ARmUH1eQ6cCqVIJ74kclxsPi7CQXM2AYE3owpy86xo=;
 b=Qlqw3Oj/2Re85gsh55NfxI0wcylA2yGxfHwqmS6QQ1U/WbaAIPOuq0QTHBFvVbLwYQ
 tIN4RNB3g468I8WNClcKVBT+OKYU/iYlOlcBgoh7eWJuO8vFoCeD4F+XyFmw9sEJqfSZ
 RYoYsaFIZ7gRjMcQGdu9iaNtUv7Vovjq45WIdcWP3Mc+1Th/u5SP1Ik8tYDHi4fi6K6w
 Ykn6fohd88vc/r141m/V4AU7z9a2xJPReLiEtx5vTd8Ar7MkG8MsJYtXA+H8mCw81Hp5
 ARqkd2xTQWVu+QKFAML60SwiV3ywktlJbUz/zQPQUT8kFJSgiIGFxj+C5U2IXXpC8Gcf
 6gJg==
X-Forwarded-Encrypted: i=1;
 AL+hErEP/ospktG5EcsC1PFvjIXwfKe65yHiVEoGVA28fYHhA0a2cDccP9hBvOzY31dl70gV6oi4j2Vvstw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGopj32EGak7PN1oUKyY5gyPFwL7L31HQ4N8p0UCTpuwN2lUqfC
 DHzU9qhONhspzutIg4IafL3BgUtLuq7Q3+yqqA40t5tYQtuw1/+I53N2
X-Gm-Gg: AZFdTZdZp/Qh2V0ZDPqXugJNICxcZabT07ghMXsK/7Skk6evVJoM6pPia5vMqc2q6T1
 /DvsRzUxY0cCBxWgtxlbni3FPs9bBkf4R0JYGjwbaM8TwhbDxkujFYcvig8P4J04cpX4+rD8t7X
 IIpXgKz3HAlzgcEWCOOJ5cW4NR4A3IrXRp37UoleVZRIc7F9QwHVjnT2kVQ8OZox2OL5lst+oMc
 krp9YW+CP8YD3cgVCuowYnB0fp8AEVc5mC0wd382TEWfTAJN5wSUOVep+KVIYqoSxXuQSnRkOMC
 CWSsZKoed0wKFfj+IGSXvVE1GetbN1RBEKfNJ12qXxZXIVmhZloqi7ws8G6qiS5JoacUUYtK8bV
 lnwFYgMY3Q5ba7kLj/Ngdt+R7AFgq9vlewLDzvCEItXxXQPnUuQ9zV5DTpvMJxB8/mp/jBBaAiY
 btHoVYlGkMVrPrkyO3q6wKTGMo4WxsczDmFsKN5D9aLE6sB82Nv1XBmwwNEFigD2laeWAXYPZ29
 UmPvXxT2Wlv6fRLOGmMmCDV277gG0emkRYqwIGKt2ZLFfvhwbW1uIQNRc06obYLCHDyQIJAkrWp
 YhInMdZuzSeRyIUOOhLlXBrsdn/WV/PMZrL4wijAJ1KLk0cDJ/ehS/E3fXPo6BmbCD2WRK1N
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id
 ffacd0b85a97d-4effe8b98camr41402024f8f.7.1798496696753; 
 Mon, 28 Dec 2026 14:24:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:24:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/4] drm/mipi-dbi: Send the damaged areas separately
Date: Mon, 28 Dec 2026 23:24:49 +0100
Message-ID: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MIPI DBI helpers send one rectangle around all the damage clips. On
a slow SPI bus this is expensive: two small changes at two corners send
the whole screen. Patch 4 sends the clips separately when this is
cheaper.

Patches 1 and 2 fix old bugs:
- patch 1: wrong colors on ili9486 with updates of 16 pixels or less,
  which are more frequent with patch 4;
- patch 2: a buffer overflow on displays without a D/C gpio.

Patch 3 moves the CPU access out of the copy, so that several clips need
only one.

Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next. The ili9225 change is only
compile-tested. I have no display without a D/C gpio: I tested the loop
of patch 2 in a user space program, with the address sanitizer.

Changes in v3:
- New patch 2, for the buffer overflow [Sashiko]
- Patch 3 (was 2): don't start the CPU access when there is no damage
  [Sashiko]
- Patch 3 (was 2): log when the CPU access fails, as before
- Patch 4 (was 3): calculate the cost of a clip from the bus speed and the
  pixel size. The fixed cost of v2 was too low on a fast bus. Without a
  known bus speed, or not on SPI, send one rectangle

Changes in v2:
- New patch, for the small pixel writes [Sashiko]
- New patch, for one CPU access per update [Sashiko]
- Send one rectangle when the clips cost more. This also limits the work
  for many clips [Sashiko]

Angelo Compagnucci (4):
  drm/ili9486: Don't widen small pixel writes
  drm/mipi-dbi: Fix buffer overflow in 9-bit SPI writes
  drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
  drm/mipi-dbi: Send the damaged areas separately

 drivers/gpu/drm/drm_mipi_dbi.c | 79 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++
 drivers/gpu/drm/tiny/ili9486.c |  2 +-
 3 files changed, 72 insertions(+), 13 deletions(-)


base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.53.0

