Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECB0606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FluAAtGF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CA3910EB10;
	Sat,  2 Jan 2027 00:45:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA09E10EB10
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:44:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ADD53601C6;
 Sat,  2 Jan 2027 00:44:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F30E1F000C4;
 Sat,  2 Jan 2027 00:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798850697;
 bh=2hoxW2otJQkcg4+VvGbVTV3aM5koZ+zOFzWArlL/d08=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FluAAtGFZbDSb6bFL23qCnXXSKkBkDYtGLp00rpkti3QdAd1dx5rZzHoEQ8wyWuNO
 UZhg33VYOP756UBYkIRvxOG/rxfqEvbhKxW3qQLrKofue1JTd2hCDONVim2dhlLE7E
 C6kB5RATw3jqKg0oiEZ53Z6UCRwrjnRwSzm6DeY3rF3bSU7sgxe3ABdtpJGtK8u8EM
 HEfHPR0mfdnRARuWelKTdceBbTDsbG0/c7kfwf1YKGScsainMh4baCuCzMG0fOjSBl
 WgUUHfYHeO7prpGJKO2zYct7p04CyJCHocQ/g102PgUgdAl090748Pox2kCBdncuWY
 rKnpI47wAanPA==
Message-ID: <sashiko-outbox-295102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/mediatek: rdma: configure direct-link ultra
 thresholds on MT8173
To: "Alex Novak" <alx.linux.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102-mt8173-disp-qos-v1-2-7e7a764fc3d4@gmail.com>
References: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
 <20270102-mt8173-disp-qos-v1-2-7e7a764fc3d4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 00:44:56 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/mediatek: unclamped GMC thresholds in
  mtk_rdma_config_direct_link_ultra()
--

commit e15a39ba807c8911de30f9c086ed74ba56d7e05a
Author: Alex Novak <alx.linux.dev@gmail.com>

drm/mediatek: rdma: configure direct-link ultra thresholds on MT8173

This commit adds mtk_rdma_config_direct_link_ultra() to program
DISP_RDMA_MEM_GMC_SETTING_0 and the FIFO output-valid threshold on MT8173
from the active display mode's consumption rate.

> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_rdma.c b/drivers/gpu/drm/m=
ediatek/mtk_disp_rdma.c
> index 67bd9e1cad597..3fe8107681d2b 100644
> --- a/drivers/gpu/drm/mediatek/mtk_disp_rdma.c
> +++ b/drivers/gpu/drm/mediatek/mtk_disp_rdma.c

[ ... ]

> @@ -181,6 +188,40 @@ void mtk_rdma_stop(struct device *dev)
>  	rdma_update_bits(dev, DISP_REG_RDMA_GLOBAL_CON, RDMA_ENGINE_EN, 0);
>  }
> =20
> +static u32 mtk_rdma_config_direct_link_ultra(struct mtk_disp_rdma *rdma,
> +					     struct cmdq_pkt *cmdq_pkt,
> +					     unsigned int width,
> +					     unsigned int height,
> +					     unsigned int vrefresh,
> +					     unsigned int fifo_size)
> +{
> +	/* Worst-case XRGB8888 (4 Bpp) in direct-link mode. */
> +	unsigned int fps =3D vrefresh ? vrefresh : 60;
> +	u32 fifo_slots =3D fifo_size / 16;
> +	u64 consume =3D div_u64((u64)width * height * fps * 4 * 115, 16 * 100);
> +	u32 ultra_low =3D div_u64(consume * 6, 1000000);
> +	u32 pre_ultra_low =3D div_u64(consume * 8, 1000000);
> +	u32 pre_ultra_high =3D div_u64(consume * 9, 1000000);
> +	u32 pre_ultra_low_ofs, pre_ultra_high_ofs, gmc;
> +
> +	ultra_low =3D clamp_t(u32, ultra_low, 1, 0xff);
> +	pre_ultra_low =3D min_t(u32, pre_ultra_low, fifo_slots - 1);
> +	pre_ultra_high =3D min_t(u32, pre_ultra_high, fifo_slots - 1);
> +	pre_ultra_low_ofs =3D pre_ultra_low > ultra_low ?
> +			    min_t(u32, pre_ultra_low - ultra_low, 0xff) : 1;
> +	pre_ultra_high_ofs =3D pre_ultra_high > pre_ultra_low ?
> +			     min_t(u32, pre_ultra_high - pre_ultra_low, 0xff) : 1;
> +
> +	gmc =3D FIELD_PREP(RDMA_ULTRA_THRESHOLD_LOW, ultra_low) |
> +	      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_LOW_OFS, pre_ultra_low_ofs) |
> +	      FIELD_PREP(RDMA_ULTRA_THRESHOLD_HIGH_OFS, 1) |
> +	      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_HIGH_OFS, pre_ultra_high_ofs);
> +	mtk_ddp_write(cmdq_pkt, gmc, &rdma->cmdq_reg, rdma->regs,
> +		      DISP_RDMA_MEM_GMC_SETTING_0);
> +
> +	return min_t(u32, ultra_low + pre_ultra_low_ofs, fifo_slots - 1) * 16;
> +}

[Severity: Medium]
Can mtk_rdma_config_direct_link_ultra() program thresholds into
DISP_RDMA_MEM_GMC_SETTING_0 that reach or exceed fifo_slots?

ultra_low is only clamped to 0xff without bounding it against fifo_slots.
With a valid 2048-byte mediatek,rdma-fifo-size (128 slots), a 1920x1080@60
mode gives ultra_low =3D 214, exceeding the FIFO while the returned
DISP_REG_RDMA_FIFO_CON threshold is clamped to 127 slots.

pre_ultra_low and pre_ultra_high are also clamped to fifo_slots - 1 without
headroom for RDMA_ULTRA_THRESHOLD_HIGH_OFS (1) or the fallback offsets of 1,
and pre_ultra_high_ofs does not account for the actual preceding threshold.
On the default 8 KiB MT8173 FIFO (512 slots), 2560x1440@60 reaches 512.

When a threshold reaches or exceeds fifo_slots, FIFO occupancy can never
clear it, leaving RDMA permanently pinned in ultra or pre-ultra priority
and degrading memory latency for concurrent masters.

Also, because mtk_disp_rdma_probe() does not enforce a minimum
mediatek,rdma-fifo-size, a value below 16 yields fifo_slots =3D 0 and
underflows fifo_slots - 1 to U32_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-mt8173-dis=
p-qos-v1-0-7e7a764fc3d4@gmail.com?part=3D2
