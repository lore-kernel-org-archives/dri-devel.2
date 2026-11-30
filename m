Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6182C606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpnAllh6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3E7C10EDE9;
	Mon, 30 Nov 2026 09:09:15 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BA3510EDCD
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:09:09 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso3070704eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029748; cv=none;
 d=google.com; s=arc-20260327;
 b=NO4+IrxxgER+oDGyY31FKbmL8Nsj9rzgYtNJVriKAvadvELFtSm10yGd2X9IF3Mv4C
 7HvkdpnUj4V5nrq8suOQjIza6ka0ljQoEd6BF4Y9GopXThRsDsjb5tAROekbusst5wga
 pmAFt/nvieU0kXlLdKPztBBcAbJC39bPR3EAvUZ+aBmFSVrsvwIRceXuO8VGv1qUOxY5
 9oevz7Drsij2WGZn1OhH0g4O1jsf7pLL3z9fx96CZnJY1I8iwKxl0T8xYXDI0IzoOwz4
 zrR+vGBdL2cZagtp0gwHlU8mzRl2IWgyv7NcKWAe8pTSSq/CjYO5+NCpgRtXWk1+Dg+2
 Eyzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
 fh=Z6Is0QmyBcy7qEthFoOdZthXNDBowE/z9ZgC86WENNI=;
 b=ENirgvOq8B0T2VeC6i4w9/3h56Gi4BfNgC8oqUpG+jYS0h1lQnBvmekWoJ76zgluJh
 vLm2JAVRntdk+1kMIcApOjaQtSavD9lywmenYp2/xJtFst4QbDz6OQodWBPgQ2Y9k/ei
 ftAzTKjX0WCbADGcU4yuVTdfb3Sqqs6PqhHjarodGmtZr7LjEON9KosnAmnsXVYToKJ8
 mMNNAfaVSjTNdzHco8BPcsN66y3VXB+9IK4wvhYik4iUs6b54/THorI26yQwbMk6xn5u
 G3wuXCXtupVD0VhICiyNMbwAxdzoEF+Px0Zh66dm1bko+VMLg86XTdmxU+k7jxN6kRDZ
 qI2A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796029748; x=1796634548; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
 b=xpnAllh6t2p5a29yjI2rZlU/OwS7n0EQ877OgnQmYMWWXD1C+LYpT8yNoPcxx4DOl0
 v7H/4ypzBqkGw+3apowJ/ly231I/YjKp9tVjF4I/AFgt3Ownt0+6oY6CK4n1vpQlWGNc
 yxAw5CWfQfb/2H988r6lYi9ILCsW3ZyAvi4XyzC0uhsFV2Npf/ofLk5nA4nmlpR4Z0yu
 +QRhmzBcFvFgKTAgHqa8pJJr4qx2UPCwWSLS9NEi0SAAC8CwcTOaHPLJtt/OUoK0Qba9
 tm+0aFZlxEqiudoXJdJvR8qA7w8Few7AlQWXLBDYqqt9NpDaf3mY6Hbq6uelo/UKuU0b
 c0QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796029748; x=1796634548;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
 b=T7shdiRvN3wf/L6SJvH4EMyne7qmNIBoM3wSQuIu8fLOrEY7QdOgv8LXScXQv+7tNh
 e6GtxDpM9IZEYZAXowaGEBWY/bhUMeWWzwxQPLz/9X6kFEtQJBGfDSJetUkCoQmQkWp8
 TcnyoJA/2ttynPG9wV1QR5yp7ItNCWgFJs/OF3r4T+VnIWg6Z9hYUt8vvICMMdR3sxVV
 CR10K510TB6ovh2TGhijqaIGYH+NWdg/vIy55DkowAet65Lk0uTfjlHYuTRdtBvmP5SF
 MmmsPnakufSOy9ZNcHJuxeBFSvzyYkv8pANGHJxdjjSo+vc0grSuiw1WNbOWmkdNVMo1
 dk3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFqNwD/PLeOM2wEze9o73TshSG/NE9cWACw6Sw/h5KcUHQdClKNZijXRfDVbInRqVU0uLtQurEO904=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/6H950TRnWLMCRDF0kUWpB4BRqgDUYCoTtqV3MDyPsOf2gtgPZ
 gcy2vr0YB/B9jInFnFPA2/EBVth8H9YkT6vMXNJoQdfxQ/EGvCR3H11EnriNCT77Y1lCgLsOUYe
 SYkUaxW9/CxOTMV4eEPvnwyN94M/5Y4A=
X-Gm-Gg: AZFdTZfI3gJVGRoxQ4USjlKKye2yfo515ozE2cy3wWCV08fHYx2LVhstiDHVQGk5+ex
 bPLn59Mnkj7cvxlENy68FrtAbsBOi0FsNjGDm1b+DZwkkiA7+PMsb8fWuxZBbT9R4ZkG1mMUbYr
 XSuhIrNttRbLya5c8wN92YCjEcDCRut4OUIKU1xIqvk95l8fAhjjw8sRYPPG2xK9ZQNsq1BFdnV
 oO/z9EWyDDBicenz5uiOPyW4nz0Sci22FAY4/APDLRTVaYtonO9y+TS5ZSndr9quYtjpTYHH8GB
 xPLzAcv1BbvmzfmQ7BiJ5v/vJo/WXEnLjw6EjeKFvOfQPcjA4YP1mB/LxL5CcF38ZmZ/0p81y6r
 H6nAPsbO7C74zExwseTk4A9n/EluP4fQXFeKhE47uCbjtHy/OY468j3Y0aHM+3gxp6OpjvCx64N
 RSHG9PrQX3qAeWBHQWysedyA5HCKnR+Q==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-386bc42b660mr19899121eec.25.1796029748264; Mon, 30 Nov 2026
 01:09:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115085826.89641-1-clamor95@gmail.com>
 <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com>
 <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
In-Reply-To: <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 30 Nov 2026 11:08:57 +0200
X-Gm-Features: Aa3M54ri_oTcTvMJgqNsgzXMUc8eDl52AcCyXeZ0AoQXKhgf0CzxsWZ5nTaRJo8
Message-ID: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO power
 supplies
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 17:0=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:50 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
14:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 13:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > >
> > > > > > The AAT2870 supports a dedicated main power supply input alongs=
ide parent
> > > > > > power supply for its internal regulators.
> > > > > >
> > > > > > Add support for retrieving and managing these supply regulators
> > > > > > (vin-supply and in-ldo-supply) using the regulator framework to=
 ensure
> > > > > > proper power supply dependencies and power-up sequencing.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > >
> > > > > Is this a build dep?
> > > > >
>
> On the second look, it is a build dependency. Since prev patch
> removing platform data changes regulator macro as well. It cannot be
> applied independently.

This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
on conversion. Let me know if you are ok with all current changes and
I will push update removing GPIOLIB_LEGACY.
