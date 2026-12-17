Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD274606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVSwG+2S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47A3A113257;
	Thu, 17 Dec 2026 17:17:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 477F810EF3B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:16:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 039544410A;
 Thu, 17 Dec 2026 17:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81571F000D9;
 Thu, 17 Dec 2026 17:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527818;
 bh=N+JsMlOEWlOKGvUfYgKsNiPINiG54h12vWAw9jLVy84=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bVSwG+2SZGC549iPzS5vjjffSvgrWtZoVYCp5zznF4N/VjWf3AZNl3XvSMzKuM1QT
 cn+pQlK4e9uUxGhbMBfFiDGsNuOwdTJU+ykH/kxSM2MPoeR6GKCQr0uKOAxU8+7RYp
 2u0xkEoBK4vI2AvTJNNBZDYxyZRTdUNXopImWQaXrqK7Ju0GVGizVrOSwpS12gO313
 4E71UocDDg5GTSNq+oIG12MG5coq0D2jI7X9jL+0QVVed4czfQt0f6/oxAjWG5ff+T
 I4ywqx5vreBPSMtumV8LBV+CvSDjEw1TGX1+LhlfBc9x23VQV1ZYJl1rcUYNrE0cvP
 RHz1R4X6BhBhg==
Message-ID: <sashiko-outbox-275746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] drm/tidss: Add support for AM62P display
 subsystem
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-beagley-ai-display-v7-8-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
 <20261217-beagley-ai-display-v7-8-cc226a0642d0@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:16:58 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tidss: data race on global dispc_common_regmap across dual
  DSS instances
--

commit 65efa00793498b8fb6a1e37907fdde76d655a567
Author: Swamil Jain <s-jain1@ti.com>

drm/tidss: Add support for AM62P display subsystem

This commit adds the "ti,am62p-dss" compatible string to tidss_of_table,
reusing dispc_am625_feats to enable the dual-instance DSS on TI AM62P.

> diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/ti=
dss_drv.c
> index a16101fb9ad99..9aa463b81b869 100644
> --- a/drivers/gpu/drm/tidss/tidss_drv.c
> +++ b/drivers/gpu/drm/tidss/tidss_drv.c
> @@ -268,6 +268,7 @@ static const struct of_device_id tidss_of_table[] =3D=
 {
>  	{ .compatible =3D "ti,am625-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62a7-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62l-dss", .data =3D &dispc_am62l_feats, },
> +	{ .compatible =3D "ti,am62p-dss", .data =3D &dispc_am625_feats, },

[Severity: Low]
Can enabling two concurrent DSS instances on AM62P trigger a data race
on the global dispc_common_regmap pointer?

In drivers/gpu/drm/tidss/tidss_dispc.c, dispc_common_regmap is a
file-scope global written with an unmarked store in dispc_init().  Once
the first DSS instance finishes tidss_probe(), its IRQ handler reads
dispc_common_regmap via REG() while the second instance probes:

CPU0 (dss0)                        CPU1 (dss1)
tidss_irq_handler()                tidss_probe()
  ...                                dispc_init()
    dispc_k3_clear_irqstatus()         dispc_common_regmap =3D
      dispc_read(...,                    dispc->feat->common_regs;
                 DISPC_IRQSTATUS)        <-- data race

Both AM62P instances reuse dispc_am625_feats and store the same
tidss_am65x_common_regs pointer, so register offsets are not corrupted.
However, the unmarked concurrent read and write will trigger KCSAN
data-race reports under strict configurations (CONFIG_KCSAN_STRICT).

Removing the global dispc_common_regmap and indexing
dispc->feat->common_regs directly from struct dispc_device would keep
each instance isolated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-beagley-ai=
-display-v7-0-cc226a0642d0@ideasonboard.com?part=3D8
