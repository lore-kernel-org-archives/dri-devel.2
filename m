Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F92606A336
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:06:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC0CB10E5B9;
	Thu,  3 Dec 2026 08:06:53 +0000 (UTC)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFA9E10E5B9
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 08:06:51 +0000 (UTC)
Received: from edelgard.fodlan.icenowy.me (unknown [120.85.98.163])
 by APP-05 (Coremail) with SMTP id zQCowADHY7kUIxFrIrp8Ag--.989S2;
 Thu, 03 Dec 2026 16:06:46 +0800 (CST)
Message-ID: <bcd122f7d1b4d2d81302011f643ffed9e312e6d0.camel@iscas.ac.cn>
Subject: Re: [PATCH 3/3] drm/panel: ilitek-ili9881c: Add GPD XD panel
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Romain TISSERAND <romain.tisserand@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Pierre-Hugues Husson <phh@phh.me>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Date: Thu, 03 Dec 2026 16:06:44 +0800
In-Reply-To: <7e1e58b7766d5a260d9be3a2d83321551e359c5b.camel@iscas.ac.cn>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
 <20261202211233.3024959-4-romain.tisserand@gmail.com>
 <7e1e58b7766d5a260d9be3a2d83321551e359c5b.camel@iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowADHY7kUIxFrIrp8Ag--.989S2
X-Coremail-Antispam: 1UD129KBjvAXoW3Zr4kWr1fCw45Ww43Kr15Arb_yoW8JF1DCo
 WYqFs5Aa9xWrW09wn8G34Syrn7Aanxuw18Kan8tFWvqas3ua10gr1fXrs5JrZIqFyxJFW2
 yF1xAw4rXrWxXr4fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UjIYCTnIWjp_UUUYT7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
 x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
 1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0
 I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjc
 xK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
 Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
 W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
 wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
 0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
 17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
 C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
 6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
 73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-03=E5=9B=9B=E7=9A=84 15:42 +0800=EF=BC=8CIcenowy Zheng=E5=
=86=99=E9=81=93=EF=BC=9A
> =E5=9C=A8 2026-12-02=E4=B8=89=E7=9A=84 22:12 +0100=EF=BC=8CRomain TISSERA=
ND=E5=86=99=E9=81=93=EF=BC=9A
> > Add the 5.0" 720x1280 panel of the GPD XD (RK3288 handheld), an ILI9881=
C
> > on 4 DSI lanes.
> >=20
> > The initialization sequence and the timings are the ones of the stock
> > Android firmware (screen-on-cmds and display-timings in its device tree=
:
> > 60 MHz, horizontal front porch/sync/back porch 10/13/4, vertical 48/4/8=
).
> > The final page 0, TE-on, sleep-out and display-on commands of the stock
> > sequence are left out: the driver sends them. Pierre-Hugues Husson firs=
t
> > used this sequence in "panel ili9881: Add panel for GPD XD", in the
> > rk3288-2023-09 branch of https://github.com/phhusson/linux
> > (https://github.com/phhusson/linux/commit/c918f1d0fd1f).
> >=20
> > The panel does not display correctly in burst mode; it works in
> > non-burst mode with sync pulses, with commands sent in low-power mode.
> > On RK3288, non-burst mode also needs "drm/bridge: dw-mipi-dsi: let the
> > glue compute the hcomponent lbcc" (under review) for a stable picture.
> > The physical size is from the 5.0" 16:9 diagonal.
> >=20
> > Co-developed-by: Pierre-Hugues Husson <phh@phh.me>
> > Signed-off-by: Pierre-Hugues Husson <phh@phh.me>
> > Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> > ---
> >  drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
> >  1 file changed, 216 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gp=
u/drm/panel/panel-ilitek-ili9881c.c
> > index acc560dc5ea5..d962df390815 100644
> > --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> > +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> > @@ -2387,6 +2387,195 @@ static const struct ili9881c_instr dt300249_ini=
t[] =3D {
> >  	ILI9881C_COMMAND_INSTR(0xd3, 0x3f),
> >  };
> > =20
> > +static const struct ili9881c_instr gpd_xd_init[] =3D {
> > +	ILI9881C_SWITCH_PAGE_INSTR(3),
> > +	ILI9881C_COMMAND_INSTR(0x01, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x02, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x03, 0x53),
> > +	ILI9881C_COMMAND_INSTR(0x04, 0x13),
> > +	ILI9881C_COMMAND_INSTR(0x05, 0x13),
> > +	ILI9881C_COMMAND_INSTR(0x06, 0x06),
> > +	ILI9881C_COMMAND_INSTR(0x07, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x08, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x09, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x0a, 0x03),
> > +	ILI9881C_COMMAND_INSTR(0x0b, 0x03),
> > +	ILI9881C_COMMAND_INSTR(0x0c, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x0d, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x0e, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x0f, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x10, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x11, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x12, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x13, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x14, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x15, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x16, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x17, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x18, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x19, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x1a, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x1b, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x1c, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x1d, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x1e, 0xc0),
> > +	ILI9881C_COMMAND_INSTR(0x1f, 0x80),
> > +	ILI9881C_COMMAND_INSTR(0x20, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x21, 0x0b),
> > +	ILI9881C_COMMAND_INSTR(0x22, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x23, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x24, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x25, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x26, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x27, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x28, 0x55),
> > +	ILI9881C_COMMAND_INSTR(0x29, 0x03),
> > +	ILI9881C_COMMAND_INSTR(0x2a, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x2b, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x2c, 0x06),
> > +	ILI9881C_COMMAND_INSTR(0x2d, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x2e, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x2f, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x30, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x31, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x32, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x33, 0x30),
> > +	ILI9881C_COMMAND_INSTR(0x34, 0x04),
> > +	ILI9881C_COMMAND_INSTR(0x35, 0x05),
> > +	ILI9881C_COMMAND_INSTR(0x36, 0x05),
> > +	ILI9881C_COMMAND_INSTR(0x37, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x38, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x39, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x3a, 0x40),
> > +	ILI9881C_COMMAND_INSTR(0x3b, 0x40),
> > +	ILI9881C_COMMAND_INSTR(0x3c, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x3d, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x3e, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x3f, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x40, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x41, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x42, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x43, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x44, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x50, 0x01),
> > +	ILI9881C_COMMAND_INSTR(0x51, 0x23),
> > +	ILI9881C_COMMAND_INSTR(0x52, 0x45),
> > +	ILI9881C_COMMAND_INSTR(0x53, 0x67),
> > +	ILI9881C_COMMAND_INSTR(0x54, 0x89),
> > +	ILI9881C_COMMAND_INSTR(0x55, 0xab),
> > +	ILI9881C_COMMAND_INSTR(0x56, 0x01),
> > +	ILI9881C_COMMAND_INSTR(0x57, 0x23),
> > +	ILI9881C_COMMAND_INSTR(0x58, 0x45),
> > +	ILI9881C_COMMAND_INSTR(0x59, 0x67),
> > +	ILI9881C_COMMAND_INSTR(0x5a, 0x89),
> > +	ILI9881C_COMMAND_INSTR(0x5b, 0xab),
> > +	ILI9881C_COMMAND_INSTR(0x5c, 0xcd),
> > +	ILI9881C_COMMAND_INSTR(0x5d, 0xef),
> > +	ILI9881C_COMMAND_INSTR(0x5e, 0x01),
> > +	ILI9881C_COMMAND_INSTR(0x5f, 0x14),
> > +	ILI9881C_COMMAND_INSTR(0x60, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0x61, 0x0c),
> > +	ILI9881C_COMMAND_INSTR(0x62, 0x0d),
> > +	ILI9881C_COMMAND_INSTR(0x63, 0x0e),
> > +	ILI9881C_COMMAND_INSTR(0x64, 0x0f),
> > +	ILI9881C_COMMAND_INSTR(0x65, 0x10),
> > +	ILI9881C_COMMAND_INSTR(0x66, 0x11),
> > +	ILI9881C_COMMAND_INSTR(0x67, 0x08),
> > +	ILI9881C_COMMAND_INSTR(0x68, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x69, 0x0a),
> > +	ILI9881C_COMMAND_INSTR(0x6a, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x6b, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x6c, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x6d, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x6e, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x6f, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x70, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x71, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x72, 0x06),
> > +	ILI9881C_COMMAND_INSTR(0x73, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x74, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x75, 0x14),
> > +	ILI9881C_COMMAND_INSTR(0x76, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0x77, 0x11),
> > +	ILI9881C_COMMAND_INSTR(0x78, 0x10),
> > +	ILI9881C_COMMAND_INSTR(0x79, 0x0f),
> > +	ILI9881C_COMMAND_INSTR(0x7a, 0x0e),
> > +	ILI9881C_COMMAND_INSTR(0x7b, 0x0d),
> > +	ILI9881C_COMMAND_INSTR(0x7c, 0x0c),
> > +	ILI9881C_COMMAND_INSTR(0x7d, 0x06),
> > +	ILI9881C_COMMAND_INSTR(0x7e, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x7f, 0x0a),
> > +	ILI9881C_COMMAND_INSTR(0x80, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x81, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x82, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x83, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x84, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x85, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x86, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x87, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x88, 0x08),
> > +	ILI9881C_COMMAND_INSTR(0x89, 0x02),
> > +	ILI9881C_COMMAND_INSTR(0x8a, 0x02),
> > +	ILI9881C_SWITCH_PAGE_INSTR(4),
> > +	ILI9881C_COMMAND_INSTR(0x6c, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0x6e, 0x3b),
> > +	ILI9881C_COMMAND_INSTR(0x6f, 0x53),
> > +	ILI9881C_COMMAND_INSTR(0x3a, 0xa4),
> > +	ILI9881C_COMMAND_INSTR(0x8d, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0x87, 0xba),
> > +	ILI9881C_COMMAND_INSTR(0xb2, 0xd1),
> > +	ILI9881C_COMMAND_INSTR(0x26, 0x76),
> > +	ILI9881C_COMMAND_INSTR(0x88, 0x0b),
> > +	ILI9881C_SWITCH_PAGE_INSTR(1),
> > +	ILI9881C_COMMAND_INSTR(0x22, 0x0a),
> > +	ILI9881C_COMMAND_INSTR(0x31, 0x00),
> > +	ILI9881C_COMMAND_INSTR(0x53, 0x8a),
> > +	ILI9881C_COMMAND_INSTR(0x55, 0x88),
> > +	ILI9881C_COMMAND_INSTR(0x50, 0xa6),
> > +	ILI9881C_COMMAND_INSTR(0x51, 0xa6),
> > +	ILI9881C_COMMAND_INSTR(0x60, 0x14),
> > +	ILI9881C_COMMAND_INSTR(0xa0, 0x08),
> > +	ILI9881C_COMMAND_INSTR(0xa1, 0x27),
> > +	ILI9881C_COMMAND_INSTR(0xa2, 0x36),
> > +	ILI9881C_COMMAND_INSTR(0xa3, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0xa4, 0x17),
> > +	ILI9881C_COMMAND_INSTR(0xa5, 0x2b),
> > +	ILI9881C_COMMAND_INSTR(0xa6, 0x1e),
> > +	ILI9881C_COMMAND_INSTR(0xa7, 0x1f),
> > +	ILI9881C_COMMAND_INSTR(0xa8, 0x96),
> > +	ILI9881C_COMMAND_INSTR(0xa9, 0x1c),
> > +	ILI9881C_COMMAND_INSTR(0xaa, 0x28),
> > +	ILI9881C_COMMAND_INSTR(0xab, 0x7c),
> > +	ILI9881C_COMMAND_INSTR(0xac, 0x1b),
> > +	ILI9881C_COMMAND_INSTR(0xad, 0x1a),
> > +	ILI9881C_COMMAND_INSTR(0xae, 0x4d),
> > +	ILI9881C_COMMAND_INSTR(0xaf, 0x23),
> > +	ILI9881C_COMMAND_INSTR(0xb0, 0x29),
> > +	ILI9881C_COMMAND_INSTR(0xb1, 0x4b),
> > +	ILI9881C_COMMAND_INSTR(0xb2, 0x5a),
> > +	ILI9881C_COMMAND_INSTR(0xb3, 0x2c),
> > +	ILI9881C_COMMAND_INSTR(0xc0, 0x08),
> > +	ILI9881C_COMMAND_INSTR(0xc1, 0x26),
> > +	ILI9881C_COMMAND_INSTR(0xc2, 0x36),
> > +	ILI9881C_COMMAND_INSTR(0xc3, 0x15),
> > +	ILI9881C_COMMAND_INSTR(0xc4, 0x17),
> > +	ILI9881C_COMMAND_INSTR(0xc5, 0x2b),
> > +	ILI9881C_COMMAND_INSTR(0xc6, 0x1f),
> > +	ILI9881C_COMMAND_INSTR(0xc7, 0x1f),
> > +	ILI9881C_COMMAND_INSTR(0xc8, 0x96),
> > +	ILI9881C_COMMAND_INSTR(0xc9, 0x1c),
> > +	ILI9881C_COMMAND_INSTR(0xca, 0x29),
> > +	ILI9881C_COMMAND_INSTR(0xcb, 0x7c),
> > +	ILI9881C_COMMAND_INSTR(0xcc, 0x1a),
> > +	ILI9881C_COMMAND_INSTR(0xcd, 0x19),
> > +	ILI9881C_COMMAND_INSTR(0xce, 0x4d),
> > +	ILI9881C_COMMAND_INSTR(0xcf, 0x22),
> > +	ILI9881C_COMMAND_INSTR(0xd0, 0x29),
> > +	ILI9881C_COMMAND_INSTR(0xd1, 0x4b),
> > +	ILI9881C_COMMAND_INSTR(0xd2, 0x59),
> > +	ILI9881C_COMMAND_INSTR(0xd3, 0x2c),
> > +};
> > +
> >  static inline struct ili9881c *panel_to_ili9881c(struct drm_panel *pan=
el)
> >  {
> >  	return container_of(panel, struct ili9881c, panel);
> > @@ -2699,6 +2888,23 @@ static const struct drm_display_mode dt300249_de=
fault_mode =3D {
> >  	.height_mm	=3D 121,
> >  };
> > =20
> > +static const struct drm_display_mode gpd_xd_default_mode =3D {
> > +	.clock		=3D 60000,
> > +
> > +	.hdisplay	=3D 720,
> > +	.hsync_start	=3D 720 + 10,
> > +	.hsync_end	=3D 720 + 10 + 13,
> > +	.htotal		=3D 720 + 10 + 13 + 4,
>=20
> Comparing to other panels in the same file, this panel seems to have a
> quite small HBP value.
>=20
> The ILI9881C datasheet says that Page 1 Reg 27h~28h controls the HBP valu=
e,
> the default value is 5 and no panel in this file really sets these values=
;
> however all these panels are having a HBP value of at least 20.

BTW another datasheet copy here says that the whole HSA+HBP+HFP has a
minimum time of 1.6us, which seems to mean 56.25 pixels @ 4 lanes, RGB888,
60MHz.

Thanks,
Icenowy

>=20
> This seems to be weird, and can be a reason that the panel cannot
> synchronize to DSI signals.
>=20
> Thanks,
> Icenowy
>=20
> > +
> > +	.vdisplay	=3D 1280,
> > +	.vsync_start	=3D 1280 + 48,
> > +	.vsync_end	=3D 1280 + 48 + 4,
> > +	.vtotal		=3D 1280 + 48 + 4 + 8,
> > +
> > +	.width_mm	=3D 62,
> > +	.height_mm	=3D 111,
> > +};
> > +
> >  static int ili9881c_get_modes(struct drm_panel *panel,
> >  			      struct drm_connector *connector)
> >  {
> > @@ -2913,11 +3119,21 @@ static const struct ili9881c_desc dt300249_desc=
 =3D {
> >  	.lanes =3D 4,
> >  };
> > =20
> > +static const struct ili9881c_desc gpd_xd_desc =3D {
> > +	.init =3D gpd_xd_init,
> > +	.init_length =3D ARRAY_SIZE(gpd_xd_init),
> > +	.mode =3D &gpd_xd_default_mode,
> > +	.mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE =
|
> > +		      MIPI_DSI_MODE_LPM,
> > +	.lanes =3D 4,
> > +};
> > +
> >  static const struct of_device_id ili9881c_of_match[] =3D {
> >  	{ .compatible =3D "bananapi,lhr050h41", .data =3D &lhr050h41_desc },
> >  	{ .compatible =3D "bestar,bsd1218-a101kl68", .data =3D &bsd1218_a101k=
l68_desc },
> >  	{ .compatible =3D "dcltek,dt300249", .data =3D &dt300249_desc },
> >  	{ .compatible =3D "feixin,k101-im2byl02", .data =3D &k101_im2byl02_de=
sc },
> > +	{ .compatible =3D "gpd,xd-panel", .data =3D &gpd_xd_desc },
> >  	{ .compatible =3D "startek,kd050hdfia020", .data =3D &kd050hdfia020_d=
esc },
> >  	{ .compatible =3D "tdo,tl050hdv35", .data =3D &tl050hdv35_desc },
> >  	{ .compatible =3D "wanchanglong,w552946aaa", .data =3D &w552946aaa_de=
sc },

