Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF31606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ltCEv/Py
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C37F10E358;
	Tue, 29 Dec 2026 09:19:56 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81D4410E358
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:19:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C6B254E41B0E;
 Tue, 29 Dec 2026 09:19:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 905F460772;
 Tue, 29 Dec 2026 09:19:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CEE3111550051; Tue, 29 Dec 2026 10:19:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798535987; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Des27trQGS/RVMTo4W7QE/+QxySrgfOWxN6AT3k+RI0=;
 b=ltCEv/PyxngLJE2zQvdUwgnC76iOkKgo0psFNDUkwkIszQskv6OxHql33SJM3G+ICQTn4F
 7M3Eq1iBjulPjgJFpHl3kQakMN/kRXy6eXkFHkxt8SlwIUbu9fP8eUoNc6nsv2LfBqAOYo
 1bcIibjrdfz5d3GRnSFIvXX9RUlfNfbWT916BRg5tjvhCGnooamk3QCz0Lb4GGAnB/lu/J
 irA/Vvv/rly8NoPWb0H8IsR+45pHIc1O082h/02nWrAywWviwvC0sHlU2dE4NM0J2ANVOg
 3ovNqQneu2fgO15f5GsS9kOOe5ve/SjO250CphDSj8zyGmsP6DlPer63UBjsGA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:19:40 +0100
Message-Id: <DNX3SN8SU6U6.318K8CCHSAMTJ@bootlin.com>
Subject: Re: [PATCH v4] drm/rockchip: rgb: switch to
 of_drm_get_bridge_by_endpoint()
Cc: <andyshrk@163.com>, <chaoyi.chen@rock-chips.com>,
 <damon.ding@rock-chips.com>, <mripard@kernel.org>,
 <luca.ceresoli@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-rockchip@lists.infradead.org>,
 <linux-arm-kernel@lists.infradead.org>
To: "Samir Alam" <imlunex2011@gmail.com>, <hjc@rock-chips.com>,
 <heiko@sntech.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261221164757.62669-1-imlunex2011@gmail.com>
In-Reply-To: <20261221164757.62669-1-imlunex2011@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Samir,

On Mon Dec 21, 2026 at 5:47 PM CET, Samir Alam wrote:
> The panel_bridge API is deprecated now that every drm_panel carries
> an embedded drm_bridge (see Documentation/gpu/todo.rst).
>
> Replace drm_of_find_panel_or_bridge() + drm_panel_bridge_add() with
> of_drm_get_bridge_by_endpoint(), which returns the downstream bridge
> directly with a reference held. Drop drm_panel_bridge_remove() and
> release the reference with drm_bridge_put() instead.
>
> Compile-tested only
>
> Signed-off-by: Samir Alam <imlunex2011@gmail.com>
> ---
> v4: fix teardown ordering, drm_bridge_put() now runs after
>     drm_encoder_cleanup() so the bridge isn't freed while the
>     encoder still references it (potential use-after-free)
> v3: rebase over the (linux-next) conversion to avoid conflicts;
>     remove dead NULL checks since of_drm_get_bridge_by_endpoint()
>     never returns NULL, it returns a valid bridge pointer or an
>     ERR_PTR() on failure.
> v2: use of_drm_get_bridge_by_endpoint() instead of the also-
>     deprecated devm_drm_panel_bridge_add_typed(); release the
>     bridge reference on all paths (reported by Sashiko on [PATCH v1])

Thanks for the changelog.

Having URLs to previous versions would be even more useful (I had to search
manually). Consider using b4 to track your patches, as it does this, and
more, automatically.

> @@ -107,12 +105,14 @@ struct rockchip_rgb *rockchip_rgb_init(struct devic=
e *dev,
>  			continue;
>
>  		child_count++;
> -		ret =3D drm_of_find_panel_or_bridge(dev->of_node, video_port,
> -						  endpoint_id, &panel, &bridge);
> -		if (!ret) {
> +		bridge =3D of_drm_get_bridge_by_endpoint(dev->of_node, video_port,
> +						       endpoint_id);

Can this fit on a single 100-chars line?

> +		if (!IS_ERR(bridge)) {
>  			of_node_put(endpoint);
> +			ret =3D 0;
>  			break;
>  		}
> +		ret =3D PTR_ERR(bridge);
>  	}
>
>  	of_node_put(port);
> @@ -123,7 +123,7 @@ struct rockchip_rgb *rockchip_rgb_init(struct device =
*dev,
>
>  	if (ret < 0) {
>  		if (ret !=3D -EPROBE_DEFER)
> -			DRM_DEV_ERROR(dev, "failed to find panel or bridge %d\n", ret);
> +			DRM_DEV_ERROR(dev, "failed to get downstream bridge %d\n", ret);

The common practice is calling this the "next bridge", so please update the
commit message and use the "failed to get next bridge\n" string here. See
also the drivers changed in [0].

[0] https://lore.kernel.org/lkml/20261217-drm-panel_bridge-remove-devm_drm_=
of_get_bridge-1-v1-0-ef065e26b301@bootlin.com/

Otherwise looks good.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
