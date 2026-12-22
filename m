Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22538606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZFaTlPK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D32210F026;
	Tue, 22 Dec 2026 18:40:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 738FE10EF70;
 Tue, 22 Dec 2026 18:40:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 35C1944084;
 Tue, 22 Dec 2026 18:40:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49301F000DE;
 Tue, 22 Dec 2026 18:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964852;
 bh=w2/WTGxaO7FFZR9Ooypc7BkitHAF5ID/KQInwCGMcTw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QZFaTlPKGvvq2ARB60qcW534JYKrFpe9p0mTeQmzJt1PGWdxizHrAIms1Ivee3hef
 hugH5gzWT8o6ya5hNlzxJW2/Hj7f9uVw7MGMi5hvmqIhN4cql3HY/bipNiu7AaMbqP
 vLJsSRH9zKRtn3PiupXH2DwRLej1C1Cwp9UyOVENHA5Ras8ByExp3rIhbfLopiXVh6
 wg/RvPOBQ+J6r2cY36ivmXTI/lhsgEEiD+/DGv0BBEWfToB8AVKoRa6WDyljXcEIzV
 1TpQYfO7mIdUbS1u80lxUXj0yqxerTxu7PMKSl1s9ABRB4CET+oic+fVe/lIKExKhN
 680H/JOUUFuOQ==
Message-ID: <sashiko-outbox-284833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/20] drm/i915/alpm: Program zero-based LFPS half
 cycle duration
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-2-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-2-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:40:51 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/alpm: missing Fixes trailer for commit 295099580f04
--

commit 0d9bdf8ce7a35a4812aab075342b1bacdf1825e3
Author: Animesh Manna <animesh.manna@intel.com>

> drm/i915/alpm: Program zero-based LFPS half cycle duration
>
> The LFPS Half Cycle Duration field, as well as the First and Last LFPS
> Half Cycle Duration fields, in PORT_ALPM_LFPS_CTL are zero-based: per
> Bspec the value programmed must be N_Symbol - 1. The number of symbols
> was programmed directly, making each half cycle one symbol clock too
> long.
>
> Subtract one in the PORT_ALPM_LFPS_CTL_LFPS_HALF_CYCLE_DURATION,
> PORT_ALPM_LFPS_CTL_FIRST_LFPS_HALF_CYCLE_DURATION and
> PORT_ALPM_LFPS_CTL_LAST_LFPS_HALF_CYCLE_DURATION field macros so the
> programmed value matches the zero-based field encoding.
>
> Since the fields now encode 1 to 32 symbols, update the bounds check
> in _lnl_compute_aux_less_alpm_params() to accept a half cycle of 32
> symbols and reject 0, which cannot be encoded.
>
> v2: Adjust half cycle bounds check for zero-based encoding. [sashiko]
> v3: Drop Bspec reference from the code comment. [Jani]
>
> Bspec: 71632
> Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
> Signed-off-by: Animesh Manna <animesh.manna@intel.com>
> Reviewed-by: Jouni H=C3=B6gander <jouni.hogander@intel.com>

[Severity: Low]
This looks like a bug fix for the zero-based LFPS half cycle duration
register encoding.  Should this include:

  Fixes: 295099580f04 ("drm/i915/psr: Add missing ALPM AUX-Less register de=
finitions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D1
