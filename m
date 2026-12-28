Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB992606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FroH4Zvy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E68EF10E637;
	Mon, 28 Dec 2026 12:54:54 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C43510E637
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=Ph0hD1rwzNfzVy/6zZvLoha58LMNOMqTvPQ6n53fB24=; t=1798462488; x=1799672088; 
 b=FroH4ZvypP+l2pjyFRXgP4w3min/DsTb+ui9dWNvnwhTY23SR5r63VYo5WyuZCmF95XPgmSTgtm
 zweBP3JpJXg4V2hWpiIlhvADomzQT+ha0y65hNZ+AbDIf7B68s/Y37b7OOOk7NQq0rfgjlTuvhCv4
 yooEVwbBzzKrnD5e9spcs9pQeL6qPJgsoDffc1P8yMVeU8TNCmf4tqrIrYi5jP+Z7repVz1W+L8yr
 VRe/Y1rnNIZxCcMrtZf371YjNpTM8UcmKEdzMxtZvjdYCQV5JhonkB9PL7bNlYbWthb1H61k+vIdx
 TYzCEam2g03eZehAupRLcTfLWjbEE1tQ4Dog==;
Date: Mon, 28 Dec 2026 13:54:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
Message-ID: <20261228135437.4c17b08f@kemnade.info>
In-Reply-To: <sashiko-outbox-290331@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
 <sashiko-outbox-290331@kernel.org>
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

On Mon, 28 Dec 2026 11:45:32 +0000
sashiko-bot@kernel.org wrote:

[...]
> [Severity: High]
> Is GPIO_ACTIVE_LOW inverted for reset-gpios on both &dsi1/bridge@0 and
> &dsi2/bridge@0?
> 
> gpio1 pin 15 was previously hogged output-high to keep the bridges out of
> reset.  In drivers/gpu/drm/bridge/tc358762.c, tc358762_parse_dt() requests
> reset-gpios with GPIOD_OUT_LOW, tc358762_pre_enable() drives logical 1
> while the bridge is active, and tc358762_post_disable() drives logical 0.
> 
> With GPIO_ACTIVE_LOW, tc358762_pre_enable() drives gpio1 pin 15 physically
> low, holding both TC358762 bridges in hardware reset whenever either
> display is enabled.  The other in-tree toshiba,tc358762 user specifies
> GPIO_ACTIVE_HIGH.
> 
There is a fix in drm-misc-fixes but not in drm-misc-next. So this issue will
go away by itself in the next version.

> > +		clocks = <&tc358762_refclk>;
> > +		dsi-lanes = <2>;  
> 
> [Severity: Medium]
> Can the 2-lane PLL error path in tc358762_pre_enable() leak ctx->regulator
> and leave ctx->reset_gpio asserted?
> 
> Setting dsi-lanes = <2> exercises the 2-lane path added in commit
> "drm/bridge: tc358762: Basic support for 2 lanes".  tc358762_pre_enable()
> enables ctx->regulator and drives ctx->reset_gpio high before the
> dsi->lanes == 2 block, whose early error returns skip setting
> ctx->pre_enabled = true.
> 
> When the pipeline is later disabled, tc358762_post_disable() returns early
> on !ctx->pre_enabled without disabling the regulator or deasserting the
> shared reset GPIO.
> 
I had the impression that these problems already exist. But maybe I
misread tc358762_post_disable()

[...]
> > +
> > +			display@0 {
> > +				compatible = "epson,panel-bt200";
> > +				reg = <0>;  
> 
> [Severity: High]
> Does placing display@0 under bridge@0/spi while bridge@0 port@1 depends on
> it break modular panel autoloading?
>
> tc358762_probe() registers the SPI controller with
> devm_spi_register_controller() (creating child display@0) and immediately
> calls tc358762_parse_dt() -> devm_drm_of_get_bridge().  If
> panel-epson-bt200.ko is not yet loaded, devm_drm_of_get_bridge() returns
> -EPROBE_DEFER.
> 
> That triggers devres cleanup -> spi_unregister_controller(), which
> immediately unregisters and deletes display@0 before udev can read its
> modalias to autoload panel-epson-bt200.ko, leaving both displays unprobed.
> 
hmm, shouldn't udev get an event about the new device, autoload the module.
Ok, then, something must trigger the deferred probe again. Maybe do
the two displays help each other here? That seems to be itchy.
Never seen this issue in practice.

Regards,
Andreas
