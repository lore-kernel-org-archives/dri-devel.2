Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90980606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2QTWxs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0259E10EBCF;
	Fri,  4 Dec 2026 04:23:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC80410EBCF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:23:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0824560F9A;
 Fri,  4 Dec 2026 04:23:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203BD1F000C2;
 Fri,  4 Dec 2026 04:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796358189;
 bh=ACemdL9lbzXS58OkrGW3zN9qprAOnoz3Rv3mvZ3qXYU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H2QTWxs4ME6DFaEl3J/zjGHgTr9XyFBoylcc79gygJELgKnFTviBHETy+g7QEoEQM
 /vmyKkNMidj8KxTH9M/1IEsh1opK3nfMC6Ew9fZxXXXSlmUN6nJbYs0bcRA+AtGeDP
 ArV7EEt2fJGLXl60DHrYIe4wysHoGaCjTcLweP7Qi6/ZX3tICzc/26XW8civepgC1J
 ul88PPGFUr2VXLclhGABeJVag5eEh+c6Ti3AzDKzYcZR4qHPqP2Ne9dF/bYCcNH1IO
 ElP55ek7ypOqGVx94aL9hpV74USO5kJ56YVW2go7Pk5MlWNsm2PIv7Kr6o/k+tUz8P
 3iq/i9vnGWD1Q==
Message-ID: <sashiko-outbox-249082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>,
 "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 04:23:08 +0000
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
- [Low] gpu: nova-core: missing Fixes trailer on Gsp::boot() bug fix
--

commit 98207279cdc5bb547610d262a73eeb91a465b0f1
Author: Alexandre Courbot <acourbot@nvidia.com>

> gpu: nova-core: gsp: boot: ignore events that are not load-and-execute
>
> Every GMC event received while waiting for the GSP_INIT reply currently
> goes to the load-and-execute dispatcher, which rejects anything else
> with EINVAL. An unrelated event thus fails the boot, where OpenRM
> carries on.
>
> Rename the dispatcher to try_handle_load_exec_event() and return None on
> unrelated events so boot() logs and ignores them instead. A failing
> load-and-execute handler remains fatal, as it leaves the GSP halted.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

[Severity: Low]
This fixes a boot failure introduced when Gsp::boot() was wired to pass
all GMC events during GSP_INIT to handle_load_exec_event().  Should this
include:

  Fixes: 3662e69cb0da ("gpu: nova-core: switch to the r000 GSP firmware")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-r000-follo=
wups-v1-0-17164ae87e31@nvidia.com?part=3D5
