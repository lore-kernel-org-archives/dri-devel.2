Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0172606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Ndwrhvr/;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=M1IgDbNO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1040410FBEB;
	Tue,  8 Dec 2026 15:43:55 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A75F10EC9B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796421066;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=Ndwrhvr/dzjzwmnY7N+oCx82hkw9n/fRvdcaG5hPaIhBhF58V7nozXhItlu5zpp71ezZKD9CK
 LRoIHeztKGftA96tWFXZrJnw86xAAJk/KLnnbol4td+6vmJO7fH9JarKnb7HyPqRlxZFMwAo/bb
 kuy/YclJFki/pK+vVgFJslc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796421066;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=M1IgDbNOzdONRH277SmwGptRMIvjusMQyHfB5m/wSrVNhX09nEt8toDmGaeP4BcBEaorvqjeK
 cM8CQ/HRTd7bBNkP6uTLZd867AEejqzLgze4bDN5xGbyp8cXtN1BV/kjLbZAwaG5eJpkXFyvozP
 f3xi+sGa8Z+gwXs+RHt4qFU=
CFBL-Feedback-ID: 6b1335c773a2af1dac97f6c1:0bc0fe2524a1ad6e145617189a78540f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1335c773a2af1dac97f6c1
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
From: Lyude Paul <lyude.paul@maintainer.cc>
To: =?UTF-8?Q?=D0=9C=D0=B0=D1=80=D0=BA_=D0=91=D1=83=D0=BB=D0=B0=D1=82?=
 =?UTF-8?Q?=D0=BE=D0=B2?= <ms.bulatov7@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ben Skeggs	 <bskeggs@redhat.com>, Dave
 Airlie <airlied@redhat.com>, 	dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 16:51:01 -0500
In-Reply-To: <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
References: <20260514174008.4515-1-ms.bulatov7@gmail.com>
 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry about the delay btw! I spent pretty much all of November moving
into a new house so I'm only just catching up with the huge patch queue
for nouveau. Will review this in one moment

On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=
=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> Hi,
> Gentle ping on this patch. Please let me know if any changes or
> further
> information are needed.
> Thanks,
> Mark.
>=20
>=20
> On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> wrote:
> >=20
> > From: Mark Bulatov <ms.bulatov7@gmail.com>
> >=20
> > In the nv04_update_arb() function, MClk and NVClk are passed to
> > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > divisors.
> > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > via
> > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > 0.
> >=20
> > The result of nouveau_hw_get_pllvals() in the
> > nouveau_hw_get_clock()
> > function can also return -ENOENT, which is not checked anywhere.
> >=20
> > Fix all this by adding a check.
> >=20
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >=20
> > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---
> > =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > =C2=A01 file changed, 3 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > index 1d3542d6006b..2f59b8739fc1 100644
> > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > VClk, int bpp,
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t cfg1 =3D nvif_rd32(=
device, NV04_PFB_CFG1);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct pci_dev *pdev =3D to_=
pci_dev(dev->dev);
> >=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (MClk <=3D 0 || NVClk <=3D 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return;
> > +
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.pclk_khz =3D VClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.mclk_khz =3D MClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.nvclk_khz =3D NVClk=
;
> > --
> > 2.39.5
> >=20
