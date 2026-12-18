Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CDC606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RugqzJJz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4056510E09F;
	Fri, 18 Dec 2026 08:52:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B63E510E13B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:52:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 015CC605D2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:52:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0571F000D9;
 Fri, 18 Dec 2026 08:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583923;
 bh=Yv64S/wo15p8te7Nf7aFbZnwkErUtzXAuOmyZRp/6ME=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RugqzJJzyiiO6EI+Um0PX321289K5fWTNToxKWpua2WA3PeHVH4O4T642z8oZUcwl
 Ibcwj7o9pDUKUNlystdvKvWVV/t1WH6rbHi3F+ljfG4Xc44BYIM/Bev+QJl6oI1w+l
 twXgoErmobawe1QGzCgqqlg147A+/Uu+m1Xcra2++D2SmDzil0No1GUbaA1DffIlVG
 RRXW2cfNbbLoxw7QJvQflUEH9/pzA5681lFS0vKreEeMdF9+kzcJtQeHY+k72L8Grg
 UrsMZ2vY8qyrrhGGEdhNS/b8oOwEWFo86NOVTHHKKrzg4vyHA/yd4VL3WkA2p4SAgd
 phyJP8yaP+7xw==
Message-ID: <sashiko-outbox-277052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 04/29] drm/atomic_sro: Create documentation
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-4-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-4-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:52:03 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/atomic_sro: DOC overview contradicts
  atomic_sro_install_state call order
--

commit 6bf0b6b6b52383c67296a811f488d7a0eb1abbc8
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Create documentation

This commit adds an overview section to drm_atomic_state_readout.c and
includes the atomic State Read-Out documentation in
Documentation/gpu/drm-kms-helpers.rst.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index 5a320f6452874..02cb90634cfad 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
> @@ -16,6 +16,43 @@

[ ... ]

> + * The second phase is the installation. Once all states have been read
> + * out, &drm_mode_config_helper_funcs.atomic_sro_install_state walks
> + * through the &struct drm_atomic_sro_state and assigns each readout
> + * state as the object's current state. Before doing so, it calls the
> + * optional atomic_sro_install_state hook on each object. This gives
> + * drivers a chance to acquire the resources needed to keep the hardware
> + * state active, such as power domains, clocks, or interrupts. This hook
> + * cannot fail.

[Severity: Low]
Should "Before doing so" say "After doing so" here?

Both drm_mode_config_helper_funcs.atomic_sro_install_state and the
per-object hooks (such as drm_crtc_funcs.atomic_sro_install_state) specify
that the hook runs right after replacing the object's state.
drm_atomic_helper_sro_install_state() also assigns the state pointers first.

Following the overview wording could mislead driver authors into assuming
the object's current state has not been updated yet when the hook runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D4
