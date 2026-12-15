Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D52606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpDBwJ91
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 751A910FD8B;
	Tue, 15 Dec 2026 10:53:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15D1210FD8B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:53:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F21F343B08;
 Tue, 15 Dec 2026 10:53:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5EFA1F01566;
 Tue, 15 Dec 2026 10:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797331989;
 bh=GYAz1N1Very1bi9FvD1SXamao122Bihm67miY/RCFgk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FpDBwJ91REmZtF/nSLDVsccLHsxb1cWiE57ybipzAMFXl2Q6tDlkb1J98HTu0m4OI
 vP5YCA74urr1lNoyA5IpBfLc5LUdUlysZKfJNK4ZLuxfBklQaqZwIEQKfGReez3Klp
 20uz93rb09JJThludZKoghoUGwYHEGW6mpq7NPlhXdmUIkNn5VpcpRGH3jdHEyGzND
 gKM9NK9TbRZwMDecQ2pjLii9lgN7wjT8RA38lckjiijdvdsokx+B2VTBLwHCFoEbZA
 YnBlB/sFXbxshgI+uAz8cGKTmiqWI4VaNblAdedGFdBcizlDyJsL2aZK5/vvqeuAbs
 6DL0woz5TabHA==
Message-ID: <sashiko-outbox-270429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-2-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-2-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:53:09 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/rocket: unused struct rocket_core forward declaration
--

commit fe02779c3d3426c8a8b088656ca429ea380ccd8b
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Introduce per-SoC rocket_soc_data

This commit introduces a per-SoC data structure carried in the OF match
table to hold the NPU AXI address width and uses it for the per-core DMA
mask instead of a hardcoded 40-bit value.

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index 0b7e82ae7ef28..f9939cf24af26 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -12,6 +12,16 @@
> =20
>  #include "rocket_registers.h"
> =20
> +struct rocket_core;
> +
> +/**
> + * struct rocket_soc_data - per-SoC configuration data
> + * @dma_bits: Physical address width reachable by the NPU's AXI master.
> + */
> +struct rocket_soc_data {
> +	unsigned int dma_bits;
> +};

[Severity: Low]
Is the forward declaration of struct rocket_core needed?  Nothing before
the full definition of struct rocket_core references it, including
struct rocket_soc_data (even by the end of the series).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D1
