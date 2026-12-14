Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05E7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboFs7Rp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0A9210EB8B;
	Mon, 14 Dec 2026 18:40:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C43F10EB8B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:40:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 373DB62366;
 Mon, 14 Dec 2026 18:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B223A1F00936;
 Mon, 14 Dec 2026 18:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797273602;
 bh=A9Z322VKrYOIOovxG4LH74lbavlHLJwGRn6XLObLZEo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=GboFs7RpYxTBpwxCE/18HbwaN6wT1ep/mgYgc9Pvszq2URY5QN9N5rAizCGRxvHR3
 ES78PiOISmjGWD12LYnSMu6DMpVSrX3Sc7ka1No+OkXEWwr4+CZl0BNvvoEl261jMf
 ENaBg+JQcKXd9RDoaOceTHHwnoGDNRcBtFteNCPESkrXJrKGca0yRt4x19dL46cpa1
 H/DW3684hOS55iMO3GSGhW5UDuoKv3/rZJ+3Ut6QUbl3ikBDoQ1y09E//rlieSiz6J
 85PUjtsDxyWLa+hxqjNTB2kuT2/LdVfe1ISVp48MBypKFKxiNUL1/M1Z/6Ismp/ofz
 JL4jeUtBjcXzg==
Date: Mon, 14 Dec 2026 18:39:57 +0000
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
Message-ID: <5f24890e-6667-4e9b-b544-3ef2c9348f7d@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
 <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="fjRffiUmtcUBbY97"
Content-Disposition: inline
In-Reply-To: <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
X-Cookie: You buttered your bread, now lie in it.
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


--fjRffiUmtcUBbY97
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 08:09:13PM +0100, Danilo Krummrich wrote:

> drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the following
> trees:

I've added this, it'll be be there from tomorrow and the trees it
contains removed.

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

--fjRffiUmtcUBbY97
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgN/wACgkQJNaLcl1U
h9DHtgf+JjgGn2GZzo/8XWLrTq1yGFmsmr3UySvsIGqltISKgJ1ods0MkZn3/f+J
veDVBcPFgtQBYQwP5Xo6GQqK9Wi4RTqqGGpoAy5kv5ADWYuK1EheHCgP7tBBmQB0
Im6Y8LU7i16b3esJ39XqIZupOj641WWLq9Q0qjm1f1aQj//CQ7FO9Ij8HsIXBp3v
JZqkoFGyMLV25o29IX04eoLWXp+o3WCvh728xHQWAwxNs32WwpREqk00fH4WLMpg
s/GeGEmaBeLcr5NzsDa6ugn2ZYfnsLB5NjwDlh3G02Oj3s03EdaevVGAjZtipjfX
F+QeWNVkvGAclBA4vrHOhYYvwzWGAw==
=k9LS
-----END PGP SIGNATURE-----

--fjRffiUmtcUBbY97--
