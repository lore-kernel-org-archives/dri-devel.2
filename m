Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9484E606A330
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VByb7JUe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07EE6112511;
	Wed,  2 Dec 2026 21:14:36 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11CA111250F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:14:29 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso72388075e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796246067; x=1796850867; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
 b=VByb7JUeUrhU9cm3LO3eprvwXHPiBVATgEp1jp9VQxNmYGiDGLUQu43pcPBu4ivaJe
 GiPrCMuLKq4XXyJ10RjqgZ29Nv0A2FNAMGPrupJgEtiVMTEIn8NSY9jYBkh/QNXGjxAe
 0Ae9zb5DcoommsjJtkrc8xwmAIbhafrhIUjZ91R51ospjMJ1MZn88aO7dgP5yb39nLAm
 C8gc+0mpEko79NS6JBCUZCZJnXZrFNXr6P08vGEJIzjVEKleG9VvWehh59yepwfWaQAC
 SNko4+fiX5IMcEZbSkDb0YRGVO+CAgT169KNgAHzeLD/kSsYLm0DQpCe4jULMFOJBGhG
 dZfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246067; x=1796850867;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
 b=QDVC/AnbgOYdnMhko68/h8BMFKCJr0tsnO0iln2w5STJ/HM3E5UBC/elCl+SgdAIep
 ezZL79l1sJRfvyTzN7Ex2p2e/h/GvySpyTRhrC7BtUlA9vQD4PHhQz0gfBS7j0LPk8fB
 CzaKyjVoIR+oktUPjOgDO/NgUfZqzq+MVj+FE3/nNZ81VjNiEcWQ0LtjRxLrQu4tAUCF
 uJqgGIuqgC6/yv1ODT/Yf5pUTC/h/7O+zjNLEE347nXEzwOUxONCjltUChrZUXRrXkJ3
 0rUs/3G9oAqMuaGFcmu4Sto6++OKmjiqU9jN72yg3iCZAYr7MtmHsobZ+ClhRfp9T7Y8
 6Aqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEexKigHFKAEo4VaWqem/jEoSdaDD7r1QMVWHwAYxlVCxbLhgzl3g3kjGcCb9t9TskLr77g49Xxg1g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+IE9Cpki1OPKDHtJIaUxQiIYPLGIBw6B3G98bEg5V9XWb9vw0V
 O3Gfs9zsCXSTpnzRu21CPlmMuoioz3eX6h0El+/hLjj2VdT30OWKvmmy
X-Gm-Gg: AZFdTZcpazwUSJntvdEuFw0hEzcgFuk95XSvaoBU70DTXH4n9vGwfK3+EoaUJgPL8Jm
 g4jxscREcr+iLRsBJra0tm7mgw9fMonIaOGMelCfRYXVRMoFy7mLYajdY1lr4CtxozEhc6nRX4e
 2VDqmAx0Sjftdt1dMASUeQTwFnLEH2hiFN4Y0IuM5Y3JMGgtuO139RFxOaBlb7svTVku6S+9Q4F
 Icx8RqcoAfdNcbXHV/cp0J+05Sdd1EWqIbVYTbT/tqbgg9WES3UsCkboSVZoBDoy8kJ0MketfX2
 5oe1Vyg1zkiPdNp+3LLITD9/vw0hQ3/EC1mBjxWlovNxqNAPCOFzFntlFAHoRo9zU4++6/g5pff
 2LK7qOURtdgYOMcJDoNjcK3/sKxThnhxHOyQK8czy0xwEZzyoV1puMFF9KKT0HYu7sXqFgazjTw
 Nw9n0kLbUMCBJaYxvFgk9upWINksbZMkazP3YI0ko9lhzqN2kb7uqBKe1pyAmVYG5lOhO0yOAaA
 E8TwKT6X93hK0INVj5CAUadj8EqC+kopcd11a6vAhWArrZu7IjZ3Eszjhmk54wIiWDEJ68/I1WF
 r2BQvZGd3TUIg0pJGAfcpBS3GAROpoXnQ6DkD8tIXzyQqcmmALOpHXZIAjx9DaPR+Hh7kNBGcwX
 EiHxi3Z9lQzpfOnvgc/cauIJv7ZisGX1wxaDfLZoqycx359sLjonp5MDpe6Ojo7COukxoA5C8C9
 YMaEeGn5bQ2bdQ
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id
 5b1f17b1804b1-4bb887c28a8mr812530825e9.3.1796246067403; 
 Wed, 02 Dec 2026 13:14:27 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm16085235e9.10.2026.12.02.13.14.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:14:26 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying <victor.liu@nxp.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
Date: Wed,  2 Dec 2026 22:14:25 +0100
Message-ID: <20261202211425.3026105-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
 <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn>
 <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Icenowy,

> I wonder where is the panel driver available now.

Just posted, you are in Cc:
https://lore.kernel.org/all/20261202211233.3024959-1-romain.tisserand@gmail.com/

On burst mode, I tried it again today on the GPD XD with this v2
applied: the panel no longer stays black, but the picture is striped.
Non-burst with sync pulses gives a clean, stable picture and survives
suspend, so the panel entry stays non-burst. If the datasheet shows a
flag for burst mode, I'm happy to test it.

Thanks,
Romain
