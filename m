Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C265606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=uB1fHEpC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9726D10E1F9;
	Mon, 21 Dec 2026 13:02:57 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EF1210E1F9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=u0vd7RIT7KzZ2tST+b0zntfAxNfTu40shEwvJAtmTIc=; t=1797858171; x=1799067771; 
 b=uB1fHEpC90cTD7JNJPKDOWyPB1WJ/dmlt94gaQaQn00f66lv4IYYXfoZ6roNpaEDHzpXQjPoUzF
 qsdCdnW7LRMUTgdFxnF6DshGIKza2V+jek8RaojBlK6q8uXWAAftPMzs1/D1Lu9Z3P9hfvYWmYIf9
 ecAmAf8RpZveFKgPG0MRdyw8su4KG/xwkjjUisqgG2r2du4tT3nzHugiFemV7dMVOiDEfk2Ww1PAV
 CzreT2Gu6Pcjoj8VLRZhgAuPtVwjCkgdiPQzHYS6613qlvsQeGTAm0HrL4dgLHhkctv7Vdy3L8p9W
 8eV3hl9uIZUkiIZjQRtBhrWTjQdzAmJmjTqw==;
Date: Mon, 21 Dec 2026 14:02:42 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Neil Armstrong
 <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261221140242.6508c9aa@kemnade.info>
In-Reply-To: <c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
 <c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 11:09:14 +0200
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:

> Hi,
> 
> On 18/12/2026 18:45, Kevin Hilman (TI) wrote:
> > drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> > but not omapdrm's global state.  Suspend's disable commit releases the
> > planes' hw overlays from the global overlay map; resume restores the
> > saved plane states, which still point at those overlays, and
> > omap_plane_atomic_check() keeps them since nothing seems to have
> > changed.  The map now says the overlays are free while planes use them,
> > and the next suspend warns when it releases them again:
> > 
> >    WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
> > 
> > Drop the hw overlays from the saved plane states before resuming, so
> > that the resume commit assigns overlays to the visible planes again.
> > 
> > Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> > Reported-by: Andreas Kemnade <andreas@kemnade.info>
> > Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> > ---
> > Changes in v2:
> > - Drop the stale overlays from the saved suspend state in
> >    omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
> >    suggested; normal commits are unchanged.
> > - Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com
> > 
> > Tomi: resume now reassigns every visible plane's overlays from an empty
> > map, so with several planes a plane can get a different overlay than it
> > had before suspend.  Is that acceptable, or should omapdrm also restore
> > its global state?  
> 
> I don't see an issue with that.
> 
> Looks good to me. Andreas, can you test this?
> 
Nothing odd with it here,

Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730

Do we need any more multi-output testing?

Regards,
Andreas
