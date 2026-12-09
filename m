Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6FF606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDmj8/Qy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B07EA10FC61;
	Wed,  9 Dec 2026 09:36:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1423210FC61
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:36:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 12A5661137;
 Wed,  9 Dec 2026 09:36:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DB71F0092B;
 Wed,  9 Dec 2026 09:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796808984;
 bh=0XrEClz1uv3L0Oc6jrc8IT1yTQ82b1Zj/1vPvYoT3bY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=hDmj8/QyLhGH9Q7wJfotkeUHUz2xFLHL7YemXfxVieJrDyR88Td6p/YkWXgdc4Oa1
 tyZSmISSiFBUnH0kXdKpYfde8zOAuvLs/OYLEB54nVA4aRGk1Qg1jtkG8/YSko3WpR
 CNZTRiUeyaSxUGnegKpBGwVYi3v2m47bB1iFwfVMv+ary/293UZ73oT7JUp2+a7TqH
 LidJfZQ/FUPIRMVjMsQXVc1zZQkXcAcvhNBmVCiAAAZhfhVIxMWqZjwaajHCyvmtSI
 13+STXAjqFnfDZruiRavkvrQ6Wt/LkXKfI9A7Oi1IWu/TbI7cFZJcWmRyufwoDqanz
 HDO1gQ8sddd7Q==
Date: Wed, 9 Dec 2026 10:36:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, Melissa Wen <mwen@igalia.com>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278
Message-ID: <20261209-sensible-dexterous-turaco-afbed1@quoll>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
 <20261205-v3d-remove-33-41-v2-2-b87873c45c88@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261205-v3d-remove-33-41-v2-2-b87873c45c88@igalia.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 12:21:44PM -0300, Ma=C3=ADra Canal wrote:
> V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) have no in-tree or out-of-tree
> device tree users and are no longer supported by the V3D driver. Remove
> their compatibles.
>=20
> The remaining SoCs, BCM2711 and BCM2712, reset V3D through the reset
> controller, as they don't have bridge registers, so make "resets" require=
d.
> As their register lists only differ by the SMS region, describe them once
> and constrain the number of entries per compatible.
>=20
> Signed-off-by: Ma=C3=ADra Canal <mcanal@igalia.com>
> ---
>  .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      | 87 ++++++----------=
------
>  1 file changed, 24 insertions(+), 63 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

