Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9CA606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LA5Xy5s/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D79110F143;
	Mon, 30 Nov 2026 14:58:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6931810F0BF
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:58:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A79C260141;
 Mon, 30 Nov 2026 14:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75731F00896;
 Mon, 30 Nov 2026 14:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796050700;
 bh=nj72uDZtGr48bdIHCB4RuLlrK6fYA8XX9ElDRBzZ3j0=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=LA5Xy5s/mlQfYzLYLgoNp1qkb7686uh6R89DaDMcxZfRahxNztjVE7kWqobexn6o/
 7dX6G2YNDtcflMAuFDpZ+zPY1Pgu4FJNGsL6/P+UmQWTSeooKRjDhHt6rJAgk35oxj
 Ltrl1ojWjY9RMYFwOsIyjAJrreVDixajblS8Zy6UUz0pITVR0eY1Io4Kz8tMzkzg1u
 hqFf+Ky6K0khl+uFJS6Jcr13V+B1LWG5axr4/TJftPiIMpZhUQPDp9c/sCDot4GAMK
 viEP4XJkWylmsfRYImMphB9ARVafDYNYOpPm9pxeFX7JUgSiJLLW1DC3/XeNx+1/VC
 NNNwV9Et1G8ag==
Message-ID: <9c7cc2f32a96a91c6a8484f4f8bcfd3c@kernel.org>
Date: Mon, 30 Nov 2026 14:58:17 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 4/8] drm/bridge-connector: Pass supported colorspaces
 to the HDMI helpers
In-Reply-To: <20261121160725.6344-5-jan.claussen10@web.de>
References: <20261121160725.6344-5-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Javier
 Martinez Canillas" <javierm@redhat.com>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Jonas
 Karlman" <jonas@kwiboo.se>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert
 Foss" <rfoss@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas
 Zimmermann" <tzimmermann@suse.de>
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

On Sat, 21 Nov 2026 17:06:56 +0100, Jan Clau=C3=9Fen wrote:
> Add a supported_colorspaces field to struct drm_bridge so HDMI bridges
> can declare the colorimetries they support, and pass it on to
> drmm_connector_hdmi_init() so the colorspace property gets created.
>=20
> Suggested-by: Javier Martinez Canillas <javierm@redhat.com>
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
