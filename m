Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8D2606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY9Vh/06
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 216961125E1;
	Wed, 16 Dec 2026 09:06:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F3B21125DE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:06:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4680D40349;
 Wed, 16 Dec 2026 09:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990231F01566;
 Wed, 16 Dec 2026 09:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411963;
 bh=7k5Tn8oD/O5kexm1S/7fGtxg+jWROx7HuEoZIo2lVuI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WY9Vh/06kLDFdLul/GuoeYRtErvDfHlP5H3X8Gs64dHr20j7pbqyomiicmoYHBsTM
 fK0Fn3r7p4Sc+NHT3BnmYXwrER4+kZDhzfbvA6TgPGmP+DypGOtwERz6XhllXQIDpn
 RA1KykLH6dE+iaGh4dKrMQZgrKu/AomkGE/bgEWc4Ky5rF941fphTx77CWYCHtbDRs
 wb8dUs50i6O1kJpqnLSWRiX439pVd9B4gCFyLHd8QhRnVUlrktzTv/qrsgTlLDXS2n
 u8/AafvsCbHUkUpf0Uaxr9iOL62wCEB7Ormut++obMUFROutLuKcf9OgHmg9ToSn5G
 WAH/mbB+AVPGg==
Date: Wed, 16 Dec 2026 10:06:00 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, 
 rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 1/7] rust: of: add Node type
Message-ID: <ayJUJtU-BgbDzyQd@houat>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="5nn5psm5abmw7fza"
Content-Disposition: inline
In-Reply-To: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5nn5psm5abmw7fza
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/7] rust: of: add Node type
MIME-Version: 1.0

Hi,

On Wed, Dec 16, 2026 at 09:44:19AM +0100, Albert Esteve wrote:
> Add a Rust abstraction for `struct device_node`, the device
> tree node type.
>=20
> `Node` wraps `struct device_node` type pointer and implements
> `AlwaysRefCounted`, allowing owned references to device
> tree nodes to be held. To do so, add C helpers to make
> them always accessible from Rust bindings, independently
> from the configuration.
>=20
> This abstraction is needed for subsequent patches, in particular
> for creating drm_bridge instances from a device's node.
>=20
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

The best practice right now is to use fwnodes and they already have a
binding. If we're going to build a safe abstraction over bridges, it
might be best to skip device_node entirely?

Maxime

--5nn5psm5abmw7fza
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJUdwAKCRAnX84Zoj2+
dp+UAX9DNF6zTwSEVZPnfMPdHEdNcSyC4PDPYcV+UY5Tu/fvS0qzymmWtHPxKsJ1
DOwUhvYBgIB8Sla0dwjEHCDQ1gKkubUASd+fbQ2YTc9CDH7LnD8MMdgqZhPWmzRZ
O4soGg+fPg==
=Owmt
-----END PGP SIGNATURE-----

--5nn5psm5abmw7fza--
