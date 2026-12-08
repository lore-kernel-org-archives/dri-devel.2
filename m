Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB66606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7MPGe2K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19E7610FA97;
	Tue,  8 Dec 2026 13:43:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59FB010FA97
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:43:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A23F611AD;
 Tue,  8 Dec 2026 13:43:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170621F0092B;
 Tue,  8 Dec 2026 13:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796737419;
 bh=bvqpLTlpQfGfGEnPEVSQx7lgs4Q1Z20ZLFdc6i2cxcw=;
 h=Date:From:To:Cc:Subject;
 b=d7MPGe2Kj8/40yNTxYWbjeeZXLfPIiTGRFvVhSH+PaYrlMmpV2yBkwa1MWQWwuBMV
 ILt5kNmB3lzWnProwkOXadaGW3bBz1ccpj/45ugf4lR2oDU7o1deWrfOQLXSgSz95U
 rYu5PVCihU9sYGkMGX09Ba56nzOnup8w9PHIntPZtf9iHb/mFWe9liG+1czFYpVA9k
 gIALM4DeF3lw9VLb4YoL09TomzmyEE02rzHZORD6bMLxFUkY3ny4tmkUszooMGSAMA
 vgLr5me3Mk0mrbLmVYp60afHB4JpbkzulUGuihk+YVO+hQOg3eKlckInzOKz2AEmPa
 yYebUT3humCWQ==
Date: Tue, 8 Dec 2026 13:43:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Chenyu Chen <chen-yu.chen@amd.com>, Dillon Varone <Dillon.Varone@amd.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Ovidiu Bunea <ovidiu.bunea@amd.com>, Roman Li <roman.li@amd.com>
Subject: linux-next: manual merge of the drm tree with the origin tree
Message-ID: <axgJh-VLVuelACbE@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="1xyyDdluTB4AlgZZ"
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--1xyyDdluTB4AlgZZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got a conflict in:

  drivers/gpu/drm/amd/display/dmub/dmub_srv.h

between commit:

  69a040c424309 ("drm/amd/display: Add support for more PSP footer sizes")

=66rom the origin tree and commits:

  a6836fcbb5b22 ("drm/amd/display: Add support for more PSP footer sizes")
  b7400313d9c76 ("drm/amd/display: Capture more diagnostic register state")

=66rom the drm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/amd/display/dmub/dmub_srv.h
index 84f825c924bc1,eb3b34aec7459..0000000000000
--- a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
@@@ -79,6 -79,9 +79,9 @@@
  #define PSP_FOOTER_BYTES_512 0x200 // 512 bytes
  #define PSP_FOOTER_BYTES_1932 0x78C // 1932 bytes
 =20
+ #define MAX_IHC_INT_REG 32
+ #define MAX_IHC_CLIENT_DEBUG_REG 5
+=20
  /* Forward declarations */
  struct dmub_srv;
  struct dmub_srv_common_regs;
@@@ -394,10 -397,16 +397,16 @@@ struct dmub_timeout_info=20
  	struct dmub_trace_snapshot trace_snapshot;
  };
 =20
+ struct dmub_ihc_diagnostic_data {
+ 	uint32_t int_status[MAX_IHC_INT_REG];
+ 	uint32_t client_debug[MAX_IHC_CLIENT_DEBUG_REG];
+ };
+=20
  /**
   * struct dmub_hw_diagnostic_data - Hardware diagnostic data for the DMUB
   */
  struct dmub_hw_diagnostic_data {
+ 	struct dmub_ihc_diagnostic_data ihc;
  	uint32_t dmcub_version;
  	uint32_t scratch[17];
  	uint32_t pc[DMUB_PC_SNAPSHOT_COUNT];
@@@ -414,6 -423,9 +423,9 @@@
  	uint32_t outbox1_wptr;
  	uint32_t outbox1_size;
  	uint32_t gpint_datain0;
+ 	uint32_t int_status;
+ 	uint32_t ext_int_ctx_id;
+ 	uint32_t ext_int_id;
  	uint8_t is_dmcub_enabled : 1;
  	uint8_t is_dmcub_soft_reset : 1;
  	uint8_t is_dmcub_secure_reset : 1;

--1xyyDdluTB4AlgZZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYCYYACgkQJNaLcl1U
h9DxoAf+KQkf3cqWmmqrXn+pNDxW35zVFKQyJkUPq1gdP7u8bSjP4jUpJTsqeMoN
6U5aLoqLNF/11hxnnmPEO59A0QMdZDbPMl/WTeG8xm9W1bswL+MS8utYY2fDdm0C
mXCsUj12V2UWV5YgmcdmKuhroIYPdIkaMfEP+r+spyJ5xtUdxrYfdUwgYqUiDsSQ
271D/nkRfGkUbYWzbh0RaZLqjHPz9u7SCe5r9BpfFYlmt4vbjk2B/yc6lAJOBjV/
XqvgFnvV+u0WxboFjmY7X9JL3iUd/vqR6U7ZJL1lwFbdsXNdcKUO5Eph2/3l3n9h
3kx6C5Yn3cWcFqElzw3pMbx0gl4r8w==
=Bzc8
-----END PGP SIGNATURE-----

--1xyyDdluTB4AlgZZ--
