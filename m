Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3B2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ASm5NDDP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 490DD10E1F0;
	Tue, 29 Dec 2026 10:53:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7985710E1F0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:53:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EA14E4062F;
 Tue, 29 Dec 2026 10:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854E41F000D9;
 Tue, 29 Dec 2026 10:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1798541580;
 bh=KUnyzj9aHzJyE0MHPDxo0YDUYGV176iUFKYrqsoYI8Q=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ASm5NDDPW+Bf5URObyrNHRr90hNlG7UdkuMKL5/rPe3QvASz4GLBb2tsHbWVNR+Ll
 IoRGMwA33cpGQYgCTehww3Cry8GuE367WV68RezEqa7+vvB6wofqYnFaemnFyj8K9S
 Uazi4Iy/QyAWOLznshM+ZRrywDW2sOoM+5XQnzhA=
Date: Tue, 29 Dec 2026 11:53:34 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: yashdodia.work@gmail.com
Cc: andy@kernel.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <2026122914-styling-yelp-798d@gregkh>
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 03:48:30PM +0530, Yash Dodia via B4 Relay wrote:
> From: Yash Dodia <yashdodia.work@gmail.com>
> 
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
> 
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.
> 
> Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

How did you find this and what caused it to be want to changed?
