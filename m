Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D64606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLHJwSNT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 667BF10E606;
	Sat, 12 Dec 2026 18:47:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12E6310E606
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:46:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2BDAB60610;
 Sat, 12 Dec 2026 18:46:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99901F00936;
 Sat, 12 Dec 2026 18:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101216;
 bh=S0aYAnQdj9UgXk26sQ4+K53Qmys2fwPF9ohycrJgob8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QLHJwSNTslp7AI7M1LlwyGBZApBCLk36g+8arUYf19A+V14HIWxbEpIrWq3oI3Hl4
 lM37zVxjtwrsGgHlOinx9n0IhAGFBDSX9tMwalVdAQODQqbx4Ped8nf60cXciyL+F6
 ouwxNzjkBkJ8B3ERlV32PwA+K02criqzlrttam6oGW8y7GqwQcEk4gBxYwnyHZBdt5
 tfrES0l0Sx7TCbVmkT5sRqwV1tEcSzu0mVZr/GoAZZQIkS5hXbO13pjXLIJ4ppmHlN
 BHSbJzpu7CyjWb/gbduNGF5uXnMrzSC1PPHGlRYzWceQQ1Ygzxs6HIdP5t7RJFP8NU
 u9eHKpLyBkN8g==
Message-ID: <sashiko-outbox-265917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 21/23] dt-bindings: display: rockchip: dw-dp: Fix
 sound DAI cells
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-21-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-21-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:46:56 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: rockchip,dw-dp: missing Fixes trailer for DAI cells
  fix
--

commit 698153bba7d2274c65c7e066eeef6bc89c983487
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

> dt-bindings: display: rockchip: dw-dp: Fix sound DAI cells
>
> The RK3588 and RK3576 DesignWare DisplayPort controllers both have two
> possible DAI interfaces: I2S and S/PDIF. Thus an argument is needed to
> to select the right interface.
>
> In addition to that the RK3576 DisplayPort controller is configured
> with Multi Stream Transport (MST) enabled for up to 3 displays and
> thus has a total of 6 DAI interfaces (I2S and S/PDIF for each possible
> stream). Meanwhile the RK3588 does not support MST and thus has only 2
> DAI interfaces.
>
> The binding update from this patch has only been tested with the simple
> single stream transport (SST) setup as the Linux driver does not yet
> support MST. Once MST support is added, the plan is to simply add more
> numbers to the argument, so that it looks like this for RK3576:
>
> 0 =3D I2S on stream 0,
> 1 =3D S/PDIF on stream 0
> 2 =3D I2S on stream 1,
> 3 =3D S/PDIF on stream 1
> 4 =3D I2S on stream 2,
> 5 =3D S/PDIF on stream 2
>
> As the arguments are not part of the binding itself the audio side
> is also ready for MST after this change.
>
> Switching '#sound-dai-cells' from 0 to 1 without keeping compatibility
> is an ABI break. The rationale for going that way is, that there is not
> a single known driver implementation for the current binding. It's also
> unclear how the current binding would be used (only support I2S or
> S/PDIF for stream 0?). The mainline rk3588 DTS include sets it to 0, but
> does not have any soundcard using the DAI. This will be fixed up
> separately. The RK3576 does not set it at all.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

[Severity: Low]
This fixes the #sound-dai-cells constraint originally introduced with the
binding.  Should this include:

  Fixes: 2b036b13c8c2 ("dt-bindings: display: rockchip: Add schema for RK35=
88 DPTX Controller")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D21
