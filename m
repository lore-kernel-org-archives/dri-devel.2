Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECAF606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=UQ0wHDgV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFB9510EEB4;
	Mon, 28 Dec 2026 13:25:54 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDD9B10EEB4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=Sx9PYnJ0milV6LmTSS5IV+m8WrkBszQ7VwlOgHiM4+0=; t=1798464348; x=1799673948; 
 b=UQ0wHDgV9oJaSnFfEcngogrssIGpWBv/UiGv5IE3rlbmE0clPt97wo2/TLJEVZc3iEK8kDeVJAS
 NPvsvkVYZi0uh8jinmtF6gk2g4bnH3DWSiTthpt/osK9cJ5akbqEuOZhqTVkHO8dYm/0shbxvzKNa
 bZ/08KJZxYAPtygOQ9iinq4glYEr4SbbuN4owP7vCzwM3H9MCamIFr/7SPut2TW50xqdumvwiii+a
 uHpbF+s+p5+0YRGd5yi9JwwYANWLfxNh2IgoQG6S2YtmARgNSL4rOQvY+93Nh60/PLawVCJhTvXyW
 tGz0gc14UssDEHhfFGePKC3qepVewnaOAAkA==;
Date: Mon, 28 Dec 2026 14:25:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
Message-ID: <20261228142537.6b61c285@kemnade.info>
In-Reply-To: <sashiko-outbox-290312@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
 <sashiko-outbox-290312@kernel.org>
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

On Mon, 28 Dec 2026 11:34:35 +0000
sashiko-bot@kernel.org wrote:

> commit 64795a96cc692cf0782815102b36dbf0418a7971
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> drm/bridge: tc358762: make LPTXTIMECNT configurable
> 
> This commit replaces the hardcoded LPX_PERIOD constant with a per-device
> lpx_period field read from the optional "toshiba,lptxtimecnt" device
> property, defaulting to 3.
> 
> > diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
> > index c5ddfce549bfb..929d330a86188 100644
> > --- a/drivers/gpu/drm/bridge/tc358762.c
> > +++ b/drivers/gpu/drm/bridge/tc358762.c  
> 
> [ ... ]
> 
> > @@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
> >  	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
> >  	tc358762_write(ctx, PPI_D0S_ATMR, 0);
> >  	tc358762_write(ctx, PPI_D1S_ATMR, 0);
> > -	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
> > +	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);  
> 
> [ ... ]
> 
> > @@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
> >  	if (IS_ERR(ctx->reset_gpio))
> >  		return PTR_ERR(ctx->reset_gpio);
> >  
> > +	ctx->lpx_period = 3;
> > +	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
> > +
> >  	return 0;
> >  }  
> 
> [Severity: Medium]
> Should PPI_LPTXTIMECNT be computed from the DSI timing instead of adding a
> raw register value property "toshiba,lptxtimecnt" to the DT ABI?
> 
> The commit message states that the real meaning of this value is not known
> from public sources, but sibling Toshiba TC3587xx drivers compute
> LPTXTIMECNT as the MIPI D-PHY T_LPX counter in HS byte-clock cycles minus
> 1 so that (LPTXTIMECNT + 1) * T_hsbyteclk >= 50 ns (see
> tc358768_bridge_atomic_pre_enable() in drivers/gpu/drm/bridge/tc358768.c
> and tc358746_apply_dphy_config() in drivers/media/i2c/tc358746.c).
> 
> On the Epson Moverio BT-200 at 36.8 MHz pixel clock, the hardcoded count
> of 3 falls below the 50 ns T_LPX minimum, which explains why register
> readback fails.  Hardcoding a static register count in DT locks in a
> permanent ABI that breaks whenever the mode, lane count, or HS byte clock
> changes; tc358762_pre_enable() already has mode->clock and the DSI lane
> and format configuration to derive this value dynamically.

That sounds odd, the review talks about HS mode clock, but at least for the
id register read we are in low power clock mode if I understand correctly.
So I doubt this reasoning. Tomi: can you confirm this?

Regards,
Andreas
