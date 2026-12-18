Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8BF606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKAeZQO9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6473F10E627;
	Fri, 18 Dec 2026 13:21:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAA0810E627
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8F4C4227B;
 Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F7B1F000DB;
 Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797600104;
 bh=clz2OrSqHskxZ9MgqKj4XIj1+QXTSC6CkuvVhMuUrDs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mKAeZQO9u8jxivv0Hr6NMjC7DZjAwFbZEy7zyYroC8C7/zrkcJRVTZvepkoRR9ye5
 meVWrKAQ5FJKuHmM09lYH4Oss9vrjv9FTN5QHXCkTETm7PoFk/OQm5PDlTFVSsxqiw
 cpSBSBK6wDr1Vj+C2s/EE2IFAmCazSygNbfxlR5Zf90Sd24wmqs9126je1RdKYHHCo
 Cv3jB+j6rAZTyT+kTTcpiiGWJBvX34UewIwwnqT/DMp5Um8ggodP9+lr78IlmpiLwn
 FCptCAoegGNdFVqxBpHyYFIGBmXJRDQAAKGSGv8Xcs7BCYEFExLCiMVzWD0iUvpZM8
 VzMBKCr3GpBGQ==
Message-ID: <sashiko-outbox-277762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:21:43 +0000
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
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
  in commit log
--

commit bce373502b4fdc78ed508e2029c78b12507c0e67
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>  - Added one more DP

[Severity: Low]
Is the SM8750 interface comparison accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v7-0-4c8863a69d98@oss.qualcomm.com?part=3D3
