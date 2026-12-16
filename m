Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF14606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8yunQ3w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BEB510EDD3;
	Wed, 16 Dec 2026 03:19:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B14810EDD3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:19:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 37304436F5;
 Wed, 16 Dec 2026 03:19:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D791F01562;
 Wed, 16 Dec 2026 03:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797391150;
 bh=3AwQxc8O2++l47sw/OXjTpbxDLPohhUSxzCxkeEJg/U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E8yunQ3w9R0LD7aGGsy0pLIzLPZ/ealqPMdx+3Sz7Vh0qimoyoZkXuh0IxCZG0pZV
 ZSm+/Emt9zonpITY8o0M5tnrtCPMDrctLgVglCuaYF9Iiz4O6qptCW14oHrDYakqNm
 oW4Ct49YtYg+fDx6jbWpczE1n44FboOfSTo7eXqbkuS26h7whaF/0HBKQv0Fgb4XW2
 cXNFzaIM4Q4uTZZRmStFYIpLOp6PONWXUSy/QdG6G+bWhlg8plVPDNolrIr19egFOq
 477iup8azJqtB5HNQg2v01mvBLLfMoX8pfDQJJHjInS0zovWcZkVCHZGAbFzUDgSj/
 yJyije4r8sa8Q==
Message-ID: <sashiko-outbox-271943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: tegra: Add the fuse clock to the Tegra210
 GPU
To: "Mikko Perttunen" <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-nouveau-fuse-clk-v3-5-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
 <20261216-nouveau-fuse-clk-v3-5-9985d8d6ced4@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:19:09 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: tegra: inaccurate Fixes trailer citing p2180 enablement
  commit
--

commit 3ac86b9542f099dcb55e58d717639421e766f5bd
Author: Sasha Levin <sashal@kernel.org>

> arm64: tegra: Add the fuse clock to the Tegra210 GPU
>
> The GM20B GPU on Tegra210 needs the fuse clock running while it is
> powered. Describe it so that the GPU driver can keep it enabled.
>
> Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>

[Severity: Low]
Should this Fixes tag point to 742af7e7a0a1 ("arm64: tegra: Add Tegra210
support") instead of d1b725476104 ("arm64: tegra: p2180: Explicitly enable
GPU")?

The cited commit only added status =3D "okay" in tegra210-p2180.dtsi, where=
as
the gpu@57000000 node in tegra210.dtsi was introduced without the fuse
clock in 742af7e7a0a1 ("arm64: tegra: Add Tegra210 support").  Citing the
2025 board commit can cause stable tooling to skip older LTS kernels:

  Fixes: 742af7e7a0a1 ("arm64: tegra: Add Tegra210 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nouveau-fu=
se-clk-v3-0-9985d8d6ced4@nvidia.com?part=3D5
