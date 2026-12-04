Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4533D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRp44DYL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2CA6112FE3;
	Fri,  4 Dec 2026 15:29:00 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5427F113018
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:28:54 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso5237475e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 07:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796398133; x=1797002933; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QNEsynuQDH04POZfVU7tNMhcRptx91w/Oak8ouJcOVU=;
 b=zRp44DYLgIkk5fNLgB5yaq3qAAvo8dU2JVllwKk7PMMjvptAUJ1XHplzq5Xamp/6Qj
 NjN4SEfhVbVETGP6svxxo26Vk1f6v2FfcZ02i/IdAMwcaN76yMPKRorhQsBUyXkkYYQF
 wN/qa1112mb9AxLITMIVbkY0Bz2vOVR/oN9YJEzLX5eFADEZgRY75odBlWV22xlsc6Kh
 +T7BCUXZjYh8djVd1hcAAL7iwpRUpVRSW17qjsQoXPdYBFJWXRFhnwpBghYYKutCV6vA
 0VBIqVjx048ViqPaW7sKmwyOTeBscykgF1Mza+3GP6n2Vq2lEgvBUuJjz2Cj6DsfPyDP
 D47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398133; x=1797002933;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QNEsynuQDH04POZfVU7tNMhcRptx91w/Oak8ouJcOVU=;
 b=oafQha8ToPJmRWZENnDZiVTyatkZF/OGL8aTDNrhF0h3PzXeBjeSeEiLCAxxzC3T7G
 zJdzT5Bt18k3AVkptYqGkQCbwx2lVe/tWoPnjw33X6HiO015Tu66+QVIpUQgWGLaaNxa
 uCWuDjgQkM2yeyIRgu2eN9Pd7Ex5D3wW1AKl02bdHMHkvCORvZqfEiGFgUud/yFzdUUG
 q0f7lGoHMr1zzpl11jdnJflCR8YaF3GfAZEC+GkMZ8B9KzTl3VW+FRNp/z08x4s3diqS
 UgCCeIHLL4wj5QRzhFwmZzmEFFPBotZs2APywkbKUd4sFEiFwtHe6qTHQMNFf/vUgbxb
 KqpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE1eDmDdchKR1imVmoZ4//VitZvtiwWG/i0Za/DobbT4k0mxPIZvv0zYDPikOZFhZ4cox/r/K2i0yI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z883gIML3ZSHo3GkoMRycAKEbh6x5CG0vFytDt7Xx6mlvIQ1vSS
 GmaJaoTaAxNG/Lctz+wzM58dedCbB7mtZD8mg1ame6RSU1XzXElXCekD
X-Gm-Gg: AZFdTZc/ChSXD/MDts6RpgozIAeF6QARFRPxzur4qHKxmIvL9r3AoLTj/3GcvjgR53N
 FKeHlbgqw91Iv+nFEIFV+g/Ts2ud/AGSr1porZ1SO3t3EuzIeZD2DhzVW2g/pulGItfo58e1dgR
 0A8wt1MkobQSjGk8lKSHa197NeYmdX5AmNVLH6mYXM3/Xo1BW3E4NhkEvLUq32zEOINboR+j5mx
 kobm/Wfx/Asi/rM2761xslIDLsKSdKUOcg+d776ywNiRDg3wG3i0Oi3SNQXP4k4xeyPclPCQsxc
 EyoCRt3n49GreC7oUeHtEFlPE0fe13jqb0fOfO3GN4FeO0a3ziujE570hXds/tkYBPF/V+M1ttH
 9bAtX47zyCTwyvNu97NeQzlr9pkF+n7pXwGENGtlZq4VhOA5k+xqgMri3+Dl3upIoDGNfOp7Ic3
 hKOrDoTaA8HF2kfXQKPingpUy9zPYfUHLjZj/HgPnZQbqMxOKzm8pKWzPylUI9LBJ26DlgP7J9x
 UO/FSb8pyDZ9W7SFGab+zmO4hkQ5umb0HCZAMzQO/x79wHql6ZjEZ86BT0PP67MeghXeqfS4wrj
 xxIVhQ7EdoWsfrEY1UR9BLd7f66AXWnd0VFBZLatL3uz+hY4AARWL+IwQaYmeeOBMut7UvHKPt2
 sHNpCC2O5fTkEQc+4Cliy0aZ/pWc=
X-Received: by 2002:a05:600c:4f4d:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bbeb8f5d66mr56907225e9.31.1796398132538; 
 Fri, 04 Dec 2026 07:28:52 -0800 (PST)
Received: from ernest.hoecke-nb
 (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm5663010f8f.54.2026.12.04.07.28.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 07:28:52 -0800 (PST)
Date: Fri, 4 Dec 2026 16:28:51 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: Andrej Picej <andrej.picej@norik.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Francesco Dolcini <francesco@dolcini.it>, regressions@lists.linux.dev,
 tessolveupstream@gmail.com, 
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, 
 simona@ffwll.ch, marex@denx.de, valentin@compulab.co.il, 
 philippe.schenker@toradex.com, alexander.stein@ew.tq-group.com,
 dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Teresa Remmet <t.remmet@phytec.de>,
 upstream@lists.phytec.de
Subject: Re: [PATCH v3 1/1] drm: bridge: ti-sn65dsi83: Fix DSI mode flags for
 stable LVDS output
Message-ID: <3upzghkw3iuxw4xxwdhoiwrb4kzcrtsoneqv5o52stl6u6nwfz@y5ozjdsjskh3>
References: <DMTXMG427D7Z.MVUAQQE9B08W@bootlin.com>
 <20261127124012.3664549-1-andrej.picej@norik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127124012.3664549-1-andrej.picej@norik.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:40:12PM +0100, Andrej Picej wrote:
> Hello Luca, Francesco, Ernest,
> 
> On Fri Nov 13, 2026 at 9:15 AM CET, Luca Ceresoli wrote:
> > I hoped to get better info from Ernest. The commit looks correct so chances
> > are that regression is caused but other bugs (incorrect timings, inaccurate
> > clocks, etc).
> 
> I see the same regression on another board, the PHYTEC phyBOARD-Polis
> i.MX8MM with the PEB-AV-10 adapter. This board also had a clock problem,
> but with that fixed, the display is clean without
> 4af021a97773 and glitches constantly with it. Details below, following
> your list.
> 
> > * accurate description of what hardware breaks, with pipeline components
> 
> i.MX8MM LCDIF (mxsfb) -> samsung-dsim (4 lanes, video burst mode) ->
> SN65DSI83 (single-link LVDS, LVDS clock taken from the DSI clock) ->
> EDT ETML1010G3DRA panel, DT overlay
> imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtso.
> 
> > * panel timings (or, better, panel datasheet URL with that info)
> 
> panel-simple edt_etml1010g3dra, typical values: 72.4 MHz, 1280x800,
> hfp 72, hbp 86, hsync 2, vfp 15, vbp 21, vsync 2.
> 
> > * exact kernel version (upstream kernel tag or SHA-1)
> 
> v7.4-rc2 (9d66f26fefac), and Frank Li's imx/fixes (acba37c2e2df, based
> on v7.4-rc1).
> 
> > * clocks used and measured on the lines
> 
> Clocks read from the registers, not measured on the lines:
> - LCDIF pixel clock: 72.375 MHz (video_pll1 144.75 MHz / 2, set by the
>   DT fix [1])
> - DSI: 434.4 Mbit/s per lane (samsung,burst-clock-frequency = <434400000>,
>   DSIM PLLCTRL 0x0155541F), so the SN65DSI83 runs its LVDS clock at
>   434.4 / 2 / 3 = 72.4 MHz
> 
> Without [1], the pixel clock is exactly 72.4 MHz, and the panel shows
> line glitches even with 4af021a97773 reverted (about 12 per minute).
> That is a separate, older problem of this board, which [1] fixes.
> 
> > * difference observed before/after the patch on the cables and in software
> 
>                          4af021a97773 applied   reverted
>   without [1]            constant glitches      ~12 glitches/min
>   with [1]               constant glitches      clean (50 display starts)
> 
> The glitch is a missing line for one frame. The SN65DSI83 does not
> report an error (register 0xE5 stays 0). In software, 4af021a97773
> changes the DSI mode flags from 0x2e3 to 0x283, and DSIM_CONFIG from
> 0x1670707F to 0x1610707F, so the HFP and HBP blanking packets are
> sent.
> 
> > * any other detail of your investigation
> 
> I think, but I'm not sure, that the HFP/HBP packets don't fit into the
> line time, because the DSI link runs at exactly 72.4 MHz * 24 / 4 =
> 434.4 Mbit/s per lane and has no headroom. As a quick test, a 724 Mbit/s
> link with the SN65DSI83 DSI clock divider changed to 5 by hand was clean
> with 4af021a97773 applied. That can't be set up properly without the DSI
> link-rate negotiation discussed for patch 2/2.
> 
> Unlike on Ernest's board, disabling burst mode does not help here: with
> patch 2/2 applied on top (DSIM_CONFIG 0x1210707F), the SN65DSI83
> reports CHA_SYNCH_ERR (0xE5 = 0x80) and the driver resets the pipe
> about once per second.
> 
> [1] https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@norik.com/
> 
> Best regards,
> Andrej

Hi Andrej,
Hi Luca,

Thank you for your detailed report and investigation.

I finally did some more testing on my side as well, and without a revert
could not get past this issue, exept for hiding it with a longer HSYNC
period. I could of course increase HSYNC but in that case I would expect
other panels to be affected as well.

Therefore I sent a revert patch with all the details Luca asked for and
some more investigating:
https://lore.kernel.org/all/20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com/T/#u

I'm still not sure what the root cause is though.

Kind regards,
Ernest
