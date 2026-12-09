Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C030B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiwrBh08
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 309F611230A;
	Wed,  9 Dec 2026 14:38:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A8DF11230A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:38:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C3EF61FCC;
 Wed,  9 Dec 2026 14:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E4B1F00A11;
 Wed,  9 Dec 2026 14:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796827090;
 bh=UvImmrmzpqOAtpxMf1vKav8WeNT4SrJSe5/iVOYbrqA=;
 h=Date:Subject:Cc:To:From;
 b=kiwrBh08a6wvFjlZp3yKt3B+fSQEa9LrXspJ4Rwv4LH43uNGsNG3UOfhOCCw3kxzx
 VMw0gFv1RxYMwwNdPZ0XjAdrTtjhs4OtNf+UX9aSwsLD5Ace8ozCIdbV8UT+kM97Oq
 ruXYBU++tUVJYybo2M4DcBvCN3ljFmTZJsx1nE021iFpL7X5P9kwhf1ivKi0flWnG0
 hEon6c622eiAbHYHRXQuVkcy9aMo2ASJsj6ymilnYs6KYR8FaS2ghV7rPCWz9Ulz7n
 fBVjycLpn3EWs8bxXXLEQoAE3Tm7rhL0mvo/jdY+ZESh4AGxESvhCA//31YvAo7LBx
 OWrDQrEfURv/g==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 15:38:06 +0100
Message-Id: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
Subject: linux-next: switch to the unified DRM branch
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
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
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

Hi Mark,

The unified DRM branch discussed in [1] is now in place, with drm-rust as t=
he
first tree fully covered by it.

The branch contains drm-fixes, drm-next, the -fixes and -next-fixes branche=
s of
drm-misc, drm-rust, drm-intel, drm-xe and drm-amdgpu, and
drm-rust/for-linux-next. Conflicts between these inputs are resolved on our
side.

Eventually, it will also cover the other trees' for-linux-next branches, wi=
th
each tree retaining its own cutoff for the upcoming merge window, as descri=
bed
in [1]. For now, please keep their existing inputs. Their maintainers can a=
sk to
remove their separate -next/for-linux-next inputs once they are covered by =
the
unified branch.

You may continue to see some of the same conflicts you have been seeing so =
far
until the other trees have switched and their separate development inputs h=
ave
been removed. Merging the unified branch before the remaining DRM developme=
nt
branches should minimize conflicts in the meantime.

Could you please remove drm-rust/for-linux-next and drm/drm-next from linux=
-next
and add drm-for-linux-next from the drm-tip repository [2] instead?

Please wait for an ACK from the corresponding DRM maintainers.

Please keep drm/drm-fixes and drm-rust/for-linux-next-fixes for pending-fix=
es.
If you prefer, we can also provide a drm-tip/drm-for-linux-next-fixes branc=
h
analogous to drm-tip/drm-for-linux-next, but containing only fixes for the
current release.

Thanks,
Danilo

[1] https://lore.kernel.org/dri-devel/DMW50R7OLMBC.2937FMZK59SIH@kernel.org=
/
[2] https://gitlab.freedesktop.org/drm/tip.git
