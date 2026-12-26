Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8235A606A33F
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnnbSaM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E645310E091;
	Sat, 26 Dec 2026 08:05:04 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 084E910E0D0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 08:04:58 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso36640795e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 00:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798272296; x=1798877096; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
 b=nmnnbSaMiYPb7lBjL2wwBOjsW58NEQlvfvgQFpi5DZjCi7dr41MSAfuKPBHbPaXLXJ
 YkEbrQ1vp/dbctlJAYU4Xp9lQH6L7KSyvJJ/+2puIacLtxxaiYZSBeB++C3OjJEx6jp3
 7RPtmFKIwbB4qtlDHIBNN24nFBdySkdakFvJ8y8vD/+hcoW284aNrHYA0/XS6fkKNMzm
 ZoA4B2uwlZMwLqmIR/SnPpaYlIwuWkfJOvQPxZkDJNV8etVIbSzjBy92F+SnLB0Sh6ka
 dxoZVqS1P6OB+YVUyGFdyO4uiwb8s4ouIe3kUOcnYKU3xpWY6tef3IPkKTJUsnOLsetm
 25xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798272296; x=1798877096;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
 b=iCVk7vzCZob7eVF/GJiqTrSA8yKN5x5uKvrOF15JKXuJjztH4rV1mg7NyJh/iuSSQH
 7b4y+mkqd6aAEft9Zo9HyBBBUNXqg8YEzQQ+xQUpv/7wUoIio5q80aBXsTcBalJ2oLRR
 qX8Nk2d29zNU4kBrWPq9iEBokSLw5z9lPH9idvhdQpipiPXTnvy/HwZM6B/Xc+HlUo+8
 4ylyPUV0H1PSmjMm3hHIXa2pnIfTHVQ3mY5uogETUJRvAbrXOE/nqOH/Xu+Wu9C8QQMc
 mbNGFu3awhyAwc6Cm7srxdj+hcX6kjXcT6NNMBm0k5nxf2F5wXzLsoYaTaD8p04sXw5m
 LFYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGctcwKLYoEqjeQno1z8JrGblWk2iN2qywhtBzm0v+n8GviIQaSfwL8eIhhOLRElq3Jed3lsNmj3ZE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+/9uPJAS6ePs12jXt35JQpiSfHwV5gxqDESS4RZ4SGg1deU9v
 W+e45Rog6xp/O6T78pdeDoTf6ZYXaDHfA+OTtd424NUc+vzVeegfDj0=
X-Gm-Gg: AZFdTZcIK+0gxz/SQxufzGtV3Bc62/MwgYpCeS8A8ktcZRronsAAZc3BqAwm8FWgDio
 T0s58ZfE3UjhTOye/U2o5igp37uPPJ15hP6cQFKNJrfkyUWu1KVUkWt5hJB8JqIEPSn3rtp61/X
 fthx6lMOwMdkLq//qRpR3wjyDtWFBLWaAxxUPWvP8aC6CIh+RbtXTTylYJTRNb3lk4YHYP/0ZWr
 zAld12R6LMpc4qZ93a+1dsE1dkV7fAmzbzIIwXDfL1faj2diYapZtTg9CYlCS+2hF/By3ZKKoef
 2YQZNccemWhT6CJnajgK+Mn4uG+Ap1+cYf5S7ojSCndunlKx9l6S+Uusm43G7OlRi45t4sKnz8p
 5nlPAn+ELhISsj/kC9/gPiUnaWeAiENfEdNloQqJqNXfd6HCqaT6chv8+iNhG55+Aha1ZTYx6J7
 rsPrQnK7eqq1iE3lfQWqg1Wp8JJSmq6v75oypVrMsprFu6HBd9s0pWmArNTQGSnTX1s9XrcP3og
 oAhQgXqVMMqqalkTL6sm7K6j5Mzvwy3uro6ol5QhO+C6wJ3QLw8c3VW8JWvr65/n62FRX1RqX13
 ZTNz83pndf6oW+MC5xnxnBr4BYPrClS1LQNq42rYVonjHW/tJ7Ifphib0L6QAvfyBrEXrWnrwbN
 dO1+PSO9NAFqowOTIVKUJH5g1XDQrZA==
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id
 5b1f17b1804b1-4bdcf85ea4amr230080135e9.1.1798272296392; 
 Sat, 26 Dec 2026 00:04:56 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm537674155e9.3.2026.12.26.00.04.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 00:04:55 -0800 (PST)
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
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
Date: Sat, 26 Dec 2026 09:04:43 +0100
Message-ID: <20261226080445.59967-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);

These two can change while the mode, the bpc and the format stay the
same, for example when a new EDID moves a mode from TMDS to FRL.
drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
is no modeset and the link keeps its old setup. sashiko reported this as
well [1][2].

I carry this on top of your branch. Feel free to fold it in:

@@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
 	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
-	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
+	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
+	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
+	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {

This comes from reading the code. I run with the change, but I haven't
tested that EDID switch by itself.

I worked on this with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/sashiko-outbox-286157@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-286165@kernel.org/

Regards,
Francesco
