Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABA8606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzj5GID+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CEB310E831;
	Wed, 30 Dec 2026 01:21:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 218DD10E831
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:21:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4745C6126A;
 Wed, 30 Dec 2026 01:21:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C1F1F000DB;
 Wed, 30 Dec 2026 01:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798593662;
 bh=+KC0+jFBDu6NM2Elmy2hz2ZpVTStPpc8fzhp7q728/g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hzj5GID+5bN9TweMhmC3qIlFuD6mXJYuyloiA0h7Idtaly4qmbfQMrPnNrR+eefrW
 s97rcObWbDCzoapiA7J1qkNm8XP1hYl8B2yN8zUU2Pj+xS9qBPkzb999h4u9ACXaPo
 bK8YD7B+BD6ZAH+p02Un6+wIM1dvbuU5QM0tIogKo++Z/JYJjEeS3Y1QOS3cExIhth
 BzkOScu2ont80ei6qXICUm+ATPsmrAIr805Retos0eOKVQA5NOs4qKypwsB5bDbCat
 B/XxNb0yWpqhlNiz6lROiBTM+SukpRwfwWwNRBx5wMTfjti9s9eD8OSPEtDYi6uTT6
 e6fMMpzz/3VSw==
Message-ID: <sashiko-outbox-292226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261230011043.2073398-1-leow149@lucidmail.xyz>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 01:21:01 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
  risks regression
- [Low] drm/sun4i: dead multi-byte loops and CRC bound in
  sun6i_dsi_dcs_read()
- [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()
--

commit 6d49bbd64f982767d5a860f7a5a211d71780e793
Author: Leonard Widler <leow149@lucidmail.xyz>

drm/sun4i: dsi: Handle long responses to DCS reads

This commit updates sun6i_dsi_dcs_read() to inspect the MIPI DSI response
packet type so it can extract payloads from both short and long read
responses, and adds a check for SUN6I_DSI_CMD_CTL_RX_FLAG before reading
the RX registers.

> diff --git a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c b/drivers/gpu/drm/sun=
4i/sun6i_mipi_dsi.c
> index 94c24fffd2042..77d1eb0cd8c89 100644
> --- a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c
> +++ b/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c

[ ... ]

> @@ -944,23 +948,48 @@ static int sun6i_dsi_dcs_read(struct sun6i_dsi *dsi,
>  		return ret;
>  	}
> =20
> -	/*
> -	 * TODO: There's some bits (reg 0x200, bits 24/25) that
> -	 * apparently can be used to check whether the data have been
> -	 * received, but I couldn't get it to work reliably.
> -	 */
> -	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &val);
> -	if (val & SUN6I_DSI_CMD_CTL_RX_OVERFLOW)
> +	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &ctl);
> +	if (!(ctl & SUN6I_DSI_CMD_CTL_RX_FLAG) ||
> +	    (ctl & SUN6I_DSI_CMD_CTL_RX_OVERFLOW))
>  		return -EIO;

[Severity: Medium]
Can rejecting reads when SUN6I_DSI_CMD_CTL_RX_FLAG is clear cause a
regression on A31 or A64?

The removed TODO noted that bits 24/25 of SUN6I_DSI_CMD_CTL_REG did not
work reliably, matching the TX TODO still in sun6i_dsi_dcs_write_long().
Because this driver also supports A31 and A64 and was only tested on
A133, DCS reads on those SoCs will fail with -EIO if RX_FLAG is not set.

Also, sun6i_dsi_dcs_read() overwrites all of SUN6I_DSI_CMD_CTL_REG with
(4 - 1) right after sun6i_dsi_transfer() writes the flag bits, unlike
sun6i_dsi_dcs_write_short() which uses regmap_write_bits().  Consider
splitting the RX_FLAG check out or gating it per SoC variant.

> =20
>  	regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(0), &val);
>  	byte0 =3D val & 0xff;
> -	if (byte0 =3D=3D MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT)
> +	switch (byte0) {

[Severity: Low]
Should byte0 be masked with 0x3f to extract the 6-bit Data Type?

In MIPI DSI headers, bits [7:6] carry the virtual channel and bits [5:0]
carry the Data Type, as packed in sun6i_dsi_build_sync_pkt().  Without
masking, any response with a non-zero virtual channel falls into default
and returns -EIO.

> +	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_1BYTE:
> +	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_1BYTE:
> +		len =3D min_t(size_t, msg->rx_len, 1);
> +		break;
> +	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_2BYTE:
> +	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_2BYTE:
> +		len =3D min_t(size_t, msg->rx_len, 2);
> +		break;
> +	case MIPI_DSI_RX_DCS_LONG_READ_RESPONSE:
> +	case MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE:
> +		/*
> +		 * Some panels answer even a one-byte read with a long
> +		 * packet: word count in bytes 1-2, payload from RX(1) on.
> +		 */
> +		len =3D (val >> 8) & 0xffff;
> +		if (!len || len > SUN6I_DSI_RX_LONG_MAX)
> +			return -EIO;
> +		len =3D min_t(size_t, msg->rx_len, len);
> +		for (i =3D 0; i < len; i +=3D 4) {
> +			regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(1 + i / 4),
> +				    &val);
> +			for (j =3D 0; j < 4 && i + j < len; j++)
> +				rx[i + j] =3D val >> (8 * j);
> +		}
> +		return len;
> +	default:
> +		/* includes MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT */
>  		return -EIO;
> +	}
> =20
> -	((u8 *)msg->rx_buf)[0] =3D (val >> 8);
> -
> -	return 1;
> +	/* Short response: data in bytes 1-2 of the header. */
> +	for (j =3D 0; j < len; j++)
> +		rx[j] =3D val >> (8 * (j + 1));
> +	return len;

[Severity: Low]
Are the multi-byte copy loops reachable, and does SUN6I_DSI_RX_LONG_MAX
account for the 2-byte CRC footer?

sun6i_dsi_transfer() is the only caller of sun6i_dsi_dcs_read() and only
dispatches MIPI_DSI_DCS_READ when msg->rx_len =3D=3D 1, so the multi-word a=
nd
multi-byte copy iterations cannot run today.

Separately, SUN6I_DSI_RX_LONG_MAX is defined as 28 bytes for RX(1)..RX(7),
but sun6i_dsi_dcs_write_long() shows the command registers hold raw long
packets including the 2-byte CRC, which would leave at most 26 payload
bytes in RX(0)..RX(7).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230011043.2073=
398-1-leow149@lucidmail.xyz?part=3D1
