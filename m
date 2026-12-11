Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F6606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlrW1NaK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6627210E908;
	Fri, 11 Dec 2026 19:09:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B7E910EEA2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:09:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A27F61284;
 Fri, 11 Dec 2026 19:09:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060431F01562;
 Fri, 11 Dec 2026 19:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797016158;
 bh=73rsFeEvRi3jIKdTqt0ysRRb7LJ4bCvBhuy7BPu5K6M=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=RlrW1NaKxCnSNdPEdo8sN96584CaIXUmJw9tCyhHu1OJ5PUBI7NnT1XCFTXMHGMbD
 aEimS7AefUGw44OffveyMhHchSYEg4rT7h0GFPHDWKGIfRVqPrE0mmYneH3ja5VNsM
 fVknWGQDgl+V0bj9BXgrrGSPr07aEkcjmImiig2F8ibqVsxgdTl1o0StzcNMwRYtD5
 bqlfaZ+fLmW1PtAvEB3Kti73fOsiXT1+w4dy8AFNCcJzXotPzptPuBuPno6tn4Drnb
 IU7j1bYB3DAx0Rpzgv8OoDt8QBMAYq2aSoQro+X3NT3777E1wZHyI+auT5em3BGZIl
 I6DUeoFTTLa4Q==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 20:09:13 +0100
Message-Id: <DNI5287FQ23Q.QF99GAFBHUAH@kernel.org>
Subject: Re: linux-next: switch to the unified DRM branch
Cc: "Dave Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jani Nikula"
 <jani.nikula@linux.intel.com>, "Joonas Lahtinen"
 <joonas.lahtinen@linux.intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, <dri-devel@lists.freedesktop.org>,
 <linux-next@vger.kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
In-Reply-To: <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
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

On Wed Dec 9, 2026 at 11:29 PM CET, Danilo Krummrich wrote:
>> While it doesn't typically generate problems with conflicts it seems as
>> well to have your fixes branch if you're building one anyway, we should
>> definitely keep the fixes expose to pending-fixes as Thorsten mentioned.
>
> Ok, I will add drm-tip/drm-for-linux-next-fixes and let you know once it =
is
> ready.

drm-tip/drm-for-linux-next-fixes [1] is now available, it combines the foll=
owing
trees:

  * drm/drm-fixes
  * drm-misc/drm-misc-fixes
  * drm-rust/drm-rust-fixes
  * drm-intel/drm-intel-fixes
  * drm-xe/drm-xe-fixes
  * drm-amdgpu/drm-amdgpu-fixes

In contrast to drm-tip/drm-for-linux-next there is no per-tree enablement n=
eeded
and drm-tip/drm-for-linux-next-fixes can replace those trees right away.

Currently, from the targets listed above,

  * drm-xe/drm-xe-fixes
  * drm-amdgpu/drm-amdgpu-fixes

don't feed into linux-next directly, but only appear once they are pulled i=
nto
drm-fixes, so it would be good to close this gap.

Well, actually with drm-tip/drm-for-linux-next they have a direct feed into
linux-next since two days, but pending-fixes lacks them.

Thanks,
Danilo

[1] https://gitlab.freedesktop.org/drm/tip/-/tree/drm-for-linux-next-fixes
