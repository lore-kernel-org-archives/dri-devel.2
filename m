Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E9B606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zs2fU3Uq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BA8E113245;
	Thu, 17 Dec 2026 16:54:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C6C8113245
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:54:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD6ED44614;
 Thu, 17 Dec 2026 16:54:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8541F000D9;
 Thu, 17 Dec 2026 16:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797526483;
 bh=XXD8wlQNMbqu2in5xcxuEKe5DGPTu9q3Zh79Q4WfVmQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Zs2fU3UqdvaOja6Nr834AYrRsCNtmjzgcdNxpdYQyYrDNDRWQ6c+We/0NapTp4CEw
 HkbS2MznSU28UBcRvIDb/BwZJVB2uSiV/6zm/lVA7DghImPMBp3xUp7UwK9PLSuaf1
 Rl0vaDvFrSkt7NxEO4KcZMvmmYvkZHmifzwtScbA=
Date: Thu, 17 Dec 2026 17:48:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ayushi Patel <aypatel@redhat.com>
Cc: Andy Shevchenko <andy@kernel.org>, Tomasz Unger <tomasz.unger@yahoo.pl>,
 Nam Cao <namcao@linutronix.de>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
 Eddie Kovsky <ekovsky@redhat.com>
Subject: Re: [PATCH] staging: fbtft: align continuation line with open
 parenthesis
Message-ID: <2026121706-numbly-freeware-dc4d@gregkh>
References: <20261217161416.4085215-1-aypatel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217161416.4085215-1-aypatel@redhat.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:14:16AM -0500, Ayushi Patel wrote:
> Silence the checkpatch warning:
> 
> 	CHECK: Alignment should match open parenthesis
> 
> Signed-off-by: Ayushi Patel <aypatel@redhat.com>
> ---
>  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
> index afa8f1c740c5..d58b1247262b 100644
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
> -- 
> 2.55.0
> 
> 

Please look in the archives to understand why this change is incorrect.

thanks,

greg k-h
