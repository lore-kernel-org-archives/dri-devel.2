Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451FF606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUEijNcW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE3891124D6;
	Wed,  9 Dec 2026 17:04:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DE471124B0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:04:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4A604601F6;
 Wed,  9 Dec 2026 17:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340AE1F0092B;
 Wed,  9 Dec 2026 17:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835880;
 bh=xcYwQkqObjd7O70pihCr3Sq8SGNL+WBVrcFBjdUF3So=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=YUEijNcW8GY8xaaBOF6LhWpFN+IMGrn1bJqNFeTDk8bJMHcBeVyWpna0SjrEqQ25c
 Pbq3M6jx433YHXryZy/I84sX7AfzVPJsgUUdqQtrS0nbjWO2QxFmkbNLZJJIsZqWxD
 CHbsAoDLmouQTMl1Jb1kqLMRiY7VhhzXEgQDpG3b8nj2eEetx6mkBhobZiaCc19i4q
 Poh5kfTroFDqUPlMAF7607EDsVrsS4VABHzFNSp8N6CihfVMRHSlUP66ml8DbNf7Sl
 QJpbJlAsRygx1v6sFR1NIK7SMiK7CRkTqNSrulEzhWyeyGVR/B3S96xRmr4oUnHGB/
 fqYFmL4Octexg==
Date: Wed, 9 Dec 2026 17:04:34 +0000
From: Lee Jones <lee@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Carlos Munoz <carlos@kenati.com>,
 Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing
 bounce buffer in sh_mobile_xfer()
Message-ID: <20261209170434.GU12361@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
 <20261208163248.1658285-4-lee@kernel.org>
 <axmF0oMsCPJ5B_12@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmF0oMsCPJ5B_12@shikoro>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, Wolfram Sang wrote:

> On Tue, Dec 08, 2026 at 04:31:46PM +0000, Lee Jones wrote:
> > sh_mobile_xfer() calls i2c_put_dma_safe_msg_buf() before checking
> > time_left and calling sh_mobile_i2c_cleanup_dma(pd, true).  On timeout
> > or early NACK (ICSR_TACK), the DMA bounce buffer is freed while the DMA
> > channel is still active or its callback is running, causing a
> > use-after-free.  In addition, sh_mobile_i2c_cleanup_dma() reads
> > pd->dma_direction before dmaengine_terminate_sync() and without
> > re-checking it afterwards, which can race with
> > sh_mobile_i2c_dma_callback() to select the wrong channel or double
> > unmap the buffer.
> 
> That are two different issues then?
> 
> > 
> > Select the DMA channel from the immutable message direction flag rather
> > than mutable pd->dma_direction, terminate and synchronise the channel
> > on timeout or NACK before calling i2c_put_dma_safe_msg_buf(), and
> > re-check pd->dma_direction after dmaengine_terminate_sync() to avoid
> > double unmapping.  Normal completions continue to unmap in
> > sh_mobile_i2c_dma_callback() before advancing pd->pos and
> > pd->stop_after_dma without incurring dmaengine_terminate_sync()
> > overhead.
> > 
> > Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
> > Closes: https://sashiko.dev/#/bug/linux-af86edab-c752-40c1-9d09-2abb42f140f3
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> > 
> > v1 => v2:
> >  - Call sh_mobile_i2c_cleanup_dma(pd, true) only on timeout or NACK so normal DMA completions avoid dmaengine_terminate_sync() overhead
> >  - Preserve original sh_mobile_i2c_dma_callback() ordering so DMA unmap finishes before SW_DONE can wake sh_mobile_xfer()
> > 
> >  drivers/i2c/busses/i2c-sh_mobile.c | 15 ++++++++++-----
> >  1 file changed, 10 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
> > index 0d10742a8ec0..cf4552c61df4 100644
> > --- a/drivers/i2c/busses/i2c-sh_mobile.c
> > +++ b/drivers/i2c/busses/i2c-sh_mobile.c
> > @@ -445,12 +445,17 @@ static irqreturn_t sh_mobile_i2c_isr(int irq, void *dev_id)
> >  
> >  static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, bool terminate)
> >  {
> > -	struct dma_chan *chan = pd->dma_direction == DMA_FROM_DEVICE
> > +	struct dma_chan *chan = (pd->msg->flags & I2C_M_RD)
> >  				? pd->dma_rx : pd->dma_tx;
> >  
> >  	/* only allowed from thread context! */
> > -	if (terminate)
> > +	if (terminate) {
> > +		if (IS_ERR_OR_NULL(chan))
> > +			return;
> >  		dmaengine_terminate_sync(chan);
> > +		if (pd->dma_direction == DMA_NONE)
> > +			return;
> > +	}
> 
> Basically OK, but I think this logic is easier to understand:
> 
> 	if (terminate && !IS_ERR_OR_NULL(chan))
> 		dmaengine_terminate_sync(chan);
> 
> 	if (pd->dma_direction != DMA_NONE) {
> 		unmap();
> 		direction = NONE;
> 	}
> 
> >  
> >  	dma_unmap_single(chan->device->dev, sg_dma_address(&pd->sg),
> >  			 pd->msg->len, pd->dma_direction);
> > @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
> >  					pd->sr & (ICSR_TACK | SW_DONE),
> >  					pd->adap.timeout);
> >  
> > +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> > +				sh_mobile_i2c_cleanup_dma(pd, true);
> > +
> 
> Hmm, instead of handling all these corner cases when to do cleanup, why
> not move i2c_put_dma_safe_msg_buf() to a later point when we know that
> the cleanup has definitely been done?

I'll look into all of these.  Thanks Wolfram.

-- 
Lee Jones
