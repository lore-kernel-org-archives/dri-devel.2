Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E482606A68B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPwwzr8r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E8671138BB;
	Fri, 18 Dec 2026 16:45:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CB9E1138BB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:45:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5F06744805;
 Fri, 18 Dec 2026 16:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14E11F000DB;
 Fri, 18 Dec 2026 16:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612302;
 bh=f1U6p8XQlZzFSf6KU7BTgWA4dcD0F5Hnjz4Zhca10po=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jPwwzr8rEvwDLGwId0qWAFX0nt+s8unClDCyC43wwMJFE+U//7wK99CKaT4ypkNW1
 gdofO04tTCMZvkGpEUwkxguK1cwj3tslGVEzp7gwJVZjnZURCALrFZT1nO77Q9Q7b4
 357FziTzL1KQOr22zFz6XAftEdCG7feZy3CNzTYJ4I1YNUjcM290Iia4QF4ptuB7wQ
 dJ/tWRwhe06Mz8Cq41iENVp70o+jA1qSAtHZZjqYGqttQ8zjALywiojUwDOgR09Y0t
 hiNJwOCll1eaemoSOFxf6Td7p73U6N+V2ViV2zITkH0bfIRWpkR69J/7ssnlCwSOdO
 7x7AtdsUJtoKA==
Message-ID: <sashiko-outbox-278199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:45:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: defconfig: missing CONFIG_SPMI_PMIC_CLKDIV breaks
  PX8618 display probe
--

commit 35c9e07dd02408c3894c3d839db78a0fa893c8c6
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

This commit enables the Pixelworks PX8618 DRM bridge driver as a module
in arm64 defconfig so the display pipeline can probe on boards such as
the Fairphone 4 and Fairphone 5.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index b1d57aa26cff1..5b96c852b4d9d 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=3Dm
>  CONFIG_DRM_ITE_IT66121=3Dm
>  CONFIG_DRM_NWL_MIPI_DSI=3Dm
>  CONFIG_DRM_PARADE_PS8640=3Dm
> +CONFIG_DRM_PIXELWORKS_PX8618=3Dm
>  CONFIG_DRM_SII902X=3Dm
>  CONFIG_DRM_SIMPLE_BRIDGE=3Dm
>  CONFIG_DRM_THINE_THC63LVD1024=3Dm

[Severity: Medium]
Does this also need to enable CONFIG_SPMI_PMIC_CLKDIV?

On Fairphone 4 and Fairphone 5, the PX8618 bridge node references
pmk8350_clkdiv1 (qcom,spmi-clkdiv) for clocks and assigned-clocks, and
px8618_bridge_probe() requires that clock via devm_clk_get().

CONFIG_SPMI_PMIC_CLKDIV has no default and is not selected anywhere, so
it stays disabled in arm64 defconfig.  Without it, the PX8618 bridge
defers probe indefinitely and the display pipeline still fails to probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D8
