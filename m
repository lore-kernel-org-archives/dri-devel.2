Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA68606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CfR3augD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28D2510E4C8;
	Fri,  1 Jan 2027 15:27:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B818010E4C8
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:27:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6E01460F90;
 Fri,  1 Jan 2027 15:27:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A534E1F000D2;
 Fri,  1 Jan 2027 15:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1798817225;
 bh=Bi6xST1gc2AmH2K+d2piQqa8AA9esVVbadN+hfPX6N4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=CfR3augD168ba6VC1qZ2/WpyhPwswhPbvYrEvlOfcdFnvumOOYbKTmlPaSUhIszi3
 NqSg0DY8dukpRqSjsYk9KHML/w/yT4k/a9a6C1seqVLMHFqcWvGKRnehB6OoD3wcbp
 PgETeK+obl1yL99fCWfGyoHK9PxJEz3ftk3Zby5A=
Date: Fri, 1 Jan 2027 16:27:37 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: still_@mailum.com
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fix alignment in init_display()
Message-ID: <2027010123-feel-concept-59d9@gregkh>
References: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 10:02:09AM -0500, Joseph Morse via B4 Relay wrote:
> From: Joseph Morse <still_@mailum.com>
> 
> Align the continuation line in write_reg() with the opening parenthesis,
> as flagged by checkpatch.
> 
> Signed-off-by: Joseph Morse <still_@mailum.com>
> ---
>  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
> index afa8f1c740c568ae675ab1e658c73e75edbf3b8b..d58b1247262bd5459457b55e63388922181ffed1 100644
> --- a/drivers/staging/fbtft/fb_tinylcd.c
> +++ b/drivers/staging/fbtft/fb_tinylcd.c
> @@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
>  	write_reg(par, 0xE5, 0x00);
>  	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
>  	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
> -		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
> +		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
>  	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
>  	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
>  	fsleep(250);
> 
> ---
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
> change-id: 20270101-fbtft-tinylcd-clean-83087a38c104

Please read the archives for why this is not a correct change.

thanks,

greg k-h
