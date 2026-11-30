Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FDC606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=CAoVBTLQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JHXZDX44
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50F2810ED90;
	Mon, 30 Nov 2026 08:39:19 +0000 (UTC)
X-Greylist: delayed 498 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 08:39:07 UTC
Received: from flow-b4-smtp.messagingengine.com
 (flow-b4-smtp.messagingengine.com [202.12.124.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BF6E10ED8A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:39:07 +0000 (UTC)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailflow.stl.internal (Postfix) with ESMTP id 26C9F130345E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:30:48 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
 by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 03:30:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796027444;
 x=1796031044; bh=RjyHCO2El1itYeCJMqmLvHDBVCmtqaES/jzDDf+y0YA=; b=
 CAoVBTLQOLSKYPiSWz7p7lxwL19Gg1Nkw5NazcZ2WV/6fqNSLiGMdiK7o66zpK//
 WoiDxpyEDzgBCtrFqvejZW+S2xqX6RZmTCL1pheN7WXQxfGNS2/bUKuwzJeCn3hR
 U/agGl2YLNj50JShO61+fuvoLg9f/Sqm7E+y+kTFpg5Jh0F7bVzZ4WDrNpZ3tH52
 yza92LGCxbzwOwAkOBHIX5OUZNpz1ZC20UPfYQ+8Bk+l08k0rk10zHLP4BdeCnmF
 UHbwhjR015dNLcXXWAhTQ03jriJ0DHbXq6gDWVur8DkpuGbmUyqoj6ezibbNiDgM
 wlogV91wVCZySIyuM1KBfQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796027444; x=
 1796031044; bh=RjyHCO2El1itYeCJMqmLvHDBVCmtqaES/jzDDf+y0YA=; b=J
 HXZDX44edRaOH5vqfSuRvcBlvVIrC/put5QOoA642ygZtH4dN2u9V5j90S651iyS
 H5OQg3AbrCJHXEhUBR5GQ61Dt0Nl2NoKS6bpleamoOdng2xgXb0MvAyTDVy7DeaH
 yD0ODRU0wiDPINroyTCj3h0o3nyLoUHfgP6didfF/Lz/cPtNNtVvTjdPSguj/o4W
 9lupOGD8T/h1RWvDElHKPCxkxej2RPkKJ/Mt2pNtc+t8tWXP6WyZpWp8vfc/YmKd
 ACfQ8H3H5GTw/n0i9eqr/XLCOMcPGukVy5C+p1XAEsSv3hNmeh4sQzTNgKe1gtXv
 xZtTrCYrublv6g2EfR4SQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796027444; d=glider.be;
 mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm1:rsa-sha256:JkFts+dhip7J/MuU/vnZuh8UJWJXbRRNlPDEvUG8aY8uYTn
 T/MNPRX/0himKOB0fFWDscl/bzPUmS2jYe4MidimdRN3s5K4uxTPrMCDEii+z21K
 Y9JIWMsPekU6yJn7EXTx2hNWUMId29aZa2+UMzAnN+y/xZQG9g7UpImXTT2G4otv
 Uvygi5pdPInsAdUouEWTMLkPFySNrvq6pMnQSDIkYxJfVCYY611/q0PbjPxZ6vOf
 WybySMcpmAR89hIEes0CvqD13WayNge5A251WQllz/LGIQ0jczqcArhH0oxA5O/p
 JkxQVyTMnRDPFKt3BbpIIyKCqcWXg8Ps8R8+aZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:dYldg92fpcxgMvl1Moc/MKcrkwNI2RlP+96wFd+taIs=:5183Lid5tnMk0E/GwJyKWLoghysMtp5pG11My57yZ/g=;
X-ME-Sender: <xms:LzQNa7eKQLBs1_fgqtciyOoKhLjt1tK9y8y1FQEIeprm7D7NDpUyiw>
 <xme:LzQNa8BNXnZhtRn4GOyjIWrcJFwpYD2-JnRKuM2a8C6zHF0EKcblTN9KCTBNkLxR8
 VzBHjlDrnGTbDOf9EFlq1lp6mT0vDduHSOq-UDZS1al3oe2DMHcRA>
X-ME-Proxy-Cause: dmFkZTEqRdXd8aD+5b7mHcf1HigHfUr8wF2TNojft4XNwkKyXJ+Pk6nuFDrTeMT6M6jT0a
 xuZatQip9Eia8GurEJbFoDIT86Jq8D3aYm5jsHX49kBsqlPc/e1PSlReaDxWedP6/SSIls
 JB8HE/8dOnUomZDn/5gfP2RpqVFGNcTSKdbO2VldsdIHixP32xV8GKK7xibko6i/3/40tZ
 iGi3CFuxbh0dxaDH0M0pqbB50/Jtf9doFVAHf5iZ3QZ8C6FHIdBQG6uwAxfi1SDmsMXQ0z
 kxuLBI3VVt0FxfSDFI0LCF1J0drGtT3KxMtWv8kppweJoVZtgi1OtPQPTChZKVxLfOM2hy
 ezWMZNrXvgNChSO6GdIs+GnYLdDo3kueUREXnfLTTIBZCMmFsYUzyDuQ9CLH8UvOfYgtAR
 p3el2qApWjD+cDORInS5N3eGfSP86TpP7CMQnRWGS/Na0iswzdHhzkPpZ7tnceUU1qe+LL
 B0IE3nKZ4qvC9oNnIoM3U56H3uINvpMVHbIdDlqRFgSD02PG8C6ILoLLtN8ZFTXqTyvjHv
 dAyVWNUjuL4L85gi7MJ+TiptegAnVZSlet3kqaxEe25v7f7L+iYk5zqdUzNBThmLmNkSsg
 3FAjeZ/YbJV3190wnmeiWsWTK7KxJNUm6znRJ6sdBu5TBhD9EVIDEk1Udb0g
X-ME-Proxy: <xmx:MTQNa1JyaFKQfHQqT_Y0_Jre79abfqMe2AKZC0l1dG2KK9WPjpiEcA>
 <xmx:MTQNa_bePs-14TRkS9N_hk5K_yWXjqJJbcvR8SdN9BCwsI8Z0sXaCQ>
 <xmx:MTQNa3A2LJAh2lpus9vf9x42RNbsgK1gkPAJcOHsKJynFPKn5x5sTg>
 <xmx:MTQNa5ag4GEeSwWrq6XIhYXj6tfCV4Tpcu23tEm9JaIjhMqS0hOQNw>
 <xmx:NDQNa-qda2QrZmvxtJR4iiUf6RYhGGTY_HwxNYd75nwDJ7AEdmZMWENn>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id 776CFF8009C; Mon, 30 Nov 2026 03:30:39 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AHzp_ovgKdEg
Date: Mon, 30 Nov 2026 09:30:19 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>,
 "Bui Duc Phuc" <phucduc.bui@gmail.com>
Cc: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Simona Vetter" <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <abd85121-a4bc-4180-a9c4-fcd9ed0a8b3a@app.fastmail.com>
In-Reply-To: <20261130063940.GC24781@killaraus.ideasonboard.com>
References: <20260707093004.987846-1-phucduc.bui@gmail.com>
 <avRbEGoPh3bqR93f@ninjato>
 <CAABR9nFt8LDyupBiri3PxDTERAQM0qs+cRcM41TRo1gQVAu+fg@mail.gmail.com>
 <20261130063940.GC24781@killaraus.ideasonboard.com>
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Laurent,

On Mon, Nov 30, 2026, at 07:39, Laurent Pinchart wrote:
> On Sat, Nov 28, 2026 at 10:27:05AM +0700, Bui Duc Phuc wrote:
>> On Wed, Nov 11, 2026 at 7:09=E2=80=AFPM Wolfram Sang wrote:
>> > On Tue, Jul 07, 2026 at 04:30:04PM +0700, phucduc.bui@gmail.com wro=
te:
>> > > From: bui duc phuc <phucduc.bui@gmail.com>
>> > >
>> > > The LCDC on R8A7740 may show a completely white screen after resu=
ming
>> > > from suspend (s2idle or s2ram).
>> > >
>> > > After resume, both Set A and Set B registers are reset to 0. As t=
he
>> > > Frame End interrupt is not generated while the controller is stop=
ped
>> > > (DO=3D0), the hardware register switching mechanism is not trigge=
red.
>> > > Consequently, Set A remains at 0x00000000 even though a valid Sta=
rt
>> > > Address is written to Set B, resulting in a white screen.
>> > >
>> > > This is a timing-dependent race condition. In some configurations,
>> > > debug options slow down the resume path enough for a Frame End
>> > > interrupt to occur, which can mask the issue.
>> > >
>> > > Fix this by priming both register sets with the Start Address whi=
le the
>> > > controller is stopped, ensuring a valid base address is available
>> > > immediately after resume.
>> > >
>> > > Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> > > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> > > Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
>> > > ---
>> > >
>> > > Note:
>> > > It was originally posted in March and has already received both
>> > > Reviewed-by and Tested-by tags. I'm resending it to bring it back
>> > > to attention in case it was overlooked.
>> > >
>> > > Changes in v4:
>> > >  - No functional changes.
>> > >  - Resend.
>> >
>> > Still not upstream? Who is the person to pick this up? This is a
>> > valuable fix we surely want to have.
>>=20
>> This issue had been around for over 10 years, and it took me two
>> weeks to track it down and fix it. It's also been about eight months
>> since I sent the v1 patch in March.
>> Hopefully, the relevant maintainer will consider picking it up.
>
> Geert, I've assumed you would push the patch, was that an incorrect
> assumption ?

Yes it was, I don't have DRM git write access (and don't envy that).

> I've just noticed I'm still listed as maintainer for the shmobile-lcdc
> driver. As I haven't worked on it for a long while (and I'm not even
> sure if I have functional hardware to test it), I'd like to retire and
> leave you as sole maintainer. Would that be OK ?

That would be fine for me. Thanks!

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
