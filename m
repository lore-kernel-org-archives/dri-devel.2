Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21485606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hae3vUX2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 768D011244E;
	Wed,  9 Dec 2026 16:20:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C912011245C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:20:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE59E625EF;
 Wed,  9 Dec 2026 16:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E64701F00936;
 Wed,  9 Dec 2026 16:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796833215;
 bh=S53JP/M/CapWSTVW7jXFbo3pj9tTie4dzkGy9egK3c8=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=hae3vUX25O5l7Cfp6z0lt1O+u0VWmOl1142GnHvVNQvHEmmk2X11i5kvIqK+fBQPg
 gmo4F4HjpXUuX+IS7A5o1ai+1KKNNlPQuQo4PdINenaVRxelPk5TF/sf/xgNDPYKDQ
 4rGv5EafuUzCYzMrMATQt7d+fXdRJYAK2DwzxHee7M7umQI9gsz5YtShMG+lc9OgbI
 ztGkjEC2l4lXiJPXzKKMCaY5Gqn8JdnRoqUTqhSrIwNy+IEuYMx/Hsqa0pPCFrPzOf
 NI64cKntMhucE6NpI9SXay4WpdVjGZNZ7Ifam4Se7uXRtT4ybn4O+b/WlI1EUkOSYr
 cf/9JPzyYnZOg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 17:20:09 +0100
Message-Id: <DNGC7OXN7MJZ.1EDSWRDAC5RU3@kernel.org>
To: "Daniel Almeida" <daniel.almeida@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
Cc: "Alvin Sun" <alvin.sun@linux.dev>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "Ke Sun" <sunke@kylinos.cn>,
 <rust-for-linux@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <driver-core@lists.linux.dev>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
 <BFF57EDD-D5E3-4426-B58E-EC97A9CC2546@kernel.org>
In-Reply-To: <BFF57EDD-D5E3-4426-B58E-EC97A9CC2546@kernel.org>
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

On Wed Dec 9, 2026 at 4:34 PM CET, Daniel Almeida wrote:
> What we discussed in the last meeting was to have Groups and VMs owned by=
 the
> registration data, and store indices in the file data. A user could then =
use
> the index to retrieve a borrow to the vm from the registration. This shap=
e fits
> tyr better, since our per-CSG scheduler will later have to borrow groups =
and
> this gets complicated if groups are owned by the file. Same reasoning for=
 VMs.

Indeed, the limitation hit by Alvin can be resolved, even though it might n=
ot be
relevant to Tyr anymore with that change.

> I expect only patches 4 and 7 to change. Note that Danilo is also working=
 on a
> SrcuTable abstraction that could be useful in the future, for a separate =
patch
> series. You can pick up the tyr conversion later, if you want.
