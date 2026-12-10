Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F84606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpNbv3Rh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 219FF10E69F;
	Thu, 10 Dec 2026 06:05:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA35D10E8CC
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:05:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE99240881;
 Thu, 10 Dec 2026 06:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808231F00936;
 Thu, 10 Dec 2026 06:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796882743;
 bh=h0NZKRqOCYb5jNx72YYwLYsXTTrrehqQ+lc+2TVcvjI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GpNbv3Rhl1AdvKAqH6THUvVkbneZnMmKM+XrfTWMUB7rWRwuLCHNsTJDxAs89gKP+
 IHs5ey24+QAWjpTybE5wUZ0axcXKwEiE9bgxbh9+qrq+8sS59V77kBwjs6WGDQIfc2
 FjhiIz8QHDr1GzM0DJr04I4jIJre8D3FCj2OdMiFyhX83NsLSHcrsdvz5N5UnuVtEj
 tRMPP+baAoQml56QOvW4ndRJXt2f56gZHm0C64C9AJS0dve85yRpBGsEvzu3rRgoZM
 TL0Q/eBaCvPbA4lS4JiNGLIHvZ9H0c+jO7YbcI6D/cM9HLs7pTQ39MdgeN0860b+lj
 TC61lt3VSL5vA==
Message-ID: <sashiko-outbox-260295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
To: "Yidi Lin" <yidilin@google.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210054845.1646409-2-yidilin@google.com>
References: <20261112061736.4014993-1-yidilin@google.com>
 <20261210054845.1646409-2-yidilin@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:05:43 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/mediatek: dp: mtk_dp_aux_transfer() strips
  DP_AUX_I2C_WRITE_STATUS_UPDATE
--

commit 6462d8137c5d7e4fc99f351e5c90683363d8ec43
Author: Yidi Lin <yidilin@google.com>

drm/mediatek: dp: Handle I2C-over-AUX NACK replies

This commit updates mtk_dp_aux_wait_for_completion() to accept the EDID
and MCCS receive-complete IRQ status bits in addition to the AUX one so
that I2C_NACK and I2C_DEFER replies are returned instead of timing out.

> diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek=
/mtk_dp.c
> index 974c4fff6fd3b..0f7424f424a21 100644
> --- a/drivers/gpu/drm/mediatek/mtk_dp.c
> +++ b/drivers/gpu/drm/mediatek/mtk_dp.c

[ ... ]

> @@ -882,7 +885,13 @@ static int mtk_dp_aux_wait_for_completion(struct mtk=
_dp *mtk_dp, bool is_read)
>  		}
> =20
>  		aux_irq_status =3D mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
> -		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
> +		/*
> +		 * Which receive-complete status is raised depends on the reply code:
> +		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
> +		 * I2C_DEFER replies do not raise it, and ACK replies raise all of the=
m.
> +		 * Accept any of them.
> +		 */
> +		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
>  			return 0;
> =20
>  		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)

[Severity: Medium]
Now that I2C_DEFER replies complete instead of timing out, does
mtk_dp_aux_transfer() turn DP_AUX_I2C_WRITE_STATUS_UPDATE retries back
into duplicate I2C writes?

When a sink replies with DP_AUX_I2C_REPLY_DEFER to an I2C-over-AUX write,
drm_dp_i2c_do_msg() calls drm_dp_i2c_msg_write_status_update() and retries
with DP_AUX_I2C_WRITE_STATUS_UPDATE.  However, mtk_dp_aux_transfer() strips
that bit before passing the request to mtk_dp_aux_do_transfer():

drivers/gpu/drm/mediatek/mtk_dp.c:mtk_dp_aux_transfer() {
    ...
	case DP_AUX_I2C_WRITE_STATUS_UPDATE:
	case DP_AUX_I2C_WRITE_STATUS_UPDATE | DP_AUX_I2C_MOT:
		request =3D msg->request & ~DP_AUX_I2C_WRITE_STATUS_UPDATE;
		is_read =3D false;
		break;
    ...
}

mtk_dp_aux_set_cmd() then writes the stripped value directly into
MTK_DP_AUX_P0_3644 and fills the TX FIFO with msg->buffer, turning the
status poll back into a DP_AUX_I2C_WRITE with the full payload.  This can
cause duplicate writes to downstream I2C devices or protocol NACK errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210054845.1646=
409-1-yidilin@google.com?part=3D1
