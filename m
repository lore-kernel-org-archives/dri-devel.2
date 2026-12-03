Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE907606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY87+ABB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DF7F1127B7;
	Thu,  3 Dec 2026 10:47:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40A6B1127B5
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:47:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F07A6447E1;
 Thu,  3 Dec 2026 10:47:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DAE1F0089A;
 Thu,  3 Dec 2026 10:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796294838;
 bh=s9JkNUobCKMVQD5nUR35ZUAK1qRf/1lBXPBnD5wb4e8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UY87+ABBMbR0SI6vBxslM75DhFJ1n7yXK4jRWTmMl3b6u77OFALaW8Ng/Cukir7iV
 vtfBuMkj9ZdfRSejSHJIl8LW00TmA7/GUzyDEvPilvLAhncFNZxcRuaaE2wpchu5pv
 4nMmS6yeXhWYeLZpPOivp58p/vfFaVl3jgxjPRWergKxoRJOvlKSfbzqiMOZ0xB5YL
 RQjC3IeWQNkYNHI9GcEpXnTNxwF6bjbJ2wYABr0+TQB5Us3hnss865We2evYP8806i
 PtPOYYOthUEADHWOnuW/fEaZfbRNMscDhnFpa98YZrFcU9v2vSn459l1wFHM3IGMIh
 5i5eNYKvqXfKQ==
Message-ID: <sashiko-outbox-247607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:47:18 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display/msm: qcom,nord-dpu ordered after Nord MDSS
  reference
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU delta in commit
  message
--

commit 25e4c011f550841e0c4008111b3692ae88d7299d
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding schema.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added DSPP blocks
>  - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
>  - Added one more DP

[Severity: Low]
Is this list of differences against SM8750 accurate?

sm8750_intf in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so INTF_5 (spelled INF5 here) was
not present on SM8750, and Nord also adds INTF_4 (used for DP1 in
qcom,nord-mdss.yaml) alongside INTF_6 through INTF_10.

Similarly, sm8750_dspp already defines four DSPP blocks (DSPP_0 through
DSPP_3), so "Added DSPP blocks" is imprecise without noting that it
adds additional DSPP blocks.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dp=
u.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> index aa0cf0ec5b93f..430fa02d18a70 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
> @@ -19,6 +19,7 @@ properties:
>            - qcom,glymur-dpu
>            - qcom,kaanapali-dpu
>            - qcom,milos-dpu
> +          - qcom,nord-dpu
>            - qcom,sa8775p-dpu
>            - qcom,sm8650-dpu
>            - qcom,sm8750-dpu

[Severity: Low]
Should this commit be ordered before commit "dt-bindings: display/msm:
Document Nord MDSS" to keep dt_binding_check passing across the series?

That earlier commit adds qcom,nord-mdss.yaml with an example node using
compatible =3D "qcom,nord-dpu", which fails make dt_binding_check until
this commit adds the compatible string to qcom,sm8650-dpu.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D4
