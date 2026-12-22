Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B7606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lIKYwocz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 316D210E2CC;
	Tue, 22 Dec 2026 08:43:21 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B116310E2CC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:43:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7B3804E41A84;
 Tue, 22 Dec 2026 08:43:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4CFB1602E5;
 Tue, 22 Dec 2026 08:43:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 44CFC103C1A6A; Tue, 22 Dec 2026 09:43:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797928992; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=MOifnDnuwax5pSgD/f89lOzCiDWHTWZ54cvZQw01oqI=;
 b=lIKYwocz7UnEILXEet607cG5dr/ln8w7P1SlucnREHsZ232O/j6wELRb7oAtKel9MLk0fs
 h0JbcpqyFWp2Xm8aPA37mQzVQmxkwOE3c9kPIv57H7rdwifQkWhc2n1i6LL/gvPvqnI/qK
 wZy+OBmT8EBBQO+iwL/Kvckrb7TprQ+EqG+wZuAoJm2F/IXRkpgZOZnkt0/dAB4WdW3WrB
 X7Hn7fBplRz76qaOeYpZC8BBU9zAki9+shc1G0ZpOZSd+4JiGLzMW/ym4rBDfPPuQJenif
 K03q4CthiLJPW0FwBV9rB8/OXBQniEaUkzg+CGM8amHENq872+IXmb8I43gK/w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drm/bridge: analogix_dp: Make
 analogix_dp_init_analog_func() void
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Heiko Stuebner <heiko@sntech.de>, Douglas Anderson <dianders@chromium.org>, 
 Brian Norris <briannorris@chromium.org>
In-Reply-To: <20261120083302.3719465-1-m.szyprowski@samsung.com>
References: <CGME20261120083308eucas1p1d1298fab5a4df3a64cf66d5fe9d82438@eucas1p1.samsung.com>
 <20261120083302.3719465-1-m.szyprowski@samsung.com>
Date: Tue, 22 Dec 2026 09:43:02 +0100
Message-Id: <179792898292.359036.4971512883435010604.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 2026-11-20 09:33 +0100, Marek Szyprowski wrote:
> analogix_dp_init_analog_func() always returned 0, so the error check in
> its only caller, analogix_dp_set_bridge(), never took the jump to the
> common error path. Make the function void and drop the check. No
> functional change.
>
> Suggested-by: Brian Norris <briannorris@chromium.org>
> Link: https://lore.kernel.org/all/20261119093347.1159198-1-m.szyprowski@samsung.com/
> Fixes: 3efe2ace7f5b ("drm/bridge: analogix_dp: move basic controller init into runtime PM")
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

Another indentical patch has been already applied [0], so dropping this
one.

[0] https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e5d08e0784996e02adb04efc03f5df2cfe461ae5

Luca

