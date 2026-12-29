Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D22606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OXDDKYNT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0349810F821;
	Tue, 29 Dec 2026 16:35:26 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C8010F816
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:46 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so1383657f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562085; x=1799166885;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZvrcrhdJr2NijpN5gr+dzZQcq8Ha9FL5ia/AoSoROLI=;
 b=OXDDKYNT5eiXBYhz7NsUL11+oUdSmzo92ggfDj5pcsHnsg+FA3XrxQazNzhjL0Zs4u
 or+t80yVvEp36q82d0HppTYuE15euZg36U7Gu8ojSF9gzdmpWXInjQQ4iZPBwKhIe0Hc
 ia8nbziUsAEBR4paWpuaNKwuZDPF3cBTf1km0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562085; x=1799166885;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZvrcrhdJr2NijpN5gr+dzZQcq8Ha9FL5ia/AoSoROLI=;
 b=zzwiGndYYDjMSGWjXGj/6gDhBVz1MBcuFhT9ZnubBNgyoyQXhcGCg/22O++qOR3e5A
 PjnWbObcV1vJqqwWOBwq7krVjjoN67RxVTXFE/4gg8g7t5iuvGoBQEeb3Xm28ccTKO7M
 MU6PEPf1d5yQGBIN0aIawb/txJ+4Kfj7ieotr3jzXgcAq5ul2VuwJt+kZ0BKtRqAIZ2x
 +8JPL+JeCOQo0RqrtNCNzVkkxAJ7QDuKZSO/IRRL0g72iV2LuNwjGLvUzBi5wWtbgv95
 KI0aqpJwOR2Dzij3Ggb1tg7GbbSo39qUcvA3Vrk4xpda8kR4QH8oIVypLsgtKH/vfH75
 5rHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHO3XEV5fqbWec4u6Od46y8JgL4v8HPFtl+TXjJodGD2JYP9rFszMqhoNvahWij7ghLPdlMCJ1tmiI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHe0o0evA94+WPNTYNtu4Rt+F0wqCDk+QcM16Um6Ph3urnk1A4r
 m6ykgZa0ZmqczYQE1CN08tceWgKH6gZMyu23mqTVQuZhPFCaYGShsD5xOld0Yl1HyEY=
X-Gm-Gg: AZFdTZcuGYys7jrgS2gbrBB/Z80x7oIfdpVuZBZR/MIpoZgwZo910NKHEJSxQUvAu+e
 hSv+N4MM1jVg/uMw+oUOxTooDpILho+/S41ui4ETaukelJ1E5i1Fma+kVGmmBeQOwzucEsaJFKy
 oDpHgMUo7neLec1sQwfVUiFHgL1mxW4hsJjbMz15EujLqHk/vnzcwMCSf/B2Yhq0+sO8EMuvgzC
 wSP+yM3R2DVQGThci3OFNgSSHEB18Gx+EqQ3nUXhyn3hmf68yo6zywLShgKWvrzeDZjs2llUpeE
 eQmWg1dN/QuSuwhC9jikWkqEb3B/cVBlD3gqIbyGGFBuZakQNgcxahwmxxHlBKkCqdpFDkXnBJt
 fxM/KlkwgcvQ/TCwC1nY1hLvC2cmpbfAA/5aSuMj/oyaR+jvMx4dxDu0UxtYeuPzzSwxrKAocbt
 vDJ0Fm3wFmStA+2tEXCMIiL5Hgdr76d4hs2fNk4BVxC/rLibdlnm2UxssOHybK2axhtbtIKhgU6
 H0i6+9+QWHp+k50JN9fhtlJZOxDukPg5Qw6q5EZFaRwCKEkFhUF8wXyOTf6OV/w1ObTm/Bn9x+I
 +B2SPCWH2qewOlJHGIUmaWHSjUBGcmG2JTHQTzfRQ1eoD8of3rHHOXJeaeHztvrFvP/pCSwHUkL
 FGy05YOXDxxITv8DhUA8LBK7M6LuU8hWlhi0X6NOtZjQAmncMDTXyej6DjI1OEqzZ5WKbRTtjcr
 96q8Rcj0CnCTA06rPc8ZXeH+n2ao0m1S3HB63g6e6qJ65ma7uJvoISluPSyJn7HYjKvA==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id
 5b1f17b1804b1-4bdcf8ed148mr373988975e9.34.1798562084720; 
 Tue, 29 Dec 2026 08:34:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:44 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/6] drm/panel: simple: Support hw state readout
Date: Tue, 29 Dec 2026 17:34:12 +0100
Message-ID: <20261229163429.400131-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Take over a panel left enabled by the bootloader without turning it
off. Take the runtime PM reference that prepare would have taken, so
that the supply of the panel stays on until it is unprepared.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-simple.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..368d8c30360b 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -406,11 +406,17 @@ static enum drm_panel_orientation panel_simple_get_orientation(struct drm_panel
 	return p->orientation;
 }
 
+static int panel_simple_atomic_sro_enable_resources(struct drm_panel *panel)
+{
+	return pm_runtime_resume_and_get(panel->dev);
+}
+
 static const struct drm_panel_funcs panel_simple_funcs = {
 	.disable = panel_simple_disable,
 	.unprepare = panel_simple_unprepare,
 	.prepare = panel_simple_prepare,
 	.enable = panel_simple_enable,
+	.atomic_sro_enable_resources = panel_simple_atomic_sro_enable_resources,
 	.get_modes = panel_simple_get_modes,
 	.get_orientation = panel_simple_get_orientation,
 };
-- 
2.43.0

