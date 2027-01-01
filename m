Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2023606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 17:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4GvS7nA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABA2D10E4FF;
	Fri,  1 Jan 2027 17:36:01 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C458710E4FF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 17:35:55 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so4120482f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798824954; x=1799429754; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
 b=x4GvS7nAFoa8toCsE0aDRs/bz3zbMFMMKdxFDaS9z4OI37I1M3ZGenXhNtRMa/EaN4
 tncnJRAeoQLqyxXi6DBjjZSZGgx8q/ThuGluEvjNJV6A+eMEKHC6i3YVaLqkvAQnYLnz
 tPstXRipq1hPI/yZGJJ35CK69N1ggAyvO/kzPRi+lnfo2LjQYgDU/ZeInr4RMC3diofN
 vjDc07KkIfJOc3JwDLhTnDr8eNDtojiAXbWLLwnuA7glcG2e5jNC46Tv7iRz0iaTMVCU
 ceChD0KijK0Hfn4SFT4+6RBset4fN2TyWCGPpHM8R9xFK1JCQ3XTEzwd0DJvlMIkprBK
 KDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798824954; x=1799429754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
 b=MpezTvc5IBR2pf8MNjcz47/hC4J7Afynv9Lrlg6LGz29ATMRF056oFNVk1g21aZ3pV
 fc2H74iKV8BDcshhhjkYYTRggOucGuV6BxjPmELJWUqhpgldsBPcSl7m8/mkjeMiSBJh
 Y+QMxsDRoMl8GKJOXt29WNRjyle1oE2QszBNVg+cMM9irReZPgTvOneCx3xVni329RHG
 07ev0K8QmG/ISLtQ+EdhpnIg38L61/34NHBv8SmH7ZtRr8BIAaG9gru33hLlUVhEEYn/
 9AC5BWdJpqKXXQsfWAy0rpjmIJbEyKyU1KGkYJAV3qCHRQJV7yIPg3DL5WvpMiJq29Tn
 Zqrw==
X-Forwarded-Encrypted: i=1;
 AL+hErEnkY1RSMf6iH96Mre1faqVr4nGeIlCkJuLuNkRu2vCA14j2/0be0Rlta4xs/ir3Yd+ZROnyVQ0HgQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHH/S++X5YVgo2BtjpX+7AJUna7RZXQbZa3ZiLWxY4M6z1xTVzD
 eTNN5ewKAMUmncEqF3iA7TvUyWvWfMkkNVDwiABwVAJakmAnh6VRpVY=
X-Gm-Gg: AZFdTZcV4QaOkEfApIEr6YHHjLxSGK20NGAf+azezsT5SBr2FL3ep2CiZH0BHHpVjmG
 cabUr4BZnhuQYs+8hX7vDIeFERq4RPtDf2N6/INLh7Z7bpsA89WYx1VVWYbHNwA6D+oU+rsy42D
 s542agxK9Flft0orUs4or3wSiLMQL6z+/jVjRWTuCPjEZxbblwfp561RLw+xAwShWrY4mDrC8jC
 zOl2h21zCzDeXToBBhfT1rRF9IU1r7s3fNQwT58PDpOhr86Ac6yR/TYFfkm8ZcmFT7dViIMWTdW
 rkHqF9CrAG1rwd2/UemQY3EjWous5r3xUlHAalq1JvPXkp555pn6+rNialSKd+PhWc/cDSPqSdI
 CR0pvEfYeTfa6xqaqPtRyYFT6AVm3+uiJbOhvTx1YtXy+e0BKXsmciBGZ6ZXOCCjaVLaJlCcuBj
 hCbZNMMFCO/bsZWXFyNj+EQObqxc8liD6PKsTqLQEbQ+4DG+ulE2mzP5gb5CfqWkav4odyzoJMH
 Ks23ixOc+IUBXnQMd8O1Znfi/qfBGD9mhOjAxKjEYpAtnQJ642oOk43P4mshvwwaP6KHDp1L4pg
 cotfdK9JnEZn9WgiDvCIfY47HmcbJVrI/sx9jWhaNRS7Q9qkEiBTEub8lbyfLEs3M6oSD/AHpAK
 4WmeY/OyVayoaOK9LBf7A08gNnUd7OT3wOnLwGg==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id
 5b1f17b1804b1-4bdcf8ba224mr491772335e9.30.1798824953858; 
 Fri, 01 Jan 2027 09:35:53 -0800 (PST)
Received: from localhost.localdomain ([151.57.72.156])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf43731596sm137783105e9.3.2027.01.01.09.35.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 09:35:53 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, kernel@collabora.com,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588
 FRL display modes
Date: Fri,  1 Jan 2027 18:35:38 +0100
Message-ID: <20270101173542.32845-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> At the default 500 MHz ACLK_VOP rate, the VOP2 AXI bus on RK3588 cannot
> sustain the memory bandwidth required by high-resolution FRL modes (e.g.
> 4K@120Hz), leading to rendering artifacts and POST_BUF_EMPTY interrupt
> errors.

On my ROCK 5B+ the boost is enough for linear framebuffers. With an AFBC
one I still get POST_BUF_EMPTY when something else uses the memory, with
ACLK_VOP at 750 MHz. So this is not the problem from my mail on patch 16,
and I'm not asking for a change to this patch. sway gets AFBC from Mesa
by default, so it happens on a normal desktop.

To narrow it down I show a still picture of random noise on Cluster0 (the
only plane, full screen, XRGB8888, no page flips) while CPU threads run
memcpy(). The TV is an LG C1. POST_BUF_EMPTY interrupts per frame, counted
from /proc/interrupts because the kernel message is rate limited:

  mode           ACLK_VOP  buffer  threads  per frame
  3840x2160@120  750 MHz   AFBC    1                0
  3840x2160@120  750 MHz   AFBC    2        180 - 420
  3840x2160@120  750 MHz   AFBC    4        911 - 930
  3840x2160@120  750 MHz   linear  4                0
  3840x2160@100  750 MHz   AFBC    4                0
  3840x2160@60   500 MHz   AFBC    4                0
  2560x1440@120  500 MHz   AFBC    4                0

AFBC here is 16x16 | YTR | SPARSE. Without memcpy() there are no errors
in any of these modes.

All runs copy about 10 GB/s in total, so the number of threads copying at
once seems to matter more than the bandwidth. My guess is that the AFBC
path of the Cluster window tolerates less memory latency, but I can't
confirm that from the driver side.

Andy, Chaoyi, Damon: is there a known limit for this case, or a VOP2
setting that would help? I tried these while the test was running:

- the cluster frame reset bit, which the 6.1 vendor driver sets on RK3588
  and mainline doesn't
- the "dma stride 4k disable" bit, which the vendor driver has only for
  RK3576
- fixed NoC priority 2, 3 and 6 for both VOP ports (I found them in
  regulator mode at 2)

None of them gets rid of the errors. With 4 threads I get 870 to 923 per
frame with these settings and 911 to 930 without.

Starting sway with WLR_DRM_NO_MODIFIERS=1 gives it a linear buffer and
avoids the errors.

The board has LPDDR5 at 2400 MHz with Rockchip's DDR init v1.18. The
v1.21 notes mention POST_BUF_EMPTY on 4K portrait panels. I haven't tried
that version. The kernel is Beryllium's 7.4, which has Collabora's
rockchip-v7.4 and not this v1, plus some patches of mine. Mesa is 26.3.3.
The test program is here:

https://github.com/dongioia/rock5bplus-rkvdec2/blob/a489d9a2fa6e/scripts/vop2-afbc-underrun.c

I can test patches on this board.

I worked on this with the help of an LLM (Claude), which also wrote the
test program and ran the tests on my board.

Regards,
Sav
