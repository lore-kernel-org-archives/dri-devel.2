Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBE1606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRqKrHYz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDCBD10E90E;
	Mon, 21 Dec 2026 12:30:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82E7210E928
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:30:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3222043751;
 Mon, 21 Dec 2026 12:30:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035DC1F000D9;
 Mon, 21 Dec 2026 12:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856204;
 bh=1Bsw4K2w9o/IWzjI4deNM7evvG44TNMt6M3ni/M0X8g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aRqKrHYzqI7tAlOk3UwaBh//lBaXDf0deNJM+1EnTPanGezHdRnN3MD68EPuLV5kG
 QRFzvxlkl5JCD0yHBAbTZBUahALtZssRSIUeRoJ3V/IB6f0L14X+BdvdAWO2dy1vt+
 zBQ0dPeyKXrVGxQAY0eZKaxaWb9mUE6z46tAC04U0KPdGjqCf2X0gmX+EJQQU+kk+D
 CTln7lbWPTIGbNLQjG7Q5sw2yk6HG3AO7W1e0Wyr9JCQweNSE4gbrislVvMJNFWzpe
 Cf2cyHq99L2cBDoX3quMCAKJGba6birn9lJse6hsO0WhcMBF6qrMA5ieCxj30lcq3/
 OsSP8f0mRBeEA==
Message-ID: <sashiko-outbox-281620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/09] accel: rocket: Add RK3568 SoC support
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-4-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-4-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:30:03 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/rocket: undocumented rockchip,rk3568-rknn-core DT
  compatible
--

commit 4e0713c0305101c7f82a07975868af2468a80ac2
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Add RK3568 SoC support

This commit adds RK3568 SoC support to the Rocket driver by defining
rk3568_soc_data and adding the rockchip,rk3568-rknn-core compatible
string to dt_match[].

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index c2de13f6f551e..ac38dcde7403b 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *p=
dev)
[ ... ]
>  static const struct of_device_id dt_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3568-rknn-core", .data =3D &rk3568_soc_da=
ta },

[Severity: Low]
Should rockchip,rk3568-rknn-core also be documented in
Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml?

That binding schema currently only lists rockchip,rk3588-rknn-core and is
not updated in this series, which leaves the new compatible undocumented
and causes dtbs_check failures for RK3568 device trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D3
