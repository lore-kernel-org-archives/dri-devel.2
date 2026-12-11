Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F03F606A6A6
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+P3NkA/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88EB110E002;
	Fri, 11 Dec 2026 16:40:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7F8D10E002
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:40:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8AA1F63721
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:40:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF541F01564;
 Fri, 11 Dec 2026 16:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797007210;
 bh=Hqt68OBcEtTbuNGL1n8QL3I3rZkRI5ee/+446Wmpc3w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=J+P3NkA/Zm4LbV0OjC98FC2rP6r/F9FX615jjjLsNYzP6WevUFUuqQuKYa4Nph8lE
 StIPWSVh06nNLpS4gA1Tv9ZZKPLEJmyXboN/hmM1drbze0up13R9dfOaQpI/cG2q2p
 BJKHQtofW6cFJ6ggauu/UOJokKgvO9Qls8aLhsGVQUUfLPVqjJAiDk79P3SEDdmsGM
 Bx76PkNsZA96SL+w16fvGdf2eUnf+GiykjD8fJGTJVKxjhoqlaGnGpndfHsybAeMHH
 2io5Qm8FNhf63FvXSsh98i5e6ZSTaRdmfvuB88TNxQu1+SaoVUpJaavIu5JYsV2Bo0
 Gmj0oP2wZEhmQ==
Message-ID: <sashiko-outbox-263985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/30] drm/bridge: Handle bridges with hardware
 state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-5-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-5-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:40:09 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/bridge: undocumented install order and locking for SRO
  bridge install
- [Low] drm/bridge: inconsistent SRO skip-readout check in
  drm_bridge_attach()
- [Low] drm/bridge: redundant NULL check on bridge->funcs in
  drm_bridge_attach()
--

commit 13eb8040e954f6550e855cdbfd052dd88ff199fc
Author: Maxime Ripard <mripard@kernel.org>

drm/bridge: Handle bridges with hardware state readout

This commit adds state readout and state installation wrappers for DRM
bridges and registers bridges supporting state readout with a dedicated
drm_private_state_funcs vtable.  It also introduces the
atomic_sro_install_state hook in drm_bridge_funcs.

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f689..2682c2489ef81 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c

[ ... ]

> @@ -564,6 +565,117 @@ drm_bridge_atomic_create_priv_state(struct drm_priv=
ate_obj *obj)

[ ... ]

> +static void
> +drm_bridge_atomic_install_priv_state(struct drm_private_obj *obj,
> +				     struct drm_private_state *priv_state)
> +{
> +	struct drm_bridge *bridge =3D drm_priv_to_bridge(obj);
> +	struct drm_connector_state *conn_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
> +
> +	if (!bridge->funcs->atomic_sro_install_state)
> +		return;
> +
> +	/*
> +	 * &drm_mode_config_helper_funcs.atomic_sro_install_state
> +	 * installs the connector and CRTC states before the private
> +	 * objects ones, so we can look up the pipeline through the
> +	 * current states. The state readout runs with all the modeset
> +	 * locks held, including the connection mutex.
> +	 */
> +	connector =3D drm_atomic_get_connector_for_encoder_locked(bridge->encod=
er);
> +	if (IS_ERR(connector))
> +		return;
> +
> +	conn_state =3D connector->state;
> +	if (!conn_state->crtc)
> +		return;
> +
> +	crtc_state =3D conn_state->crtc->state;
> +	if (!crtc_state || !crtc_state->active)
> +		return;

[Severity: Low]
Should the required locking and installation order be documented on
drm_mode_config_helper_funcs.atomic_sro_install_state (and the bridge
hook)?

drm_bridge_atomic_install_priv_state() requires connection_mutex and
relies on connector and CRTC states being installed before private
objects.  Those preconditions are only noted in this internal comment,
not in include/drm/drm_modeset_helper_vtables.h.

A custom atomic_sro_install_state implementation that installs private
objects first would silently skip bridge atomic_sro_install_state
callbacks, leaving active bridge resources unacquired until disable, or
hit a lock assertion if connection_mutex is not held.

[ ... ]

> @@ -677,11 +800,24 @@ int drm_bridge_attach(struct drm_encoder *encoder, =
struct drm_bridge *bridge,
>  			goto err_reset_bridge;
>  	}
> =20
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> +	if (bridge->funcs &&

[Severity: Low]
Is the NULL check on bridge->funcs redundant here?

drm_bridge_attach() already dereferences bridge->funcs->attach just above
and bridge->funcs->detach in the err_detach_bridge path, and
__devm_drm_bridge_alloc() requires funcs to be non-NULL.  Checking it
after an unconditional dereference can trigger static analyzer warnings.

> +	    (bridge->funcs->atomic_sro_readout_state ||
> +	     (drm_atomic_sro_status >=3D DRM_ATOMIC_SRO_SKIP_MISSING_READOUT)))
> +		ret =3D drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +						  bridge->name,
> +						  &drm_bridge_priv_state_funcs_with_sro);

[Severity: Low]
Should this check use =3D=3D instead of >=3D to match
drm_atomic_sro_can_readout()?

drm_atomic_sro_status is exposed as an unvalidated uint module parameter
(drm.atomic_readout), and drm_atomic_sro_can_readout() checks it with
exact equality:

drivers/gpu/drm/drm_atomic_state_readout.c:drm_atomic_sro_can_readout() {
	...
	if (drm_atomic_sro_status =3D=3D DRM_ATOMIC_SRO_SKIP_MISSING_READOUT)
		return true;
	...
}

With >=3D, any value above DRM_ATOMIC_SRO_SKIP_MISSING_READOUT assigns
drm_bridge_priv_state_funcs_with_sro to bridges without
atomic_sro_readout_state, letting them falsely pass
drm_atomic_sro_can_readout() while other KMS objects are rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D5
