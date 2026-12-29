Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FC4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRyBHkEp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B5D010E40F;
	Wed, 30 Dec 2026 10:08:37 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C281210E4F8
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:10:13 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b95772f672so21052597b3.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
 b=iRyBHkEp7g39sSfzVz0uT3DwQ/gO+lgE6eIMiNzZqhlxZBlWNPVkQiiX6W9uvWV8t1
 7YnsMnOrvCmKJzI4c3gggUze+USkBttbJBEGEhJdq5c/3DZ2q7VI+docwAiKbLDeUXLF
 7+0wI5cRpWYeAqKubWBYXtX+tjQZ0j12knBddxsZo/0AdcCjrP4i23Y35mn2sfWKpuUS
 VEgeZqhKrelViP/6+o990McZds4t8NZA8kkQGILce6lRpHxHaC6+0P+miEDEn1tt6MT2
 XQBtElnZZ6LMLuHmdrs6icpyT+gqM7fGknIK0seEpXHpictHWg+/lRMHsCUnoD/yc+wC
 MIsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798553413; x=1799158213;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
 b=sDgCFr3JFxwYy2VzjFE4MhHzRVCnC7SgsT0foq1ORgJ2PFbuVNY3o4eHs47klWb/fa
 y2EBp8wl9tdMaDwmIifQy7HEMI02E8CrUzD6nPdoFxjuFanQCsMqw3xpseKPJHamZ/wg
 i1UbVnt03vhrbelfddQc61yJWkNSIYN2k2jS6zT43GY3sSJUGG3L+bh2omAqWZgubrgI
 a9PIVck23n7tQT07k2FjlOZLPrTEUrGowrtP6AMvt/2f8Eu+JsXl5vQScZcYTa1mK/rX
 GdYh+QEuqC0W+brl7PtHB5VILSb485QzKpg+hT8tMD3PzgL9dHI9p5NvIyvD1jRKBCAA
 nfyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFz1zgFnABao9gtvBbLQNbgmsRsud91NeJaYoE2B/eZsdNDaxaQw6R5Hs5USbBqXuKkHuuykXITBJA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFczd1lG8YzmsoNxvgAGWzld7k+aP9SFNDdMwqAVNkPuhsnOOdq
 bXXFMwmGr/asQkGx5RHTL3MZYg5I3nBJx3R/QoU8VquoDdET9wqsGUwX
X-Gm-Gg: AZFdTZe+F2+ZdSy52CsJUs1jVUI5GV5Pwl868zes0sgw95mCeGop+xCv3OSrwnyrOw8
 Xij4mqzOHGr2Yz/1hNftAtbzgokc/jbrH3uMh6CKGp4hrbI1p4zWoxYImyzNNQoWz87UovSV6xq
 keDcYdiQfqGsScok8d3Ye8fdvsdK5ImzKu1bwp8Q2BAErpjvrqsNbYwBynit46st5oJDyoJOp25
 MbKqoEFzDVp4MQt4NPw+N89rQ6ej0rhX8UnrEomzRqzkSri9ps4dzTgX/H52NCzQJWyankjZxiK
 KrR3LzrbXpG6vYOCBWuk749YIldV2tqO0L6FiRegCSDfeFvCO8lMA12f2RXG/JwqKUPEKbS07qW
 2Xsa6JnxpD0lYMf1+r4f66Qw3beXzjy2tbhQ4WQPGOd3FJAzM0WxCSm5/s2VeHWVexD5jy3Hzht
 Jg1qw5QZYh4opkmUSdmw7fnclXpWR5be7eW01RG+WUP1Bxy6GhObh+kEhDAxW3aHoBupdoDQYx8
 qY2BppHUs1+hq4SGFF59cAxGKl6Fm3O4mlRW6JRGBB+//Yw7fJH2DjqvFd89Q9CRUpPGTHOWNXH
 FOaQQ4l89+9EDW5Zk24eBX6dqBUOp0UI6CTYLcbaHPSiD/A=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id
 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430; 
 Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong
