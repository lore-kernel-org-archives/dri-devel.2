Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C91606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnBwq5lW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79903112FAA;
	Thu, 17 Dec 2026 12:27:00 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 960B5112F99
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:26:53 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so334636f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797510412; x=1798115212; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Eg4hmTnTQue7Ol1oUKQ8spd/H1GHAwOon+2Qemr9ChU=;
 b=BnBwq5lWpOBjr9pMD72ayQEwwUHp+w65EyNSnsEh/mmh+7fz60F5qvBmRMXKmI6a0/
 qjVXdEXAhLyJpS4+rdybuG6LtupWJjsleXqwiINWRYq5uWZiL7W4jlOzWGi3/Rk5BHLZ
 SoEnyL8rvpX80fKRN/WIhWWQ5xb8rW+CHEiSZh+T2M1F3hLvXnmwZMsP61pnm5kKM0MZ
 CgIuqbHwljREV/WXE2yzQ5FBa+DaUmQ/9szsF9sXOgVgifTIEuBLDY0ZhLR9t04W+qf/
 W1FlP8LxcCEkCPsyPKaF1Lo1qxwnpomllDE98/artsNF9kPxTxfELYN4y7tb4MZneLbT
 8baA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510412; x=1798115212;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Eg4hmTnTQue7Ol1oUKQ8spd/H1GHAwOon+2Qemr9ChU=;
 b=zqH3CY+oOT376c5UDZiKhRXZzniUwj0yaum/es11o2+xGJ8mdKscz32EFMlns7GkHL
 kcmDRdWEveZ671bfxiwvSqEwk7GjK0ayAecWZwGEvhDlo5KOgdSk8k0XiClycKJEI5S/
 IKOcTxW3md6TeWlwRz+Td6DbDwwqbFyt53qcYrD7i8xkmGjweewTA6gLc/Rysb5vFMvp
 J0N9fvK+5Wc05lH9HeSC/WV6oWsOe0l229q6CK53wVS3fIk10jwC6Qg7lRoGv29CmWyN
 0cU2IAVdFKnvSVoIUE96xBoVsVn/AMA49kvA6cg0h21aMt+fpT+vyS0GbPejEYG4cKMD
 GGbw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBTDJNDlBYx3Hrg5HRxhBO4IFHjyQfYGtfhd13OvA+bhkbdWt7szhQwSgGPXqxTrr6yp47dvMLxh0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHjtYTUVzceyS40EUEt6HqSTFIrGUhKRn/CddDy1qDReryi53D
 wnRAftUEGxhdV90V2h6sCWoeY+n/+jXkjLce2vmYCSPntTJDrXdfqKEK
X-Gm-Gg: AZFdTZewoZbkMfZ8CN9lnegA6kqTqGxJW5/3nW95vsp9laTULwj7nUtAoFDYaHxZ0MB
 Y+KM24//stYs1Ff8HSXLEsvsEkQHMoyH7Gj1Ah8gvqkM0fJXeo2qgCkjp/eBF2ZN8A9t3Cp4/Zn
 gpigyVF2B7zcq9eAQlSIz4DotFrsmaZRpJWF0Wo0LTPwu2Nd3W56QG1AATd9ZhTnQ4i01KGuK2B
 z+6F7NlRyDujd5U4n7oTJr2NcwwnDrv//56a8QWah5ZYyWqrMPLaLyGTNyLfR8AG+omSv3cZaqU
 J3dOjyRJvJMatuRh0DJCTHFYOms88JYv/5+UCSxZJs/1iSY5Gh5Pj0lEl9/SYPeW7CK3X/WkGqL
 +n0/ZnTByqRZizGHj5wWMLHqU6YL1k+/lqJTUnLNdQDXLil2Aatv1FgMSBW4uNXX/kGEvKaaC6r
 qrtKoycX4RQnhdVqI0N1v2+twFc1lejcANVcp1tvOAohqoc3ZKhGRJffSfO1fEfTiOez+CYy/TX
 CMDdA67VQqLZzpK3uOIg3rJ66SocVWItxvvOffPsxjNpWH2LzAQNka3yKIem3HklZHolgZNMdry
 hgD8set4J6pUeeekACAYDevZpyfTTbsMItglcLmN5/davQYBUNb2fM5vUdlf6yJdcvMl4rL8bpX
 lGDA=
X-Received: by 2002:a5d:5e8d:0:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ec1f1aad83mr3484795f8f.43.1797510411421; 
 Thu, 17 Dec 2026 04:26:51 -0800 (PST)
Received: from [192.168.0.7] (79-35-48-195.pool.dsl-net.ch. [195.48.35.79])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm12750636f8f.40.2026.12.17.04.26.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:26:51 -0800 (PST)
Message-ID: <6f97318b1584081ba6fb6da2d98314ecf2706299.camel@gmail.com>
Subject: Re: [PATCH] drm/bridge: lontium-lt8912b: Do not generate HFP
From: Max <max.oss.09@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Francesco Dolcini
 <francesco@dolcini.it>
Cc: Adrien Grassein <adrien.grassein@gmail.com>, Andrzej Hajda	
 <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, Laurent
 Pinchart	 <Laurent.pinchart@ideasonboard.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>,  Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 13:26:50 +0100
In-Reply-To: <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
References: <20250728150059.2642055-1-max.oss.09@gmail.com>
 <5bae156e-feda-4c7e-9e6c-7b2f672b438f@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomi

As I'm retired I no longer have access to documentation
and HW. I added some notes below from memory and hope
Francesco can chime in with better information.

Am Donnerstag, dem 17.12.2026 um 12:43 +0200 schrieb Tomi Valkeinen:
> Hi,
>=20
> On 28/07/2025 18:00, max.oss.09@gmail.com wrote:
> > From: Max Krummenacher <max.krummenacher@toradex.com>
> >=20
> > The datasheet of lontium-lt8912b doesn't require blanking during
> > the HFP period. Thus use LP during HFP.
> >=20
> > Tested with a samsung-dsim (i.MX8 MM) and a tc358768 DPI to DSI bridge
> > as the DSI host.
>=20
> I'm a bit curious about this change. I started looking at this, as it=20
> broke output with Renesas' DSI (rcar-dsi).
>=20
> Studying the issue with a DSI analyzer showed me one issue with=20
> rcar-dsi: it didn't support MIPI_DSI_MODE_NO_EOT_PACKET, and always sent=
=20
> EoTp. lt8912b doesn't like EoTps, but looks like it didn't bother it=20
> when the EoTps are only in the vertical blanking. But when HFP was=20
> changed to LP blanking, we get EoTps after every line, and that wasn't=
=20
> ok with lt8912b.
>=20
> Adding EoTp support to rcar-dsi helped there. However, I still see blank=
=20
> screens with certain modes, and I can't see what's wrong with the DSI=20
> transmission. So a few questions:
>=20
> Where does the lt8912b datasheet say it supports LP-11 for horizontal=20
> blanking?
>=20
> tc358768 driver doesn't support MIPI_DSI_MODE_VIDEO_NO_HFP, so what is=
=20
> the value of testing with tc358768?

The patch addressed an issue we had with
samsung-dsim -> lt8912b -> monitor.
The other system where I had access was
RGB -> tc358768 -> lt8912b -> monitor.
So this was regression testing. It worked with and without the
patch.

>=20
> What video modes did you test? The EoTp fix on rcar helped with many=20
> modes, but I still see multiple modes failing, which get fixed if I=20
> change HFP blanking to blanking packet: 1680x1050@59.88,=20
> 1280x1024@75.02, 1280x1024@60.02.
>=20
> A quick look at samsung-dsim hints that it doesn't deal with the case=20
> where HFP size is too small for LP-11 blanking. Did you try with short=
=20
> HFPs to validate the functionality?

I only tested with modes the various monitors we use for testing
provided in their EDID.

>=20
> And last, why was this change made? I feel using LP-11 blanking in=20
> horizontal blanking is a bit tricky with DSI. It requires quite exact=20
> timing calculations, involving analog HS-LP-HS times that are not at all=
=20
> obvious on most platforms. Does it really help with saving power? How muc=
h?

In the samsung-dsim case at least some modes didn't produce a
useful picture. IIRC the monitor showed output like it wasn't
able to sync.
It for sure wasn't about saving power. I didn't do any measurements.

Regards
Max

>=20
>   Tomi
>=20
> > Signed-off-by: Max Krummenacher <max.krummenacher@toradex.com>
> >=20
> > ---
> >=20
> >   drivers/gpu/drm/bridge/lontium-lt8912b.c | 1 +
> >   1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/bridge/lontium-lt8912b.c b/drivers/gpu/drm=
/bridge/lontium-lt8912b.c
> > index 3e49d855b364..760d89493276 100644
> > --- a/drivers/gpu/drm/bridge/lontium-lt8912b.c
> > +++ b/drivers/gpu/drm/bridge/lontium-lt8912b.c
> > @@ -494,6 +494,7 @@ static int lt8912_attach_dsi(struct lt8912 *lt)
> >  =20
> >   	dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO |
> >   			  MIPI_DSI_MODE_LPM |
> > +			  MIPI_DSI_MODE_VIDEO_NO_HFP |
> >   			  MIPI_DSI_MODE_NO_EOT_PACKET;
> >  =20
> >   	ret =3D devm_mipi_dsi_attach(dev, dsi);
