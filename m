Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FED8606A335
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKC5V8rd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC95110E5B5;
	Fri,  4 Dec 2026 08:30:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 706BC10E5B5
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:30:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 271924245B;
 Fri,  4 Dec 2026 08:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96091F000C2;
 Fri,  4 Dec 2026 08:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796373014;
 bh=xVfRNFpExVHIbBikvYXFXci3DkU2zs15eX0y3pUkdmg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YKC5V8rdncuZWLY4eLUHnltM/HuhPYyjxm5DhR1JmqMr91Du4wfLGWPlGEBxrycuw
 acZAbnSF3h6yQbFhLPuq+6yzIlSQch3U9Aoub5VsLsAvBZputUUm0nAKbRC2rvYFtr
 HCLUGH5quzRw/tUFNMvtJb1aspwcRXAWsGd2h8IapUCU2cye/gul4QmWSxOD9amPfU
 lUUnYwgqOod8Pyj9QET6hyg7kNQuMiR+s6eaklcdKIppVxmF88niL0q5dZgghb6tNN
 fxEnVgbX6biCEdL9XQ4z1LpRRKJOx9ATMvIIjXYGLkSYarxERkUvOvtn1Pa/CUJnTq
 2yiFQRw3w3ZHQ==
Message-ID: <sashiko-outbox-249394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the IRQ
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
 <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:30:13 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: missing Fixes trailer for pre-existing IRQ locking
  bug
--

commit b6c291a68430244d8dc07950cbce40fae93ba19b
Author: Guillaume La Roque <glaroque@baylibre.com>

> drm/meson: serialize OSD state updates with the IRQ
>
> Use event_lock when the IRQ consumes the cached OSD state and when atomic
> flush publishes the commit flags, matching the lock held by plane update.
>
> Clear the cached enable state under the same lock before disabling the
> primary hardware. This prevents the IRQ from programming it during
> teardown and prepares the shared state handling for a second OSD.
>
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>

[Severity: Low]
This fixes a pre-existing race where meson_plane_atomic_update() held
event_lock while meson_crtc_irq(), meson_crtc_atomic_flush(), and CRTC
disable accessed the cached OSD state without it.  Should this include:

  Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controll=
er")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-meson-g12a=
-osd2-v4-0-ad356340dbd6@baylibre.com?part=3D7
