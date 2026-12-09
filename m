Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC31A606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQLIYFf8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CBE711258D;
	Wed,  9 Dec 2026 19:08:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE735112576
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E43DA60ABF;
 Wed,  9 Dec 2026 19:08:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6391F1F0092B;
 Wed,  9 Dec 2026 19:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796843327;
 bh=nraIMFJihN9He3enZ2QXdXY0cCVhE02fA1+ODPu9YEg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oQLIYFf8kKNbaSCi7jPuMjo3MKx9w9grFf8c3CP0v0SAeOClGp89iTzic256J+x+Q
 MlsFuTEJ0O0NHWhb78f8/CO83hjTqmJBOYoTGWSR4F9hCMHTg3OR5Ssd3rzgYj/ONQ
 6UO+ta405J07oW3d9M+PUSVWzhATA+GuS3qoHGzUwQxe8WwUjvXh/QAy3+l1toxGIi
 Su0F2XWr5vt2RZ9GUNvA17TxTgHtUY+K+2DMaYeLpzB4FmsavlOIZoVaPYeNyqJ+zB
 6IsI+7O9gNFEllk4jxxHiEiSY5oYcZ6G+yt0R27xeqeGXzt8Cz7mjIfa/Y3pj1qDDd
 3nhlilu9gfOWQ==
Message-ID: <sashiko-outbox-259427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
To: "Daniel Almeida" <daniel.almeida@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-pwm@vger.kernel.org,
 linux-clk@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:08:46 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: clk: set_rate() called before ExclusiveClk::new() in doc
  example
--

commit fa97879c5ebca0a1a56c6d17c55f9a8b134ef457
Author: Daniel Almeida <daniel.almeida@collabora.com>

rust: clk: add `ExclusiveClk`

This commit adds ExclusiveClk<T> to rust/kernel/clk.rs, which acquires
clock rate exclusivity via clk_rate_exclusive_get() and releases it via
clk_rate_exclusive_put() on drop or into_inner().

> diff --git a/rust/kernel/clk.rs b/rust/kernel/clk.rs
> index f4f2f8d046af5..bf614f3834d63 100644
> --- a/rust/kernel/clk.rs
> +++ b/rust/kernel/clk.rs
> @@ -802,6 +802,108 @@ fn drop(&mut self) {

[ ... ]

> +    /// fn lock_rate(dev: &Device<Bound>) -> Result<ExclusiveClk<Enabled=
>> {
> +    ///     let clk =3D Clk::<Enabled>::get(dev, None)?;
> +    ///     clk.set_rate(Hertz::from_mhz(24))?;
> +    ///
> +    ///     ExclusiveClk::new(clk)
> +    /// }

[Severity: Low]
Does this example have a race between clk.set_rate() and
ExclusiveClk::new()?

clk_set_rate() drops clk_prepare_lock() while the clock is still
unprotected, and clk_rate_exclusive_get() later locks whatever rate is
currently active and always returns 0:

CPU0                              CPU1
clk.set_rate(24 MHz)
                                  clk_set_rate(other_rate)
ExclusiveClk::new(clk)  <-- locks other_rate and returns Ok

Drivers copying this pattern on a shared clock could silently lock the
wrong rate.  Calling ExclusiveClk::new(clk)? before clk.set_rate()
closes the window, since clk_set_rate() unprotects, updates, and
re-protects the rate under a single clk_prepare_lock() critical section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-clk-type-s=
tate-v7-0-98ad23e9dc4d@collabora.com?part=3D5
