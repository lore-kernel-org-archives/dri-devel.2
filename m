Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21632606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1Nz32xn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C90B10E3BA;
	Mon, 28 Dec 2026 06:48:50 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA28810E6C6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:43 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3bbd771b6edso1820612a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440523; x=1799045323; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L7LqndGre3NJTnC8FppxTCqQd7HBcWM/FjdmmE1FO68=;
 b=W1Nz32xngt1VQgWGFj23ziWkNaZa+ulAfY4pYaM+uyJFU58XPHl+LNB9CGYMqO0FMA
 ibrmTwx5V9LStSQkN/8FCFKH4Z9YGHnIYN0t7iz0ViZHmQTTs1E3u8eLFn3OAlrXit8s
 /tc4h9LUD7MoQxdZS/hqRyJ2ohSze2xSKLjL50dD9mKvuMZ7ADMTRBLVG12edg0t/LMq
 CQV1ag4nSP/9C65EV68UmwvS7E+XbW0yz7NexqyH5vLPf1P6EAFJyN4TXYAS+y+qzbNx
 bXlFHIr6u+GZaOMzYjdjb8XT+XNOM5580H/TXZw1fd8QvQ1mPTAiyxmXjKxhEn7lZlkc
 FPTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440523; x=1799045323;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L7LqndGre3NJTnC8FppxTCqQd7HBcWM/FjdmmE1FO68=;
 b=NKCqCPE3/0Gq4OWwdEKUSTJo5VXuleH7RlIB7aJGfT2sZW53EGC5gGm6H93O8VdRET
 C35odaRZyY4h4j8mqQPo55jdWCpHNJJxSXSB+xicEJa2koadS5aJ5Sn0Rg4csQyBJLvS
 vWOpdD2ZLpqkWgeR67C76+ftZzYWZPqX8ytnGKwa3/9RF57p4DKKMGi9pZMYDJrqLlet
 OcCzPnXKRKxC493ftvYLSMbCj8HLwc8czQk/g1Z+db8IDBA6vViHG1BuMPEE8t+EHyb0
 28/xzNI9KFWuhq3Q9XxnkjzbFyYN0JcodSVOkSAAwPeRtN2qPbcl7WRQeRsBuwYpyuIr
 Xm6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHvdqgA+qxvyBSEXvvblJFSA9k5x4JgZ6GlRxRjJ86pJ0TXYIWAz9DVlV+RZ/ou6s1uveap+yjbRHc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYRke1fuSLt2mxHU3ycPbizzfm+7gZZ72wSZNYryH6FGAAD924
 kAot04RiyC2Cq4pGsgIMNfS6wtBSeo+22gkfnjUdz4FliiMM9JitxlDp
X-Gm-Gg: AZFdTZdNiLbDnGvIJYROdTL6n+556bqgvNAnn2Rsbm0DTAywKGNVhLCubmnmH9j/SmT
 z864BLjOig0d6Wm41fvq/2/XdfR9/rcJNiGzCoe3+jmE+cJyxHSKzqbUpb55Q2zTEErko84Bt/Y
 2M/08PhCNpt9TjDk9B4k3iG6g4owI3xos/0IV3/0R22U4JPTZDTgNOe6KvI+8124cDv9XGRVbP5
 E9VKZ5A6LXhzG5gV+roD783wY0lS/gu+YUdTrBskDLI95SR1gzEPq+yu1Esvzp2BShED08cI84c
 rzNM1qDkvUDTq2MqYDj+v4FQl7k0GWxolp7XTghsmwq/1olUAuCcuWUiJTWELChdFpZ5m1gCuos
 PbngVITN0YFATUy8TpArEGYRfCCfGGRRW65CTbx333+1ue71moVAwrYANzfwiGuOohP8gaAJ0BR
 0E2L0GyvkqvFF+RDUmVtfvkpPQHEAn5rkNqhpoIVymKuB+Sr9b111lwUVaj5ze+13LGmECw2EDe
 HPkSmlRAGPNdb7IUGdKeWqCsL/DtD4k+tyOup44dqFbQVfZG2E+KebrQIHsn/N7pmtz4/jhJHXS
 cquhaarrmMSwW7puArUsBfKCDyfH6ldBUgT0e9X6GtSOF8bjVLYoaoLhgOlV4oUcbhBrNohTaMd
 6TWHtZQyFSAm8CHSWhxStlRVkQ5MV2scc8g8Saw==
X-Received: by 2002:a17:90a:d2ce:b0:3b9:57dc:fd09 with SMTP id
 98e67ed59e1d1-3bbbb31d4b6mr13119481a91.14.1798440523048; 
 Sun, 27 Dec 2026 22:48:43 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:42 -0800 (PST)
From: Vasily Khoruzhick <anarsoul@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Albert Esteve <aesteve@redhat.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?=
 <u.kleine-koenig@baylibre.com>, Icenowy Zheng <icenowy@aosc.io>,
 Torsten Duwe <duwe@suse.de>, dri-devel@lists.freedesktop.org
Cc: Vasily Khoruzhick <anarsoul@gmail.com>
Subject: [PATCH 0/5] drm/bridge: analogix-anx6345: fix black screen after
 disable/enable
Date: Sun, 27 Dec 2026 23:45:53 -0700
Message-ID: <20261228064814.2216800-1-anarsoul@gmail.com>
X-Mailer: git-send-email 2.56.1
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Pinebook the display often stays black if it is disabled and then
enabled again right away. It usually happens on exit from a compositor and
is easy to reproduce with

  xrandr --output eDP-1 --off; xrandr --output eDP-1 --auto

Another disable/enable cycle may bring the display back.

It happens because link training fails: clock recovery is done, but channel
equalization fails on both lanes. The bridge doesn't report any error, and
the driver doesn't check link status on the sink, so there is nothing in
the log.

Resetting the PLL and the SERDES FIFO in the bridge right before the
training fixes it, that is what patch 1 does. There is no public
documentation for these registers, the bits are already defined in the
driver headers, but were not used. The fix was found experimentally, and
the explanation in the commit message is a guess based on the test results.
If anyone has access to the documentation, I'd appreciate a confirmation.

Patches 2-5 fix the issues that I found while debugging it:

- patch 2 checks link status after the training and retries with a power
  cycle if the link is not trained. With patch 1 applied I haven't seen any
  retries, so it is a safety net and a message in the log instead of a
  silent black screen.
- patch 3 enables the panel (and the backlight) once there is a video
  signal. Currently it is done before the panel is powered on.
- patch 4 marks the bridge as powered off even if regulator_disable()
  fails. Currently the driver keeps the flag set in this case, while the
  bridge is held in reset and the panel is unprepared, so the next enable
  skips the power on sequence.
- patch 5 rejects AUX transfers while the bridge is off. Currently a read
  from /dev/drm_dp_aux0 with the display disabled locks up I2C bus on
  Pinebook and blocks for more than a minute. It depends on patch 4,
  otherwise AUX stays disabled after a failed power off.

Tested on Pinebook with 1080p panel on top of 7.4 with quick xrandr
disable/enable cycles:

- with and without the reset from patch 1 interleaved in a single run and
  retries disabled, the link was trained in 30 out of 30 cycles with the
  reset and in 0 out of 30 without it
- with the whole series it was trained on the first attempt in 100 out of
  100 cycles

Exit from a compositor and backlight control work fine as well.
Suspend/resume is not tested, since it is already broken on Pinebook
without this series.

This series was developed with the help of an LLM (Claude, via Claude
Code). It was used to analyze the driver and the register dumps, to come
up with the hypotheses and the test scripts, to write the patches and the
commit messages, and to review the series. I ran all the tests on the
hardware myself, and I reviewed every change and take responsibility for
it.

A similar issue on Teres-I was discussed in 2022 [1]. The patch from that
thread changes the power up sequence, and it didn't fix the issue for me.
I don't have Teres-I, so it would be great if someone could test this
series on it.

[1] https://lore.kernel.org/lkml/20220417181538.57fa1303@blackhole/

Vasily Khoruzhick (5):
  drm/bridge: analogix-anx6345: reset PLL and SERDES FIFO before
    training
  drm/bridge: analogix-anx6345: check link status and retry on failure
  drm/bridge: analogix-anx6345: enable the panel after link training
  drm/bridge: analogix-anx6345: mark bridge as off if poweroff fails
  drm/bridge: analogix-anx6345: reject AUX transfers if bridge is off

 .../drm/bridge/analogix/analogix-anx6345.c    | 172 +++++++++++++++---
 1 file changed, 149 insertions(+), 23 deletions(-)

-- 
2.56.1

