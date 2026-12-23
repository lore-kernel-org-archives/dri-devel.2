Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F79D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvE9U9QZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E86510F19F;
	Wed, 23 Dec 2026 12:48:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7252C10F945
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:48:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3E7A2443C2;
 Wed, 23 Dec 2026 12:48:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1911F000D9;
 Wed, 23 Dec 2026 12:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030084;
 bh=L9MkcAxdJxx5SfsTf1pqDTbe6gMXJKMt/K8ZnxphZgk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EvE9U9QZ5uxhksX9QNV3AJecNwWQwHYCOKIU0qFkWB/Xxa33SZkU3U10gbXCqItLp
 tNeEiNPQEZupQBtqNWBeq9bzeeHUvsd3pHwqwA+uGjH0WOZAbYc4u5HULpY8W6OF9M
 OvrD+6Fv4I91q7C40aEQvYGsu55nvz2arPwYwAHQT4y8ZHclNn1vOclPHZGAelbu/P
 B5vBz4ZbLYXKphddDDkTBFTS0aWkHVkGK+QIKS33Xez8V1JydMwGXC+2gWCthykR1C
 8Q/x3/7PYTMXwy2tUlIsDXkIoOi4MD9rqU3uJS4mJ7Vos9438ttp+BXAl/u6YK/+yV
 e/5tpXbbRAAzQ==
Message-ID: <sashiko-outbox-286144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/27] drm/bridge: Add bridge ops for source-side HDMI
 2.1 FRL
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-10-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-10-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:48:03 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: inaccurate FRL callback locking and context docs in
  drm_bridge.h
--

commit 1c1586ec50bab38676d0a315c50718ba7a8cbecc
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/bridge: Add bridge ops for source-side HDMI 2.1 FRL

This commit adds the max_frl_rate_per_lane and max_frl_lanes fields to
struct drm_bridge and five FRL callbacks to struct drm_bridge_funcs for
source-side HDMI 2.1 Fixed Rate Link programming.

> diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
> index a22a0bdf32515..4cd4d61843a70 100644
> --- a/include/drm/drm_bridge.h
> +++ b/include/drm/drm_bridge.h
> @@ -596,6 +596,98 @@ struct drm_bridge_funcs {
>  	 */
>  	int (*hdmi_scrambler_disable)(struct drm_bridge *bridge);
> =20
> +	/**
> +	 * @hdmi_frl_configure:
> +	 *
> +	 * Configure the bridge / source PHY for the given HDMI 2.1 Fixed
> +	 * Rate Link (FRL) operating point, i.e. the per-lane rate in Gbps
> +	 * and the number of lanes (3 or 4).
> +	 *
> +	 * Called by the FRL helpers when starting the link training and on
> +	 * every rate fallback requested by the sink.
> +	 *
> +	 * Note that all the FRL callbacks are invoked from the FRL link
> +	 * training work item, asynchronously to the atomic enable/disable
> +	 * paths, hence implementations must serialize against those.

[Severity: Low]
Is this locking note accurate for all of the FRL callbacks?

For non-FRL modes, drm_connector_hdmi_enable_frl() calls
drm_connector_hdmi_frl_ltsl() synchronously, invoking
hdmi_frl_fallback_tmds() on the atomic enable call stack.  Holding a
mutex across atomic enable and in hdmi_frl_fallback_tmds() self-deadlocks.

Both drm_connector_hdmi_enable_frl() and drm_connector_hdmi_disable_frl()
also call cancel_delayed_work_sync() on scdc_work.  Holding a lock shared
with any hdmi_frl_*() callback across those calls causes an ABBA deadlock
if scdc_work is executing a callback that waits on the same lock.

The comment should note that hdmi_frl_fallback_tmds() can also run
synchronously from drm_connector_hdmi_enable_frl(), and that drivers must
not hold locks taken by FRL callbacks across
drm_connector_hdmi_enable_frl() or drm_connector_hdmi_disable_frl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D10
