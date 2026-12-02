Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0F1606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXaAQSJ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1351112254;
	Wed,  2 Dec 2026 14:50:08 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1405B11225B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:50:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1F1111A18D2;
 Wed,  2 Dec 2026 14:50:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E02F46075F;
 Wed,  2 Dec 2026 14:50:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A92E611EA1BAF; Wed, 02 Dec 2026 15:49:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796222999; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=IT+CS3Tkl3SxKJGY2nSJ1EM4oIqDYkiqt7MLfedqwWc=;
 b=cXaAQSJ0b5u/MB5mtEfDz4IAI41mBhLpqTRtlahyngzMsJ8AYrcwKITcRU39Ip0WPAXky1
 PATMy3Y7bHF+e4lLFtXKnXQOP1Q5z4/uQa8uejWmhgUUA/1XECTiY06xYRhVTsg5mqLU1V
 uDhzeRt30fC0Ws3AnRjJB3a/egI0R3ojKeUnuB80GM7c7Df4Kc5xR4rH7dtYO6xJYzsSb9
 8KJL45LHOtjsLQi64aLLJsG//MB8/osMITe8S9sbwSFgNUk7Biscfz1ZR7WqRQhqFa1BLS
 m6ZEZE31f0za7GMGOm4kkcTfEAWx+oasoE7TgxcPbl0xukyw9Dw9BH4R/eps6Q==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 devarsht@ti.com, u-kumar1@ti.com, sjakhade@cadence.com,
 Abhash Kumar Jha <a-kumar2@ti.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com, 
 s-jain1@ti.com, y-d@ti.com, tomi.valkeinen@ideasonboard.com
Subject: Re: [PATCH] drm/bridge: cdns-mhdp8546: Power on/off the PHY in
 probe/remove
Date: Wed, 02 Dec 2026 15:49:52 +0100
Message-ID: <PPfGxPlCTRuEDi5coBwaRg@bootlin.com>
In-Reply-To: <20261124101747.2432344-1-a-kumar2@ti.com>
References: <20261124101747.2432344-1-a-kumar2@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, November 24, 2026 at 11:17=E2=80=AFAM, Abhash Kumar Jha wrote:
> The driver currently calls phy_init()/phy_exit() but never
> phy_power_on()/phy_power_off().
>=20
> Follow the PHY API guide's recommendation to call phy_power_on and
> phy_power_off along with phy_init and phy_exit respectively to be
> compatible with different PHYs.
>=20
> Signed-off-by: Abhash Kumar Jha <a-kumar2@ti.com>
> ---
>  drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)

Tested on the J784S4XEVM TI board.

Tested-by: Benjamin Robin <benjamin.robin@bootlin.com>
Reviewed-by: Benjamin Robin <benjamin.robin@bootlin.com>

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



