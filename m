Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D34606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=PriWe0AJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AC9A10E158;
	Wed, 23 Dec 2026 01:58:26 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91A3A10E158
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 01:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797991097;
 bh=OhVbZibo4h+8X7K+uvsMxzkkLNTF2JB1QvJYk4Dv3sY=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date:From;
 b=PriWe0AJ/XxmH2wHPNeRC4K5JF3HtNn+j8L3MpPymnHYHqC9ItQEk4YgpcE2oq4KT
 /hiNPc12XGm09W9a2gcFyJnEVjV7F6FxXN6VVReQvVBupgxNcMvomYpRIp8PH8ejGA
 dPLoa8MvEo7v/oH+P54difuRhtywjieSzuxnTfUvcfOBT6z3B1JRqV4gAcSutEVSz5
 lKxb5kNcAxiw8PJZTTWfHNccDP/NnmoYVpEJUA2H/DmQCC4LM3vWZkDw0i2VfIOfBC
 yk+ToG+6OGD53KsvNaeg+sbunjhWkvKmW+L9LPFhvWpqEpsNAm5KNs1MdoG+mOaaIV
 DTLq8qrS7sg1w==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 65A7217E0634;
 Wed, 23 Dec 2026 02:58:17 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
Subject: Re: (subset) [PATCH v4 00/24] drm: HDMI connector API cleanup and
 HDMI 2.0 test coverage
Message-Id: <179799107310.3907110.2650762805884659987.b4-ty@b4>
Date: Wed, 23 Dec 2026 03:57:53 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 17 Dec 2026 23:26:33 +0200, Cristian Ciocaltea wrote:
> This is the remaining part of "[PATCH v11 00/74] Add HDMI 2.0 support to
> DW HDMI QP TX" [1], to clean up the DRM HDMI connector infrastructure
> and extend the KUnit coverage of the HDMI connector, bridge and
> probe-helper code.
> 
> Patch series structure
> ======================
> 
> [...]

Applied, thanks!

[01/24] video/hdmi: Copy SPD vendor/product with strtomem_pad()
        commit: 130fe1b64a7b885ca2aca71a43fac03710ef5e43
[02/24] video/hdmi: Define SPD InfoFrame vendor/product field lengths
        commit: 85e8fded26d20ef502a82f38901ed9c6431072fc
[03/24] drm/display: hdmi-state-helper: Drop drm_atomic_helper_connector_hdmi_force()
        commit: 7d9a5e5398dad8325ed0184ac680b8e9fea04056
[04/24] drm/tests: connector: Convert to drmm_connector_hdmi_init()
        commit: 9b78e28ca0498c22fc583194704a09cc1b19b099
[05/24] drm/tests: hdmi: Convert to drmm_connector_hdmi_init()
        commit: 60bee292b28befda72c67206a140f1d90cb4b63c
[06/24] drm/connector: Remove drmm_connector_hdmi_ini2()
        commit: 9e721b88874fa1422af249e15e1c5ada0bb6c8dd
[07/24] drm/connector: Drop redundant hdmi vendor/product fields
        commit: cff66adb8becbb34187db5b13f53b5e260a8760b
[08/24] drm/connector: Drop redundant hdmi supported_formats field
        commit: 05a0ff873e5125e62ee5a1cc88fca40f50241ffb
[09/24] drm/connector: Drop redundant max_bpc field
        commit: a6779a3ab2e20a96d2b2d0dc09d94f1cf9bb9311
[10/24] drm/connector: Use the SPD InfoFrame field length defines
        commit: 4d1434465bc5e46a2078fb487942a1fa052f4e6d
[11/24] drm/connector: Fix comment in drmm_connector_hdmi_init()
        commit: f7f80cff3cd4ab21b6164b0591cee739d5e06196
[12/24] drm/tests: edid: Fix conformity for 1080p+4K YUV420 200MHz EDID
        commit: c821912d71a2fcd6170bd412d9d9691e4275aa7e
[13/24] drm/tests: edid: Fix conformity for 4K RGB/YUV 340MHz EDID
        commit: 8632bf479e646cd02ffc8aa6a12099e917496c66
[14/24] drm/tests: edid: Add 4K@60Hz EDID with 600MHz TMDS
        commit: 7a3ece7f6021b8c499f21b31990ebb3b1f0c7669
[15/24] drm/tests: connector: Add HDMI max_tmds_char_rate init coverage
        commit: 890caf9fbd78c0af50aa6cff046f4b00cac56243
[16/24] drm/tests: connector: Add HDMI source-side scrambler coverage
        commit: 780d7513590ea6c9e2b3a684348e22e445c93b7c
[17/24] drm/tests: hdmi: Cover mode validation against connector max_tmds_char_rate
        commit: 2c08dab176c8f6a47c379743e54f1925db8cfd52
[18/24] drm/tests: hdmi: Verify scrambler_needed computation
        commit: 44ab49a9b1e097f53652fafda38b7e0e5e556f5c
[19/24] drm/tests: hdmi: Add SPD InfoFrame vendor/product coverage
        commit: a1759ac578acbc52d6ad1513bb5caee47387b114

Best regards,
-- 
Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

