Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E947606A338
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na3zvQWE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A24FD10FB9D;
	Wed, 23 Dec 2026 12:59:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4D9710FAF1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:59:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A5DA43801;
 Wed, 23 Dec 2026 12:59:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA161F000DD;
 Wed, 23 Dec 2026 12:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030756;
 bh=YpzHJdPLzsXaVEgG/XKy2RY2+vr4AXDW1sTl9VA7hZg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Na3zvQWE2qOQEFdRJZW2MRqtlFUIRn50MrZgtzyCsFV+5Djp50TM89ykTdZec3aKf
 X6+/h+fIlohtRlQvCxS7K2ktSz/aB1B1mq9GeBl1OVHIrXd+BXZGO2WYqVMuLRSyws
 TVUdFMNHEcCFxFMw9JJE9UD4X+kUU3TxdTBY5lNxlHD4OxDnv1rWh83PcAwqz3d8Ky
 Y0vdf0a9OqL95FzGr+B/AGowQMyzVLvrqyxeqYqtDDSVR/MoqTP6woF0cGR8JGJY1a
 3jtg1rZwPh0EN55O4wlR/fjM/QKsU9/He81L5BGZf1SUyo1bskrvl0K8z5rmlzGwqH
 aSieAPy8FDqlw==
Message-ID: <sashiko-outbox-286182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 27/27] drm/tests: hdmi_state_helper: Cover HDMI 2.1 FRL
 rate negotiation
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-27-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-27-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:59:16 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/tests: stale commit message contradicts
  drmm_connector_hdmi_init() API
- [Low] drm/tests: duplicated test bodies in FRL rate and TMDS fallback
  tests
- [Low] drm/tests: manually clearing FRL ops instead of reusing HDMI 2.0
  template
--

commit c1b3e90999ed6bc8210aad5894e3bc9ba937bc5a
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi_state_helper: Cover HDMI 2.1 FRL rate negotiation

This commit adds KUnit tests to drm_hdmi_state_helper_test.c covering
HDMI 2.1 FRL fallback to TMDS when the sink or source lacks FRL
support, source FRL rate capping, and clamping or ignoring of
out-of-range preferred rates returned by frl_rate_valid().

> Since the source side limits are set up by the driver prior to
> drmm_connector_hdmi_init(), let the test connectors provide them.

[Severity: Low]
Is this paragraph still accurate?

This patch does not modify __connector_hdmi_init(), and
drmm_connector_hdmi_init() already sets max_frl_rate_per_lane and
max_frl_lanes from hdmi_funcs rather than expecting the driver to
configure them on the connector beforehand.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index ef7dcafa900c4..79ca9b4e9f40c 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -3158,6 +3203,347 @@ static void drm_test_check_frl_reject_rate(struct=
 kunit *test)

[ ... ]

> +static void drm_test_check_frl_source_unsupported(struct kunit *test)
> +{
> +	struct drm_connector_hdmi_funcs hdmi_funcs =3D accept_frl_connector_hdm=
i_funcs;
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +
> +	hdmi_funcs.max_bpc =3D 12;
> +	hdmi_funcs.supported_hdmi_ver =3D HDMI_VERSION_2_0;
> +	hdmi_funcs.frl_configure =3D NULL;
> +	hdmi_funcs.frl_set_ltp =3D NULL;
> +	hdmi_funcs.frl_tx_start =3D NULL;
> +	hdmi_funcs.frl_tx_stop =3D NULL;
> +	hdmi_funcs.frl_fallback_tmds =3D NULL;
> +	hdmi_funcs.frl_rate_valid =3D NULL;

[Severity: Low]
Could this start from scrambler_connector_hdmi_funcs instead of copying
accept_frl_connector_hdmi_funcs and clearing the FRL callbacks?

scrambler_connector_hdmi_funcs already provides the same HDMI 2.0 setup
with all FRL fields zeroed, which also avoids breaking this test if new
FRL fields are added to accept_frl_connector_hdmi_funcs.

[ ... ]

> +static void drm_test_check_frl_source_rate_capped(struct kunit *test)
> +{
> +	struct drm_connector_hdmi_funcs hdmi_funcs =3D accept_frl_connector_hdm=
i_funcs;
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_modeset_acquire_ctx ctx;
> +	struct drm_connector_state *conn_state;
> +	struct drm_display_mode *preferred;
> +	struct drm_connector *conn;
> +	struct drm_device *drm;
> +	struct drm_crtc *crtc;
> +	int ret;
> +
> +	hdmi_funcs.max_bpc =3D 12;
> +	hdmi_funcs.supported_frl_rate_per_lane =3D 8;
> +	hdmi_funcs.supported_frl_lanes =3D 4;
> +	hdmi_funcs.frl_rate_valid =3D NULL;

[ ... ]

> +static void drm_test_check_frl_rate_clamped(struct kunit *test)
> +{
> +	const struct drm_hdmi_frl_clamp_case *params =3D test->param_value;
> +	struct drm_connector_hdmi_funcs hdmi_funcs =3D accept_frl_connector_hdm=
i_funcs;
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_modeset_acquire_ctx ctx;
> +	struct drm_connector_state *conn_state;
> +	struct drm_display_mode *preferred;
> +	struct drm_connector *conn;
> +	struct drm_device *drm;
> +	struct drm_crtc *crtc;
> +	int ret;
> +
> +	hdmi_funcs.max_bpc =3D 12;
> +	hdmi_funcs.supported_frl_rate_per_lane =3D params->max_rate_per_lane;
> +	hdmi_funcs.supported_frl_lanes =3D params->max_lanes;
> +	hdmi_funcs.frl_rate_valid =3D params->frl_rate_valid;

[Severity: Low]
Could drm_test_check_frl_source_rate_capped() and
drm_test_check_frl_rate_clamped() share a helper or parameter table?

Both repeat the same setup, atomic enable retry loop, and connector
state assertions, and struct drm_hdmi_frl_clamp_case already carries
every parameter that differs between them.

Similarly, check_frl_fallback_to_tmds() copies the body of
drm_test_check_frl_reject_rate() right above it without updating
drm_test_check_frl_reject_rate() to call the new helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D27
