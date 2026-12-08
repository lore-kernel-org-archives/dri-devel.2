Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1924606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcgMhppQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DAA610E441;
	Tue,  8 Dec 2026 12:40:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78E3510E441
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:40:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5EB37624A9;
 Tue,  8 Dec 2026 12:40:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04DE31F00A07;
 Tue,  8 Dec 2026 12:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796733636;
 bh=0pWZwwXMkFzDunoZk6uYOB+5ns+DHtqm/LC9KjNDnRY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lcgMhppQY6voRZSzCZ2W6EnuRdJav3qc0ByNe7DKCA4uWDz02vamQzxedFgHQSiHf
 5GwPGCXSibg1SGXe2nSdW7ssF2MExqvLQZQ3ZPeieUihul9gdLOAOyF/Ot0Lzz3xp9
 Qh8AKUVbIBKKhMcRKwwu1QXwYZu6c9MbenMFUQ0AEnvl4n1XVGm9IP3/w8tExBBFDK
 L5Z0q6GtM+jbgyCsfHrM7cB/+top1qMZy1fQs5HHtevI30ZRRpCeimFXddxsx3sl7+
 qI+xJAShOIx1YvnKsL+7EVH8vBHHCldXEvDZSZvOW0+hTvRiVaILCwARcxmJenaNt1
 DPb0xZoTiBUPw==
Message-ID: <sashiko-outbox-256485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: synopsys: dw-hdmi-qp: set up DDC before the
 shared IRQ
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
In-Reply-To: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
References: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:40:35 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: dw-hdmi-qp: I2C adapter added before IRQ in
  dw_hdmi_qp_bind()
--

commit 2cf4c58ad61b3d74d4863d82e8d9b3d177e32988
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

drm/bridge: synopsys: dw-hdmi-qp: set up DDC before the shared IRQ

This commit assigns hdmi->i2c before calling devm_i2c_add_adapter() and
moves dw_hdmi_qp_i2c_adapter() ahead of devm_request_threaded_irq() in
dw_hdmi_qp_bind().

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index 9842209288369..2bc1d0adff7aa 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c

[ ... ]

> @@ -1150,6 +1152,11 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform=
_device *pdev,
>  	dw_hdmi_qp_init_hw(hdmi);
> =20
>  	hdmi->main_irq =3D plat_data->main_irq;
> +
> +	hdmi->bridge.ddc =3D dw_hdmi_qp_i2c_adapter(hdmi);
> +	if (IS_ERR(hdmi->bridge.ddc))
> +		return ERR_CAST(hdmi->bridge.ddc);
> +
>  	ret =3D devm_request_threaded_irq(dev, plat_data->main_irq,
>  					dw_hdmi_qp_main_hardirq, NULL,
>  					IRQF_SHARED, dev_name(dev), hdmi);

[Severity: Medium]
Can registering the I2C adapter before requesting main_irq leave live
transfers without an interrupt handler during bind and unbind?

dw_hdmi_qp_i2c_adapter() publishes the bus via devm_i2c_add_adapter()
before dw_hdmi_qp_main_hardirq() is installed.  Devres also unwinds in
reverse order on component_unbind(), so free_irq() runs before
i2c_del_adapter() finishes deregistering clients and waiting on users.

In either window, dw_hdmi_qp_i2c_xfer() unmasks the I2CM interrupts and
waits on i2c->cmp, which only dw_hdmi_qp_main_hardirq() completes.  Each
transfer then stalls for 100 ms per byte with -EAGAIN and leaves
MAINUNIT_1_INT_STATUS latched on the shared line without clearing it.

Allocating and initializing hdmi->i2c before devm_request_threaded_irq(),
and calling devm_i2c_add_adapter() only after the IRQ is requested, would
keep hdmi->i2c valid for the handler while preserving the right bind and
teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5C81731F-C3C5-4F56-=
AB41-DE5F51C0F18A@stu.pku.edu.cn?part=3D1
