Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F259606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBbjnOW0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3EDE11352B;
	Fri, 18 Dec 2026 09:21:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B29B11352B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:21:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 17F32443E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:21:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC0E1F000D9;
 Fri, 18 Dec 2026 09:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585667;
 bh=i3Bbms/9MI8h9GlI4xrI2PN46RK2XzpCbJutGVnHGnA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XBbjnOW03XUhKCn2mQZGI0SJm04i7clg1w2lrf2QMeBbupn2ursCL5/0VtX+PtpZx
 MewUbRBtAhxBMIR4Lm6QOl9jcEwNV3oN5UawBwYCjEZIS9BpmEIvxt1sQ8R6alP1YA
 uqZ+lqyMrKxvZhNC2ma0U4djNQoz6aQY2aXtq08+PYic8GsUxpcJAFiCQG8NFSalaq
 4CASUOS1+F4wRWtpScRWDlwThH9VL/PnZF4aXrp2A2RmBxEla6U64fX2hQlM/pMzMg
 I2t1oQ2c3NANFMWrbQ8gdZq/wvtX6gpWbsBDE9s3wXc84XwZGQT4oW2GpwSQpxYU9p
 nSGberYvLTTTw==
Message-ID: <sashiko-outbox-277147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 16/29] drm/bridge: display-connector: Implement
 readout support
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-16-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-16-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:21:06 +0000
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
- [Medium] drm/bridge: display_connector_readout_state() ignores
  prev_bridge output format
--

commit 653a9abae01001416e95c0087498025120922638
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: display-connector: Implement readout support

This commit implements the atomic_sro_readout_state hook for the
display-connector bridge and wires up
drm_atomic_helper_bridge_compare_state() as its compare hook.

> diff --git a/drivers/gpu/drm/bridge/display-connector.c b/drivers/gpu/drm=
/bridge/display-connector.c
> index eb3412ec30a07..e23d069eca55d 100644
> --- a/drivers/gpu/drm/bridge/display-connector.c
> +++ b/drivers/gpu/drm/bridge/display-connector.c

[ ... ]

> +static int
> +display_connector_readout_state(struct drm_bridge *bridge,
> +				struct drm_atomic_sro_state *state,
> +				struct drm_bridge_state *bridge_state,
> +				struct drm_crtc_state *crtc_state,
> +				struct drm_connector_state *conn_state)
> +{

[ ... ]

> +	if (di->num_bus_formats && di->bus_formats)
> +		bridge_state->output_bus_cfg.format =3D di->bus_formats[0];
> +	else
> +		bridge_state->output_bus_cfg.format =3D MEDIA_BUS_FMT_FIXED;

[Severity: Medium]
Can this mismatch output_bus_cfg.format when the previous bridge implements
atomic_get_output_bus_fmts()?

During normal atomic check, display_connector_get_output_bus_fmts() delegat=
es
to prev_bridge->funcs->atomic_get_output_bus_fmts() when available.  Bridges
like ite-it66121 return a concrete format (MEDIA_BUS_FMT_RGB888_1X24) while
EDID parsing leaves display_info.bus_formats empty.

Readout instead sets MEDIA_BUS_FMT_FIXED, causing
drm_atomic_helper_bridge_compare_state() to report an output_bus_cfg.format
mismatch after every blocking atomic commit on those pipelines.

Copying prev_bridge_state->output_bus_cfg.format alone would also fall short
for bridges without atomic_get_input_bus_fmts (such as dw-hdmi-qp) or bridg=
es
that transcode between input and output formats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D16
