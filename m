Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC4F606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9U8jja0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07E0210F753;
	Tue,  1 Dec 2026 10:24:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 246FA10F75E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:24:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50387609FE;
 Tue,  1 Dec 2026 10:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C61F00893;
 Tue,  1 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796120641;
 bh=txPs4jkcYOWtGvJFLmAScozHHTtE8xuM2UqmYCNI/l0=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=l9U8jja0ymKxpDuisIhzwUATE/P78HbqjjLMivOyl+wBYg93M206aR1PH8nyRskVN
 a+91tq7KK3nrIV3X173Di+Ekl+CD9igHuZYcnXdtsKT6s94Rg1ytsDTlj5iLWqThqX
 rs1+IdL7JYZ2nsLEHdRy483NfDmjeyERX1LjcbfvYsAmOZs1VJNpSxk5Fq6cZfmEIU
 EI8wmi0rPj12Ng3y1ANpF60s/FLJ8ZG9fePTIPVYrtVtAWkPF9ToLCUqvsxQjhevIR
 tKUouMncdrZVUbUh2Agna6rV5zwV8LgEPb1cNEFQNAKymjN+VjkFrKSQNmJGna6j96
 5Rj5Lcd32SzGw==
Message-ID: <5b6e8e55b61644fef9a9fe972b06415e@kernel.org>
Date: Tue, 01 Dec 2026 10:23:58 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 14/32] drm/bridge: ti-sn65dsi86: protect device
 resources on unplug
In-Reply-To: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>,
 "Douglas Anderson" <dianders@chromium.org>, "Fabio
 Estevam" <festevam@gmail.com>, "Frank Li" <Frank.Li@nxp.com>,
 "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian
 Ray" <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan
 Teki" <jagan@amarulasolutions.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Jernej
 Skrabec" <jernej.skrabec@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>,
 "Jonas Karlman" <jonas@kwiboo.se>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Marek Szyprowski" <m.szyprowski@samsung.com>, "Marek
 Vasut" <marex@denx.de>, "Maxime Ripard" <mripard@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Robert
 Foss" <rfoss@kernel.org>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Simona
 Vetter" <simona@ffwll.ch>, "Stefan Agner" <stefan@agner.ch>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,
 "Thomas Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Wed, 25 Nov 2026 18:50:27 +0100, Luca Ceresoli wrote:
> To support hot-unplug of this bridge we need to protect access to device
> resources in case device removal happens concurrently to other code.
>=20
> Some care is needed for the case when drm_bridge_unplug() happens before
> ti_sn_bridge_atomic_post_disable(), so the latter cannot release supplier
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
