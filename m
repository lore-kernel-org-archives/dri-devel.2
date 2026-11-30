Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F60D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhJ4r9tD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBEF410F10F;
	Mon, 30 Nov 2026 14:56:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2225C10F10F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:56:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E1E426213D;
 Mon, 30 Nov 2026 14:56:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3CC1F00897;
 Mon, 30 Nov 2026 14:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796050599;
 bh=tJKOTWI8cV9XgGRmXaQLd7UMhBvLlb5Mg1TuvIbp58c=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=AhJ4r9tDJM1/b6l/NFJlD/UqtvL4MCRZQxJCaqmLsC9PwfHVZxub3SOmSd2kGAQBo
 e4ZSLEVO+/sMRQs/ebJAZ26LKCW1kfOloxlqjiSWdqWgaqcc2OnoCh4+uHlgvXYOBe
 5lsHIUYNmEePZmcvjGNrhzAGpT8RthN33fJFECvdtuutO92oics1korgTAIumTUFyE
 DdY/yMwoTbiafCPcDRRFE5LJ0Tvg923j+lOXPv4Q9IwPYT5nZ1ay1KTQh73xDbpDjp
 CRhomxkOeIQ8/bw7u3qbJonFEyN7Y7s6Hnegwn6rbEindyXKV+VZAz28PcEF+t5Gt3
 w6Fir/CLR8+cQ==
Message-ID: <577516389dd487dba9976746b75e36d1@kernel.org>
Date: Mon, 30 Nov 2026 14:56:36 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 2/8] drm/display: hdmi-state-helper: Force modeset on
 colorspace change
In-Reply-To: <20261121160725.6344-3-jan.claussen10@web.de>
References: <20261121160725.6344-3-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "Cristian
 Ciocaltea" <cristian.ciocaltea@collabora.com>,
 "Daniel Stone" <daniels@collabora.com>, "David Airlie" <airlied@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "John
 Harrison" <John.Harrison@Igalia.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>,
 "Nicolas Frattaroli" <nicolas.frattaroli@collabora.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Thomas Zimmermann" <tzimmermann@suse.de>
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

On Sat, 21 Nov 2026 17:06:54 +0100, Jan Clau=C3=9Fen wrote:
> The colorimetry signalled to the sink is part of the AVI infoframe,
> which is only updated on a modeset. A change of the colorspace
> property therefore never reaches the sink.
>=20
> Treat a colorspace change like a change of the Broadcast RGB, output
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
