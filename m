Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96639606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=CrGsgZwV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2237010E7B0;
	Sun, 20 Dec 2026 11:04:42 +0000 (UTC)
X-Greylist: delayed 18927 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 13:43:03 UTC
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 540F010E672
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1797687780; x=1797946980;
 bh=WS47Iha4wqsBd/yWbOVSqjLB/zOG1fXcp0qCQ/AQjzE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=CrGsgZwVE+M85pFL0XBrnTr40e53DyedGvExg6Ukqw4fCFaWrwF+Y2IQYSMDKxraw
 U2Lp6oEmByGi+MdrOlTLGFdK4QX0Xz88w86FPbGyEMGF8TSMh25D2jCvDLsJH7lR01
 G9lo5xG+bQkKQxYpFIeBfHoJAkn0HLxoI+akCqqLQNQGdTdI+0OPkKt0oL+y0h4j/L
 mA9PGQJOcrmHZPKnzGn/yn5mVraEJlcrOTDXct7MvzC3i6bP/tYupGWWhngvhAO4po
 yrBKNOu3RF1+V8mx8BUrOljwJ2hemrFSAaAD+uSIc753h5BWJ0vqvHUtmkgn8SXlzi
 kMFnpTFpxlOAg==
Date: Sat, 19 Dec 2026 13:42:57 +0000
To: Danilo Krummrich <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
In-Reply-To: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 9a794764b020868426fa3957e33c8cc87922df13
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha512;
 boundary="------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4";
 charset=utf-8
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: multipart/mixed;boundary=---------------------3944c88e6c464ec4596995f42be0cdae

-----------------------3944c88e6c464ec4596995f42be0cdae
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Sat Dec 19, 2026 at 1:26 PM CET, Danilo Krummrich wrote:
> The Nova driver project provides the designated upstream solution for
> the hardware and features described above.

Hi Danilo,

Nova's vGPU path (Zhi's vGPU manager and VFIO variant driver on
nova-core) is SR-IOV based, so it only covers NVIDIA's vGPU-capable
parts. vgsp targets the GPUs it does not: GeForce and other non-SR-IOV
parts, running unmodified stock guest drivers.

Is mediated sharing of non-SR-IOV GPUs planned for Nova? If so, please
point me to it and I'll align with it rather than duplicate it.

If the answer is that this should be built on nova-core, I'm open to
discussing what that would take.

Thanks,
Arthur
-----------------------3944c88e6c464ec4596995f42be0cdae--

--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsmidMJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdBwQ6H2CXb8pxvEwt2bodzbi1H2O0K2nuwkdH3
r9Jk9xYhBJ78HALm50On/E8sR5ZwgIvQZNQcAAAefAD/eFwNg7GVaFrC6eWq
mtINTaSdRQHj0ueKNIEYghVrZ54A/1Q6LueRa2PiS+z+46036bNUWxIAQwN8
XqgAM6d5B0kD
=rrMw
-----END PGP SIGNATURE-----


--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4--

