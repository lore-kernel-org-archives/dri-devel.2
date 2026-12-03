Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2905606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIOtkZah
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 530A110E0B8;
	Fri,  4 Dec 2026 03:52:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0FA910E127
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 03:52:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92D02624EB;
 Fri,  4 Dec 2026 03:52:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BF91F00935;
 Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796356352;
 bh=Cx0FC9I5cwlBynSOjNczf2HWWdWtjqL+08FM3Cv+mkY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=YIOtkZahRT6G+KBGEKcHx3a9p+TKWsFDF8OOZjm3VUs1S93zGHmiY7BoTmaeokNll
 9r6Bebejdy9me1s/hMJid7AKrqh02MExK9UfBCI7qgP7d8yMI1hnXPnOE2C92V5A0O
 Pa32nEslCRfTvaTeuqVYfHx6cB2peXngBj0LSTOs=
Date: Thu, 3 Dec 2026 23:22:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Mark Brown <broonie@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: replace udelay with
 usleep_range
Message-ID: <2026120359-superhero-shimmer-ac1e@gregkh>
References: <20261130182913.247536-1-vineet789thakran@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130182913.247536-1-vineet789thakran@gmail.com>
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:29:13PM +0000, Vineet Thakran wrote:
> Replace busy-waiting udelay(100) calls with usleep_range(100, 150) in
> write_reg8_bus8() since SPI transfers execute in sleepable process context.
> 
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
>  drivers/staging/fbtft/fb_ra8875.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Please see the list archives for why this patch keeps getting rejected.

sorry,

greg k-h
