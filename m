Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD4606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtjBlw+e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F7C110E0DA;
	Mon, 30 Nov 2026 14:57:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 950FA10E0DA
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:57:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1802860141;
 Mon, 30 Nov 2026 14:57:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0579A1F0089B;
 Mon, 30 Nov 2026 14:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796050637;
 bh=dYZ4bvbNd5Bt4Qfc9UeOY0XGIlC6i/EFTsNDdyDsJU8=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=VtjBlw+e79QJS01/VikURofY8GqGBop9AKWptjjMsZx4LZt2GbvhExcQ6zcuMseq9
 2tWyzYv0HHC+VVIOhbrCpW7a9nKFxFbTN1UOaLBsdSOzVyOLTqrMFO8V3opA/LRMSB
 QotFF13cr3+V9DTT6kaZQcERPp2V7HpmH6MMWS9e7XizjCvk6obRXPHaR5c2vfEz7P
 L8laah3AID9OW/QWPMQ1moryIlZwlvEwklN7L0irmauFdA+dR2eG/tOPRVQfNK4TgW
 O2nfTMZOHXsuMgkrP5nRsGxjpi2Bml1aE7FIkPNqoCdAWmw2ogTrstav8AcHDgYwWJ
 jY3yaacE37nng==
Message-ID: <0829550ff12e1bc7fe1c4646bc35d62c@kernel.org>
Date: Mon, 30 Nov 2026 14:57:14 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 3/8] drm/connector: hdmi: Create the colorspace property
In-Reply-To: <20261121160725.6344-4-jan.claussen10@web.de>
References: <20261121160725.6344-4-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "David
 Airlie" <airlied@gmail.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas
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

On Sat, 21 Nov 2026 17:06:55 +0100, Jan Clau=C3=9Fen wrote:
> HDMI connectors initialised through drmm_connector_hdmi_init() do not
> expose the colorspace property, so userspace cannot signal colorimetry
> such as BT.2020 for HDR output. KWin, for instance, does not offer HDR
> without it.
>=20
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
