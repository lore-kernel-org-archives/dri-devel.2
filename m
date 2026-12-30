Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B77606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY37/RPV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 624C310EE66;
	Wed, 30 Dec 2026 19:59:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 882F510EE66
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:59:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B272B60D21;
 Wed, 30 Dec 2026 19:59:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306341F000DE;
 Wed, 30 Dec 2026 19:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660785;
 bh=NQLHvKrii0rkVptjiTkUusDV1LYu//WBvIqU+9CGJlQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VY37/RPVIIiGwnQvtPk5nujmOCmLxXrw5FsIpmuR2oMg7nCw/St/ueg/su96vy/iN
 GhNcKl+BGhI/NRLfNQp9XE+9i//yQrDP9mMK9XPhMthjVOrjARKGXjpDlTFSbIOmnM
 0uis5OfjmSMLFNCMqoM02CMO4OihljzjS5I1+uYmIROx1DqXGxbJ8DsOmW5zRG3zh2
 9xmr30E8/h8JtpqN5A3n8aRoy19wZkoy20pw8ISOcWw33XsdAKIUPqqJJOrAGfQ6M7
 bi3WHXWDctuEZykH5MmTlX83v+F7Jxe5RB96PDixoIaxQQFUv8zJJ6IPc4CcKm/jwC
 xjnjTqyV49xlw==
Message-ID: <sashiko-outbox-293262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: msm8996-oneplus3t: Add the
 S6E3FA3 panel variant
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-4-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-4-86800fa5ea80@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:59:44 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: removing msm8996-oneplus3t.dtb breaks
  compatibility
--

commit b628abfbb2506e8bb650e2a4d9f095e884317881
Author: Vladlen Grachev <webholt@gmail.com>

arm64: dts: qcom: msm8996-oneplus3t: Add the S6E3FA3 panel variant

This commit splits msm8996-oneplus3t.dts into a shared
msm8996-oneplus3t.dtsi and separate S6E3FA3 and S6E3FA5 panel dts files,
updating the qcom Makefile to build the two new dtbs.

> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom=
/Makefile
> index 61659615615ea..b725041ac1d3d 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -189,7 +189,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8994-sony-xperia-kita=
kami-sumire.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8994-sony-xperia-kitakami-suzuran.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-mtp.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3.dtb
> -dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t-s6e3fa3.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t-s6e3fa5.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-dora.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-kagura.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-keyaki.dtb

[Severity: Medium]
Does removing msm8996-oneplus3t.dtb break backwards compatibility for
existing bootloaders and distro kernel packages?

qcom/msm8996-oneplus3t.dtb has been shipped since commit 5a134c940cd3
("arm64: dts: qcom: msm8996: add support for oneplus3(t)"), so dropping it
from make dtbs and make dtbs_install breaks upgrades for setups expecting
that filename.

Keeping msm8996-oneplus3t.dts for the S6E3FA5 panel and adding only
msm8996-oneplus3t-s6e3fa3.dts would preserve the existing dtb name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D4
