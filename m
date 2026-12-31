Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF7E606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ZPSyp+lz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B558C10E261;
	Thu, 31 Dec 2026 14:45:13 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8085110E261
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=xfFie8iuAKOmiBTN9aRhsZ2smZ5bMfq2HYeNQ6LeleU=; t=1798728307; x=1799937907; 
 b=ZPSyp+lzCUf/iYqJ/2wqTQFk7/bTwsW13qlPCP2OY2BX/guoSkfgSDOd18vrI3xUyPGzDnPv4x7
 mak+OnEADMeybvvwttsRKPgILsvKtvXKg3IPTIT5mqq86dRgkwT2n4v5vniyrY2tehow7KdWVHXSO
 wAradfqs47icucfBcIT608+Ozl144WEiBh4VbFE0Pj/j5/dexOx7CTfMf+a6cXaPnhfFIqzXhB1lq
 dkOtvZUEdb3lk7oNvyT+5LCEXsF6irM9YMSB0k4DdB4RzpiBYorl0+JYCEUHrP54MqMy9v996YThP
 lMjJ4DvZQpgOrYEecjp46RXg+J0NPkt+W5pA==;
Date: Thu, 31 Dec 2026 15:44:54 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: luka177 <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Message-ID: <20261231154454.3e407530@kemnade.info>
In-Reply-To: <20261228172735.55206-1-lukapanio@gmail.com>
References: <20261205131601.37d78f97@kemnade.info>
 <20261207194548.065fdfaf@kemnade.info>
 <20261228172735.55206-1-lukapanio@gmail.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 18:27:35 +0100
luka177 <lukapanio@gmail.com> wrote:

> On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> > So the initial state problem is already part of the existing driver.
> > I have sent a fix.
> > PM extensions can wait for later.
> >
> > So this all is a
> > Tested-by: Andreas Kemnade <andreas@kemnade.info>  
> 
> Thanks a lot for testing on the Kobo, and for the fix.
> 
> Your fix is based on top of this series, so unless you or Lee prefer
> otherwise I will carry it in v3, with your
> authorship ofc. 

Yes, do it.
I did not notice that dependency. In case Lee opts for a separate AW99703
driver, I will resend it. based on the original aw99706 driver.

Regards,
Andreas
