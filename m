Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7DC606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AY+XesSo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DD7F10EC54;
	Fri,  4 Dec 2026 20:55:52 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6173210EC54
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 20:55:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CAE0AC026DD;
 Fri,  4 Dec 2026 20:55:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CC85C603C4;
 Fri,  4 Dec 2026 20:55:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7B59911EA1779; Fri, 04 Dec 2026 21:55:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796417742; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=x4uW8Ogj2zWKRM0omRiAIkvV08ZTIBlurYkO9E/lbCg=;
 b=AY+XesSoTQVQfopPsxTfnbTnBf2gW4vS8MFK+kHoquVe2VrFHUW9XFKnxrpKfr2mbADIsI
 sfY7HZ4MZ/cd/Zn+jeF43kZGGA7ra3EJmz9pG5Ccd+bid811pzlWqgBTbXrandigMW10j/
 xAdOLpDA7eEW5cMz+ZG3MvFXs5HW3uYjxRSCIMDFuPAeirzOlHNBSgcBVPQw5MgMQRaYin
 v+l7KAyyYutTy+IW9d4QB6H3euxwADZ6OwE5yYJn66O4DQTx48qd1hOpqTKtudYG2ZeaA7
 e4tuCIMVBpqPqBEFFodmK1oztFV3pJ4MrsQGCkIldjbn6q/r54EvcofgQUnQug==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 21:55:35 +0100
Message-Id: <DNC8XUY06H32.1FVCWPSZ55X40@bootlin.com>
Cc: "Francesco Dolcini" <francesco@dolcini.it>, "Marek Vasut"
 <marex@nabladev.com>, "Alexander Stein" <alexander.stein@ew.tq-group.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <regressions@lists.linux.dev>, "Ernest Van Hoecke"
 <ernest.vanhoecke@toradex.com>, <stable@vger.kernel.org>
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Dmitry Baryshkov" <lumag@kernel.org>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Sudarshan Shetty"
 <tessolveupstream@gmail.com>, "Andrej Picej" <andrej.picej@norik.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] Revert "drm: bridge: ti-sn65dsi83: Remove NO_HFP and
 NO_HBP mode flags for LVDS stability"
X-Mailer: aerc 0.22.0
References: <20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com>
In-Reply-To: <20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:24 PM CET, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> This reverts commit 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove
> NO_HFP and NO_HBP mode flags for LVDS stability").
>
> Since that commit, the DSI host sends HFP and HBP blanking packets (mode
> flags 0x2e3 become 0x283). On a Toradex Verdin iMX8M Plus (LCDIF ->
> samsung-dsim, 4 lanes, burst -> SN65DSI83 -> Riverdi RVT101HVLNWC00
> 1280x800 LVDS panel) this makes the image unstable. Andrej Picej sees
> the same on a PHYTEC phyBOARD-Polis i.MX8MM with another panel [1].
>
> Results on drm-misc-fixes (4d6d0a4639a3 ("gpio: tc358762: fix reset gpio
> handling")):
>
>   pixel clock  hfp/hsync/hbp  vfp/vsync/vbp  before  reverted
>   71.1 MHz     36/24/64       8/8/24         broken  OK
>   69.3 MHz     72/32/64       15/8/15        broken  OK
>
> Pixel and DSI clocks are exact, with DSI at 6 x the pixel clock, as read
> from the registers. For 71.1 MHz, the video PLL is preset to 1066.5 MHz.
> Without that, clk-pll14xx picks a 4.55 GHz VCO, which adds occasional
> glitches of its own. The SN65DSI83 reports no errors (0xe5 stays 0). A
> longer HSYNC hides the problem. Dropping NO_HSA or zeroing HFP in
> samsung-dsim does not fix it, and dropping BURST does not fix Andrej's
> board [1].
>
> The root cause is unknown. Andrej found that a faster DSI link works
> with the commit applied [1]. Luca noted that the commit did not fix his
> or the author's panel either [2]. Restore the previous mode flags until
> then.
>
> Fixes: 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP=
 mode flags for LVDS stability")
> Closes: https://lore.kernel.org/all/3hfae2i2i2toxbo7hg2if6pztaswgnfj65xfm=
2c4ofljc6jhua@slaqoewn4mxq/
> Reported-by: Andrej Picej <andrej.picej@norik.com>
> Closes: https://lore.kernel.org/all/20261127124012.3664549-1-andrej.picej=
@norik.com/ [1]
> Link: https://lore.kernel.org/all/DINH3J2SM26P.3KE6GE9VPB1OC@bootlin.com/=
 [2]
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Thanks for all the analysis, and for the links to previous discussion, they
will be useful when someone will try to tackle this issue again.

I still don't see any obvious way to have code that works for every case,
not at the moment at least, so I'm afraid we'll have to revert.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
