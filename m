Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428D0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzqcpVwn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A461510FD94;
	Tue, 15 Dec 2026 10:56:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA8110FD94
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:56:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 31CD261F12;
 Tue, 15 Dec 2026 10:56:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71CD11F01564;
 Tue, 15 Dec 2026 10:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332185;
 bh=lGheshr9wbd5InDxYiI4xR9L2/e48DMdpTi6tZrmcTU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TzqcpVwnVSTouCsgT8kRipei/qkr11sXXqMpQrNoA4XkcPtnyw3b1Y3hNexMNhsk7
 QgJVwEwrmLe0R9fKKG114SMm8rvL9li+IZn/5XTFqNJWtpZkvGeR6CiNjcFB+46Gb/
 /sfxpyFlCidbpBVTqEskM3PbjAxiClh9D0le1s7BxZA/NTLxQlfAXvie6KDPLmHR51
 mqJTEtzA79suyz7G+hXAz8xCkKP5JTUpN2qP9k0BotaMKd3MSI74w4ERrCAEqSNdZN
 HFY/KuOMhKQdPh2prTNRZQXWnowXKvdv917TVJlSlraktxtQO/S2cQBf52VqI1wyEF
 YRSCi36c4nTBw==
Message-ID: <sashiko-outbox-270436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-4-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-4-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:56:25 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: OOB write to rdev->cores[] in rocket_probe()
- [Low] accel/rocket: unused linux/of_clk.h include added in
  rocket_drv.c
--

commit de648d2d279538856e18ad36e643de217c337e94
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Add RK3568 SoC support

This commit adds RK3568 support to the rocket driver by introducing
rk3568_soc_data, its device tree compatible entry, and an optional
noc_init callback to start the RK3568 NPU clock via SCMI.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 62ca2b2092193..cb1e16bc99edb 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -10,6 +10,7 @@
>  #include <linux/err.h>
>  #include <linux/iommu.h>
>  #include <linux/of.h>
> +#include <linux/of_clk.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>

[Severity: Low]
Is linux/of_clk.h needed here?  of_clk_get_by_name() is declared in
linux/clk.h, which rocket_drv.c already includes, and nothing in this
file uses any declaration from linux/of_clk.h.

[ ... ]

> +static const struct rocket_soc_data rk3568_soc_data =3D {
> +	.num_cores =3D 1,
> +	.dma_bits =3D 32,
> +	.noc_init =3D rk3568_noc_init,
> +};
> +
>  static const struct rocket_soc_data rk3588_soc_data =3D {
>  	.num_cores =3D 3,
>  	.dma_bits =3D 40,
>  };
> =20
>  static const struct of_device_id dt_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3568-rknn-core", .data =3D &rk3568_soc_da=
ta },
>  	{ .compatible =3D "rockchip,rk3588-rknn-core", .data =3D &rk3588_soc_da=
ta },
>  	{}
>  };

[Severity: Medium]
Can adding a second compatible with a different num_cores cause an
out-of-bounds write to rdev->cores[] in rocket_probe()?

rocket_device_init() sizes rdev->cores[] from the first probing node's
soc_data->num_cores and saves that capacity in rdev->max_cores, while
rocket_probe() bounds-checks against the current node's soc_data:

drivers/accel/rocket/rocket_drv.c:rocket_probe() {
	...
	if (core >=3D soc_data->num_cores) {
		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
			soc_data->num_cores);
		return -EINVAL;
	}
	...
	rdev->cores[core].rdev =3D rdev;
}

If a malformed device tree probes an rk3568 node (num_cores =3D 1) before
an rk3588 node (num_cores =3D 3), the second probe passes the check and
writes past the 1-element rdev->cores[] allocation.  Checking against
rdev->max_cores instead of soc_data->num_cores would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D3
