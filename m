Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ECE606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPFUwb/0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5237410F784;
	Tue,  1 Dec 2026 10:31:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 051A310F784
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:31:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C94AB44741;
 Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB991F00935;
 Tue,  1 Dec 2026 10:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796121096;
 bh=OcvSMej0laeGBPR556Sjry0P4BbB4U/liiFaKBXbPx8=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=mPFUwb/0+xkfkB9i0pjy+hv7DvpUd1Kas5CVp9KLh+zwmVZiRosKQfbeOQrIWeUG+
 pXVjyJaR1X7xFnECge3fNxcY70gxvGaR9VgZqhJk9UmXv3K2jty7aoE2Z+Wz3Uotym
 W8RTZ3Xm5uN/EpZ5qBlwo1+N60Ws12J/90KH6l2BXIU409Xua/40aP+rTa9bRLVrMC
 QWOr3B/sYuLzGH25M/DkmxsOIk1z+dypsP2ANLaO0WNtSw3yiLmz/eH6SVikjhI7rM
 YiHTHRnmfVX8FXqyEz4cvWNoGzReujTwg+c/IxBGsz5XOwxrXm71ca05aivapTBg92
 DgNumJPdPSWEw==
Message-ID: <41b142a15402d3a4a46039ea99db27e0@kernel.org>
Date: Tue, 01 Dec 2026 10:31:34 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 13/32] drm/bridge: initialize chain_node list head on
 detach and attach errors
In-Reply-To: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-13-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:26 +0100, Luca Ceresoli wrote:
> When a bridge is detached it is removed from the encoder bridge_chain lis=
t,
> but the bridge::chain_node list head is not cleared. This is going to be
> problematic with the upcoming hotplug bridge support because if a bridge =
is
> detached from the encoder chain but not yet removed, when later detaching
> it the encoder code may think it is still attached, thus trying to detach
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
