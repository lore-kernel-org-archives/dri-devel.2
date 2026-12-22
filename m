Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842D6606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bNbqAR4V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC07D10EA27;
	Tue, 22 Dec 2026 16:58:50 +0000 (UTC)
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B879E10EA27
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:58:44 +0000 (UTC)
Received: from francesco-nb (93-38-200-180.ip72.fastwebnet.it [93.38.200.180])
 by mail11.truemail.it (Postfix) with ESMTPA id 2B71A1F93B;
 Tue, 22 Dec 2026 17:58:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1797958722;
 bh=M1QTcDa+Oi8abCV6E+0OqxMj7FhemEQyPD1HJVBf1Ys=; h=From:To:Subject;
 b=bNbqAR4VChTuA18/4OOvcjK1G5pQ3Va2otrTkg8HsClz53Geluv6se3iBqTinbgmM
 mLr2YotIn1LmQFnqruTxvir2LjZz0sm1sv1A99p80b6cf8Kx5ubANQi44lGMhJF747
 dbrm40JxvnBlYypDfdSXfpBthhZi7MRznP5MPrM2rAr8tGGUyrbyZ2WfRAY6nKa6q1
 w0sILVuE47Szdq/mGPEBVZE0jwEUb8o/kTrhVvYaa8v00eFN9CtzGboshUI9jOH9Yl
 H4ZhpH3ZUOxDob9S9/QVcMhr8lXpladlICKCMlWeQYH41uqKKTWYYPkJeDcEDU8TQO
 wFsVbKCkO1N1g==
Date: Tue, 22 Dec 2026 17:58:36 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, Max <max.oss.09@gmail.com>,
 Adrien Grassein <adrien.grassein@gmail.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/bridge: lontium-lt8912b: Do not generate HFP
Message-ID: <20261222165836.GA411432@francesco-nb>
References: <20250728150059.2642055-1-max.oss.09@gmail.com>
 <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
 <6f97318b1584081ba6fb6da2d98314ecf2706299.camel@gmail.com>
 <b1d2964f-9fff-4a83-ba7f-43a75b23d294@ideasonboard.com>
 <20261221164335.GA262087@francesco-nb>
 <14ae8240-f914-477f-9f87-ff54d22a4ee2@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <14ae8240-f914-477f-9f87-ff54d22a4ee2@ideasonboard.com>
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

Hello Tomi,

On Tue, Dec 22, 2026 at 11:30:33AM +0200, Tomi Valkeinen wrote:
> On 21/12/2026 18:43, Francesco Dolcini wrote:
> > On Thu, Dec 17, 2026 at 02:42:33PM +0200, Tomi Valkeinen wrote:
> > > On 17/12/2026 14:26, Max wrote:
> > > > Am Donnerstag, dem 17.12.2026 um 12:43 +0200 schrieb Tomi Valkeinen:
> > > > > Hi,
> > > > > 
> > > > > On 28/07/2025 18:00, max.oss.09@gmail.com wrote:
> > > > > > From: Max Krummenacher <max.krummenacher@toradex.com>
> > > > > > 
> > > > > > The datasheet of lontium-lt8912b doesn't require blanking during
> > > > > > the HFP period. Thus use LP during HFP.
> > > > > > 
> > > > > > Tested with a samsung-dsim (i.MX8 MM) and a tc358768 DPI to DSI bridge
> > > > > > as the DSI host.
> > > > > 
> > > > > I'm a bit curious about this change. I started looking at this, as it
> > > > > broke output with Renesas' DSI (rcar-dsi).
> > > > > 
> > > > > Studying the issue with a DSI analyzer showed me one issue with
> > > > > rcar-dsi: it didn't support MIPI_DSI_MODE_NO_EOT_PACKET, and always sent
> > > > > EoTp. lt8912b doesn't like EoTps, but looks like it didn't bother it
> > > > > when the EoTps are only in the vertical blanking. But when HFP was
> > > > > changed to LP blanking, we get EoTps after every line, and that wasn't
> > > > > ok with lt8912b.
> > > > > 
> > > > > Adding EoTp support to rcar-dsi helped there. However, I still see blank
> > > > > screens with certain modes, and I can't see what's wrong with the DSI
> > > > > transmission. So a few questions:
> > > > > 
> > > > > Where does the lt8912b datasheet say it supports LP-11 for horizontal
> > > > > blanking?
> > 
> > The datasheet says nothing specific on this regard, neither that is
> > supported, nor that is not supported. We know as a matter of facts it
> > supports it and the datasheet does not contradict this fact.
> 
> Everything that's not forbidden is allowed? ;)
> 
> Yes, it works. I was just hoping that there was some text in the datasheet I
> hadn't noticed which would explain in more detail what lt8912b accepts and
> what not.

Nothing more, at least, I could not find anything.

> 
> > > > > And last, why was this change made? I feel using LP-11 blanking in
> > > > > horizontal blanking is a bit tricky with DSI. It requires quite exact
> > > > > timing calculations, involving analog HS-LP-HS times that are not at all
> > > > > obvious on most platforms. Does it really help with saving power? How much?
> > > > 
> > > > In the samsung-dsim case at least some modes didn't produce a
> > > > useful picture. IIRC the monitor showed output like it wasn't
> > > > able to sync.
> > > 
> > > Do you mean that without this change, some modes didn't work, but with the
> > > change all modes (from your monitor) worked?
> > > 
> > > > It for sure wasn't about saving power. I didn't do any measurements.
> > > 
> > > Alright.
> > > 
> > > Based on that, I'd almost lean towards reverting this change. lt8912b works
> > > fine with horizontal blanking packets. LP-11 blanking brings additional
> > > restrictions, not handled by rcar-dsi and, afaics (I haven't tested),
> > > samsung-dsim.
> > > 
> > > The behavior you saw suggests to me that there's an issue with samsung-dsim,
> > > and, somehow, using LP-11 for HFP helped with this particular encoder. This
> > > is just a guess, of course.
> > > 
> > > That said, the change is not wrong as such: lt8912b does support LP-11
> > > horizontal blanking, and possibly all the modes would work fine on rcar-dsi
> > > if the driver fell back to blanking packets when HFP gets small enough (but,
> > > I think, samsung-dsim would break if not improved similarly).
> > > 
> > > But my feeling is that LP-11 blanking in general is just more risky (wrt.
> > > drivers supporting it correctly) than blanking packets, and its only point
> > > is to save power.
> > 
> > I have not a hard reason to push back on reverting this change, but I
> > think we should not trade a regression for another one, no matter when
> > this is coming from. I'd like to do some test to verify if the issue is
> > still there or not. I should be able to find a little time this week
> > before leaving for vacations.
> > 
> > If we revert it I would not backport it to stable.
> 
> Right, I don't want to break samsung-dsim, so plain revert is not a good
> idea. It's just that the patch is not quite right considering the premise
> either...

Yes, I see your point here.

> If this is a WA for samsung-dsim, to "fix" blanking packets, then the actual
> bug is still unfixed and samsung-dsim would not work on other peripherals
> that use blanking packets.
> 
> If samsung-dsim doesn't have any limits wrt. to LP-11 blanking, then shorter
> blanking periods will cause failures. So, if the blanking packets would work
> on samsung-dsim, this patch makes things worse for samsung-dsim too.
> 
> More generally, I think using LP-11 for blanking in panel drivers sounds
> fine and safe, as the timings are fixed, and for a DSI panel we can assume
> the blanking periods are long enough to allow LP-11. But for a DSI->HDMI the
> timings are not DSI-friendly. Using LP-11 blanking in lt8912b means that
> many standard video modes will require proper limits and fallbacks to
> blanking packets in the DSI TX driver. And that seems to be missing, at
> least in some.
> 
> Thus my opinion is that we should stick to blanking packets for DSI
> peripherals that need to accept various videomodes.

I am no DSI expert, I trust your judgement here. Here some data from my
testing.

Verdin iMX8M Mini (i.MX8MM samsung-dsim) + lt8912b + DELL P2419H monitor,
with plain v7.4 and with v7.4 + the revert of 9a56caf49525 ("drm/bridge:
lontium-lt8912b: Do not generate HFP").

Each mode was set with kmstest ;-)

  kmstest -c HDMI-A-1 -r 1280x720@60 -T smpte
  kmstest -c HDMI-A-1 --dmt -r 1280x1024@75 -T smpte
  kmstest -c HDMI-A-1 --cvt=v1 -r 1680x1050@60 -T smpte
  kmstest -c HDMI-A-1 --cvt=v2 -r 1920x1080@60 -T smpte
  kmstest -c HDMI-A-1 -r 148500000,1920/8/44/228/1,1080/4/5/36/1 -T smpte

/sys/class/drm/card1-HDMI-A-1/edid:
00 FF FF FF FF FF FF 00 10 AC DA D0 42 38 4A 33
13 1E 01 03 80 35 1E 78 EA 05 65 A7 56 52 9C 27
0F 50 54 A5 4B 00 71 4F 81 80 A9 C0 D1 C0 01 01
01 01 01 01 01 01 02 3A 80 18 71 38 2D 40 58 2C
45 00 0F 28 21 00 00 1E 00 00 00 FF 00 31 48 4E
4D 50 33 33 0A 20 20 20 20 20 00 00 00 FC 00 44
45 4C 4C 20 50 32 34 31 39 48 0A 20 00 00 00 FD
00 38 4C 1E 53 11 00 0A 20 20 20 20 20 20 01 24
02 03 17 B1 4C 90 05 04 03 02 07 16 01 14 1F 12
13 65 03 0C 00 10 00 02 3A 80 18 71 38 2D 40 58
2C 45 00 0F 28 21 00 00 1E 01 1D 80 18 71 1C 16
20 58 2C 25 00 0F 28 21 00 00 9E 01 1D 00 72 51
D0 1E 20 6E 28 55 00 0F 28 21 00 00 1E 8C 0A D0
8A 20 E0 2D 10 10 3E 96 00 0F 28 21 00 00 18 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 3D

mode                     HFP    in EDID  v7.4    v7.4 + revert
1280x720@60              110px  yes      ok      ok
1920x1080@60              88px  yes      ok      ok
1280x1024@60.02           48px  yes      ok      ok
1280x1024@75.02           16px  yes      ok      ok
1024x768@60               24px  yes      ok      ok
1680x1050@59.88 (CVT-RB)  48px  no       blinks  blinks
1920x1080@60 (CVT-RBv2)    8px  no       ok      black
1280x720@60 (CVT-RBv2)     8px  no       ok      black
1080p60, HFP 8px           8px  no       ok      black
1080p60, HFP 4px           4px  no       ok      black

The last two are 1920x1080@60 with pixels moved from HFP to HBP.

All the modes from the EDID work in the same way, with and without the
revert.

With the revert, every mode with an HFP of 8 pixels or less is broken,
the CVT-RBv2 ones included.

> > > And that said, if rcar-dsi doesn't support the LP-11 blanking limits
> > > correctly, maybe it should just ignore MIPI_DSI_MODE_VIDEO_NO_HFP (and the
> > 
> > In general, this to me looks like a reasonable approach. The tc358768
> > does just the opposite, because of similar HW constraints, and always
> > goes to LP.
> 
> Hmm, what do you mean "because of similar HW constraints"? I don't quite
> remember the history of tc358768, but I think it uses LP-11 for blanking as
> that's what Toshiba docs give us. With a quick look I couldn't even find a
> way to turn off the LP-11 blanking, even if the doc hints that it would be
> possible. And looking at the code, I see I had trouble getting the
> horizontal LP-11 to work. It tries to cope with the issue by changing the
> timings, which is not so nice.

Yes, exactly. It uses LP-11 no matter what the downstream bridge ask
for, because this is the only option.

Francesco
