Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E49606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=QOuTrTpn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B95010E10B;
	Mon, 30 Nov 2026 21:18:56 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3FB210E10B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:18:49 +0000 (UTC)
Received: from hawking.lan (ntp.lan [10.0.1.1])
 by www.nmnhosting.com (Postfix) with ESMTPSA id A61F54015C;
 Tue,  1 Dec 2026 08:18:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1796073524;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=3V5N9MY//Ghc+ZP1Ii6CKzxfqMjVjbYHULXMsLy3/xg=;
 b=QOuTrTpnqjkl3bAZnQGBfF+UiyCAx/6v95W/YoFyi3CsH9g8GfkEgcrBi2JXHq8vqg5r6a
 elHNsWEa2af2R3SIcBzvI9TGW++F1sgiqeMAtz4pT29vCIlQTkIfvi1YuW4MCb+557U+H8
 vRQkB43MdxW7R1Q7DNv4fiTvkK3VURiZRGUXuSZn4BWiHFqoU5bO1vQoHqhagm+Z7KZavq
 FhjfPBr8rVEqhCLNNro6dsxdiHDCbxJPH4JC586Ivhuk4OYq9eomhbOay2nf+Xbs2TfDqp
 k9YxMGxZ10yq5MFXdsaCsSx1gAxAaBqEzUEgOMop+rquKN7BkQkqlc4D270aBw==
Message-ID: <dc39a5fb6768ad667c79f004f3ff505ee12fa760.camel@d-silva.org>
Subject: Re: [RFC PATCH 00/13] drm/sun4i: Add Allwinner A733 DE3.5 and
 DW-HDMI 2.0 support
From: Alastair D'Silva <alastair@d-silva.org>
To: Jernej =?UTF-8?Q?=C5=A0krabec?= <jernej.skrabec@gmail.com>, Chen-Yu Tsai
 <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, Maxime Ripard
 <mripard@kernel.org>, Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, David Airlie	 <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Maarten Lankhorst	 <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,  Neil Armstrong
 <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Robert
 Foss <rfoss@kernel.org>,  Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 08:18:44 +1100
In-Reply-To: <GqsRZPNfSYSCQ0c3lKWUbQ@gmail.com>
References: <20261130020758.3593663-1-alastair@d-silva.org>
 <GqsRZPNfSYSCQ0c3lKWUbQ@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 2026-11-30 at 16:13 +0100, Jernej =C5=A0krabec wrote:
> Dne ponedeljek, 30. november 2026 ob 03:07:45 Srednjeevropski standardni =
=C4=8Das je Alastair D'Silva
> napisal(a):
> > This RFC series adds Allwinner A733 (sun60i-a733) HDMI display support:
> > - DE3.5 RCQ DMA commit helper, planes, and mixer support
> > - TCON TOP1 and TCON TV0 support with runtime PM
> > - DW-HDMI 2.0 and TOP PHY support with system-control RESCAL calibratio=
n
> > - Device tree bindings, SoC pipeline, and board HDMI enablement for
> > =C2=A0 Xunlong OrangePi 4 Pro, Radxa Cubie A7A, and Radxa Cubie A7Z
> >=20
> > I am posting this early as an RFC because Daniel Golle expressed
> > interest in collaborating on A733 display support, and we want to do
> > that work in the open. There is no rush for maintainer review while the
> > existing A733 patch queue clears.
>=20
> Stop. Just stop for a moment. This is getting ridiculous, with all the
> patches you sent in a few days. Some of them v2, with possibly no human
> reviewer saying any word. This is a good way to become ignored.
>=20
> sun4i-drm driver for DE2 and onwards needs architecture fix in order to
> clear up technical debt accumulated over the years, when we didn't know
> better.
>=20
> Throwing AI task to add support for newer hardware only adds technical
> debt. It just adds new code while keeping original as-is as much as
> possible. Such approach just makes spaghetti code which is getting worse
> and worse.
>=20
> I actually have patches prepared, but of course, wide testing needs a lot
> of time. Every detail have to be checked, on DE2, DE3 and DE33 devices.
> It's comming close to the end. And of course, it will be splitted into 4
> series. Main fix is to program registers at the right time, avoiding all
> glitches which can be triggered in some cases. With that in, you'll see
> that RCQ support becomes just opmitization, not a requirement.
>=20
> When this series become relevant, e.g. when all prerequisite patches are
> actually merged, my arch fix will be long posted. At that time, you will =
have to
> do just minor adjustments and new compatibles.
>=20
> Jernej

Ack, my apologies. I only posted (as RFC) because others expressed an inter=
est
in it, and I wanted to keep development on-list.

I'm happy to help with the testing, I have the boards with the following
SoCs on hand:

Allwinner H3/DE2.0
Allwinner H618/DE2.0
Allwinner H5/DE3.3
Allwinner A733/DE3.5

Cheers,

--=20
Alastair D'Silva
>=20
