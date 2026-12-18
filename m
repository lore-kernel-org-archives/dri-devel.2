Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2AF606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYxwLAoo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8F56113BAB;
	Fri, 18 Dec 2026 23:41:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF2EF113BAB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:41:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F784435F7;
 Fri, 18 Dec 2026 23:41:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED351F000D9;
 Fri, 18 Dec 2026 23:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637287;
 bh=jD/FS281Nj+K3N0FXXOrX+EWPwBvAWPt/1AmSmLp1qY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mYxwLAooCUqDqUbpo3/Gma7JenMeZN82zi/JvWFHgT6wCLWV+cqojBWIGAjLZk+z/
 woByPTXOLqhaRVAHVN+sl7ISXex+xIYU3BFYHdWAPHTIUv8pYzgv749RW9Xbu88OB+
 fMdPRuzNlrV3pluWSEk2bL/OELj2AnYXg+PlcS4Envsff7dzbW/GzRjyd7Ksc93Yjo
 d+OcJlL4e+ylYvppQVLUxm5gQzviLJ1nLbMhA94AODCWnIo8vFAfpaIkdh2MdxEPJX
 kOErXCZqpOFIiZNwQebzm34Y8OwamzqLjuhLUXlRtTLiAkw27RRqJ5aqHPfiS51t/Q
 9cnb+qMZZbluQ==
Message-ID: <sashiko-outbox-278820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 68/70] arm64: dts: qcom: sdm630/660: enable CPU
 frequency scaling
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-68-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-68-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:41:26 +0000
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
- [Low] arm64: dts: qcom: sdm630: duplicate unit-addresses on QFPROM CPR
  fuse cells
--

commit bddae49f4214f2ed4a678fbde554a384c0fa9b82
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sdm630/660: enable CPU frequency scaling

This commit adds the CPRh, OSM, QFPROM fuse cells, and CPU OPP tables to
enable CPU frequency and voltage scaling on SDM630 and SDM660.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index b16316b5cdf91..d40231565fb72 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi

[ ... ]

> @@ -600,10 +811,210 @@ qusb2_hstx_trim: hstx-trim@240 {

[ ... ]

> +			cpr_ro_sel3_pwrcl: rosel3-pwrcl@4218 {
> +				reg =3D <0x4218 0x1>;
> +				bits =3D <4 4>;
> +			};
> +
> +			cpr_ro_sel4_pwrcl: rosel4-pwrcl@4218 {
> +				reg =3D <0x4218 0x1>;
> +				bits =3D <0 4>;
> +			};

[Severity: Low]
Will these duplicate unit-addresses under qfprom@780000 trigger dtc warnings
with W=3D1?

Seven pairs of sibling cells added under qfprom@780000 share identical
unit-addresses (@4218, @4219, @421a, @4223, @4227, @4228, and @422a).
Building with make W=3D1 dtbs enables -Wunique_unit_address_if_enabled and
emits seven warnings on every SDM630 and SDM660 DTB.

The NVMEM cell binding (nvmem-deprecated-cells.yaml) allows appending the
bit offset suffix (for example @4218,4 and @4218,0) to keep sibling
unit-addresses unique.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D68
