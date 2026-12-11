Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BE6606A6A3
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:03:14 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B57D910E8CF;
	Fri, 11 Dec 2026 09:03:13 +0000 (UTC)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0836C11320F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:03:11 +0000 (UTC)
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
 by APP-03 (Coremail) with SMTP id rQCowAA3CptEvBtrvS_RAg--.27273S2;
 Fri, 11 Dec 2026 17:03:02 +0800 (CST)
Message-ID: <2d43ad53a2dc40cd5d4f39806067d9594ec8e803.camel@iscas.ac.cn>
Subject: Re: [PATCH v1] drm/verisilicon: add StarFive PCIe-attached DC8000
 driver
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Shanlong Li <shanlong.li@starfivetech.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
Date: Fri, 11 Dec 2026 17:03:00 +0800
In-Reply-To: <BJSPR01MB067563C3EC76BD133764DCF992532@BJSPR01MB0675.CHNPR01.prod.partner.outlook.cn>
References: <20261030061521.4117-1-shanlong.li@starfivetech.com>
 <2e87dbc38ef1486ad301e2e6acb07f57dcf8dd30.camel@iscas.ac.cn>
 <BJSPR01MB067525562C88433473E9A2EB92722@BJSPR01MB0675.CHNPR01.prod.partner.outlook.cn>
 <b6c373ecdf61b0f4465faf492542b446723d74c6.camel@iscas.ac.cn>
 <BJSPR01MB06755A6C332FF5A258C6BC4E92782@BJSPR01MB0675.CHNPR01.prod.partner.outlook.cn>
 <88a4b9c5cb7cdf1fc06e8acfd3f1482445933357.camel@iscas.ac.cn>
 <BJSPR01MB067563C3EC76BD133764DCF992532@BJSPR01MB0675.CHNPR01.prod.partner.outlook.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowAA3CptEvBtrvS_RAg--.27273S2
X-Coremail-Antispam: 1UD129KBjvAXoW3Kw15CrWDXr1rKFy5Cry3urg_yoW8GFy3uo
 WfJw4fJw1rtr18C345A347J3W3X3ZFkr1kZrWUAr1UAFZ0qa4Utry5Jry5Xayayry8Cr4U
 J3W8KayrAFW7JF1fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UjIYCTnIWjp_UUUY07k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
 x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
 1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0
 I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjc
 xK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
 Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
 W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
 42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
 WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
 I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
 4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
 6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bYYLPUUUUU=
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-11=E4=BA=94=E7=9A=84 08:26 +0000=EF=BC=8CShanlong Li=E5=
=86=99=E9=81=93=EF=BC=9A
>=20
> > -----=E9=82=AE=E4=BB=B6=E5=8E=9F=E4=BB=B6-----
> > =E5=8F=91=E4=BB=B6=E4=BA=BA: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > =E5=8F=91=E9=80=81=E6=97=B6=E9=97=B4: 2026=E5=B9=B411=E6=9C=8820=E6=97=
=A5 20:18
> > =E6=94=B6=E4=BB=B6=E4=BA=BA: Shanlong Li <shanlong.li@starfivetech.com>=
; Maarten Lankhorst
> > <maarten.lankhorst@linux.intel.com>; Maxime Ripard <mripard@kernel.org>=
;
> > Thomas Zimmermann <tzimmermann@suse.de>
> > =E6=8A=84=E9=80=81: David Airlie <airlied@gmail.com>; Simona Vetter <si=
mona@ffwll.ch>;
> > linux-kernel@vger.kernel.org; dri-devel@lists.freedesktop.org
> > =E4=B8=BB=E9=A2=98: Re: reply: [PATCH v1] drm/verisilicon: add StarFive=
 PCIe-attached DC8000
> > driver
> >=20
> > =E5=9C=A8 2026-11-20=E4=BA=94=E7=9A=84 10:51 +0000=EF=BC=8CShanlong Li=
=E5=86=99=E9=81=93=EF=BC=9A
> > >=20
> > > > -----=E9=82=AE=E4=BB=B6=E5=8E=9F=E4=BB=B6-----
> > > > =E5=8F=91=E4=BB=B6=E4=BA=BA: Icenowy Zheng <zhengxingda@iscas.ac.cn=
>
> > > > =E5=8F=91=E9=80=81=E6=97=B6=E9=97=B4: 2026=E5=B9=B411=E6=9C=8810=E6=
=97=A5 18:26
> > > > =E6=94=B6=E4=BB=B6=E4=BA=BA: Shanlong Li <shanlong.li@starfivetech.=
com>; Maarten Lankhorst
> > > > <maarten.lankhorst@linux.intel.com>; Maxime Ripard
> > > > <mripard@kernel.org>; Thomas Zimmermann <tzimmermann@suse.de>
> > > > =E6=8A=84=E9=80=81: David Airlie <airlied@gmail.com>; Simona Vetter
> > > > <simona@ffwll.ch>; linux-kernel@vger.kernel.org
> > > > =E4=B8=BB=E9=A2=98: Re: =E5=9B=9E=E5=A4=8D: [PATCH v1] drm/verisili=
con: add StarFive PCIe-attached
> > > > DC8000 driver
> > > >=20
> > > > =E5=9C=A8 2026-11-10=E4=BA=8C=E7=9A=84 10:04 +0000=EF=BC=8CShanlong=
 Li=E5=86=99=E9=81=93=EF=BC=9A
> > > > >=20
> > > > >=20
> > > > > > -----=E9=82=AE=E4=BB=B6=E5=8E=9F=E4=BB=B6-----
> > > > > > =E5=8F=91=E4=BB=B6=E4=BA=BA: Icenowy Zheng <zhengxingda@iscas.a=
c.cn>
> > > > > > =E5=8F=91=E9=80=81=E6=97=B6=E9=97=B4: 2026=E5=B9=B410=E6=9C=883=
0=E6=97=A5 15:11
> > > > > > =E6=94=B6=E4=BB=B6=E4=BA=BA: Shanlong Li <shanlong.li@starfivet=
ech.com>; Maarten
> > > > > > Lankhorst <maarten.lankhorst@linux.intel.com>; Maxime Ripard
> > > > > > <mripard@kernel.org>; Thomas Zimmermann
> > <tzimmermann@suse.de>
> > > > > > =E6=8A=84=E9=80=81: David Airlie <airlied@gmail.com>; Simona Ve=
tter
> > > > > > <simona@ffwll.ch>; linux-kernel@vger.kernel.org; Mason Huo
> > > > > > <mason.huo@starfivetech.com>; Changhuang Liang
> > > > > > <changhuang.liang@starfivetech.com>
> > > > > > =E4=B8=BB=E9=A2=98: Re: [PATCH v1] drm/verisilicon: add StarFiv=
e PCIe-attached
> > > > > > DC8000 driver
> > > > > >=20
> > > > > > =E5=9C=A8 2026-10-30=E4=BA=94=E7=9A=84 14:15 +0800=EF=BC=8Cshan=
long.li=E5=86=99=E9=81=93=EF=BC=9A
> > > > > > > From: Shanlong Li <shanlong.li@starfivetech.com>
> > > > > > >=20
> > > > > > > StarFive BMC SoCs contain a Verisilicon DC8000 display
> > > > > > > controller
> > > > > >=20
> > > > > > So you really downgraded from DC8200 to DC8000 in a new SoC?
> > > > > Yes. This is a BMC SoC it only needs one output for the host
> > > > > console / remote KVM and a single-pipeline DC8000 was chosen
> > > > > instead of the DC8200.
> > > > > >=20
> > > > > > BTW DC8000 support is being done by Joey Lu, in the form of
> > > > > > MA35D1 DCUltraLite support (it has the same register layout and
> > > > > > basic functionality as the DC8000 controller I seen on Eswin EI=
C7700).
> > > > > Thanks for the pointer, I was not aware of that series. So I need
> > > > > rebase on top of it instead of carrying my own DC8000 register co=
de?
> > > > > If that's the case, where can I view his current submission? I
> > > > > will adapt my DC driver based on his modifications.
> > > > > BTW i need to wait until his upstream work is completed before I
> > > > > can submit my next version?
> > > > > >=20
> > > > > > > which
> > > > > > > is exposed to the host over PCIe, much like the VGA of ASPEED
> > > > > > > BMCs.
> > > > > > > The
> > > > > > > host owns the display pipeline (primary, overlay and cursor
> > > > > > > planes, CRTC, gamma), scans out of the PCIe memory BAR of the
> > > > > > > device and relays EDID, hotplug, mode and pixel clock request=
s
> > > > > > > to the BMC firmware through a mailbox located in the CSR BAR.
> > > > > > >=20
> > > > > > > The DC8000 and the two-pipeline DC8200 served by the existing
> > > > > > > verisilicon-dc platform driver share a common register layout=
,
> > > > > > > but the PCIe variant needs a different GEM backend (VRAM/TTM
> > > > > > > instead of GEM
> > > > > >=20
> > > > > > Adding a PCIe glue for dedicated IP cores is always a challenge
> > > > > > in drivers/gpu/drm.
> > > > > >=20
> > > > > > It might be interesting to thinking of different practices,
> > > > > > although creating yet another DRM driver with another GEM
> > > > > > backend seems to be a choice.
> > > > > >=20
> > > > > > > DMA), a BMC-backed virtual connector instead of OF graph
> > > > > > > bridges and
> > > > > >=20
> > > > > > I wonder whether DRM bridge facility could be used inside a PCI
> > > > > > device
> > > > > > -- one of the DRM drivers with me as a reviewer (drm/loongson)
> > > > > > suffers from a similar (but more severe) problem. On that
> > > > > > device, the DRM driver should enumerate external I2C-controller
> > > > > > bridges via its DDC bus from the information of their proprieta=
ry VBIOS.
> > > > > >=20
> > > > > Yes, I think it fits, the OF graph is only how vs_bridge.c
> > > > > discovers its next bridge.
> > > > > On the PCI device the topology is fixed, so the PCI front end can
> > > > > hand
> > > > > vs_bridge_init() the downstream bridge directly.
> > > > > Our case is simpler than the drm/loongson one you describe: there
> > > > > is no external I2C transmitter to discover, the firmware behind
> > > > > the mailbox is the only "bridge", so no VBIOS or I2C enumeration
> > > > > is needed.
> > > >=20
> > > > BTW I wonder how the "virtual connector" thing coexist with a real
> > > > display connector.
> > > >=20
> > > They do not coexist, the "virtual" connector is a proxy for the real =
one.
> > > The DC8000 output goes to dp/vga on the BMC side, and the BMC firmwar=
e
> > > owns that transmitter and its DDC bus. The host only sees the result
> > > through the mailbox: sink present/absent, the EDID the firmware read,
> > > and a hotplug interrupt. The host never programs the transmitter itse=
lf.
> > >=20
> > > > What output interface is configured by this driver? DPI/DP (DP is a
> > > > bus type called by Verisilicon, not related to DisplayPort) or a wr=
iteback to
> > memory?
> > > >=20
> > > It's dp, dc support writeback but we didn't use it
> > >=20
> > > > The VCE thing looks quite confusing, it seems to be only sending th=
e
> > > > main plane instead of fully composited display content (with
> > > > multiple planes)? Have you checked that hardware overlay / cursor i=
s
> > working with it?
> > > >=20
> > > You read is correctly. our vce support capture mode and fetch
> > > mode=EF=BC=8Ccapture mode support the fully composited display conten=
t, not
> > > include cursor, but fetch mode only support the primary plane frame b=
uffer,
> > this is a limitation of our vce.
> > > The cursor info will be send by ethernet to host client,this is vce
> > > func
> >=20
> > How about overlay planes? Although the mainline drm/verisilicon current=
ly
> > doesn't support overlay planes, I think this needs to be considered and=
 at least
> > leave a note to prevent registering overlay planes when they're added.
> >=20
> Agreed, We once tried to test overlay =EF=BC=8Calso noticed that mainline=
 doesn't support=20
> overlay planes=EF=BC=8C In v2 the VCE fetch path only follows the primary=
 plane, and i
> will add some comments to explain it=E3=80=82
>=20
> > In addition, I didn't see any code sending the cursor information via V=
CE, only
> > the address of the primary plane.
> >=20
> > P.S. I cannot understand how the fully composited display content WITHO=
UT the
> > cursor is acquired either.
> >=20
> My wording was misleading, sorry. under fetch mode, the kernel driver doe=
s not send any=20
> cursor information, and the VCE does not carry it either. The dc driver i=
mplements only=20
> fetch mode, which passes the address, size, stride, and format of the pri=
mary plane buffer
> to the BMC; the VCE then reads this buffer and performs encoding. The cur=
sor handling=20
> in KVM and it's follows: the remote PC reads the position of the hardware=
 cursor via KVM=20
> and sends it to the BMC over Ethernet as a separate data stream. The BMC =
then forwards=20
> the cursor information to the host, which synchronizes the cursor informa=
tion in KVM. Therefore,=20
> in fetch mode, the contents of the cursor plane are not part of the fetch=
ed image.
>=20
> The capture mode I mentioned is another type of VCE input. It samples the=
=20
> pixel stream from the dc output to the BMC internal bus, therefore sees t=
he blended=20
> output of the dc that composites the video layer and the cursor layer. Th=
e kernel=20
> driver does not need to perform any operations in this mode, so it is not=
 covered in this series.

So why is fetch mode implemented here? All advanced features of the DC
would be lost in this mode, and need to be masked off by the kernel in such
case.

Is there any advantage of fetch mode over capture mode?

Thanks,
Icenowy

> > >=20
> > > > In addition, I wonder whether the connector should be advertised as
> > > > a DisplayPort one instead of a Virtual one. On my PC with AST2500,
> > > > the display connector is advertised as a VGA one (even when I didn'=
t
> > > > plug in any VGA cable because I added an extra graphics card for de=
sktop
> > usage).
> > > >=20
> > > Agreed. We can advertised it as a DisplayPort. But we have vga and dp
> > > So I used to think that virtual was more appropriate choice.
> >=20
> > Is there any call that could decide which physical encoder is enabled? =
If there's
> > one, exposing the real connector type could be better.
> >=20
> Yes, I found a way to distinguish based on the reported status . I=E2=80=
=99ve been verifying=20
> that it works during this period, and I=E2=80=99ll update this logic in t=
he next version.
> > > > >=20
> > > > > > However, even in a worst situation, it would be just a new
> > > > > > vs_bridge.c variant combining the output programming logic of
> > > > > > the DC and on-chip display bridges into one source file.
> > > > > >=20
> > > > > > > a
> > > > > > > different plane set with scaling, blending, gamma and de-gamm=
a.
> > > > > > > Keep
> > > > > > > the two front ends separate: the SoC platform driver stays
> > > > > > > where it is and the PCIe driver goes into a new pci
> > > > > > > sub-directory. Each is selectable through its own Kconfig
> > > > > > > symbol, so a kernel can be built for either or both platforms=
,
> > > > > > > and the two drivers do not share any global symbol so they ca=
n also
> > both be built in.
> > > > > > >=20
> > > > > > > Signed-off-by: Shanlong Li <shanlong.li@starfivetech.com>
> > > > > > > ---
> > > > > > > =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |
> >  7 +
> > > > > > > =C2=A0drivers/gpu/drm/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 1 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/Kconfig=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 2 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/Makefile=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 2 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/Kconfig=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 30 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/Makefile=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 6 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_crtc.c=C2=A0=C2=A0=
=C2=A0 |=C2=A0 393 +++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_crtc.h=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0 65 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_dc.c=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 895
> > > > > > > +++++++++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_dc.h=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 138 ++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_dc_hw.c=C2=A0=C2=A0 =
| 1502
> > > > > > > ++++++++++++++++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_dc_hw.h=C2=A0=C2=A0 =
|=C2=A0 426 +++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_drv.c=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 264 +++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_drv.h=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0=C2=A0 79 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_plane.c=C2=A0=C2=A0 =
|=C2=A0 379 +++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_plane.h=C2=A0=C2=A0 =
|=C2=A0=C2=A0 62 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_type.h=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0 70 +
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_virtual.c |=C2=A0 53=
1 +++++++
> > > > > > > =C2=A0drivers/gpu/drm/verisilicon/pci/vs_virtual.h |=C2=A0=C2=
=A0 47 +
> > > > > > > =C2=A019 files changed, 4899 insertions(+)
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/Kcon=
fig
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/Make=
file
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_c=
rtc.c
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_c=
rtc.h
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
c.c
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
c.h
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
c_hw.c
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
c_hw.h
> > > > > >=20
> > > > > > Anyway, it looks that you're just adding a dedicated driver
> > > > > > without reusing the current code, and your driver even contains
> > > > > > the badly written, magic number flooded code from Verisilicon.
> > > > > Yes, it derived from the vendor code, May I ask which specific
> > > > > "magic number" are, Is it something like the " horKernel[]" ?
> > > >=20
> > > > Nearly every register field isn't documented in the vendor code.
> > > > Things like horKernel isn't so bad, but the register fields are bad=
.
> > > >=20
> > > > And even if this copy of code is properly written, it's still code
> > > > duplication unwanted by the mainline Linux.
> > > >=20
> > > Understood. So now, should I make the modifications based on the
> > > current version I have submitted, or should I modify it based on the =
dc8000
> > driver version provided by Joey Lu?
> >=20
> > Based on the Joey Lu patchset; although it might need some rebase.
> >=20
> > Thanks,
> > Icenowy
> >=20
> > >=20
> > > > Thanks,
> > > > Icenowy
> > > >=20
> > > > > I will make adjustments based on joye hu's revisions.=C2=A0 Maybe=
 Try
> > > > > to provide an explanation, Or drop it
> > > > > >=20
> > > > > > Don't forget that your former workmate, Keith Zhao, worked for
> > > > > > months on this bad driver and still failed to get it upstreamed=
.
> > > > > >=20
> > > > > > NAK on this.
> > > > > >=20
> > > > > > Thanks,
> > > > > > Icenowy
> > > > > >=20
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
rv.c
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_d=
rv.h
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_p=
lane.c
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_p=
lane.h
> > > > > > > =C2=A0create mode 100644 drivers/gpu/drm/verisilicon/pci/vs_t=
ype.h
> > > > > > > =C2=A0create mode 100644
> > > > > > > drivers/gpu/drm/verisilicon/pci/vs_virtual.c
> > > > > > > =C2=A0create mode 100644
> > > > > > > drivers/gpu/drm/verisilicon/pci/vs_virtual.h
> > > > >=20
> > > > > Thanks,
> > > > > Shanlong.li
>=20
>=20
> Thanks,
> Shanlong.li

