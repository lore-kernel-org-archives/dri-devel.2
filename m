Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA12606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pyowdyL+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4136D10E488;
	Sun, 20 Dec 2026 12:11:30 +0000 (UTC)
X-Greylist: delayed 364 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 12:11:23 UTC
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9141710E784
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:11:23 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=sgoAF9nf6q4jaeU5t8lVxckwapDUr5gWEUiXTnUcdQE=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768681; v=1; x=1798373481;
 b=pyowdyL+nqI7taZo2y4nRUksYckxxOkn40J5Ce90dCh2x/geMDmKL2NEslaA+0ba9ZmK8F8Z
 y4O2v8/+6VhTxCWA7XHMrHat0wlKNGWv2hu441E/c+eOmh1N6Ma9Gs3JYM65aNHjaJJWp4p6ZTM
 8/SPsGx2Gb4prnp4TDOlf6cc=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 54f344bd985c80b5;
 Sun, 20 Dec 2026 12:05:14 +0000
X-Mizu-Trace-ID: 54f344bd985c80b5
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Rob Herring <robh@kernel.org>,
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org,
 luca.ceresoli@bootlin.com
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
In-Reply-To: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
Message-ID: <1797768307583.5a566192de92469db819056e8af53da5@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:05:14 +0000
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Additionally, `I2cAdapter::as_raw()` is made to `pub(create)` so
> it can be passed to the C side.

I'd rather this be `unsafe fn` instead of `pub(crate) fn`. The pointer
it returns has no lifetime tied to it once it leaves the method --
nothing stops a future caller elsewhere in the crate from storing it
past the borrow that proved it valid, and that's exactly the shape of
bug that was just reported in i2c::Registration (UAF when a client
outlives its adapter: https://github.com/Rust-for-Linux/linux/issues/1282).

`pub(crate)` just makes it reachable; `unsafe fn` makes every caller,
here and in the future, write down why their use is sound, which is
the bar every other FFI boundary in this file is already held to.

Cheers
Igor
