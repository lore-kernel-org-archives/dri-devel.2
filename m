Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD4E606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Sj9YfkRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE1D810E49A;
	Mon, 28 Dec 2026 19:38:02 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9BE410ECF7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 19:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=; t=1798486676; x=1799696276; 
 b=Sj9YfkRxpXVb0dJJlQJ3QaZ3PPJU/0R5Cc7OTeQvm7DJ0p5TDFYGDmgBg0eOnXHg0PX6uAv+sFL
 M5e4ntuPaDUhE/i+nkYPdaU4LZdCbacuJSR9ry8D3Udgd6jJWP3Cc4Y0XAV/PGGpyRy69xZstCgjw
 6u2HafjZFFUXlpROBgg9wXrZbODpVn0LI2XjYABRzS2Mic6K1WgXYRreucr03B1n/WHN64QifI5uY
 LtcrYkBOWAI0sVfPDANWo6n8AKRSiuOhNvCO3HsFz6iIbanO+/QG64pRqUgqIynYSUiYzQYlfGESc
 Yx7jbh6BUzb9lWapw5RIX4aO9Tlu8bbfNP+g==;
Date: Mon, 28 Dec 2026 20:36:29 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, Jingoo
 Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge
 Deller <deller@gmx.de>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>,
 junjie.cao@linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261228203629.32880cc8@kemnade.info>
In-Reply-To: <20261228173355.56119-1-lukapanio@gmail.com>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
 <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
 <179681574315.43862.5332645907446183833@kernel.org>
 <20261216153239.4107a2ef@kemnade.info>
 <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 18:33:55 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> > hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> > end mess up with the parallel submission of two drivers for the same chip?
> >
> > In general before doing anything else, do your review comments indicate that
> > you are fine with having two separate drivers for AW99703/6? Looking at the
> > diffstat for adding AW99703 support to the AW99706 deos not look like much
> > similarity.  
> 
> Some context for Lee, since the two series were never linked on this
> thread: I posted a separate AW99703 driver in October [1], and Daniel

And you are replying on a separate AW99703 driver, I wrote in parallel.

I have put /* backlight aw99703 at 0x36 */
in the dts hoping that that will help me get notified if someone submits
a driver. But no tool picks up that.

> asked for it to be folded into aw99706 instead [2]. The result is v2 of
> "backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
> tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
> the same compatible and the same awinic,aw99703.yaml.
> 
> Andreas is right that the register maps indeed have little in common, which is
> why most of the AW99703 part is per-chip data. What the two chips share
> is the rest: probe, HWEN and supply handling, DT parsing, the brightness
> write and the enable logic, and the fixes that go with them (the chip ID
> read before HWEN, the initial state fix Andreas sent).
> 
One bit to enable, two brightness registers (with a different bit count on both
chips), one gpio to enable, probably a lot of chips share that.

> Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.
> 
Yes, in the end it is you doing big part of the maintenance work there... 

Regards,
Andreas
