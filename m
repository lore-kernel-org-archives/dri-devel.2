Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F8A606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlZwdxLQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 181CC10F7FD;
	Tue, 29 Dec 2026 16:30:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AE3510EBBB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:27:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4962B60E90;
 Tue, 29 Dec 2026 16:27:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB35A1F000DA;
 Tue, 29 Dec 2026 16:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561674;
 bh=cJ0rpGaZvImIJifFHpkWNUgj49CeXrNgpyiCYVI9kpw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MlZwdxLQ+LM/HLb/zn/a9gdVqm+sAjRA/dSTPg3RrE5cY6Cs+iWoEu+wwnG1Qp6h7
 ZX4xsv/wKHsC79Ia9jFQOnPQBnxRDZiikz4mCLcW90Z6Kti/jR35LMjI+1CfToaPIX
 UfLl/SQ+oq36LRYGjCH8SibYr+L3eRAYjGbaWO6Ub3lPLc4WLvqalUvfZET8/VTIaA
 xtx2YG6IJ064kyvVa/eJnAGMjIFHk8iP0ey16S3wO3INE8BJuMYht6TjWEQ62t2cCo
 xaiV3wYGPHZAe9vtFeNfKM/KxUyzTf7AIz0zYq6Ss/0HADrWI/zMf8aYAVYDAZmvsl
 fFte053AF6ugw==
Message-ID: <sashiko-outbox-291773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/10] drm/bridge: pass the connector to the HPD
 enable and disable callbacks
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-1-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
 <20261229-drm-msm-bridge-connectors-v2-1-24c961ad07cc@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:27:53 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: uninitialized drm_connector passed to
  drm_bridge_hpd_enable()
--

commit 8fbd1a6787b4aaa17f597afe0cd1ab81772e08cb
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/bridge: pass the connector to the HPD enable and disable callbacks

This commit adds a struct drm_connector parameter to drm_bridge_hpd_enable(=
),
drm_bridge_hpd_disable(), and the corresponding drm_bridge_funcs callbacks,
updating all callers and bridge drivers.

[ ... ]

> diff --git a/drivers/gpu/drm/bridge/chrontel-ch7033.c b/drivers/gpu/drm/b=
ridge/chrontel-ch7033.c
> index 3d48b42c38a06..de8b1675a2991 100644
> --- a/drivers/gpu/drm/bridge/chrontel-ch7033.c
> +++ b/drivers/gpu/drm/bridge/chrontel-ch7033.c
> @@ -290,8 +290,8 @@ static int ch7033_bridge_attach(struct drm_bridge *br=
idge,
>  	}
> =20
>  	if (priv->bridge.next_bridge->ops & DRM_BRIDGE_OP_HPD) {
> -		drm_bridge_hpd_enable(priv->bridge.next_bridge, ch7033_hpd_event,
> -				      priv);
> +		drm_bridge_hpd_enable(priv->bridge.next_bridge, &priv->connector,
> +				      ch7033_hpd_event, priv);
>  	}
> =20
>  	drm_connector_helper_add(connector,

[Severity: Medium]
Is priv->connector passed to drm_bridge_hpd_enable() before it has been
initialized?

ch7033_bridge_attach() calls drm_bridge_hpd_enable() before
drm_connector_init_with_ddc().  Because drm_bridge_hpd_enable()
synchronously invokes bridge->funcs->hpd_enable(), the downstream bridge
gets a zero-initialized connector with NULL dev and uninitialized mutexes.

Any downstream .hpd_enable() callback that dereferences connector->dev or
locks connector->mutex will hit a NULL pointer dereference or lockdep
error.

The same ordering occurs in lt8912_bridge_connector_init()
(drivers/gpu/drm/bridge/lontium-lt8912b.c) and tfp410_attach()
(drivers/gpu/drm/bridge/ti-tfp410.c).  Moving drm_bridge_hpd_enable()
after connector init and attach would pass an initialized connector.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-drm-msm-br=
idge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com?part=3D1
