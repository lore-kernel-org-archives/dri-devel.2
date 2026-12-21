Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46859606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CRWVBsZQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 378D810E1E8;
	Mon, 21 Dec 2026 08:26:33 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5BC010E1E8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:26:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7F1B51A1B7F;
 Mon, 21 Dec 2026 08:26:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5286F60360;
 Mon, 21 Dec 2026 08:26:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B2771103C10DB; Mon, 21 Dec 2026 09:26:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797841583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=3x2yGe5BOtz/szRSe54UwqKYV38uouw48Sl8yudT1QU=;
 b=CRWVBsZQ8sM2FAMq022xEAAMq9HJYJUkYTRFuaEEJpaBYMAI0F75ZtbNJNNM6IDFaJ+WDl
 +sMHY8ZoWrmZkQrFMuUjMmkEpMh2OwBZ5QzCbN3ZY2RePE6UIL8AbQED0SjXv0G07SFQR8
 aRVJ1XOGW788BTGMGlTqO7cx3390/bcyCMD+JVv/2dJD+UUgvVReewHex4aNhKr6A74MsP
 GzEgpwBdpsJLEdThHRS4jy7LcQdGViZw6oTZ1aYM//g2Ym4Ll1oqctPf058qgd6m2zlkQ0
 ZiMTaRZvo8WKJTSfLgiQZiBmpEBmzpVlBoeuuDA2p9B9BoQNmAjpg7es3+mtDA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 09:26:17 +0100
Message-Id: <DNQ9NESZ8N1A.2LYZFLUACC6KN@bootlin.com>
Subject: Re: [PATCH] drm/bridge: analogix_dp: Make
 analogix_dp_init_analog_func() void
Cc: "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Damon Ding"
 <damon.ding@rock-chips.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Douglas Anderson" <dianders@chromium.org>, "Brian Norris"
 <briannorris@chromium.org>
To: "Marek Szyprowski" <m.szyprowski@samsung.com>,
 <dri-devel@lists.freedesktop.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <CGME20261120083308eucas1p1d1298fab5a4df3a64cf66d5fe9d82438@eucas1p1.samsung.com>
 <20261120083302.3719465-1-m.szyprowski@samsung.com>
In-Reply-To: <20261120083302.3719465-1-m.szyprowski@samsung.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 20, 2026 at 9:33 AM CET, Marek Szyprowski wrote:
> analogix_dp_init_analog_func() always returned 0, so the error check in
> its only caller, analogix_dp_set_bridge(), never took the jump to the
> common error path. Make the function void and drop the check. No
> functional change.
>
> Suggested-by: Brian Norris <briannorris@chromium.org>
> Link: https://lore.kernel.org/all/20261119093347.1159198-1-m.szyprowski@s=
amsung.com/
> Fixes: 3efe2ace7f5b ("drm/bridge: analogix_dp: move basic controller init=
 into runtime PM")
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
