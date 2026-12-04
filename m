Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD31D606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=X+usgvfc;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=cfqHCBMT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A332910FC13;
	Tue,  8 Dec 2026 15:44:08 +0000 (UTC)
X-Greylist: delayed 1537 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 21:36:11 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88B6210E89F
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796420170;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=X+usgvfccyjvvZmtDG0pdPfA8eYlS08obpjgNmqb8vzz7zNw6SYnvLkm+HNZ0tIz0nwzafIHf
 Y3GkvGdV5Mua9RGpJFTWqnJpVnHJ1XDUs/5z2db8Q3LBtcXizAU57blcMTzsKLGvKU/kONpwCrW
 VQNCjmkIoIImENq7rheN8i0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796420170;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=cfqHCBMTVTdp3ON/0qL96NyKOqcg1vTZBGTlN8angv4TOmcY8dh+gogaxU5dB34qbhhxCSpO9
 zIVfrs+ZRlkwjNiTQr/Gj4kfy15JH6HcQ+u4Hx4vrn5M8mBeNOjjh/M1txg25r1ut2oPPEzKSq0
 QEPUAwJug7YGjxsL+a5w4Nw=
CFBL-Feedback-ID: 6b133246b6ab394d097fd262:8538425a2ac88e9f36f3775fd88c7417
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b133246b6ab394d097fd262
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <31134d457b20a014ab833c6bb17f9560d0bf4def.camel@maintainer.cc>
Subject: Re: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Fri, 04 Dec 2026 16:36:05 -0500
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
References: <20261203172742.470932-1-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the whole series:

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in just a moment

On Thu, 2026-12-03 at 09:27 -0800, Ian Rogers wrote:
> Three fixes in drm/nouveau found while auditing Clang warnings
> (-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
> allyesconfig build:
>=20
> 1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in
> nouveau_connector_create().
> 2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL
> on
> =C2=A0=C2=A0 the default branch in nouveau_connector_create().
> 3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC
> capture.
>=20
> Changes in v2:
> - Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and
> default
> =C2=A0 error-path cleanup) and aligned the NVIF_CONN_TV case with the
> =C2=A0 surrounding switch formatting (Lyude Paul).
> - Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
> =C2=A0 patch 2/2).
>=20
> v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com
>=20
> Ian Rogers (3):
> =C2=A0 drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
> =C2=A0 drm/nouveau: Fix error cleanup in nouveau_connector_create()
> default
> =C2=A0=C2=A0=C2=A0 case
> =C2=A0 drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20=
x
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/crcca7d.c=C2=A0 | 1 +
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
> =C2=A02 files changed, 5 insertions(+), 1 deletion(-)
