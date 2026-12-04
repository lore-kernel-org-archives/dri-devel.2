Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1250606A687
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4KxcFVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2515310EC42;
	Fri,  4 Dec 2026 18:01:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9DDD1130F1
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:01:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CF2C62C8A;
 Fri,  4 Dec 2026 18:01:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66EB1F00A17;
 Fri,  4 Dec 2026 18:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796407266;
 bh=/jtJ2CbTUU0dVA2/VzuO4NEsj7OA503FL/8hHSTNXgA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=U4KxcFVthr/Mv2x7H8FzyL/p5r89XEgJpNGnO+9yTbE98BUGEqwNXmHnpLCxtkNXj
 ShPmt8zQ4C+D7MueUo+XblLa1heYAFgNJJSaZOTcONM1/klVE/VZyRQQuYvrnQTEBt
 bOFm1GqRkutyA2PkCZBY6UaY8aOpGLWUndiNvuifes9e6sEI7T7XD2QUD68pDI8gZU
 Y1L0p61YGVXBG3AiugkPooq4MheqHbFNgrTUY76HelcEC4ZUiNL+OkJ/Up8CllnrBt
 tVZr6siBaPEpOPhGk0SzaXp+uiUi9353oPIfoJC9ufF1Kyq/OIUinZtmzSbETA3qe9
 XqaMWiTKinBKQ==
Date: Fri, 4 Dec 2026 18:00:53 +0000
From: Mark Brown <broonie@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Alistair Popple <apopple@nvidia.com>, Aric Cyr <Aric.Cyr@amd.com>,
 Arnd Bergmann <arnd@arndb.de>, Badal Nilawar <badal.nilawar@intel.com>,
 Bob Zhou <Bob.Zhou@amd.com>, Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Christoph Berliner <caberliner@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Daniel Charles <daniel.charles@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Davey Hughes <davidralphhughes@gmail.com>,
 David Rosca <david.rosca@amd.com>,
 Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>,
 Hugo Sales <hugo@hsal.es>, Ivan Lipski <ivan.lipski@amd.com>,
 James Lin <pinglei.lin@amd.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Jia Wang <wangjia@ultrarisc.com>,
 Jing Zhou <Jing.Zhou@amd.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Jouni =?iso-8859-1?Q?H=F6gander?= <jouni.hogander@intel.com>,
 Karthik Poosa <karthik.poosa@intel.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <dev@lankhorst.se>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>,
 Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Mika Kahola <mika.kahola@intel.com>, Mina Almasry <almasrymina@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Osama Abdelkader <osama.abdelkader@gmail.com>,
 Piotr =?iso-8859-1?Q?Pi=F3rkowski?= <piotr.piorkowski@intel.com>,
 Raag Jadav <raag.jadav@intel.com>, Ray Wu <ray.wu@amd.com>,
 Riana Tauro <riana.tauro@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Stefan Ghetu <stefan.ghetu@nxp.com>,
 Stuart Summers <stuart.summers@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Wayne Lin <Wayne.Lin@amd.com>, Zongyao Bai <zongyao.bai@intel.com>
Subject: Re: linux-next: manual merge of the drm tree with the drm-fixes tree
Message-ID: <0507f219-5236-4f59-8c69-00b53c376def@sirena.org.uk>
References: <axLeo2bwFDarD6Wd@sirena.org.uk>
 <a468f149-fa46-48a1-9d90-07533793d9a5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="DLbWYOSEbC6zdps6"
Content-Disposition: inline
In-Reply-To: <a468f149-fa46-48a1-9d90-07533793d9a5@redhat.com>
X-Cookie: Function reject.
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


--DLbWYOSEbC6zdps6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 04, 2026 at 06:34:48PM +0100, Paolo Abeni wrote:
> On 12/4/26 16:39, Mark Brown wrote:

> >    e825028ae19d6 ("drm/xe/sa: allow callers to specify interruptible suballocator waits")
> >    d271007c14df6 ("drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()")
> >    69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")
> >    f61b65abc9f41 ("dt-bindings: vendor-prefixes: Add shenrongda")
> >    c4466d2c3e776 ("net: devmem: unmap dma_buf synchronously on queue uninstall")
> >    ede1618064a9b ("net: devmem: detach TX bindings on NETDEV_UNREGISTER")

> I'm likely missing something relevant, but I don't understand
> how the 'net' commits fit in the conflict?!? they don't touch
> any of the conflicting paths.

The nature, extent and frequency of DRM conflicts are such that I do not
put extensive effort into narrowing the set of commits that are actually
trigger the conflict.  There are some geniuine cross tree issues kicking
around due to 77e0b2d2f4f3 (treewide: Rename
dma_buf_(un)map_attachment() to dma_buf_(un)map_sgt()) that were
previously reported which are probably what's pulled in net files, I was
doing a bit of scripting for the commit lists.

The DRM people are working on some workflow improvements which should
make this whole situation and these reports a lot better but they're not
deployed yet, they'll mean that the issues due to the cherry picking and
I expect most of the other DRM vs DRM conflicts are dealt with as DRM
internal things so everything becomes normal for -next.

--DLbWYOSEbC6zdps6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS/9QACgkQJNaLcl1U
h9ASQAf/WH7UW01A7F4lsqxD31KDioDsRGcG8HcZt9mTdghzUKc+DIthAme3X04i
GDXbsyJaWHfh0qeDpEp0i8osixaUwcNnWJK0tCDndDZP0PWFHVT9bUXF+XJmUSHW
/kDRRvpcTtuoXyq6bAzyeHZjJnEPlg42uPAL/MxM5CqK862Hhn1F7nEJqcFdSX2g
bde+JIbkMtu9OcL4WHyReHemargyakw+Z74MahNBzilSq3X+vsuo8l4P6B1ICEWo
UxnC+7ekT85iUT/7wWnuVHxGPWTp2o3HEVu4jMBudArOBhQoMWHbaIcpw8A1QPaH
1On72svxbHejTOof8paHSUfRUu6OMQ==
=3TAY
-----END PGP SIGNATURE-----

--DLbWYOSEbC6zdps6--
