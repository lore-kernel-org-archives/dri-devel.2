Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0886D606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU42GiZH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D5DA10ED55;
	Wed, 16 Dec 2026 16:12:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0873A10ED55
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:12:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C9666280B;
 Wed, 16 Dec 2026 16:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC311F0156C;
 Wed, 16 Dec 2026 16:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437541;
 bh=xqyjQlSBMVC6fLhOvz9HFRlMAxlwr7Q+XcvXoitbLWk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HU42GiZHGkLgr17mNCa1W2wVoF/x+JN4WRpnbLla6qfk4v+taa10WGKKcXnVACV4Q
 DxYZ5h00zB9uqdVBaNHorVftK3Sbe7jdpN9gtCq6qMBIrumBVTHmaOhPrGwQKJ3oEA
 sVU0q/RPsKvYp+sbkVZ3YuC5c7vIdf0M+UIZAMI5/mRViO8rObpiGEVaMIRZzoD7h9
 85LpYkqnewB9UBKPvVgQ20MdKMPRxN3ofN921SrxkTgL1qxRQIMBrLOH1i+95U+TX4
 e57tiQyqubmn4dIfHReRA21QtiHQGHICF9Kxjs6dPKaKfUCnujJ4UZb22WByXgNqZj
 86aWRrstWi56Q==
Message-ID: <sashiko-outbox-273434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/13] drm/tegra: output: Make panel parsing
 configurable
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-10-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-10-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:12:21 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tegra: missing Fixes trailer for dual-DSI probe regression
--

commit a62f611261d9e95921545a5db537e8b0e6f766df
Author: Svyatoslav Ryhel <clamor95@gmail.com>

> drm/tegra: output: Make panel parsing configurable
>
> The tegra_output_probe() function performs panel parsing unconditionally,
> even for devices that do not require it or that handle panel parsing on
> their own (like DSI).
>
> This causes devices with dual DSI panels to fail, because they rely on the
> OF graph to find the secondary DSI controller, whereas
> tegra_output_probe() treats this port as a direct connection to the panel.
> An example of such a device is the Xiaomi Mi Pad. Make panel parsing
> configurable.
>
> Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>

[Severity: Low]
This fixes a dual-DSI probe failure caused by the unconditional
drm_of_find_panel_or_bridge() lookup in tegra_output_probe().  Should
this include:

  Fixes: f00b9dd579d0 ("drm/tegra: output: Support DRM bridges")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D9
