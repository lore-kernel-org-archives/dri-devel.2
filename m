Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E061C606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK2I263K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49E2210F09B;
	Mon,  7 Dec 2026 09:01:31 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF53510F09B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:01:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D9E0E1A19B6;
 Mon,  7 Dec 2026 09:01:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A7C53602E2;
 Mon,  7 Dec 2026 09:01:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 202C811EA1531; Mon, 07 Dec 2026 10:01:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796634080; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Zqk9kk7GxC/6Un9vIWzYphggGUUbq0kicmBZEWX5t2o=;
 b=SK2I263KwsymMIAABInP+Aa3uVCshggTCAsKHJiVIBShvkC18M1ki4DaVSNMjZAxGTsIo8
 w+/vOrw02hefotw1hEqJhEKE/yf8FiTV62JWnmJizi5jfN3JE5gXwYGd3ytTHFtWiAHZWy
 aIBL1A+L6UdokrdEysokgYNmD1AVARc+FiX5wN7S+QKM6oTAalwU00G6VGQgFlezDZB1J4
 VNBL0PhxkRQCTIM9iYUF5F/OfEoqn5V49FVJ8CtxzBV75tMZAoextE7QWb+3Rz5Sw8I/Hm
 UsS3QIvF6hjFTylnUiMixVSKF9PYRVZUxrwuFoDKdQnSmMC2jkc2++43Q5ZN1w==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Swapnil Kashinath Jakhade <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
Date: Mon, 07 Dec 2026 10:01:08 +0100
Message-ID: <1Gxpa8K2QaG14Y43brM5XQ@bootlin.com>
In-Reply-To: <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
 <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 4, 2026 at 3:00=E2=80=AFPM, Benjamin Robin wrote:
> On Friday, December 4, 2026 at 12:50=E2=80=AFPM, Swapnil Kashinath Jakhad=
e wrote:
> > > From: Dmitry Guzman <Dmitry.Guzman@mobileye.com>
> > >=20
> > > The address of register `RX_DIAG_NQST_CTRL` is defined as 0x01E5.
> > > According to the datasheet, the correct address is 0x01E6.
> > >=20
> > > Fix the register address value by replacing `0x01E5` with `0x01E6`.
> > >=20
> >=20
> > Could you please clarify which datasheet is being referenced here? The =
earlier register
> > offset is correct (as per cdn_sd0801_t16ffc_pmaspec_r130_v0.24.pdf) for=
 the Torrent (SD0801)
> > PHY implemented on the T16FFC process node.
> > Register offsets may differ slightly across implementations based on di=
fferent process nodes,
> > so, this may need a proper handling.
>=20
> I have the following versions, provided by Mobileye:
>  - cdn_sd0801_t5g_intgrguide_r130_v2.9.pdf (IP Rev: R130 - Doc Rev: V0.11,
>    June 01, 2023)
>  - cdn_sd0801_t5g_pmaspec_r130_v0.14.pdf
>=20
> I have not checked, yet, with Dmitry Guzman why this fix was made;
> I'm going to ask him.

After verification with Mobileye, the Torrent PHY integrated in their SoC
is an SD0801, TSMC-5, rev 100 (verified by reading the identification
registers).

In their SoC, both `block_offset` and `reg_offset` are equal to 1.

The value 0x0b98 is read at offset 0x103cc with this version of the
Torrent PHY, which means that the correct address for `RX_DIAG_NQST_CTRL`
is 0x01E6 for their SoC.

Do you know when the register layout changed for at least these
registers: `RX_DIAG_DFE_AMP_TUNE_4`, `RX_DIAG_REE_DAC_CTRL`, and
`RX_DIAG_NQST_CTRL`?

In other words, what is the correct logic to follow for these
three register addresses?

Could you also confirm that the register address of
`RX_DIAG_SIGDET_TUNE` has not changed?

> Right after receiving your email, I checked on the J784S4XEVM
> (TSMC-16, rev 130). The address 0x050783CA (register offset 0x01E5)
> returns 0x0B98, which is the default value of RX_DIAG_NQST_CTRL.
>=20
> So it looks like the previous address for RX_DIAG_NQST_CTRL was right
> I will drop that patch (at least in its current form) in v3.
>=20
> I tried to check the default values of the surrounding registers,
> but most of the expected values do not match. Was the
> RX_DIAG_DFE_AMP_TUNE_4 register dropped?
>=20
> Do you know whether a more recent version of the user guide can be shared?
> I will ask Mobileye (again), but they previously said that it is the late=
st
> version they have for integrating the Torrent PHY in their SoC.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



