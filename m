Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBDB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQdtFUE2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26DE210EFEB;
	Tue, 22 Dec 2026 13:32:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2B3210FADC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:32:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BFE942B10;
 Tue, 22 Dec 2026 13:32:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FCB1F000DA;
 Tue, 22 Dec 2026 13:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797946354;
 bh=Tgo/t3+KczBR2eoUJDI8De3h9ojDQeSNtdqgdMUII+o=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=hQdtFUE2Ei0aoOSeESEVsGaermgTSCkloBs3NLpxhuL7g78uf1MncpksvAxKthYWg
 YgPR7uIvo6X18fvUHknLpV9DX/bo4KWeCceUdT1G1jLWn+fjZynT5b4GvLcvsr/64E
 rQ4e5DRYisRGlJUaAtD2pQwuet8SWweULFezEb7r8xJyG1Fep+rEtE365a4Oii9z4n
 qjEU8tfoC8n5ZXTGZIuTR7mRsuz/SQiZqjIHQvQMRb1eXrJoZWOZhxPEuUt3WggsnH
 LOygHcOdAHKyvqCv/PjZkeLcrkduvZ2IPxi//vU5x+PKWZETHrmVRbgMf86YZkHDCP
 tMIRxQb00i+Ug==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
 id BED9A39F5C47; Tue, 22 Dec 2026 13:32:21 +0000 (GMT)
Date: Tue, 22 Dec 2026 13:32:21 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@redhat.com>, Matthew Auld <matthew.auld@intel.com>,
 Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 DRI <dri-devel@lists.freedesktop.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-tip tree
Message-ID: <7553a6fe-b8b8-4197-9722-cb881f55b713@sirena.org.uk>
References: <ayk9fVtuh6G5pFE-@sirena.org.uk>
 <CAMwc25qZ+kBxVbpJFaHzDX6fFXPXo8BCast5OkBitHAa08s-EQ@mail.gmail.com>
 <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Dveczn6Pfq9yGBFy"
Content-Disposition: inline
In-Reply-To: <DNQP81U048OR.2K5KWHZM9079J@kernel.org>
X-Cookie: Phasers locked on target, Captain.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Dveczn6Pfq9yGBFy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 09:38:31PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 9:34 PM CET, David Airlie wrote:
> > I don't think this problem is in drm-tip, but we get a silent merge
> > conflict when merging into Linus tree which has to be solved on his
> > end.

> I think it was, I checked when I received Mark's mail. AFAICS, it was
> immidiately fixed by commit eb0220c1e994 ("drm-next merge fix: drop duplicate
> amdgpu_vm_flush_entities definition") in drm-tip/rerere-cache.

Yeah, I verified that the issue was present in the source tree before
reporting since it was so obviously a merge issue.

--Dveczn6Pfq9yGBFy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayp74QAKCRAv73Ows9A4
ieYfAP9B75YGnj43PBa3apJ7LGhZ9PanT3roOu9tvj3L8BW5kQD+K39N6F/tqiKe
5EtJH9gOIxpXjddgyIn7t1IK9ukSRAE=
=bYB2
-----END PGP SIGNATURE-----

--Dveczn6Pfq9yGBFy--
