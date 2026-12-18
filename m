Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3662606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hpdl4D1t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 600BE113B8F;
	Fri, 18 Dec 2026 23:30:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14E10113B8F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:30:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8637A61C91;
 Fri, 18 Dec 2026 23:30:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D031C1F000D9;
 Fri, 18 Dec 2026 23:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636602;
 bh=l9cBXJWihPDiEqMOIQcU9tJQj9uC571oW6H/gUOx9Ys=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Hpdl4D1tQ56yb4WEEDu+54dZbwJXoO5tCuk3m/xBzdyp4o/L+A5/rEjSYUbH5p8ze
 tbhsDCyXYe4JbIeZzv510Ugno9paCzr/MvwGEZBN31t3WvXg/vGlk80KfXvf2WmFL7
 H3xOaeofdqKChqtf2SQMOJoADSbPQbmiIJA6gHc8vKrLQUKRiN1ETPT/HRx1zXQmLJ
 6YadXalCdWLDnwsjIEiOjTb3kJXPQ8/QlXquwIYukUkwk55CwBY+5aY5kCbJzUSNQT
 CVkB20C2c9BaBo53S8O4rTBDQFjAn0LL1mI8+bFioAhuNfRkmU3IesaDy/UBEnGJ9W
 +8kByNMfZlJkg==
Message-ID: <sashiko-outbox-278788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:30:01 +0000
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
- [Medium] pmdomain: qcom: QCOM_CPR4_GFX selects genpd options without
  PM && OF
--

commit f8840c701b46e08c969bc33a9b4436de91fe7bb1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: add the SDM630 GFX CPR4 driver

This commit adds a power domain driver for the GFX CPR4 controller on
SDM630/SDM660 SoCs, which sits under VDD_CX and switches the GFX memory
accelerator selector bit in the TCSR around performance state changes.

> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index a2b6d8ba24d53..da1669f05725c 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig
> @@ -39,6 +39,22 @@ config QCOM_CPR3_GFX
>  	  in step with it, and lowers it further in closed loop when the
>  	  controller clocks and interrupt are described.
> =20
> +config QCOM_CPR4_GFX
> +	tristate "Qualcomm Core Power Reduction v4 (GFX) driver"
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on HAS_IOMEM
> +	default SDM_GPUCC_660
> +	select MFD_SYSCON
> +	select PM_GENERIC_DOMAINS
> +	select PM_GENERIC_DOMAINS_OF
> +	select PM_OPP

[Severity: Medium]
Should QCOM_CPR4_GFX depend on PM and OF before selecting
PM_GENERIC_DOMAINS and PM_GENERIC_DOMAINS_OF?

Enabling QCOM_CPR4_GFX under COMPILE_TEST with CONFIG_PM=3Dn or
CONFIG_OF=3Dn triggers unmet direct dependency warnings because
PM_GENERIC_DOMAINS depends on PM and PM_GENERIC_DOMAINS_OF depends on
OF.

With CONFIG_PM=3Dn, forcing PM_GENERIC_DOMAINS=3Dy also breaks compilation
and linking in drivers/pmdomain/core.c (for example,
genpd_dev_pm_qos_notifier() accesses dev->power.ignore_children, which
is guarded by CONFIG_PM).

Adding "depends on PM && OF", matching QCOM_RPMPD, avoids these invalid
configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D41
