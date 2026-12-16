Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B8E606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=JjBAvs2A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DCE210E093;
	Wed, 16 Dec 2026 11:21:56 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA16B10E093
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=F4NA23Tfnze614UFDYsNcyTbon125xG+9Qr1fuztjs4=; t=1797420109; x=1798629709; 
 b=JjBAvs2A6V3G3l5IaKwEksrMdb0NzAvALe0p/lSffRKdFnVo0iJXl0l5p7skGc/rlfA9VW42cRY
 6tH4iDZndtlWNJJP/Pq4kBiWSvwpy64BoE7o02MqoG9ArUPLggohcxVk3/JQvnSgMZIsdwP9NZaVC
 6pgFLPM5vXX7Mlqb92ltNUO2laT0yCm2dgZ4jRZ4EYsP2BFuiaTrAtOGCIGaBBotWN16MsrvMte1i
 7IbxF/aMLjv3wq5yIikh4b6VX7MUF5rhLiEBg6lcNXDInf0XvYtF/8Bn/AhJoUo/qcRVSPbQ8CtpF
 rx40RKBesyexSdodfmxeWsxU1puXlmz94pMg==;
Date: Wed, 16 Dec 2026 12:21:44 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261216122144.30285440@kemnade.info>
In-Reply-To: <7hld5ql626.fsf@baylibre.com>
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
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

On Tue, 15 Dec 2026 11:03:45 -0800
Kevin Hilman <khilman@baylibre.com> wrote:

> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> but not omapdrm's global state.  Suspend's disable commit releases the
> planes' hw overlays from the global overlay map; resume restores the
> saved plane states, which still point at those overlays, and
> omap_plane_atomic_check() keeps them since nothing seems to have
> changed.  The map now says the overlays are free while planes use them,
> and the next suspend warns when it releases them again:
> 
>   WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
> 
> Drop a plane's overlays in atomic_check when the global map doesn't
> assign them to the plane, so that a visible plane gets overlays assigned
> again.
> 
> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730
