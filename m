Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853D2606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTisBF/R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBE0510E5D3;
	Sat, 12 Dec 2026 18:44:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB9B110E5D3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:44:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86B9A437E7;
 Sat, 12 Dec 2026 18:44:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF881F01562;
 Sat, 12 Dec 2026 18:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101081;
 bh=m/Ljt9coblzGkDPY0l1wP2a7P1f5KtzoIUtFSA7YA6U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PTisBF/RU30tR9o/H7hYm+q0ZnmCh/GjkMImZ8xUiOA6RPtEW74wKEJlR1kCDNwK+
 av/Yzmtrw25DsDghmTwDIEe1aZhlGb+jBYUhdKioqHFfbELQvVYrbhY8fCjgdZTbUl
 2FuxJhn1HUuFtsoaQHZTMgQeccnHCHY88UMENc4Psav+kbKzADIQ/2WVqjVAKl9nho
 pCEvyaB/vuhOnpiDaNR2VlRLe9u5+kOYTLPl6kgw1Cz10r1L018ekTndFaE8lmWVZs
 lQrmFApFC0fW6TX9KsBKPs+yFTxp0Yhi+GpwZf4ULZFpF8AIQ3pGfmvhh6PGIDwEgJ
 1vOahDhbIFNyQ==
Message-ID: <sashiko-outbox-265912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 11/23] drm/bridge: Add out-of-band HPD notify handler
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-11-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-11-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:44:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: undocumented bridge_chain_mutex lock contract for
  oob_notify()
--

commit 4af567feb911d1a6c71e9a90b24ae2d035d5d97d
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: Add out-of-band HPD notify handler

This commit adds an optional oob_notify callback to struct drm_bridge_funcs
and invokes it for every bridge in the chain from
drm_bridge_connector_oob_hotplug_event().

> diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
> index a22a0bdf32515..4d54f4388f772 100644
> --- a/include/drm/drm_bridge.h
> +++ b/include/drm/drm_bridge.h
> @@ -540,6 +540,20 @@ struct drm_bridge_funcs {
>  	 */
>  	void (*hpd_disable)(struct drm_bridge *bridge);
> =20
> +	/**
> +	 * @oob_notify:
> +	 *
> +	 * Notify the bridge of out of band hot plug detection.
> +	 *
> +	 * This callback is optional, it may be implemented by bridges that
> +	 * need to be notified of display connection or disconnection for
> +	 * internal reasons. One use case is to force the DP controllers HPD
> +	 * signal for USB-C DP AltMode.
> +	 */
> +	void (*oob_notify)(struct drm_bridge *bridge,
> +			   struct drm_connector *connector,
> +			   enum drm_connector_status status);

[Severity: Low]
Should the @oob_notify kernel-doc document its locking and calling-context
contract?

drm_bridge_connector_oob_hotplug_event() calls oob_notify() inside
drm_for_each_bridge_in_chain(), so it runs in sleepable context with
encoder->bridge_chain_mutex held.

Because encoder->bridge_chain_mutex nests inside dev->mode_config.mutex (for
example in drm_bridge_connector_detect_ctx()), modeset locks, and
bridge->hpd_mutex, an implementation that calls bridge-chain helpers or
acquires those locks (such as via drm_bridge_hpd_notify()) would deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D11
