Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E686A606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lcfw+gtg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 271AF10E0EC;
	Wed,  9 Dec 2026 22:20:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD57410E0EC
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:20:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 82ECC441DC;
 Wed,  9 Dec 2026 22:20:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CA21F00A12;
 Wed,  9 Dec 2026 22:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796854833;
 bh=icRlzJyPBeJRd7u0B2in8x9ekeQ1nWAiMDVZ5Tz2NNc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Lcfw+gtgJlYswbd7B9LoSMGZqBTRUgXDiMkiYSQveMRvqsC3U1O1H3mxpOG/2fif4
 W4nEyz4TqoC23MPpINp4svOp23TnHVJN4ZO6Fa74tIbO+pxawqg39jrT8Cgxx3GINn
 y1zHL1xBvsw6JWTHiSzHaObhw4bX6zPa2s2sXzAThSC8Gy0N57DQJhy/lzIDBQySDt
 TR5XJVJNuGtZYIvghuEGeiOtTelbL4XTl1B51OZIjHiQqeZ6E9Q2RB5oKXtJRr3P4G
 RYFNjyDl976eIkZrqMq9nK9j213k/sQGaWY4a5oXKv0+3mYr698ln+11je0N164TqA
 wEWOjyF/nWQ1w==
Date: Wed, 9 Dec 2026 22:20:27 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linux-next@vger.kernel.org
Subject: Re: linux-next: switch to the unified DRM branch
Message-ID: <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Qg75EwNI/wpndpUx"
Content-Disposition: inline
In-Reply-To: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
X-Cookie: glibido:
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Qg75EwNI/wpndpUx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 03:38:06PM +0100, Danilo Krummrich wrote:

> The unified DRM branch discussed in [1] is now in place, with drm-rust as the
> first tree fully covered by it.

For want of a name I have followed the name of the git repo and called
this drm-tip.

> Could you please remove drm-rust/for-linux-next and drm/drm-next from linux-next
> and add drm-for-linux-next from the drm-tip repository [2] instead?

> Please wait for an ACK from the corresponding DRM maintainers.

I have added the drm-tip tree, but given your comment about acks I've
left the drm and drm-rust trees for now (hopefully this doesn't go too
badly).  I have listed you, David and drm-devel as contacts for the
drm-tip tree.

> Please keep drm/drm-fixes and drm-rust/for-linux-next-fixes for pending-fixes.
> If you prefer, we can also provide a drm-tip/drm-for-linux-next-fixes branch
> analogous to drm-tip/drm-for-linux-next, but containing only fixes for the
> current release.

While it doesn't typically generate problems with conflicts it seems as
well to have your fixes branch if you're building one anyway, we should
definitely keep the fixes expose to pending-fixes as Thorsten mentioned.

Thanks for adding your subsystem tree as a participant of linux-next.  As
you may know, this is not a judgement of your code.  The purpose of
linux-next is for integration testing and to lower the impact of
conflicts between subsystems in the next merge window.

You will need to ensure that the patches/commits in your tree/series have
been:
     * submitted under GPL v2 (or later) and include the Contributor's
        Signed-off-by,
     * posted to the relevant mailing list,
     * reviewed by you (or another maintainer of your subsystem tree),
     * successfully unit tested, and
     * destined for the current or next Linux merge window.

Basically, this should be just what you would send to Linus (or ask him
to fetch).  It is allowed to be rebased if you deem it necessary.

--Qg75EwNI/wpndpUx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZ1CoACgkQJNaLcl1U
h9CosQf7BVLICM5heuLMPyUMqaCfeGzDtyXONzuXII6gyJdsSn7ykt/RkHfjnQZL
KZJlOBg9kkmTRnjjcWESwXixPSAnHm76hyTukiEDxS2TDzT/FKHXBmoZdeKaD8hP
VRJrLVr7H9T5ZVr4ZZP7rQ7VAOl9FseUdDDoUky9m2R+eQ9d+AQagcEK1jLwHIoO
856QmlWr264sB5gxFUbC35baByVj+3ZcF0PKYrdNE2YHG4xqExhb1mNlkLfnzJy5
s2nGIl6ru2P/v1dLAJWg9yiu/DLFRBBTn2H+gOg8QrR/madTVfMGQtlCzy68YRes
TUfcJrpxkPQERzHSjg2k9IFTxILdjA==
=6ck3
-----END PGP SIGNATURE-----

--Qg75EwNI/wpndpUx--
