Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388E0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfhHj48+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A35410E218;
	Mon, 21 Dec 2026 14:54:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 501E710E218
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:53:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D93740A6C;
 Mon, 21 Dec 2026 14:53:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577BC1F000DA;
 Mon, 21 Dec 2026 14:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797864833;
 bh=WZ3CW5Q7uA/9QDjmbRI0wfAL0qdHa3nVdaQz7IJx+DA=;
 h=Date:From:To:Cc:Subject;
 b=VfhHj48+rsZoxeuADMiClVaaT3n/akFPcWTEZWx8VvzqDMi3r1FQ1iI/a7NH/OYqs
 MxnQtMRsGcZk0G5qFjO5e/CxqeTzU+mPEvHSx9jnMg97EmgCU9iCZsvo8ENaa2tz1y
 wvTwb5uwwdW5v0UYKmoIBAD4ayM9g9xzlM7H4YWleAQSiv9X1oImmzCXYxnbt0ZPrf
 QD7NMzgJkU1VtrpFTagCF49NZGpGkNzgpk9JLT4la/PODhxwEsy9WK61ZzaYJfiCgl
 dfwU1ZymL/r7Rs4siuBO5bOgTZ3piY+VzEKR2B+a/B5gYY859k91DxsmwnAZKxpROM
 EcOiEJDncBn4w==
Date: Mon, 21 Dec 2026 14:53:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Matthew Auld <matthew.auld@intel.com>,
 Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-tip tree
Message-ID: <ayk9fVtuh6G5pFE-@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="dNh0yPcNrILTxlyx"
Content-Disposition: inline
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--dNh0yPcNrILTxlyx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the drm-tip tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4664:13: error: redefinition of 'amdgpu_vm_flush_entities'
 4664 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
      |             ^
/tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4637:13: note: previous definition is here
 4637 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
      |             ^

Caused by commit

   573316d8720c7 (Merge remote-tracking branch 'drm/drm-next' into drm-tip)

duplicating code from

   1d54c8ddb6669 (drm/amdgpu: wait for queued user submissions at suspend)

which is itself a cherry pick of

   cf687ae9c658a (drm/amdgpu: wait for queued user submissions at suspend)

both of which appear in history.  I have used the tree from
next-20261218 instead.

--dNh0yPcNrILTxlyx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspPXwACgkQJNaLcl1U
h9AT2wf+OJ05/38izEUwTtrvwejaIM8XokUqg6wb+6/AYjoudFhMDhK986Bc4pmT
D0SZBqEpHlRx/j7Px0MfjBoV+JCOvNwlTaIaaCvPon2EcFwOKB/zsOo+BZ+u/G0i
t6hB6w3ddmQXdMEUF1rT49bdGxdmQFWVgYIZsCIviCVbHxO6NFgn1B0XilkAH3F/
jsJ2ibPCGnnEtIqVxmn4zOP0dJzn52ZRRtsNq6NRvq4NcEOFIbWj40N+ZA6OrzpE
lXVuQgWwDH517h/8XWuJt5ceSVyCgSlJGaKYPe1HZqJbEunXFuhp224ifyCOBbMH
DOhT1J5UAo+cIdP1NDzLw35uTu78bA==
=rdec
-----END PGP SIGNATURE-----

--dNh0yPcNrILTxlyx--
