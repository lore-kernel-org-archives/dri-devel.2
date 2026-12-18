Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE7E606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4sDbVdA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4724D10E9B5;
	Fri, 18 Dec 2026 19:29:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4D8E113A41
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 021C662288;
 Fri, 18 Dec 2026 19:29:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC2C1F000D9;
 Fri, 18 Dec 2026 19:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622142;
 bh=LcKmgN6/4KQoOBLMp8X99kXlvDtCYtd3IIyI9TxkcqA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q4sDbVdA78mW7mpZa+xdTK8xQD4tOJEqG0SjYdiWwCyCxiXRpaHwqaBNr68oBIIuf
 Kq1BgSUVD0dHwGHz5lkLsV4nOQvBhSFuiv45SUunkm62C/krLyzY8gor8/bk1zwdjG
 4sfKtrZWav14Gz+1FS7IaOMZvK0oEts6xhLvwta5BAVuxroTYuzMWCr1es69Sr1Fut
 cNCrcUrQbzu/PFc1KEi0zlJwH8Skx0RM4csUv2b5RfcyqOeVQxLTP4b90MZdk+MDv6
 VXHzZT95bQ2yJbrjwHGUlOIytuFE3plrZCWshz+CBafKCj8aPcBoDhYJHS1JXZES+K
 D6zKzJQCDD30g==
Message-ID: <sashiko-outbox-278511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:29:02 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/connector: false mode_config.mutex lock contract races
  connector->encoder
- [Medium] drm/connector: runtime possible_encoders mutation races
  getconnector/routing
- [Medium] drm/connector: drm_connector_detach_encoder() leaves stale
  encoder->crtc/state
- [Low] drm/connector: drm_connector_detach_encoder() docs errno but
  returns 0
--

commit 72cca7771e0a7277cad3becc6c910987a1726e98
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/connector: Add a way to detach encoders

This commit adds drm_connector_detach_encoder() to clear an encoder bit from
connector->possible_encoders and reset connector->encoder, and documents
dev->mode_config.mutex locking for runtime attach and detach calls.

> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connec=
tor.c
> index 8a0967f3daf6f..e6598c8b9e1db 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -811,6 +811,13 @@ EXPORT_SYMBOL(drm_connector_attach_edid_property);
>   * restrictions between encoders and crtcs are exposed to userspace thro=
ugh the
>   * possible_clones and possible_crtcs bitmasks.
>   *
> + * When called at runtime, i.e. after the device has been registered and=
 can
> + * race with a modeset, the caller must hold dev->mode_config.mutex: the
> + * WARN_ON below reads connector->encoder, which the atomic commit path =
writes
> + * under that lock (drm_atomic_helper_update_legacy_modeset_state()). Ca=
lls
> + * made during device initialization, before the device is registered, n=
eed no
> + * lock as no modeset can be in flight.
> + *

[Severity: Medium]
Does dev->mode_config.mutex actually serialize connector->encoder against
drm_atomic_helper_update_legacy_modeset_state()?

Both this comment and drm_connector_detach_encoder() rely on that lock, but
drm_atomic_helper_update_legacy_modeset_state() neither holds
dev->mode_config.mutex nor accesses connector->possible_encoders.  For
non-blocking commits, drm_atomic_helper_commit() queues state->commit_work
after modeset locks are dropped, so commit_tail() updates connector->encoder
locklessly:

CPU0                          kworker
mutex_lock(&mode_config.mutex)
drm_connector_detach_encoder()
                              commit_tail()
                                ...
                                if (connector->encoder)
                                  WARN_ON(!connector->encoder->crtc)
  connector->encoder =3D NULL
                                  connector->encoder->crtc =3D NULL
                                    <-- NULL pointer dereference

Depending on timing, the same race can skip clearing encoder->crtc or
re-bind connector->encoder after detach returns, causing a subsequent
drm_connector_attach_encoder() to hit WARN_ON(connector->encoder).

enabled_show() in drivers/gpu/drm/drm_sysfs.c also reads connector->encoder
with READ_ONCE() without holding dev->mode_config.mutex, so the plain store
in drm_connector_detach_encoder() is a data race against sysfs.

[ ... ]

> @@ -837,6 +844,44 @@ int drm_connector_attach_encoder(struct drm_connecto=
r *connector,
>  }
>  EXPORT_SYMBOL(drm_connector_attach_encoder);
> =20
> +/**
> + * drm_connector_detach_encoder - detach an encoder from a connector
> + * @connector: connector to detach
> + * @encoder: encoder to detach @connector from
> + *
> + * If @encoder is the encoder currently bound to @connector (connector->=
encoder,
> + * set by the atomic commit path), the binding is cleared as well, so th=
at a
> + * later drm_connector_attach_encoder() does not hit the WARN_ON there.
> + *
> + * The caller must hold dev->mode_config.mutex when calling this at runt=
ime:
> + * connector->encoder and connector->possible_encoders are also accessed=
 by the
> + * atomic commit path under that lock
> + * (drm_atomic_helper_update_legacy_modeset_state()). Calling this during
> + * device initialization, before the device is registered, requires no l=
ock as
> + * no modeset can be in flight.
> + *
> + * Returns:
> + * Zero on success, negative errno on failure.
> + */
> +int drm_connector_detach_encoder(struct drm_connector *connector,
> +				 struct drm_encoder *encoder)
> +{
> +	connector->possible_encoders &=3D ~drm_encoder_mask(encoder);

[Severity: Medium]
Can mutating connector->possible_encoders at runtime under
dev->mode_config.mutex race with drm_mode_getconnector() and atomic encoder
routing?

drm_mode_getconnector() reads connector->possible_encoders before taking
dev->mode_config.mutex, and drm_connector_for_each_possible_encoder()
re-evaluates connector->possible_encoders on each iteration without checking
copied against out_resp->count_encoders:

CPU0 (runtime attach)             CPU1 (drm_mode_getconnector)
                                  encoders_count =3D
                                    hweight32(connector->possible_encoders)
                                  if (out_resp->count_encoders >=3D
                                      encoders_count)
mutex_lock(&mode_config.mutex)
drm_connector_attach_encoder()
  connector->possible_encoders |=3D
    drm_encoder_mask(encoder)
                                    drm_connector_for_each_possible_encoder=
()
                                      put_user(..., encoder_ptr + copied++)
                                        <-- writes past userspace buffer

A concurrent attach writes more encoder IDs than userspace allocated while
still returning the smaller count_encoders, and a concurrent detach leaves
trailing entries in the userspace array unpopulated.

update_connector_routing() also runs under dev->mode_config.connection_mutex
rather than dev->mode_config.mutex when calling best_encoder callbacks that
iterate connector->possible_encoders, so an atomic check can race with deta=
ch
and select an encoder being removed.

> +
> +	/*
> +	 * The caller must hold dev->mode_config.mutex (or run before the
> +	 * device is registered, when no modeset can be in flight):
> +	 * connector->encoder is written by the atomic path under the same
> +	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
> +	 * plain accesses are serialized against it.
> +	 */
> +	if (connector->encoder =3D=3D encoder)
> +		connector->encoder =3D NULL;

[Severity: Medium]
Does clearing connector->encoder here leave encoder->crtc and the atomic
connector state out of sync?

drm_atomic_helper_update_legacy_modeset_state() only clears
connector->encoder->crtc =3D NULL when connector->encoder is non-NULL.
Nulling connector->encoder here skips that cleanup on the next disable or
modeset, leaving encoder->crtc pointing to the old CRTC.

Because connector->state->best_encoder and connector->state->crtc are also
left intact, drm_connector_get_encoder() continues reporting the detached
encoder as active while sysfs enabled reports disabled, and the next atomic
commit with new_conn_state->crtc set writes connector->encoder back to
best_encoder.

> +
> +	return 0;
> +}

[Severity: Low]
Should drm_connector_detach_encoder() return void, or reject invalid or busy
states with a negative errno?

Its kernel-doc states that it returns negative errno on failure, but the
implementation has no error paths and unconditionally returns 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D38
