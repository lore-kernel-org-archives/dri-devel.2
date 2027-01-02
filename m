Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B65606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Yqazd31X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3B0010EB01;
	Sat,  2 Jan 2027 00:41:54 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44DCB10EB01
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:41:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798850504; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=GIfyiYnMJF3DAaNvX3dMH626bA1mUPdJMD8aqN/Mbo7JAMTi6nAbRPe3AgX7nIagzMPcH2FUDRMYP3XV4Y3wxlSbrycX/8aySOhMuhNJ6ASQ0Z+sWI/RGsQxJvM//lhxOWDs80gVXaAZShdSfJRRBU1INut2Lc/NJb1l06hv30Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798850504;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=/BpLV0FTkf6IixG+xkX7cgZYrZq8vFTywhQrL7tl/ns=; 
 b=gYI1+WyfcsVDQVQkaILUeS0m7QPBK/AAlkEdU19gCtGqYRCaSoqIqEJxSU6djkpCf/CCmvERUX3Ow3JHooFySlBzG03JFLuGVnBDlA9szweHCB0qKLcQq3yVdHcmISIA44/JUVwHn7fS2xK7dUIGtYzrKJEqhKQTKzdhecMJ920=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
 dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Yqazd31XCeIyQfX23mQq1kSH0tZoPF8hjZlr7KLYfAm+yGsgsO1Ydto+PLm5jHxCGQquplxoC2YuvsZmOw2P2lSP057oWMO1567uChGaEHYtVf0D29agkbYo4KMlCYJKiusmaRwV3MIAv0zFKUanaqtPC4IMBnVq094Nbn4a35U=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=/BpLV0FTkf6IixG+xkX7cgZYrZq8vFTywhQrL7tl/ns=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798850502175639.5082549913736;
 Fri, 1 Jan 2027 16:41:42 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
 id 602ABDBA35A; Sat, 02 Jan 2027 01:41:37 +0100 (CET)
Date: Sat, 2 Jan 2027 01:41:37 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Cole Munz <Munzzyy1@proton.me>
Cc: Sandy Huang <hjc@rock-chips.com>, 
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, alchark <alchark@flipper.net>,
 dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Clear stale sync polarity on RK3576
Message-ID: <azhFPU90RrXSZd-G@saturn>
References: <c76243af0047b8ae88158890309230145d0730e0.1798512978.git.Munzzyy1@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="5un4tvx5maxzpltx"
Content-Disposition: inline
In-Reply-To: <c76243af0047b8ae88158890309230145d0730e0.1798512978.git.Munzzyy1@proton.me>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.844.21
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5un4tvx5maxzpltx
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/rockchip: vop2: Clear stale sync polarity on RK3576
MIME-Version: 1.0

Hi,

On Tue, Dec 29, 2026 at 02:56:31AM +0000, Cole Munz wrote:
> rk3576_set_intf_mux() reads the interface control register back, clears
> the fields it is about to program and ORs in the new values. It never
> clears RK3576_DSP_IF_PIN_POL, so the sync polarity bits can be set but
> not cleared again. After a mode with positive sync has run, a later mode
> with negative hsync or vsync keeps the old positive polarity.
>=20
> This matches a report on an RK3576 board where every switch from a +h+v
> mode to one with a negative sync sends the monitor to standby, while
> booting straight into the same mode works.
>=20
> Clear the field first, as rk3568_set_intf_mux() already does.
>=20
> I don't have RK3576 hardware, so this is not tested on a board. It is
> build tested for arm64. I also ran the function in a userspace harness
> over six boot and mode switch sequences: two ended with the wrong
> polarity bits before the change, none after it.
>=20
> An LLM coding assistant found the bug from the report and wrote the fix,
> the harness and this changelog.
>=20
> Link: https://github.com/flipperdevices/flipperone-linux-build-scripts/is=
sues/198
> Fixes: 944757a4cba6 ("drm/rockchip: vop2: Add support for rk3576")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cole Munz <Munzzyy1@proton.me>
> ---

I can confirm this on RK3576 based Sige5 with USB-C DP AltMode
(patches for that are pending on the mailing list). When switching
the mode to a lower resolution offered by the display, the display
failed to detect a signal in some cases. After this patch the
problem is gone:

Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # Sige5

Unfortunately the patch context is slightly too small and one has to
look at the file, but the code change itself is quite obvious when
looking at the whole block updating the control register:

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d..ecf1b36e9d13 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> @@ -1526,6 +1526,7 @@ static unsigned long rk3576_set_intf_mux(struct vop=
2_video_port *vp, int id, u32
>  	ctrl &=3D ~RK3576_DSP_IF_DCLK_SEL_OUT;
>  	ctrl &=3D ~RK3576_DSP_IF_PCLK_DIV;
>  	ctrl &=3D ~RK3576_DSP_IF_MUX;
> +	ctrl &=3D ~RK3576_DSP_IF_PIN_POL;
>  	ctrl |=3D RK3576_DSP_IF_CFG_DONE_IMD;
>  	ctrl |=3D if_dclk_sel | if_pixclk_div;
>  	ctrl |=3D RK3576_DSP_IF_CLK_OUT_EN | RK3576_DSP_IF_EN;
>=20
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> --=20
> 2.56.1
>=20
>=20
>=20

--5un4tvx5maxzpltx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAms4R70ACgkQ2O7X88g7
+ppB4Q//cgDPM8v9cArMyTU7L1Xh4go9oErbxYOdvrtHkmQAF+qCyTfs1kxajvts
y+A082wJ6b9mDfym4HS75d7+5CZpX9Ntp+YRwfVphHROTycl5y2PtLDIu6hLnjc6
96LbbDf0fqWeqvHHmfPusdvsPijTKJphTRkErSzemM1DAooCQ6PZe6cObsUkmg7j
r/5scyKg99kAQfWbXYAscCo+1wYNMo7eA9mXG2x5efR7iLiXZdy7vnkoYyIZFgdS
ezExzNNkUPZG1eC6FcubljCrg4g/sP+2ItIed2XsxbBcHCLwnUhjNDV/EjRe5pEF
33Y5eR+E6is50X0/L/v05hw3juNOgrRrENEl+QolP3bhfiSLi+ihKSk2GCqX//Ae
agekDPHbs+d0PWZntLfIFaKcGWBp09fkVnhTrpHHoOCCPcIqf5+tsK86CCU6VofE
Cc3aUZvxZKQdx9Cu1zr2w098uBknIgttbHWT5vua1YWZzNUb3qToCw7VOEYaiSG8
9zfW8/EKjyREZG1Nc64N0q2ME4wHy+5iUg/hdaNgxvIBsOuGpOp8eJBtQx5u3fYp
oB0RLw2hxfcbQrJtQBe0pPf2mTf3YmRY0V/NFrq9YEGLbk+2r7BRKWXA5ca6RdNr
IB+EVxyIO8WWSnpsAbeQACeuIeVOvqhYQIa3f2CE5iQPCBc9BJQ=
=biLx
-----END PGP SIGNATURE-----

--5un4tvx5maxzpltx--
