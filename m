Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F400D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BFjDqTYu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62C6410E013;
	Wed, 30 Dec 2026 10:53:57 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47A6510E013
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=RcHai+PAZc7OojGFX/oEs8fSmq8IkHPZdQPpd3WYou0=; t=1798628030; x=1799837630; 
 b=BFjDqTYu3DMfSDvAWhwpqBmt6xoM32xddeXyC2DKvHtx38LefWRus096UWlNRqkY+b4ftshxs0p
 8ESVXwy4/BnqShdJsVUED9Kj0l7vLYDpWbSEHOinfiGeUw0Hw7mmiJl72jnsw1BCmJuQsq1vuG74q
 Ftmh0myPziLMZEtd0vl+UeqTToju09iqrdJ2CrwxYxxrMH1b4kd4UKuystQAJk16OxbhU22kAJMeN
 SebxseJpuapappsFzy8JKqONOuNa2mICIXCN3v52nLhO8XnRkqQZ6wxIdsHGEWkJsnVVwfA2ew7LW
 fRlxC5BXjgkLtiTquwEZ1vYrOoz35jLL2k5g==;
Date: Wed, 30 Dec 2026 11:53:36 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss
 <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>,
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 hns@goldelico.com
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 05/11] drm/bridge: tc358762: add SPI master support
 to control panels
Message-ID: <20261230115336.3c673cca@kemnade.info>
In-Reply-To: <sashiko-outbox-290315@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
 <sashiko-outbox-290315@kernel.org>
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

On Mon, 28 Dec 2026 11:37:03 +0000
sashiko-bot@kernel.org wrote:

> > +	put_unaligned_le16(WCMDQUE, data);
> > +	memcpy(data + 2, t->tx_buf, t->len);
> > +
> > +	return mipi_dsi_generic_write(dsi, data, t->len + 2);
> > +}  
> 
> [Severity: High]
> Can this return value cause every SPI transfer to time out?
> 
> mipi_dsi_generic_write() returns the positive number of bytes transmitted on
> success (for example, dw_mipi_dsi_host_transfer() returns packet.size).
> spi_transfer_one_message() treats any positive return from transfer_one() as
> an in-flight asynchronous transfer and waits in spi_transfer_wait() for
> spi_finalize_current_transfer(), which tc358762_spi_transfer_one() never
> calls.

That is not true, Some drivers return 0 on success (e.g. omapdrm), some return
the number of bytess. So it works for me...
Yes, according to the API comment, it should return number of bytes.
What is unclear is the expectation of the consumer side, especially consumers
moved from drivers/gpu/drm/omapdrm/displays. backlight_ops.update_status
in panel-dsi-cm gets some return value from some dsi write passed, so
probably it expects zero on success. So just fixing omapdrm will probably give
some fallout.

For this patch series, I will change return handling to error is ret < 0.


> [Severity: Medium]
> Should ctx->pre_enabled be set to true when regulator_enable() or
> tc358762_clear_error() fails?
> 
> tc358762_spi_transfer_one() relies solely on ctx->pre_enabled to decide
> whether the bridge is ready for WCMDQUE writes.  If regulator_enable() or
> any register write fails during tc358762_pre_enable(), setting
> ctx->pre_enabled unconditionally allows SPI transfers to be sent to an
> unpowered bridge or an unconfigured SPI master.  Tracking SPI readiness
> separately from regulator balance avoids this.
> 
Well, I do not think that any write should be attempted on an unpowered
chip, so bailing out there early should be the way to do.

Regards,
Andreas
