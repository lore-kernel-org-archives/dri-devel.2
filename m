Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F39606A332
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=TyjNLrab
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35A5E112FE2;
	Thu, 17 Dec 2026 12:39:56 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C54112FE2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=2bX8LKYD0jjfqZvIZ/wYBOb4oUFFCoICZLb1MzyuUhs=; t=1797511189; x=1798720789; 
 b=TyjNLrabT7KtyogUQjenOB5x8ON5I6BgZ3+9Ld1lwibm++4k/pALrwa2P1Rb/GTjC1HpKmw/5no
 HsyLPYTcy/8zNwsVVNxm2MiQCnLtuZInWDx3bMogsx6QmRFcoMe5CTmcAi4jd2MEf+k75vhBZHHir
 PfbQIGNBJfAJ9GI1s+tNIBWFOXfOeZzeEJJMjFBjn5P908pQz4vJbQSuV1HvaL7oL2KmTMKGKKjZd
 dsREwV2P28uoG2UhcjcF252k8bri5nbsazKKaUiNL/rW0Ysh/qGdtQ34oSt8uSb6IjyL0ONGoz7ue
 N4zYA+2ZglspQGQQt9z7OALxyz+tVv9qIRWg==;
Date: Thu, 17 Dec 2026 13:39:41 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Kevin Hilman <khilman@baylibre.com>, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261217133941.499fd198@kemnade.info>
In-Reply-To: <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
 <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 14:10:24 +0200
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:

> Hi,
> 
> On 15/12/2026 21:03, Kevin Hilman wrote:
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
> > Drop a plane's overlays in atomic_check when the global map doesn't
> > assign them to the plane, so that a visible plane gets overlays assigned
> > again.  
> 
> This sounds a bit odd to me. If the issue is that suspend/resume messes 
> up the state, shouldn't the fix then be at suspend/resume? Why does it 
> have to be in atomic_check? So why not clear the overlay and r_overlay 
> at omap_drm_suspend (or resume).
> 
I think the issue is that the overlay does not come back after resume, because
at some point an old state is restored and the overlay is not moved around.
Do not find my logs at the moment.
But with this odd fix this all seems to work with OMAP3 + DPI/SPI Panel.

Regards,
Andreas
