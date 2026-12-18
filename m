Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7493D606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvYbTKu3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC92B113B97;
	Fri, 18 Dec 2026 23:34:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C4F7113B97
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:34:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 35A524425F;
 Fri, 18 Dec 2026 23:34:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2DB1F000DA;
 Fri, 18 Dec 2026 23:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636889;
 bh=0YTcPKf3oxXhMy1AcyCYtuSWVqtbTYlmiU07SGSPL3o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EvYbTKu3vdiYwzYWnL1oMX3ceRyOB5TD+VgeuvbOcI9ivLDsv9CghbD1xg9Lonn1U
 YxMXd0K01Qg+AYIKxKWCHhscKw3P9+uQ9fzHh/ZkkmBGSa00BArhS7ZZizrKH++MdY
 J/sgoE+/MhAr8PiLypATcD/o+QcTlOUGF+InoVLi0XslBhPO4NYIGzCeKfsciUfLOZ
 HoXi0O8aMq+DqOYdJhGYDQ1sXNVm/TFTswVRMRSOveMXzFvFc3wH2mBBbGUS5utZxu
 fW0nfkErhy41Zye9HO5wKcK1YoEmjAffuW34E5a5nEUoYdGKWHVaFtHdgrmG3pb3UW
 2jJH+a9ifwf2g==
Message-ID: <sashiko-outbox-278807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:34:48 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: commit message misstates inherited VDD_GFX and
  Xiaomi limits
--

commit 0adfe8a3d207ae1526a75fa80ceeb0c9f3283d70
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: apq8096sg-db820c: raise the GPU rail limit

This commit raises the vdd_gfx regulator-max-microvolt limit to 1065 mV in
apq8096sg-db820c.dts.

> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
>
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.

[Severity: Low]
Is the commit message accurate for the tree state at this commit?

At this point in the series, arch/arm64/boot/dts/qcom/apq8096-db820c.dtsi
fixes vdd_gfx at 980 mV (both regulator-min-microvolt and
regulator-max-microvolt are 980000), not 1015 mV.

Similarly, only msm8996pro-xiaomi-scorpio.dts overrides vdd_gfx to
1065000 uV here; msm8996pro-xiaomi-natrium.dts still inherits 1015000 uV
from msm8996-xiaomi-common.dtsi.

Both descriptions only hold after the following patch, commit "arm64: dts:
qcom: msm8996: Add and wire the GFX CPR3 node", so either the commit
message could match the current tree state or the patch could be ordered
after that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D58
