Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA23606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 08:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYKVuiix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B22A710E025;
	Sat, 26 Dec 2026 08:04:40 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B746F10E025
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 08:04:34 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso26851005e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 00:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798272273; x=1798877073; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
 b=pYKVuiixBQfVb/4/ip5LtTUJwV2g4iEpsNz0fsBdy6cdfFk5/gGhIqWR1OwcfJbxWM
 qjpMjqYbO13qBQzgUBPewuUKHYnwF6ix7Yj8V9x0MP9xnqn79dC2oSX7I9aToPGTLjNA
 4tnWkiuIqDpwYZD4RseRO4Xw1u+qJY0BpjCz4ZTxgGvEDUKr70oUSGq/JE1mRrGz6dd7
 hf2GSL/B4Dnlq3eMeugG/rYAQBjByog0OZvqDUD6yAkthOM5g2JJvYabpXghcv2eOEXh
 k09CqUYaE09nPYsqdJPpTN4pXCkQoMewU2meLLIMp3AHH/z7VwK7Z14RCBv9kbxOnWCQ
 hDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798272273; x=1798877073;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
 b=StY46enct9mulLBvGWIkqsfN3DBWV6xAcXqTXzdoYZzgQM6VIL/NmleexLdA/99fcL
 lRlosH7P3aSpc6z2vOUiEgxoRPZPWBzeUHBzEaIX5uELIA63JjM2K+H6qLkTCVrXHIcC
 /HmVGpuJA3UEVFEMKRFn0QbIIy6Jvvvn7FZ9i9E6nYo4LTy+AKkZ8D4AabCqtpecm/Ps
 ikE38I7tXuejPLkRcyQENT00XHebcr6vqsLjEmjVNi3zyJ0CKSHtjW7nWYad79r171E7
 DUECZpDSBbTyxEyNoFLNyI2z9aL5xY5SIlyhqdETtwU+Pmp53wfHE5yFTahk9b/YsLFg
 Mj0A==
X-Forwarded-Encrypted: i=1;
 AL+hErFvqv65G4xy3AOqvX9wWCw5DgzbbxRyjEUKn9/TuMvLo0HXQGATBnDqKAqPmjF5hHs44k9B1KdGTgM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElZZmIlkP3sjd998L0fBuKI9dVLMa+Yo2/MpoqU4x+LBR7D5dh
 B442f167HzB6EMzyzbDuQCYQ1UZQDiooEB4XJvr9qV3OUW9pMLh4vpc=
X-Gm-Gg: AZFdTZcwDqrUplup6EqECjrIq0NDnKzEt0sXjBi5fUzGchPkGgGMZlZEiUD+FgptIvA
 +/fjhgcmDBHc5FfYx6OSjr6VNsGWm3GgvlPEdOVc6qnV/SNBq8MqTqxjYQ7RgAcmo04qUDJuq8x
 tCHPo5S/MtbkutGFlnMSuC0LcaOoWcQe4rQqF1T8kOcpRoiT+VvVV8/HD+gTx35iNkAZuSqvLLI
 Wo8G49jYmQ87koGOYqUalUZ7NorMdx+Nx+yjHqoMQuXq8KZxJYm+WzwgcN4RuNY6eyiG2rrAIzf
 IGI226VfZ4xbPfhbU7zkj/88RcHxTWn1RahBo3dYED+lewEN6Mr6IdgfEyfyLYe751unyhNQFMR
 uVCDUSeQ96zmgKthEpsa8HAW/WNLVVuYZQsacP7pX5qYErFVfsaqXw1VrAHHhAQEx1HQnAoCU0p
 wW2pS4Yo2K52iz+Z8J2KMZHa1UZovdExdTyOH83HkxMDpdXJRmZjea82xwjgpI0ksGFy2PE5sB8
 hWkaFOlgqrdWzJyoCG8UKlRP5VPbIPsn1SqRbAvODreDXYk8//GOzhXhdBWgzomQlchH664P4XG
 XCGuMWm7NtP2f2PvO/a9c13wUWWwHYtN0gFmABOxkZXSUsO74rNzTGywi6AHTm8wKE4Aw7eXGE/
 Wlroceuu1mbAPKimJo9jv0NcKclSvZw==
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id
 5b1f17b1804b1-4bdcf8cd934mr166942135e9.22.1798272272849; 
 Sat, 26 Dec 2026 00:04:32 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm507405395e9.4.2026.12.26.00.04.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 00:04:31 -0800 (PST)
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
 Andy Yan <andyshrk@163.com>, kernel@collabora.com,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
Date: Sat, 26 Dec 2026 09:04:09 +0100
Message-ID: <20261226080411.59917-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		s->frl_enabled = true;
> +		mode = PHY_HDMI_MODE_FRL;

On a ROCK 5B+ with an LG C1, sway going from 2560x1440@120 (TMDS) to
3840x2160@120 (FRL) failed every time I tried:

  FRL LTS:3 timed out
  POST_BUF_EMPTY irq err at vp0

I tested your branch of 12 December, not v1, but this function is the
same in both.

wlroots tests a mode with DRM_MODE_ATOMIC_TEST_ONLY before it commits
it. The test switches the PHY to FRL and updates hdmi->tmds_char_rate,
but frl_enabled is set in a state that is thrown away. The real commit
then finds the same rate, takes the early return above this hunk, and
keeps the old frl_enabled. So the frl-enable GPIO stayed off, and
ACLK_VOP stayed at 500 MHz.

What works for me is to fill in the CRTC state on every check, only call
phy_validate() there, and move phy_set_mode_ext() and phy_configure() to
atomic_mode_set(). With that, the same switch trains at 10 Gbps on 4
lanes and runs at 120 Hz:

https://github.com/beryllium-org/linux-beryllium/commit/49cdc635ea37

It needs a small fix in the PHY driver, where validate() ignores
submode. I'll send that one separately.

sashiko pointed at the same code [1]. This is how it shows up on
hardware.

The early return and the phy_configure() in atomic_check() are already in
7.4. Would you rather fold this into v2, or should I send a TMDS-only
version first?

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/sashiko-outbox-286167@kernel.org/

Regards,
Francesco
