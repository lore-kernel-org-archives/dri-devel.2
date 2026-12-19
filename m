Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D46F606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGCcv8lc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B09F310E4C3;
	Sat, 19 Dec 2026 11:53:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6B2210E4C3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:53:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ADCF9609CE;
 Sat, 19 Dec 2026 11:53:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCA61F000D9;
 Sat, 19 Dec 2026 11:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797681216;
 bh=klluWyRoMtfHeSJBvn250205kgS7ld8nsCvQ2HQVTH4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=NGCcv8lclY7DgiyuuTIilmOyOCZlre01QhXfbE/SvMSre6iOQ6UjczdSG+eTocLJu
 r/5IFgOVgsUhw8Ut4WO1z9qhbOgPdmQ8YZqVBes8+Pfi8Wp1jLiScfrntXcopLROuA
 33sOqvSysoGis4D9lorDZbwgPD8KYtZEEzvhvOXk=
Date: Sat, 19 Dec 2026 12:45:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: dongdongcao84@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: Align the continuation of the TinyLCD
 0xE0 write
Message-ID: <2026121929-rash-equal-e93d@gregkh>
References: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 05:49:17AM -0500, dongdongcao84@gmail.com wrote:
> Align the second line of the 0xE0 write_reg() call in init_display()
> with the first argument. This resolves the checkpatch.pl --strict
> parenthesis alignment check without changing any register values.
> 
> OpenAI Codex helped identify the checkpatch finding, adjust the
> indentation, build fb_tinylcd.o and draft this message.

And it is totally wrong, please never trust tools like this.

Also read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh

And finally:

> Signed-off-by: minyu_c <dongdongcao84@gmail.com>

This doesn't match your From: line, AND it's not a real name :(

thanks,

greg k-h
