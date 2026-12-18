Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E41606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux477wsr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 631C910E3E4;
	Fri, 18 Dec 2026 08:59:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AF4D10E3E4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:59:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 52F2761CCD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:59:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3FC1F000D9;
 Fri, 18 Dec 2026 08:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797584356;
 bh=cXe+KlTdG5qDewNcfp9thKkJSDD6Z9i3A7E+dEcFC7c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ux477wsrRl8tToNufg3EwiMRMRO5LrCgac9j+IfKb4D9rqSs2UYbL7DDM5ven7TmA
 Ct8r7jaAYLuzUK0/EtYlJsh9+CRC4Mn7/P7Vf7pWLRDn4GnvnpYr3rBJHJXvyvekiu
 N3DFfrDYt9XsnQHhGPChFr2hY42A5Jfv9+urIfVdVKxFRyl61R9EzXuOspL0Xh/wL0
 8Aa3CJXQhaW5nXSxD04rZ4Hrsb36RXRV4FETZblnbMUCZJ4xc+fpwThGyYMzSQ8LwW
 f9/wNDeU73crHQqr6E2pnMsCWWoO2Xx3tpYVmSiIIjFfO3kqI554LaXmY79WzPhXY/
 qEM7OW5mpJbNg==
Message-ID: <sashiko-outbox-277082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/29] drm/atomic_sro: Create drm_atomic_sro_state
 container
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-1-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-1-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:59:15 +0000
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
- [Low] drm/atomic_sro: missing locking and sleep-context docs for
  exported SRO APIs
--

commit 2937c170a1014bd0b8ee7c9fdcac41b344e6996e
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Create drm_atomic_sro_state container

This commit adds struct drm_atomic_sro_state and exported helpers to
allocate, free, print, and access per-object hardware readout states for
planes, CRTCs, connectors, and private objects.

> diff --git a/include/drm/drm_atomic_state_readout.h b/include/drm/drm_ato=
mic_state_readout.h
> new file mode 100644
> index 0000000000000..4b1a92291cc12
> --- /dev/null
> +++ b/include/drm/drm_atomic_state_readout.h
> @@ -0,0 +1,227 @@

[ ... ]

> +/**
> + * struct drm_atomic_sro_state - container for the states read out from =
hardware
> + *
> + * Holds the state of the KMS objects of a &struct drm_device as read
> + * out from the hardware, before they are installed as the current
> + * state of those objects. It is the output of
> + * &drm_mode_config_helper_funcs.atomic_sro_build_state, and the input
> + * of &drm_mode_config_helper_funcs.atomic_sro_install_state.
> + *
> + * Drivers should use drm_atomic_sro_get_plane_state() and its CRTC,
> + * connector and private object counterparts to look up a state, and
> + * the matching drm_atomic_sro_set_plane_state() functions to store one.
> + *
> + * A container is allocated with drm_atomic_sro_state_alloc() and freed
> + * with drm_atomic_sro_state_free().
> + */
> +struct drm_atomic_sro_state {

[Severity: Low]
Should the kernel-doc for struct drm_atomic_sro_state and its exported
helpers document their locking, serialization, and sleep-context
requirements?

struct drm_atomic_sro_state has no internal lock or reference count, and
the accessors do not assert modeset locks.  Direct callers need to know
which external serialization or modeset locks are required to avoid racing
on state entries such as state->num_private_objs.

drm_atomic_sro_state_alloc() also sleeps via GFP_KERNEL allocations and
drm_atomic_sro_state_free() calls atomic_destroy_state(),
drm_connector_put(), and drm_dev_put(), so both require process context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D1
