Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F036E606A68E
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR6RlkF9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62E6E10EAE2;
	Fri,  4 Dec 2026 13:01:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4AF810EAE2;
 Fri,  4 Dec 2026 13:01:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F28645768;
 Fri,  4 Dec 2026 13:01:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272151F000CE;
 Fri,  4 Dec 2026 13:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796389268;
 bh=bujmRND5u+KTbj86f9PJaGhuocZ/5W+X5h3LgNvJLGA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VR6RlkF9DkN7yJ7Dr8qPifr9XdyvaZ0jHrTIKnx+A3OE8eMBg0gqpMjsJGV7086nK
 lSJgvLn6VCvZRIuLFBqwy7v7vv9VPPIw9ztZYavslQ6gn0/RGG1JNGtaTNNI/+K08m
 Blew129MhHD6YQpsE7mv+qJ1UNRJYcq0GMM7jzdYUH+vZYnCRrzsQH+zlC5WHzQ3In
 zM4S8X0LgclmCvvFr4GdifWbpa2HvUz3oZ6XNv4AK9HWzVYczpugCY043aIfklvumq
 pRzPMtKbPW5zJjI+8/eSPjq4cdOYkZ7E8Si29oG6o10+M5LKTZ0HRuGYV9TbUoEMSt
 BjLHI0z/21Esg==
Date: Fri, 4 Dec 2026 13:01:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>,
 Intel Graphics <intel-gfx@lists.freedesktop.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Osama Abdelkader <osama.abdelkader@gmail.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 Stefan Ghetu <stefan.ghetu@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: linux-next: manual merge of the drm tree with the drm-misc-fixes
 tree
Message-ID: <95509db7-4eac-4b44-8abb-402af853e09e@sirena.org.uk>
References: <axAaSgBp9AknfglS@sirena.org.uk>
 <DNAYFRWZU3KN.1DOUVH72FOTK5@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="s0xG9yW/E9pXBe03"
Content-Disposition: inline
In-Reply-To: <DNAYFRWZU3KN.1DOUVH72FOTK5@bootlin.com>
X-Cookie: Even a hawk is an eagle among crows.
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--s0xG9yW/E9pXBe03
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 09:29:07AM +0100, Luca Ceresoli wrote:

> This has happened already after I pushed to drm-misc-fixes commits
> conflicting with drm-misc-next [0].

> And just as last time:

>  * I am sorry about the annoyance
>  * I had used dim following the correct procedure as far as I know it [1]
>    to apply the patch
>  * I had followed the documented procedure to fix the conflict [2]
>  * I'd be happy to know what I should do differently

> Additionally I volunteer to fix the process documentation when I know what
> to fix.

> Otherwise, I guess this is bound to happen again. :(

The new process that Danilo is working on where all the DRM tree merges
are handled within DRM and only two integrated branches (for fixes and
new stuff) are presented to -next ought to deal with the noise and leave
only the meaningful interactions.  The way your current process with
cherry picking and not merging fixes up works means that the constant
stream of conflicts is inevitable.

--s0xG9yW/E9pXBe03
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsSuY4ACgkQJNaLcl1U
h9BxvQf/f1O8/gzfKswQzyiZKVkN2kzVrkOQzF3mzb9yQUo14FSllZA4TDrzGnwJ
dzVwpTGx15xlPaZpoVeh0+Yz2h1hfZY81I1DViLwBpOwbvGKOzzrRFc88RxoS+Sa
0qZv/rzSxFNt/NWU7q4tmygWPQ3nemKRAhYUT/eGXAAoSEcGSH6BVWqOhzrW8evn
dsH2LeivyZeyQiYSkIKBpqkHOjTQhLW8yGUGJStQNUf3iIAf39fr7vm9k/7k4Xfk
WGsrE9Ma4HQx85YdbgUjWCgC24I8SkwOZOTElCbdW5B6wU7WcCZDqrps9RCySgMw
ouULk8nZgzI2vmF/tzcq/AiaRVI9EA==
=JJZE
-----END PGP SIGNATURE-----

--s0xG9yW/E9pXBe03--
