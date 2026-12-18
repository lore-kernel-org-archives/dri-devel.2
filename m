Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D676606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mwvKdBYZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA366113516;
	Fri, 18 Dec 2026 10:09:18 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10218113516
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:09:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 2309C1A1B1B;
 Fri, 18 Dec 2026 10:09:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DF69C6054E;
 Fri, 18 Dec 2026 10:09:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5154D103C10BC; Fri, 18 Dec 2026 11:09:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797588548; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=9Fm+avDdbHpW7Et0I/Fhy3PWIP/3p1jZqS2O5DcGo6U=;
 b=mwvKdBYZ4e5BamAoonbyUGEkbIMmKHYSAkp/MyOl4wKDNUWyUblnIjmGa7NBGcl015M7rt
 ZbBY3qIuem+PaTksC5pU7/tfMEG2NEN1749yQQQ8Ktm5J5VlcPaOg4jkTB2v5+n45OcOKA
 xVey0CdRh4MvXhMpSebCKUKGZw7HZk4BnptmxhHz/0Gi4CLCGVBMbKGJA5eIQis4yk7Lzr
 7tfY/QlKQ2VMua8nBXj94aQH/W679Bk7PWHdpFffNzYr2yz6IfTtnnBKiCnHD9GE7CTfNh
 PHUvbBI+4RcqbTAEc/G7VD8JLsRhy1onY7vt2fjgpz8jl5DAroDNc8djhfeZXg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/7] rust: drm: add bridge consumer abstractions
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
In-Reply-To: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
Date: Fri, 18 Dec 2026 11:08:56 +0100
Message-Id: <179758853675.846452.16436137284901992024.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Albert,

> Add a Rust abstraction for the DRM bridge subsystem, covering
> the consumer side of the bridge API.
>
> `Bridge` wraps a reference-counted `struct drm_bridge` and
> implements `AlwaysRefCounted`. It exposes consumer-side
> operations (attaching the bridge to an encoder chain,
> filling connector modes, and reading EDID data and notifying
> hot plug detection status) and provides the `from_of_node()`
> associated method for looking up a registered bridge by
> device tree node.
>
> `AttachFlags` wraps `enum drm_bridge_attach_flags` and allows
> combining the flags passed to `attach()`.
>
> Since `of_drm_find_and_get_bridge()` is a static inline stub
> when `CONFIG_OF` is disabled, add a C helper so that it is
> always callable from Rust bindings.
>
> Following patches will handle the producer side.
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

...

> +/// Flags for [`Bridge::attach`].
> +#[derive(Clone, Copy)]
> +pub struct AttachFlags(bindings::drm_bridge_attach_flags);
> +
> +impl AttachFlags {
> +    /// When this flag is set the bridge shall not create a drm_connector.
> +    pub const NO_CONNECTOR: Self =
> +        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}

Just a wild thought here...

Maintaining the non-DRM_BRIDGE_ATTACH_NO_CONNECTOR variant is annoying, and
getting rid of it is a painful work. So I wonder whether the bridge rust
side addition would be an opportunity to enforce
DRM_BRIDGE_ATTACH_NO_CONNECTOR for all bridges using rust.

That would be an incentive to migrate drivers to a
DRM_BRIDGE_ATTACH_NO_CONNECTOR-only implementation (or a disincentive to
write rust bridge drivers?).

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

