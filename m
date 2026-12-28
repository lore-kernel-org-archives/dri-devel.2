Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C02606A685
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8ZzsPVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD6D910E0AD;
	Mon, 28 Dec 2026 14:35:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F22D10E0AD
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:34:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0E5FA41609;
 Mon, 28 Dec 2026 14:34:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633F01F000DB;
 Mon, 28 Dec 2026 14:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798468494;
 bh=zvM+BVk8FN04AGHVb49tIo32sTXGezuYJVpUYZw75EI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c8ZzsPVU2JwnCIn6wWTraccxyf60snN4mL56OOrIRy3twKMYtwzHsdzteWWktq8+J
 X+JRD9xYhwKlHKozgq5xK70Wk7ojHJm+7XyVJTXIAVBucRQeqhFD4dQDHCbgWhwH/A
 EpLKrGXBWUdkve5oL97X6LMtmckHqwcL8oWijqAIiEtOhumvcroaCavyal2D/yKMLd
 WU39FDKyXstWUT7yuBt//xEleb6reQA5HOG3o6OAYrFvKsD8ZGI4KibKmKMXCp08XV
 SdC6o+55hOpiE3O/yZU7Y3O1Z5NLbgJEvvaV7/KR1Mh+1xi74XLWh1eHHsfgdcB4Zd
 yPmAdRwhP5Q8Q==
Message-ID: <sashiko-outbox-290537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boost clocks when booting
 GSP-RM on FSP architectures
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
 <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:34:53 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nova-core: Gh100::boot() arms unload_guard before enabling
  FSP clock boost
--

commit 4567cda3cee17ea32e20f58f8a1b4030d2eb25db
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: gsp: boost clocks when booting GSP-RM on FSP architectures

This commit queries FSP for clock boost support, advertises it in GSP_INIT,
enables clock boost before booting GSP-FMC on Hopper/Blackwell, and
disables it during unload.

> diff --git a/drivers/gpu/nova-core/gsp/hal/gh100.rs b/drivers/gpu/nova-co=
re/gsp/hal/gh100.rs
> index ef908649b3fd9..df7ac8efedcfa 100644
> --- a/drivers/gpu/nova-core/gsp/hal/gh100.rs
> +++ b/drivers/gpu/nova-core/gsp/hal/gh100.rs

[ ... ]

> @@ -172,6 +184,7 @@ fn boot<'gpu>(
> =20
>          let fsp =3D unload_guard.1.fsp.as_mut().ok_or(ENODEV)?;
> =20
> +        fsp.send_clock_boost(dev, ClockBoostState::Enabled)?;
>          fsp.boot_fmc(dev, &fb_sizes, &args)?;

[Severity: Medium]
Should unload_guard be armed after send_clock_boost(Enabled) succeeds?

Because unload_guard is already active here, an error from
send_clock_boost() drops the guard and runs FspUnloadBundle::run() even
though clock boost was never enabled and boot_fmc() was never called.

FspUnloadBundle::run() then polls for GSP halt and sends an unpaired
ClockBoostState::Disabled command, since send_clock_boost() only checks
clock_boost_supported().  After a timeout in Falcon::recv_msg(), that
overwrites FSP EMEM at offset 0 and adds another 2-second stall.

Extracting ctx.fsp and enabling clock boost before constructing
unload_guard would avoid running the unload path on this failure while
keeping the same drop order relative to args.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gb-clk-boo=
st-v1-0-d420211c3024@nvidia.com?part=3D5
