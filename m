Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84928606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAm2Z5yl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E25AB1123EC;
	Wed,  2 Dec 2026 17:08:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DE9F112317
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 17:08:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6B8962941;
 Wed,  2 Dec 2026 17:08:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529CA1F00897;
 Wed,  2 Dec 2026 17:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796231312;
 bh=EA7GJ28+wxxOZOFylNu9f2d21//TB9H32/ZK/0Mobuo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=RAm2Z5ylLpRXEXrxaw4H0oJLpshgzqqKIgka+Jg31ncJbHSR2vXpg1Fevn8ogAZDo
 K95eSNBG7HViN88U7XjRIYBubv/aryKRbulcD7cVJxbR3SumCx9fDBB+gVDlEweqf0
 jbWRQ1NaAfwgr86gKywDi6dWrQnadBDfAalzT1MKw0uegKjciKaWmICOiZwMSnRRHL
 RPcn4kgZsAzBZitQQJck7Xj0nd0kGvs39ylhlEfy48qs+74R4Dlbhsgsj9CvkXGT54
 c5RYqKuOahj2mx4hGOlcw0WF850xHiUsdKvtPJZR/l4z0/wAQ4J7djI3E3DB2LvVHq
 BSMJjcpGavF8g==
Date: Wed, 2 Dec 2026 17:08:26 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO
 power supplies
Message-ID: <20261202170826.GA98551@kernel.org>
References: <20261115085826.89641-1-clamor95@gmail.com>
 <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com>
 <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
 <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026, Svyatoslav Ryhel wrote:

> пт, 27 лист. 2026 р. о 17:00 Svyatoslav Ryhel <clamor95@gmail.com> пише:
> >
> > чт, 26 лист. 2026 р. о 14:50 Svyatoslav Ryhel <clamor95@gmail.com> пише:
> > >
> > > чт, 26 лист. 2026 р. о 14:47 Lee Jones <lee@kernel.org> пише:
> > > >
> > > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > > >
> > > > > чт, 26 лист. 2026 р. о 13:47 Lee Jones <lee@kernel.org> пише:
> > > > > >
> > > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > > >
> > > > > > > The AAT2870 supports a dedicated main power supply input alongside parent
> > > > > > > power supply for its internal regulators.
> > > > > > >
> > > > > > > Add support for retrieving and managing these supply regulators
> > > > > > > (vin-supply and in-ldo-supply) using the regulator framework to ensure
> > > > > > > proper power supply dependencies and power-up sequencing.
> > > > > > >
> > > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > > ---
> > > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > > >
> > > > > > Is this a build dep?
> > > > > >
> >
> > On the second look, it is a build dependency. Since prev patch
> > removing platform data changes regulator macro as well. It cannot be
> > applied independently.
> 
> This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
> on conversion. Let me know if you are ok with all current changes and
> I will push update removing GPIOLIB_LEGACY.

Can you just submit a new set please.

We need to look at this with fresh eyes.

Thanks.

-- 
Lee Jones
