Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBF8606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPUgKhEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27C1310F574;
	Mon, 14 Dec 2026 12:26:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 636E310F577
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:26:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 383F260224;
 Mon, 14 Dec 2026 12:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1F21F00936;
 Mon, 14 Dec 2026 12:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797251202;
 bh=GHjl31XMheO1tsQ2gNI9LmFBH/Lj9/Ye9kPKci3AB5E=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=dPUgKhEFo1gT38HZnSNUg8OOowkIapM3qjaIwaEE0W6x6Qpl7CNrM5P3L27gRtKQ8
 fKGg4f8mlXF+SVNDq8xg/xLNId+218PsIvw+gA4XcQSJ7OM2FUlweCDkz9nkY/vx/y
 eYkDIEr/NV11zN9ypZBCScmVBXcicZhCvjiq7aZ32MPR9rhtYkw5iLxSa/TuMQl2E2
 7qdaMLC0oDXA6v9Me/YI9dvZqiQV1gL4VHUpG7XQYId0nIV6hO8wE3HLaCrWK/63Ns
 5FAQTgtqWWTp/FVUk9qUnorJ+c4g6NCDRFdhNZzTzp9W5Iqo6zktYgxZNlqVT5KlJV
 nUeM59vrHjV5A==
Date: Mon, 14 Dec 2026 13:26:39 +0100
From: Maxime Ripard <mripard@kernel.org>
To: "Thakkar, Devarsh" <devarsht@ti.com>
Cc: Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 "Menon, Nishanth" <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
 "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
 LiangCheng Wang <zaq14760@gmail.com>, 
 "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde, Yogesh" <y-hegde@ti.com>, 
 "Sadik, Shaik Mahammed" <s-sadik@ti.com>, "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
Message-ID: <ax-zZGuTCiZkyrHR@houat>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat>
 <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="yixk55pbflpeu7mp"
Content-Disposition: inline
In-Reply-To: <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--yixk55pbflpeu7mp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
MIME-Version: 1.0

On Thu, Nov 19, 2026 at 05:23:58PM +0000, Thakkar, Devarsh wrote:
> Hi Maxime, Javier,
>=20
> On 11/10/2026 6:35 PM, Maxime Ripard wrote:
> > On Tue, Nov 10, 2026 at 01:39:19PM +0100, Javier Martinez Canillas wrot=
e:
> >> Devarsh Thakkar <devarsht@ti.com> writes:
> >>
> >> Hello Devarsh,
>=20
> [...]
>=20
> >>
> >> [...]
> >>
> >>>   drm/solomon: ssd16xx: Expose refresh mode as plane property
> >>>   drm/solomon: ssd16xx: Expose color mode as plane property
> >>>   drm/solomon: ssd16xx: Expose session management as plane properties
> >>
> >> There is a fundmental issue with these 3 patches. They are adding cust=
om
> >> device-specific plane properties, but the KMS/DRM subsystem requires a=
ll
> >> KMS properties to be generic and standardized:
> >>
> >> https://docs.kernel.org/gpu/drm-kms.html#requirements
> >=20
> > And with an established open-source project using it.
> >=20
>=20
> Thanks for the review, and agreed on the requirements. I will drop
> the three property patches from v4 and use fixed per-panel defaults,
> so v4 adds no new uAPI.
>=20
> I would also like your guidance on how to make these properties generic,
> in particular on the open-source user-space requirement.

The opensource user-space requirement is not only for generic
properties, it's for any property.

> To my knowledge, no display server or compositor targets e-paper today.
> Users write standalone applications that drive the panel through KMS,
> and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> library. I see that its upstream DRM backend already uses atomic commits
> and sets plane and CRTC properties, so supporting a generic e-paper
> property there should be feasible.
>=20
>   1. Would support in the upstream LVGL DRM backend be an acceptable
>      open-source user?

You probably might not like it, but I don't think a library would be
enough here. To draw a parallel, we're not asking for QT or GTK PRs,
we're asking for KWin or Mutter PRs. It's really about where the logic
to use that property fully is, and it probably won't be in a library.

It's also some kind of a grey area, so it's a discussion worth having I
think, and I wouldn't consider my sole opinion here final.

>   2. Would a generic e-paper refresh mode property, created by a
>      core helper and decoded by the core, be acceptable in principle?
>      I would start with the refresh mode alone.

It's pretty much the same discussion. If we have some user-space
software driving it, on principle, it would be totally ok for me.

>   3. Would a CRTC property be the right object? A refresh drives
>      the whole panel with one waveform after the planes are composed,
>      so with more than one plane a per-plane mode could conflict
>      within one commit? Though in general i have seen single plane
> epaper panels only.
>=20
> Some background: I should have mentioned in the commit messages that
> we brought up this topic at this year's Display Next Hackfest too, where
> I presented on e-paper refresh modes and how parts of them could be
> generalized in a common helper.

Has it been recorded? Every time I had to discuss epaper over the years,
I was feeling uneasy because it looks like it's completely different
=66rom an operation pov, and I have a hard time wrapping my head around
what it would mean exactly, and how it could break every user-space not
specifically meant for it.

> Similar to drm_crtc_create_scaling_filter_property(), we can create
> a helper the driver passes a default and the modes its panel supports,
>=20
>         drm_crtc_create_epaper_refresh_property(crtc,
>                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
>                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
>                         BIT(DRM_EPAPER_REFRESH_FULL) |
>                         BIT(DRM_EPAPER_REFRESH_FAST));
>=20
> and the core creates an "epaper_refresh" enum property limited to
> those modes, and decodes it into the CRTC state, as it does for
> the scaling filter property today.
>=20
> I have since written up an update of those slides in [2]. It goes
> through each v3 property and its use cases, and covers which ones we
> think can be generic and which should stay driver internal at least for
> now. To summarize, for now the generic candidates are as below:
>=20
>   - refresh mode per update (partial / full / fast); the driver
>     declares the subset its panel supports
>   - refresh mode for the first frame of a new DRM master
>   - clearing the panel when a new master opens, when it closes
>     (including a crash), and on CRTC disable. A bistable panel
>     otherwise keeps the last image.
>=20
> These depend on the application rather than the panel. For example,
> a boarding-pass kiosk must erase the passenger's details on exit,
> while a conference badge should keep the name shown.
>=20
> I see similar choices exist outside SSD16xx, so in future if new epaper
> drivers are added they may benefit with these generic properties too.
>=20
> For e.g., The Waveshare reference drivers have separate full / fast /
> partial update calls [3], and NXP's downstream EPDC driver takes a
> waveform and a partial / full mode with each update [4]. The out-of-tree
> rockchip_ebc driver uses partial updates for each frame and a global
> refresh otherwise, and the PineNote tree adds a private ioctl to request
> one global refresh [5].
>=20
> Could you please share your opinion on this ?

Yeah... it's exactly what I was saying above :)

For the refresh rate itself, it doesn't look that different from VRR.
And for the Image on DPMS off, I wonder if we couldn't tie that into the
panel self-refresh infrastructure which sounds somewhat similar.

The first frame of a session case, the image when a new app starts have
always been handled by the compositor so far in KMS, and I don't see a
reason to change that.

For the image after the app exists, we always had the expectation that
the session would close and the device would be disabled in KMS.

I guess part of that issue is that you don't have a compositor that
always run, and maybe that's your issue right there. Having one always
running would solve both of these issues.

Maxime

--yixk55pbflpeu7mp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCax/geAAKCRAnX84Zoj2+
djQXAX4wIEN/MB0QsMMBPdyQocecwc6nEuWq1KDYsJAuJflXNr3GTrELdimNbTYm
6pDShC0Bf2vS2SVVJstKkWwH+c1iqM2XGpKB7jUwhb9TqQDNR7NttZJJBllWzpHC
WtvjoMx+HQ==
=6OU5
-----END PGP SIGNATURE-----

--yixk55pbflpeu7mp--
