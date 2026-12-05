Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC9606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 21:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9QCbbz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E44BA10E1AC;
	Sat,  5 Dec 2026 21:55:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C82D10E1AC;
 Sat,  5 Dec 2026 21:55:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8AC4660A4D;
 Sat,  5 Dec 2026 21:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB95D1F00936;
 Sat,  5 Dec 2026 21:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796507749;
 bh=zX3cKYcRM3IaTop7nRYKWiqpYtsAGXDHxYYLQ+/HUWY=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=Tb9QCbbzFYE70o2OD2HRPfvbPLLZShD4dRx9O+fnWZEhBMoI7ae1+3P5TzqanKlA+
 aU6ZTExK9mMWHQ5rN5Edqon2FzfiVxp0GzwoB3Fm97FrQSY7bo8FbqteN7kmcktkfr
 bLU8/I9w+LFpDAlHW2TXYEtnUd5kNz2f9ZaQd7SEEQ/mj0ctM3L2F/VxLdRvTlggSF
 aZFqzjbMcJYS9Pb9H/GzQViNtgJAqzvLxRTVs8nr4H7K3n1rsaBPb28Ovy7kd0Yq2F
 EfblPGcg1+vpG+bONOpOcSRPAQ6UAD+8TJ1NmBnuGMhtLZ93rm0pzLLLdsmxRhf3RP
 5oBtHRGN1xoug==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 22:55:46 +0100
Message-Id: <DND4UH9CTGQ7.2D2OXLOYJCI9O@kernel.org>
Subject: Re: [PATCH v2] drm/nouveau/therm: mask the update bit when reading
 back the fan PWM duty
Cc: "Lyude Paul" <lyude@redhat.com>, "Martin Roukala"
 <martin.roukala@mupuf.org>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
To: "Alex" <xnderv@yandex.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261029130012.21738-1-xnderv@yandex.com>
In-Reply-To: <20261029130012.21738-1-xnderv@yandex.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Oct 29, 2026 at 2:00 PM CET, Alex wrote:
> Fixes: cb9fa62671ac ("drm/nv50/pm: add support for pwm fan control")
> Fixes: bc79202f4c8f ("nvd0/therm: implement more appropriate pwm fan cont=
rol functions")

<snip>

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c b/drivers/=
gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> index 684aff7..f56e763 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> @@ -74,7 +74,11 @@ gf119_fan_pwm_get(struct nvkm_therm *therm, int line, =
u32 *divs, u32 *duty)
>  	else if (indx < 2) {
>  		if (nvkm_rd32(device, 0x00d610 + (line * 0x04)) & 0x00000040) {
>  			*divs =3D nvkm_rd32(device, 0x00e114 + (indx * 8));
> -			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8));
> +			/*
> +			 * Bit 31 is the update trigger set by pwm_set();
> +			 * it can still read back as set after a write.
> +			 */
> +			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8)) & 0x7fffffff;
>  			return 0;
>  		}
>  	} else if (indx =3D=3D 2) {
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c b/drivers/g=
pu/drm/nouveau/nvkm/subdev/therm/nv50.c
> index 9cf16a7..9272256 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> @@ -72,7 +72,11 @@ nv50_fan_pwm_get(struct nvkm_therm *therm, int line, u=
32 *divs, u32 *duty)
> =20
>  	if (nvkm_rd32(device, ctrl) & (1 << line)) {
>  		*divs =3D nvkm_rd32(device, 0x00e114 + (id * 8));
> -		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8));
> +		/*
> +		 * Bit 31 is the update trigger set by pwm_set();
> +		 * it can still read back as set after a write.
> +		 */
> +		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8)) & 0x7fffffff;
>  		return 0;
>  	}

Those should be two separate patches, can you please split this one up and
resend?

Thanks,
Danilo
