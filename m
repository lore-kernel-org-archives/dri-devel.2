Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFED606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibinyxFQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7245D10E411;
	Tue, 15 Dec 2026 13:43:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81A6710E411
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:43:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 703CB6246C;
 Tue, 15 Dec 2026 13:43:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A441F01568;
 Tue, 15 Dec 2026 13:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342223;
 bh=cG5Ew0MKgCZQOA6bcq0NqrTovgDvTtIWO20ej6qqCy4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ibinyxFQQrY0MCDVkcuadw3Ofdv11HdAxm4zEp/nkIe+AL7jdKFUfxFsxYfv0v8J3
 HqbmN2OmOPzkUJp+os5GlDrjs1PBPzfce9987NzjxGI5ZabRX1NUa++N9VboMDg+cW
 8k0UAZ9MMlOB+WBt/9rX6xHm1mf5wLdpB79Eu2Hev1FXqSKBl1d6J067/a5isWEXD4
 9Eul483PKpbhuWH1Mj0uQ7yod6ZHny6zq3vjBhO0CusZ1V2IiV8lgRARjzSu1ujBYu
 v1RPAU5nIyrZ0SggO8Ti+ZK7DsGt/SUdFiXGMUFTeng20xVxMIfqSxaMxpWHABtgjg
 D5eukmbVpNGgQ==
Message-ID: <sashiko-outbox-270704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:43:42 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/a6xx: missing Fixes trailer for DL_FLAG_STATELESS bug
  fix
--

commit 248dcc4ac46ed1568cf8c9be57d2c16e7acb8b5d
Author: Akhil P Oommen <akhilpo@oss.qualcomm.com>

> drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
>
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
>
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.
> Otherwise, device_link_add() creates a managed link and the
> device_link_del() in the clean up path of a6xx_gmu_pdev_bind() triggers
> an "Unable to drop a managed device link reference" warning.
>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

[Severity: Low]
Since this fixes the missing DL_FLAG_STATELESS warning in
a6xx_gmu_pdev_bind(), should it include:

  Fixes: b0e029f7cf87 ("drm/msm/a8xx: Add Adreno 850 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D6
