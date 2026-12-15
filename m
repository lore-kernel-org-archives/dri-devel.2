Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043DE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=Ryr2PxIA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 684A210E631;
	Tue, 15 Dec 2026 05:50:34 +0000 (UTC)
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com
 [165.173.180.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DF1F10E631
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:50:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797313805; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Hkl/wfJ3aEupoS41v82YxHRcdv30iAU+GQfLYMJmV+vsZJlqirqOglb5K6R9ReFp3NRJPmgBCnFHLmSHvAUz4FYjuHgugvTXatCHrMQEphHBrqxkKJ/RWMN6GcgVWdKc5tJxd/o3+Pem1se/rjr6d8VheUGZprzIWouL5V8dIuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797313805;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=v0Szdc04NKyBqPgSg0pBUdLVJFXTCftzbKwDakIKZyY=; 
 b=VpS+M4XPDtowgMYLnr8o9A6nG1KZRk+tlkjJSxnDMiN2TOs8e4WvM7XHpwg+g43m6b5775s4FRXgPaH52+PsSwggwXo7lkUBTvarZmCCKMc3Ykw7EWvdr8KoG0T7HpgC34c2dwuZ/UvYvl1V5fW6PPb3mmpVCQe52ZMUSl/hDjI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=icenowy.me;
 spf=pass  smtp.mailfrom=uwu@icenowy.me;
 dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256;
 b=Ryr2PxIAk3JX20kg2oRVo/wVqP0ERGlrrQPIt0pLXJQq17OzP4LsIdyHpGHWkn8eGjFsRbDtxpBnkx+XRQe7nsLv7jIZq+Nz+lK37N0zxRaNfARLg57dKtoyNVlWooAsamSCh92ZwDWaeUXrlRWb8GfYqW508OEIdZYWcuAuPvf+dZJoHMvtLGegVQ5vpDyr74e5AvR7zPjaO53nzZdEGvPLfdIgt/5O+3Z67yUZAba55R5awNwqfcdoTUQPn7EvGIeB2V4wwl87jBIjVw79Qf0r33dMYmxhXE2OSUHdFBYJjvXTA1rk5wuAubZCTk8MjBAgGCGg36ObjSRPy7S+fA==;
 c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1;
 bh=v0Szdc04NKyBqPgSg0pBUdLVJFXTCftzbKwDakIKZyY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797313802643443.8193994568718;
 Mon, 14 Dec 2026 21:50:02 -0800 (PST)
Message-ID: <8ecc22b15a588b0d34e39927da4101b383af472b.camel@icenowy.me>
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
From: Icenowy Zheng <uwu@icenowy.me>
To: Jared Kangas <jkangas@redhat.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, Christian Gmeiner
 <christian.gmeiner@gmail.com>,  David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Michael Walle <michael@walle.cc>, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org
Date: Tue, 15 Dec 2026 13:49:57 +0800
In-Reply-To: <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
References: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
 <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
 <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-14=E4=B8=80=E7=9A=84 15:38 -0800=EF=BC=8CJared Kangas=E5=
=86=99=E9=81=93=EF=BC=9A
> On Fri, Dec 11, 2026 at 07:21:52PM +0800, Icenowy Zheng wrote:
> > [snip]
> >=20
> > In fact I think the problem is that PRIME is naturally against the desi=
gn
> > of SWIOTLB: The former is for zero-copy buffer sharing, but the latter =
is
> > creating a staging buffer and explicitly handle the copy from/to it. Ev=
en
> > if the SWIOTLB is big enough, the data will just not reach the other de=
vice
> > because they stay at SWIOTLB bounce buffer.
> >=20
>=20
> My understanding of the subsystems at play is a little shallow, but I
> think that makes sense. Are you saying that a successful bounce would
> still cause issues because the bounce buffer wouldn't be synced with the
> original buffer?

Yes, this is what I mean.

>=20
> > DRM PRIME should have some facility to ban SWIOTLB usage to prevent suc=
h
> > kind of error.
> >=20
> > BTW my previous case is more weird: I have etnaviv importing imaginatio=
n's
> > GEM buffers for compositing then with the 2D accelerator (because 2D
> > performance of PowerVR Rogue is not good even with closed source driver=
s).
> >=20
> > In your specific case, I think the memory is allocated by imx-lcdif, wh=
ich
> > has a 36-bit DMA mask -- do you have >3GiB DDR memory?
> >=20
>=20
> Yeah, the board has 4 GiB memory. Some logs I have on hand from U-Boot:
>=20
>     =3D> bdinfo
>     [...]
>     DRAM bank   =3D 0x0000000000000000
>     -> start    =3D 0x0000000040000000
>     -> size     =3D 0x00000000c0000000
>     DRAM bank   =3D 0x0000000000000001
>     -> start    =3D 0x0000000100000000
>     -> size     =3D 0x0000000040000000
>=20
> It sounds like you've already guessed that the upper bank is the root of
> the problem :)

I happen to have a copy of i.MX8MP reference manual, previously for
scrapping documentation for Vivante VPUs, so I can acquire the DRAM mapping
information from there ;-)

>=20
> I had some difficulties tracing the exact sequence, but I believe what
> happens in my specific case is that Mesa allocates the buffer through
> imx-lcdif's DRM_IOCTL_MODE_CREATE_DUMB ioctl, then later passes the GEM
> FD to etnaviv. Because imx-lcdif has 36-bit DMA/coherent masks, etnaviv
> works fine when it's configured with a 40-bit DMA mask, but if
> of_dma_configure() overwrites the mask to 32 bits, DMA transfers start
> to bounce.

Yes, this is also my guess. When the KMS device is exported as the WSI
device (X11 DRI3 / Wayland zwp_linux_dmabuf), Mesa will use the KMSRO
codepath, which would allocate scanout buffers from the KMS device.

P.S. iMX has so many KMS drivers that I have to check the specific i.MX8MP
device tree to know which one is used.

Thanks,
Icenowy

>=20
> Thanks,
> Jared
