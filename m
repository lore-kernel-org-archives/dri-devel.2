Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6C3606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeVRw8IY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2313810FD8E;
	Tue, 15 Dec 2026 10:56:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3BF610FD8E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:56:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3816E61F12;
 Tue, 15 Dec 2026 10:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50CC1F01564;
 Tue, 15 Dec 2026 10:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332174;
 bh=WzvhO6KvXznf/5Dpkq5ceSiSUtDQkzXzIJCuQZPeSAk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PeVRw8IYoOlutwu1seTDHELmfuJHRR2Q2nmOydAGKnluog4hZwrucarIApj/Sqmhr
 IY6pZy0ZOWgRZRDoMFMawtIHo7vKKrLxN+lsB3Kprd3p1b+1DnAian4cvGe+MwrnMq
 SbvuE2Re0LjEv+EqoC+xQE+lYaoFnCTpa34O+g6gD37gkzhBvHgZtx07sHFs//Yoxm
 djlAWmQ88vTWkCrq/bx9gmxNyQAycr+nVk4Gpge39QL0jqXs8/xSm8VYmF3sEr/vT6
 70IhSn9TrgRIf98JiYkW7Z4DkWUWFg4Tq1rUoHzB6OIRvp134kIYtCCJSbVtOiF7uy
 vQWkXjzAoYsyA==
Message-ID: <sashiko-outbox-270435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/15] accel: rocket: Derive DMA width and core count
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-3-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-3-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:56:14 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] accel/rocket: broken commit subject wrap and inaccurate probe
  description
- [Low] accel/rocket: rocket_probe() bounds check uses soc_data instead
  of max_cores
- [Low] accel/rocket: duplicate match-data lookup and dead check in
  rocket_core_init()
--

commit 6df1c1c5222f608b96a1b1be48ecb61f49184039
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Derive DMA width and core count
>
>  from match data
>
> The probe already has the per-SoC match data, which now records the core
> count and DMA width.  Use it for the cores array allocation and the
> device DMA mask instead of re-scanning the device tree for available core
> nodes.
>
> While at it, reject a device tree that declares more NPU core nodes than
> the SoC has, so the fixed-size cores array can never be overrun.
>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
The commit subject is split across a blank line, leaving " from match
data" at the top of the body.

Also, is "The probe already has the per-SoC match data" accurate?
Previously only rocket_core_init() called of_device_get_match_data(),
and this patch adds the lookup to rocket_probe().

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 306962f0ca2c4..62ca2b2092193 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
> =20
>  static int rocket_probe(struct platform_device *pdev)
>  {
> +	const struct rocket_soc_data *soc_data =3D of_device_get_match_data(&pd=
ev->dev);
>  	int index =3D rocket_core_hw_index(&pdev->dev);
>  	int ret;
> =20
> +	if (!soc_data)
> +		return -EINVAL;

[Severity: Low]
Should rocket_probe() assign rdev->cores[core].soc_data =3D soc_data and
drop the duplicate lookup in rocket_core_init()?

rocket_probe() is the only caller of rocket_core_init(), which still
calls of_device_get_match_data(dev) and checks for NULL, making its
dev_err_probe() branch unreachable.

[ ... ]

> @@ -199,6 +203,12 @@ static int rocket_probe(struct platform_device *pdev)
> =20
>  	unsigned int core =3D rdev->num_cores;
> =20
> +	if (core >=3D soc_data->num_cores) {
> +		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
> +			soc_data->num_cores);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this check core >=3D rdev->max_cores instead of soc_data->num_cores?

rocket_device_init() allocates rdev->cores once from the first core's
soc_data->num_cores and stores that capacity in rdev->max_cores.  On a
malformed device tree mixing a 1-core and a 3-core compatible, the second
probe can pass core >=3D soc_data->num_cores and write past rdev->cores[].

Also, if a future rocket_soc_data had num_cores =3D=3D 0, returning here
after rocket_device_init() leaves rdev initialized and rdev_group
unreleased; checking num_cores =3D=3D 0 before rocket_device_init() avoids
that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D2
