Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EA8606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=W0iww+jQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00EC910E320;
	Mon, 30 Nov 2026 08:37:48 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 430B010E320
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:37:41 +0000 (UTC)
Received: from killaraus.ideasonboard.com (unknown
 [IPv6:2400:2411:160:2f00:6854:c2c9:122:442c])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id DE47DC31;
 Mon, 30 Nov 2026 09:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796027702;
 bh=ZfP+9FBBP2n8yu3euf6cBaBXG1hNaM9+fbNu4t+dVV0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=W0iww+jQae/JhUh4v1Jjaqy7rBmLYKTFaZ9s4KskYug5jwIhpqp+3qq3TKi1RKzkp
 wXaNXoL74PPZUOlHtsDLNlHxdGVtrvDgrqF0YK8hwwXUcRyn2xaMhAa+6mkJWnFnAd
 ncF/WABV/qYcF/rBs6IAiEfweYqP6x8L7U/rwFl8=
Date: Mon, 30 Nov 2026 17:37:35 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Bui Duc Phuc <phucduc.bui@gmail.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when
 LCDC is stopped
Message-ID: <20261130083735.GA57763@killaraus.ideasonboard.com>
References: <20260707093004.987846-1-phucduc.bui@gmail.com>
 <avRbEGoPh3bqR93f@ninjato>
 <CAABR9nFt8LDyupBiri3PxDTERAQM0qs+cRcM41TRo1gQVAu+fg@mail.gmail.com>
 <20261130063940.GC24781@killaraus.ideasonboard.com>
 <abd85121-a4bc-4180-a9c4-fcd9ed0a8b3a@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <abd85121-a4bc-4180-a9c4-fcd9ed0a8b3a@app.fastmail.com>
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

On Mon, Nov 30, 2026 at 09:30:19AM +0100, Geert Uytterhoeven wrote:
> On Mon, Nov 30, 2026, at 07:39, Laurent Pinchart wrote:
> > On Sat, Nov 28, 2026 at 10:27:05AM +0700, Bui Duc Phuc wrote:
> >> On Wed, Nov 11, 2026 at 7:09 PM Wolfram Sang wrote:
> >> > On Tue, Jul 07, 2026 at 04:30:04PM +0700, phucduc.bui@gmail.com wrote:
> >> > > From: bui duc phuc <phucduc.bui@gmail.com>
> >> > >
> >> > > The LCDC on R8A7740 may show a completely white screen after resuming
> >> > > from suspend (s2idle or s2ram).
> >> > >
> >> > > After resume, both Set A and Set B registers are reset to 0. As the
> >> > > Frame End interrupt is not generated while the controller is stopped
> >> > > (DO=0), the hardware register switching mechanism is not triggered.
> >> > > Consequently, Set A remains at 0x00000000 even though a valid Start
> >> > > Address is written to Set B, resulting in a white screen.
> >> > >
> >> > > This is a timing-dependent race condition. In some configurations,
> >> > > debug options slow down the resume path enough for a Frame End
> >> > > interrupt to occur, which can mask the issue.
> >> > >
> >> > > Fix this by priming both register sets with the Start Address while the
> >> > > controller is stopped, ensuring a valid base address is available
> >> > > immediately after resume.
> >> > >
> >> > > Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
> >> > > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> >> > > Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> >> > > ---
> >> > >
> >> > > Note:
> >> > > It was originally posted in March and has already received both
> >> > > Reviewed-by and Tested-by tags. I'm resending it to bring it back
> >> > > to attention in case it was overlooked.
> >> > >
> >> > > Changes in v4:
> >> > >  - No functional changes.
> >> > >  - Resend.
> >> >
> >> > Still not upstream? Who is the person to pick this up? This is a
> >> > valuable fix we surely want to have.
> >> 
> >> This issue had been around for over 10 years, and it took me two
> >> weeks to track it down and fix it. It's also been about eight months
> >> since I sent the v1 patch in March.
> >> Hopefully, the relevant maintainer will consider picking it up.
> >
> > Geert, I've assumed you would push the patch, was that an incorrect
> > assumption ?
> 
> Yes it was, I don't have DRM git write access (and don't envy that).

How do you get your other shmobile-lcdc patches merged in drm ? Through
pull requests ?

> > I've just noticed I'm still listed as maintainer for the shmobile-lcdc
> > driver. As I haven't worked on it for a long while (and I'm not even
> > sure if I have functional hardware to test it), I'd like to retire and
> > leave you as sole maintainer. Would that be OK ?
> 
> That would be fine for me. Thanks!

-- 
Regards,

Laurent Pinchart
