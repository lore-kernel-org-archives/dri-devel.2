Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CC7606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT3E31nk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4155F113426;
	Fri, 11 Dec 2026 14:26:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F1A7113426;
 Fri, 11 Dec 2026 14:26:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02E14433BF;
 Fri, 11 Dec 2026 14:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DAD71F0156E;
 Fri, 11 Dec 2026 14:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796999190;
 bh=p4gk05i0a2bzsLRhicpG4+A8sT1sIAFCR1QicAF5fj4=;
 h=Date:From:To:Cc:Subject;
 b=kT3E31nkY/VLYkqf5+KtSnkrLzsU5PkAndv2X+bFa3cD/Ycn4sPSS2/FV2/b8Twur
 aJiPlXPq9adCjjXP54D6RkmpPSujtGyhvweBS7/ON8+u1qnG65qpCJG1MwjNm0sTvM
 VEuu0bitqMXox6ax4bQQXSLc06ylPSekulnaT4dVB+aTxJ2a29iMwpcg8Ry/LW0ugu
 JuT58r+DQ2WOSFHWdy0edXHzFw7oSaNXq9/4gAZ3BJ47wT26mp4dO/qkSmhXWDiUTf
 2+GQinAhCu8JdGQ0hHCjt6YAg2K3zR/q3LxNPLW5VjnW8+b7UUrkTSS1x4vlEg4me9
 N8006jTV0EmXg==
Date: Fri, 11 Dec 2026 14:26:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Simona Vetter <simona.vetter@ffwll.ch>,
 Intel Graphics <intel-gfx@lists.freedesktop.org>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Sumit Semwal <sumits@kernel.org>,
 Wireless <linux-wireless@vger.kernel.org>
Subject: linux-next: manual merge of the drm-misc tree with the wireless-next
 tree
Message-ID: <axwIEZtd1EsXIPpF@sirena.org.uk>
Mail-Followup-To: Simona Vetter <simona.vetter@ffwll.ch>,
 Intel Graphics <intel-gfx@lists.freedesktop.org>,
 DRI <dri-devel@lists.freedesktop.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Sumit Semwal <sumits@kernel.org>,
 Wireless <linux-wireless@vger.kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="3eg5egQkNDb+6Uv+"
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--3eg5egQkNDb+6Uv+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-misc tree got a conflict in:

  .mailmap

between commit:

  fdab2deb2cfa2 ("mailmap: add entry for Sumit Kumar")

=66rom the wireless-next tree and commit:

  f387ae927d9d8 ("mailmap: Update Sumit Semwal's email address")

=66rom the drm-misc tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc .mailmap
index b66378dc8080b,8695813114cae..0000000000000
--- a/.mailmap
+++ b/.mailmap
@@@ -970,8 -915,8 +970,9 @@@ Sudarshan Rajagopalan <quic_sudaraja@qu
  Sudeep Holla <sudeep.holla@kernel.org> Sudeep KarkadaNagesha <sudeep.kark=
adanagesha@arm.com>
  Sudeep Holla <sudeep.holla@kernel.org> <sudeep.holla@arm.com>
  Sumit Garg <sumit.garg@kernel.org> <sumit.garg@linaro.org>
 +Sumit Kumar <sumit.kumar@oss.qualcomm.com> <quic_sumk@quicinc.com>
- Sumit Semwal <sumit.semwal@ti.com>
+ Sumit Semwal <sumits@kernel.org> <sumit.semwal@linaro.org>
+ Sumit Semwal <sumits@kernel.org> <sumit.semwal@ti.com>
  Surabhi Vishnoi <quic_svishnoi@quicinc.com> <svishnoi@codeaurora.org>
  Sven Eckelmann <sven@narfation.org> <seckelmann@datto.com>
  Sven Eckelmann <sven@narfation.org> <sven.eckelmann@gmx.de>

--3eg5egQkNDb+6Uv+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCBAACgkQJNaLcl1U
h9DokQf/YjIrE96MNJKAslTHN7KCTz4Jm54KRol6aoT8uvbCCcbd9hZdxiweZPKf
LlKA8AY2/oyhMxdXhfjS9L5lf9QS+HQl+XcqwAXv70JlN0uHvu7/Wi0W5YJ230+G
CFRThU/uwO2HevODhB6hTSRCSYWTL1vGq0bh5ilFoJ4+aI9L1apQwbArZftjrEYK
cjHsVYPLZG/P+vYyUe6ACXv3sKsOH3XAsHm+f4x+yjEPhwX4SkBQoAg+VNYBoKVm
wPSlAadzEC9S0gqXM+P3EmIcSJwPzaNo7/Y3h0W3iK46E4jTCt8whBW8UI3C3/91
yC4uS4aJJgH5wGty5J2kzveUMM83ww==
=jyt9
-----END PGP SIGNATURE-----

--3eg5egQkNDb+6Uv+--
