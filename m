Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D8F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chqqez2a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A322C10E8F1;
	Fri, 11 Dec 2026 11:13:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D67310E8F1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:13:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EF44543925;
 Fri, 11 Dec 2026 11:13:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9791F00A04;
 Fri, 11 Dec 2026 11:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987585;
 bh=mDLDroh/n6GRWk0Rv2iU0d4/wU2x2iKgV/cPAro/g/k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Chqqez2aSWJlftO0Xp8hejYc+HuC1sSM9wHUoR7GPNlr98sMssdJHmcRZj3NQZq+W
 aP0WTXlOwafsL+YTRh1VyvVVmmfySxEODY/bfTyde3K3Rf2i5gCKb5QFHwcWpFYCOB
 dnlXOsbWv2QHusB9dW4iSfLrdV8y5x6ngfKCTuueEalumrXy9Ru31NInKqaM5BKcBo
 kuxx0OWRuvgLPzxt+m4hcN4wX6o+nZMbO38cFlvQwTxVmzGDhevPSIY20FUjKE/2w4
 DL/MjK5PpdbjCvyCVnArBxWdxn8+O5RmLAbDwLT7hNPlFJPqWNqyJlwb80ecIf/DPe
 rwucqedA20ELQ==
Message-ID: <sashiko-outbox-263235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:13:05 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit e619faa806c03ab8e131165a6eef913187cc86ed
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5

[Severity: Low]
Is this interface delta against SM8750 accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so SM8750 has no INTF_5 (also
misspelled as INF_5) to remove.  The Nord MDSS binding and DPU catalog in
this series also add INTF_4 in addition to INTF_6 through INTF_10, while
removing only INTF_1 and INTF_2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-drv-d=
t-v5-0-e33a86730caa@oss.qualcomm.com?part=3D3
