Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8DC606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkMguRr2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44FCC113685;
	Fri, 18 Dec 2026 12:47:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1FEA10E564
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:47:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D85442EF8;
 Fri, 18 Dec 2026 12:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077271F000D9;
 Fri, 18 Dec 2026 12:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797598031;
 bh=lY7Nm5vq8uUfE+a3icni5dFyRTJOVbB8ehCTljtX5sA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VkMguRr2r4iz/SxrtfcKvvcCI+rAXeje27a0RWJ5RuNA0pbRUIcBHroM8sqs5Mkpq
 NHokC+kZUyZPwzJWqbJVcBWLmS3ql/5TIrlKHrRsqWCOkZjHhCDOmfpBplPSKgtEMj
 KFHUKbODUX0bZU/fa9+pxplO3HWjZx1kJHulWQSeQ9nENMXYhBHecPTSSokx2eKl8O
 Zbi+ZoXumi94nxIsy5GMyY0/kHHyZRA97MSzHN4O3d47IG1k/7ExHOfhqwlhE1qPub
 0v+cOreuszQaM49lSHluQjnC+cMBJ1jszip3JkujeLzQrpJmdboHo2clErtLrXZr29
 0zCvo+d+AS97Q==
Message-ID: <sashiko-outbox-277658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:47:10 +0000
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

commit 9568f87d3fb7bea45ef3c1a85137078fe27d3c39
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the
qcom,sm8650-dpu DT binding schema.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5

[Severity: Low]
Is this interface delta against SM8750 accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
defines only INTF_0 through INTF_3, so SM8750 has no INTF_5 to remove.
Later in this series, commit "drm/msm/dpu: Add support for DPU 12.1 on
Nord" also adds INTF_4 alongside INTF_6-INTF_10 in nord_intf[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v6-0-ee40272a9c80@oss.qualcomm.com?part=3D3
