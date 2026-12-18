Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42D5606A68E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Xgvyl66M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09565113674;
	Fri, 18 Dec 2026 12:38:33 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 371E0113672
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:25 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797597503; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:fJZZejmKW2CXJSsTykstxE6pjRND
 cNd0MaTuMUvUlr+iSDEB7AD0oh7733mf/nubmwTtmpCU3oI0an5vhNl0ZOFQxGZNTq/HGshjISd
 ZOOItqv6f5a+faz8GsPX86up7zhWr5jd9PiwtuJO82SV77VQXYyEoIYk6vhjgHkqNXo9cDDWnVd
 xR93ZESdcJc+3zDALj+wIvFSgye+TDJPJt8jjbCd45i+Gh/hhqgynfqRjoVi2dgLvly2wSiMtJJ
 ZLqdwfEoIYe4lMHPpP6heg4HWBmE7fk4Nt9OXDnD0HcnF/hxoV/S9IG5FYVLt9HCuoMTEyRnwyF
 dZVw++dmgyTmNA==;
Message-Instance: m=1; h=sha256: ign1NG808zJyTDquRm50t33jAgXmuKD1DETvdh6WtXM=:
 znJ8h7Ke4IH+tPvIyyWtLJA7uvUNIQHpwdb/uUJEAnI=, sha512:
 oVPAA/DQ3nYyJaNAHaJbF25mT4wlay2jpOEMgFTuIvHYLRI0VpSBMCTKglQ+E9A39zG4xK+JeaUn8h4FG+HP2A==:
 ODhhmwRPXdZZEdEthYRr3jGKXtdu55LhQzKUFJBtPVwKS3G/BR8Xi37Wd9+pNMHkWZibvYT5161VTuBiHzBNNw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797597498; x=1798202298; i=deller@gmx.de;
 bh=laAaeC0gweEGP3di+xvqtQD/CpkQGU2xfwxIUm0rkmU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Xgvyl66MNoliVmsrnUp6KutJ0+MTL9q+pUQhuFAFYIYSC1HT4TAwlQfvBCo7FtV7
 oGpkG1ESP1HIE+WlR8v1rqRGEw4Ed4V5MtoJURXCuUqf1vIBq9BYw900UmiJ0tEGX
 hfwTVNMU6HmqbzFBYEt/y/Z0qQjVFT4YZY7Vr+p44qmN3dwvilatkSlHGaYdZcPeL
 Iz9gMQ3sho+nbvIt4heWHk9x9M+p2e53otKuFnW4QDxmJD207MvH1uNpk3BrEHHvB
 0rRlW3PVgWlIPVK/Sl3FcCvubat6BHZD7oePqdMN2JCedUJY5S6KhaX1Mhqj5Z1/C
 eWO3/gCc6n2tepM0Sw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MqJqN-1y9jIX0tr1-00eplP; Fri, 18
 Dec 2026 13:38:18 +0100
Message-ID: <904365b7-dc3d-4016-844b-8af92c45b4f4@gmx.de>
Date: Fri, 18 Dec 2026 13:38:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: viafb: fix slab-out-of-bounds read in
 hw_bitblt_{1,2}()
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
 Florian Tobias Schandinat <FlorianSchandinat@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>
References: <20261218030341.198853-1-26031212453@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261218030341.198853-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uaDG9xTcm3XaFuLy9Pe5itsNCDQ9SF9oLfSoANAg/1fiEE+M5HJ
 8ZkdFoetaVA7h3wIKUmRqExM3tYA9KstN5EMhRuxJXDpGXMuvc7MJ/dqpt4qstOsmNybRLo
 lkoFzACAzqHBEFkQ1+YbW+0q71l5tEKwzHnsAMdO9RAx8S/WE5+X+hCyKcUECjiyXS4fIwt
 U8zcX/H7O6I3AkXgtuPmw==
UI-OutboundReport: notjunk:1;M01:P0:2ANcMtlzH08=;dBHYow4dTJaYm0A/L5idiwtKtQU
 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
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 04:03, Xincheng Wang wrote:
> In hw_bitblt_1() and hw_bitblt_2(), the byte count streamed from src_mem
> to VIA_MMIO_BLTBASE is computed as:
>=20
>    tmp =3D (width * height * (op =3D=3D VIA_BITBLT_MONO ? 1 : (dst_bpp >=
> 3)) +
>           3) >> 2;
>=20
> For VIA_BITBLT_MONO (image->depth =3D=3D 1), pixels are 1 bit each, not
> 1 byte, with each scanline padded to a byte boundary
> (DIV_ROUND_UP(width, 8) bytes, as viafb uses the default scan_align of 1=
).
> Multiplying width * height by 1 therefore overestimates the source bitma=
p
> size by up to a factor of 8.  When fbcon draws text via bit_putcs() ->
> viafb_imageblit(), the loop reads past the 8192-byte info->pixmap.addr
> slab buffer:
>=20
>    BUG: KASAN: slab-out-of-bounds in hw_bitblt_1+0x750/0x760
>    Read of size 4 at addr ffff888102fa6000
>    Call Trace:
>     hw_bitblt_1 drivers/video/fbdev/via/accel.c:167 [viafb]
>     viafb_imageblit drivers/video/fbdev/via/viafbdev.c:750 [viafb]
>     bit_putcs_unaligned drivers/video/fbdev/core/bitblit.c:145
>     bit_putcs drivers/video/fbdev/core/bitblit.c:211
>=20
> In addition, because viafb leaves info->pixmap.buf_align at 1, src_mem
> need not be 4-byte aligned or padded to a 4-byte multiple at the end, so
> reading the final partial word as a full u32 can still read 1-3 bytes
> past the buffer end.
>=20
> Add a shared viafb_write_blt_data() helper for both hw_bitblt_1() and
> hw_bitblt_2() that calculates the exact byte size (DIV_ROUND_UP(width, 8=
)
> * height for VIA_BITBLT_MONO) and copies both full dwords and any traili=
ng
> 1-3 bytes safely with memcpy() into a zero-initialized u32 before callin=
g
> writel().
>=20
> Found with syzkaller in QEMU.  Compile-tested on x86-64 with W=3D1; not
> runtime-tested on physical VIA hardware.

it would be great if somebody could test this. Until then I tink we should=
 not
backport it yet... so I drop the stable tag.

Helge

 =20
> Fixes: c3e256738431 ("viafb: 2D engine rewrite")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/via/accel.c | 42 +++++++++++++++++++++++----------
>   1 file changed, 30 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/video/fbdev/via/accel.c b/drivers/video/fbdev/via/a=
ccel.c
> index 1e04026f0..10ad915a0 100644
> --- a/drivers/video/fbdev/via/accel.c
> +++ b/drivers/video/fbdev/via/accel.c
> @@ -36,12 +36,38 @@ static int viafb_set_bpp(void __iomem *engine, u8 bp=
p)
>   }
>  =20
>  =20
> +static void viafb_write_blt_data(void __iomem *engine, const void *src_=
mem,
> +				 u8 op, u32 width, u32 height, u8 dst_bpp)
> +{
> +	const u8 *src =3D src_mem;
> +	u32 size, i;
> +
> +	if (op =3D=3D VIA_BITBLT_MONO)
> +		size =3D DIV_ROUND_UP(width, 8) * height;
> +	else
> +		size =3D width * height * (dst_bpp >> 3);
> +
> +	for (i =3D 0; i < size / 4; i++) {
> +		u32 val;
> +
> +		memcpy(&val, src + i * 4, sizeof(val));
> +		writel(val, engine + VIA_MMIO_BLTBASE);
> +	}
> +
> +	if (size & 3) {
> +		u32 tail =3D 0;
> +
> +		memcpy(&tail, src + (size & ~3U), size & 3);
> +		writel(tail, engine + VIA_MMIO_BLTBASE);
> +	}
> +}
> +
>   static int hw_bitblt_1(void __iomem *engine, u8 op, u32 width, u32 hei=
ght,
>   	u8 dst_bpp, u32 dst_addr, u32 dst_pitch, u32 dst_x, u32 dst_y,
>   	u32 *src_mem, u32 src_addr, u32 src_pitch, u32 src_x, u32 src_y,
>   	u32 fg_color, u32 bg_color, u8 fill_rop)
>   {
> -	u32 ge_cmd =3D 0, tmp, i;
> +	u32 ge_cmd =3D 0, tmp;
>   	int ret;
>  =20
>   	if (!op || op > 3) {
> @@ -160,11 +186,7 @@ static int hw_bitblt_1(void __iomem *engine, u8 op,=
 u32 width, u32 height,
>   	if (op =3D=3D VIA_BITBLT_FILL || !src_mem)
>   		return 0;
>  =20
> -	tmp =3D (width * height * (op =3D=3D VIA_BITBLT_MONO ? 1 : (dst_bpp >>=
 3)) +
> -		3) >> 2;
> -
> -	for (i =3D 0; i < tmp; i++)
> -		writel(src_mem[i], engine + VIA_MMIO_BLTBASE);
> +	viafb_write_blt_data(engine, src_mem, op, width, height, dst_bpp);
>  =20
>   	return 0;
>   }
> @@ -174,7 +196,7 @@ static int hw_bitblt_2(void __iomem *engine, u8 op, =
u32 width, u32 height,
>   	u32 *src_mem, u32 src_addr, u32 src_pitch, u32 src_x, u32 src_y,
>   	u32 fg_color, u32 bg_color, u8 fill_rop)
>   {
> -	u32 ge_cmd =3D 0, tmp, i;
> +	u32 ge_cmd =3D 0, tmp;
>   	int ret;
>  =20
>   	if (!op || op > 3) {
> @@ -292,11 +314,7 @@ static int hw_bitblt_2(void __iomem *engine, u8 op,=
 u32 width, u32 height,
>   	if (op =3D=3D VIA_BITBLT_FILL || !src_mem)
>   		return 0;
>  =20
> -	tmp =3D (width * height * (op =3D=3D VIA_BITBLT_MONO ? 1 : (dst_bpp >>=
 3)) +
> -		3) >> 2;
> -
> -	for (i =3D 0; i < tmp; i++)
> -		writel(src_mem[i], engine + VIA_MMIO_BLTBASE);
> +	viafb_write_blt_data(engine, src_mem, op, width, height, dst_bpp);
>  =20
>   	return 0;
>   }

