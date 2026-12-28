Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98498606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=4jQEye+N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7B7F10E37B;
	Mon, 28 Dec 2026 13:05:56 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 677B310E782
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=QwewsdetElTJaozHWinOtAxl4A3fHwacLSSt8rgwVmo=; t=1798463147; x=1799672747; 
 b=4jQEye+NQO3O05jvdZLX5PPjeN+/I8dTWRHiMcjLEYzzxDxnGBWbNOsFwPBtwvzvNCLRJ9P6dM4
 zs97RBmbK7zqtJ52GYQcre//yzG3/sOXus+71AAsS7NIm5y26Yc2M9VJnYkQeBpkApqwrA/+ST7iO
 MBH8S9IhBrOLC+zinyKxbZCY5Qmbgmt2TudifTIvwuBFTIVfDW61UQea70jIg9EIwfxTLb7b/oQP6
 UOMuDf5f/+LvVKgXTUS483dVmp7GN7NeSAZIX8ETPk7CP03QreSKM/vViNzTUZHk+N/l9CZM4mZb9
 aqY/upovWmpwGjYCLD3LHULY27RnkR/ibr0Q==;
Date: Mon, 28 Dec 2026 14:05:38 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Kevin
 Hilman <khilman@baylibre.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
Message-ID: <20261228140538.5ef6d93d@kemnade.info>
In-Reply-To: <sashiko-outbox-290328@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
 <sashiko-outbox-290328@kernel.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 11:43:17 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ARM: OMAP2+: HAVE_SHARED_GPIOS breaks Exynos regulator fwnode
>   GPIO lookups
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS triggers can_sleep WARN_ON in
>   tlv320aic3x
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS defers shared-GPIO consumers
>   without proxy
> --
> 
> commit 62b3746a5f8fad842636c0a7bbc81b9f2a70b24a
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: OMAP2+: enable shared gpios
> 
> This commit selects HAVE_SHARED_GPIOS for ARCH_OMAP4 so that OMAP4
> platforms can use the shared GPIO infrastructure for a shared reset pin.
> 
> > diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
> > index 79f8afe3a6bfa..c137e5e8f9caf 100644
> > --- a/arch/arm/mach-omap2/Kconfig
> > +++ b/arch/arm/mach-omap2/Kconfig
> > @@ -35,6 +35,7 @@ config ARCH_OMAP4
> >  	select ARM_GIC
> >  	select HAVE_ARM_SCU if SMP
> >  	select HAVE_ARM_TWD if SMP
> > +	select HAVE_SHARED_GPIOS
> >  	select OMAP_INTERCONNECT
> >  	select OMAP_INTERCONNECT_BARRIER
> >  	select PL310_ERRATA_588369 if CACHE_L2X0  
> 
> [Severity: High]
> Can selecting HAVE_SHARED_GPIOS break Exynos regulator GPIO lookups in
> multi_v7_defconfig builds?
> 
That is more itchier than I thought. Probably better to stick
CONFIG_RESET_GPIO to not create such mess. That perfectly works
for me, but does not honor the gpiolib-quirks for broken devicetrees out
there. Probably that needs to be fixed. My idea would be to solve that
issue separately and accept one non-working display for now. That is
still better that no working displays.

Regards,
Andreas
