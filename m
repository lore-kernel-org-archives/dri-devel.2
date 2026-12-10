Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49E8606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEFILXus
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FDE5112BCC;
	Thu, 10 Dec 2026 15:01:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49576112BCC
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:01:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6684962D52;
 Thu, 10 Dec 2026 15:01:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCAA1F0092B;
 Thu, 10 Dec 2026 15:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796914860;
 bh=hUojRYgtKl45TU6Hmiok/lmy+nylogkuVOpDnEZZlLU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=dEFILXus3VtvPhFGQRTpRLlhItkaDVGci6yNrvtofOz2An/spbpbC0rSY/eC0qItY
 +sAqG+gOYiIPn6K7E24CT6lw6nHk2sXRacU1MMwDq2ps3StxUj7yBxasfZpXI9ehbP
 sTplp9A0RQa3uHFotSlar5eR3ULWYvF4ygZq66QB/GQ/f2qbL27AZrG+A9DcsxaemN
 nVmmobuIH8QrmjB8firiEI2MwXSbN4YpeJgcjoWhYTadbDmh1lcRZ5eY7d49Z5GvAF
 7pPicySEFweydqdK8ogbg3PdiUZWHd2tum6P+wbfpDhamb4y7VsPfXd2ZLCKN9Pcvh
 EHA9TeHupjUTA==
Date: Thu, 10 Dec 2026 16:00:56 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
Message-ID: <axq-LARQE7pal48N@houat>
References: <CGME20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4@eucas1p1.samsung.com>
 <20261210142645.374219-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="ag37xegb54b6d4hz"
Content-Disposition: inline
In-Reply-To: <20261210142645.374219-1-m.szyprowski@samsung.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ag37xegb54b6d4hz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 03:26:44PM +0100, Marek Szyprowski wrote:
> panel_bridge_attach() only initialized the connector state when the DRM
> device was already registered, relying on the driver's initial state
> setup (drm_mode_config_reset() or drm_mode_config_create_initial_state())
> to do it otherwise. That is not enough if the attach, which is called from
> the panel driver's probe, runs after the initial state was created but
> before drm_dev_register() has set the registered flag. The connector then
> has no state at all.
>
> This race happens rarely on Exynos4412 based Trats2 board. The connector
> state stays NULL, which triggers a WARN in
> drm_atomic_helper_connector_duplicate_state() from fbcon, and later
> makes userspace (i.e. modetest) crash the kernel with a NULL pointer
> dereference in drm_atomic_connector_get_property(). Adding a delay
> between the initial state creation and drm_dev_register() makes it
> reproducible on every boot.

That sounds like we should address the source of this instability then.
If the state was never created then we would have a 100% crash case but
the race you're describing suggests that there's another issue going
on.

I also think, and this might or might not be related to your issue, that
we should call private_obj_init before running the attach so that
bridges are always attached with a state.

Maxime

--ag37xegb54b6d4hz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxq+qAAKCRAnX84Zoj2+
dsLUAYDdfogWggVJKdvkXa58s4B0i7KvWkKp8kA/OgGrD94XisJV+JZW4lhItY94
kEk/AEgBf3OcZgkyaecdbWF79ksdWbjE8p4S6Rl9JehQjR0FNDLhsUwMao0cMGKg
XuReOg9yxQ==
=j4tr
-----END PGP SIGNATURE-----

--ag37xegb54b6d4hz--
