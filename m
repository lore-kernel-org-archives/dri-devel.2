Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF807606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Bq80sLzv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E92510ED63;
	Thu, 10 Dec 2026 17:09:49 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A73C10ED63
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:09:41 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796922580; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:jAAPC1BEYyWnC4R+8borKgKWZhS8
 U+gL8AaUFCzd57T1JY/eqyjtnhj9A8kyaAgJWpyEf8fnOWKPHSF5vT+fonNUvZQp6EDLwJaMByB
 ITBkkpZg2hZc+/uHIK86bCfHQaOImL4NUjVhbKUWMfUKF/Pv8ChhASRefwhfSnLnL+RVmdps9jG
 IrQehttUkqTX/RkoOnz/3RYSLriqpOdG/WxVpO7VbdQuyzAlrlVyyxmuUmYmerMZHlG3OLYIrFT
 Y7rEzMLP7MMrvhtNcAcy08Qy9zrxaHJKz6bLFnViwjVEnjlBM9f3qgTZrOYyOgaZ1s8izp00MxN
 fqVpI90FMUNRAA==;
Message-Instance: m=1; h=sha256: QMQDF90UO0whlFbo2xQln1+pCXdK9pMQSclj4sO6Lm8=:
 0n4DaoWjt07eyoHMgHEhnzpTbvp1MPoYAJT81Dalgyo=, sha512:
 rlyfivTP+xe05NHDn/rSuhccWDuojVr1KtB9NYHDrrG5MpXELHI+6fdPL4k4hRN27WsBt4UvbWVB9XlT/3/A7A==:
 QNvXz4HAPtYWO4jl80w4S2fJzUl7eV22UppQIysGR1694qgbNR3kz6npsCCJ5BWpM04WJk4L2Jbt6FvjfRvBcA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796922577; x=1797527377; i=deller@gmx.de;
 bh=EyI3t+SOjFshRGtgN5PmEThXDc2SyVD3zz/23v65/NQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Bq80sLzvMuamKbrhdWwTU1jWMYbjBNbqXlvqn/Q9pFAYB/rdk6JbsNsMkztfDNDd
 qINen8o3SG8o/1v4AwwbXjn+Hw4/5J39KSxzK4HAsw3An7GnnkhUkePP7FLL+d0Az
 TKkeyLFqdajZU4z5glgPSDbyTj+AoUwtocyBjlDrjcAjfwHAmJ1Ff0H6al0GXX17P
 jgEWNVU0CEYoFYR5bGm9R5skF3OVDfBUSYFcMV7xKI+OgJylBeZ7lcFs9jNUVWU6R
 krHNVOdJXCZkxQT4s0bkW9TxWG8EsjKtmV1vQQI95Fx3xtG3TPlSrltUP+omFrmnJ
 whSYqzLO4aU2WP0USQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mulm5-1yS1Lu07dr-013hwI; Thu, 10
 Dec 2026 18:09:37 +0100
Message-ID: <66e9a778-d68f-4687-9337-46b8d860ac97@gmx.de>
Date: Thu, 10 Dec 2026 18:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: pxa3xx-gcu: set resource_mem before misc_register()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Pan Chuang <panchuang@vivo.com>
References: <20261210125541.1020579-1-yuanfuxie@stu.pku.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 xsFNBF3Ia3MBEAD3nmWzMgQByYAWnb9cNqspnkb2GLVKzhoH2QD4eRpyDLA/3smlClbeKkWT
 HLnjgkbPFDmcmCz5V0Wv1mKYRClAHPCIBIJgyICqqUZo2qGmKstUx3pFAiztlXBANpRECgwJ
 r+8w6mkccOM9GhoPU0vMaD/UVJcJQzvrxVHO8EHS36aUkjKd6cOpdVbCt3qx8cEhCmaFEO6u
 CL+k5AZQoABbFQEBocZE1/lSYzaHkcHrjn4cQjc3CffXnUVYwlo8EYOtAHgMDC39s9a7S90L
 69l6G73lYBD/Br5lnDPlG6dKfGFZZpQ1h8/x+Qz366Ojfq9MuuRJg7ZQpe6foiOtqwKym/zV
 dVvSdOOc5sHSpfwu5+BVAAyBd6hw4NddlAQUjHSRs3zJ9OfrEx2d3mIfXZ7+pMhZ7qX0Axlq
 Lq+B5cfLpzkPAgKn11tfXFxP+hcPHIts0bnDz4EEp+HraW+oRCH2m57Y9zhcJTOJaLw4YpTY
 GRUlF076vZ2Hz/xMEvIJddRGId7UXZgH9a32NDf+BUjWEZvFt1wFSW1r7zb7oGCwZMy2LI/G
 aHQv/N0NeFMd28z+deyxd0k1CGefHJuJcOJDVtcE1rGQ43aDhWSpXvXKDj42vFD2We6uIo9D
 1VNre2+uAxFzqqf026H6cH8hin9Vnx7p3uq3Dka/Y/qmRFnKVQARAQABzRxIZWxnZSBEZWxs
 ZXIgPGRlbGxlckBnbXguZGU+wsGRBBMBCAA7AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheA
 FiEERUSCKCzZENvvPSX4Pl89BKeiRgMFAl3J1zsCGQEACgkQPl89BKeiRgNK7xAAg6kJTPje
 uBm9PJTUxXaoaLJFXbYdSPfXhqX/BI9Xi2VzhwC2nSmizdFbeobQBTtRIz5LPhjk95t11q0s
 uP5htzNISPpwxiYZGKrNnXfcPlziI2bUtlz4ke34cLK6MIl1kbS0/kJBxhiXyvyTWk2JmkMi
 REjR84lCMAoJd1OM9XGFOg94BT5aLlEKFcld9qj7B4UFpma8RbRUpUWdo0omAEgrnhaKJwV8
 qt0ULaF/kyP5qbI8iA2PAvIjq73dA4LNKdMFPG7Rw8yITQ1Vi0DlDgDT2RLvKxEQC0o3C6O4
 iQq7qamsThLK0JSDRdLDnq6Phv+Yahd7sDMYuk3gIdoyczRkXzncWAYq7XTWl7nZYBVXG1D8
 gkdclsnHzEKpTQIzn/rGyZshsjL4pxVUIpw/vdfx8oNRLKj7iduf11g2kFP71e9v2PP94ik3
 Xi9oszP+fP770J0B8QM8w745BrcQm41SsILjArK+5mMHrYhM4ZFN7aipK3UXDNs3vjN+t0zi
 qErzlrxXtsX4J6nqjs/mF9frVkpv7OTAzj7pjFHv0Bu8pRm4AyW6Y5/H6jOup6nkJdP/AFDu
 5ImdlA0jhr3iLk9s9WnjBUHyMYu+HD7qR3yhX6uWxg2oB2FWVMRLXbPEt2hRGq09rVQS7DBy
 dbZgPwou7pD8MTfQhGmDJFKm2jvOwU0EXchrcwEQAOsDQjdtPeaRt8EP2pc8tG+g9eiiX9Sh
 rX87SLSeKF6uHpEJ3VbhafIU6A7hy7RcIJnQz0hEUdXjH774B8YD3JKnAtfAyuIU2/rOGa/v
 UN4BY6U6TVIOv9piVQByBthGQh4YHhePSKtPzK9Pv/6rd8H3IWnJK/dXiUDQllkedrENXrZp
 eLUjhyp94ooo9XqRl44YqlsrSUh+BzW7wqwfmu26UjmAzIZYVCPCq5IjD96QrhLf6naY6En3
 ++tqCAWPkqKvWfRdXPOz4GK08uhcBp3jZHTVkcbo5qahVpv8Y8mzOvSIAxnIjb+cklVxjyY9
 dVlrhfKiK5L+zA2fWUreVBqLs1SjfHm5OGuQ2qqzVcMYJGH/uisJn22VXB1c48yYyGv2HUN5
 lC1JHQUV9734I5cczA2Gfo27nTHy3zANj4hy+s/q1adzvn7hMokU7OehwKrNXafFfwWVK3OG
 1dSjWtgIv5KJi1XZk5TV6JlPZSqj4D8pUwIx3KSp0cD7xTEZATRfc47Yc+cyKcXG034tNEAc
 xZNTR1kMi9njdxc1wzM9T6pspTtA0vuD3ee94Dg+nDrH1As24uwfFLguiILPzpl0kLaPYYgB
 wumlL2nGcB6RVRRFMiAS5uOTEk+sJ/tRiQwO3K8vmaECaNJRfJC7weH+jww1Dzo0f1TP6rUa
 fTBRABEBAAHCwXYEGAEIACAWIQRFRIIoLNkQ2+89Jfg+Xz0Ep6JGAwUCXchrcwIbDAAKCRA+
 Xz0Ep6JGAxtdEAC54NQMBwjUNqBNCMsh6WrwQwbg9tkJw718QHPw43gKFSxFIYzdBzD/YMPH
 l+2fFiefvmI4uNDjlyCITGSM+T6b8cA7YAKvZhzJyJSS7pRzsIKGjhk7zADL1+PJei9p9idy
 RbmFKo0dAL+ac0t/EZULHGPuIiavWLgwYLVoUEBwz86ZtEtVmDmEsj8ryWw75ZIarNDhV74s
 BdM2ffUJk3+vWe25BPcJiaZkTuFt+xt2CdbvpZv3IPrEkp9GAKof2hHdFCRKMtgxBo8Kao6p
 Ws/Vv68FusAi94ySuZT3fp1xGWWf5+1jX4ylC//w0Rj85QihTpA2MylORUNFvH0MRJx4mlFk
 XN6G+5jIIJhG46LUucQ28+VyEDNcGL3tarnkw8ngEhAbnvMJ2RTx8vGh7PssKaGzAUmNNZiG
 MB4mPKqvDZ02j1wp7vthQcOEg08z1+XHXb8ZZKST7yTVa5P89JymGE8CBGdQaAXnqYK3/yWf
 FwRDcGV6nxanxZGKEkSHHOm8jHwvQWvPP73pvuPBEPtKGLzbgd7OOcGZWtq2hNC6cRtsRdDx
 4TAGMCz4j238m+2mdbdhRh3iBnWT5yPFfnv/2IjFAk+sdix1Mrr+LIDF++kiekeq0yUpDdc4
 ExBy2xf6dd+tuFFBp3/VDN4U0UfG4QJ2fg19zE5Z8dS4jGIbLg==
In-Reply-To: <20261210125541.1020579-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:T+DhC0Kwkzut70DQ0dZeN+mW7mM50UaxnBci6L/SY/C48xZzduP
 JsY3398nA9KdomMpf0/GftdRwNsYyJSoeMeC0dUKVGY8LX8JS17k8BOejEb7h/QMZ1nlHii
 XAXkeuuZAsf1hMhYtkmQHRmWFE3n4eLgLrMflB7rvY/eJTAStsVaF0vK5iN6zTJxgGY5pMB
 NbF8bajxGYtdscLsbZqsA==
UI-OutboundReport: notjunk:1;M01:P0:D8MomwV6JsU=;xu6tOyCV6f4FX5cQ9A37siR9eYF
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

On 12/10/26 13:55, Yuanfu Xie wrote:
> pxa3xx_gcu_probe() publishes /dev/pxa3xx-gcu with misc_register() and
> only afterwards stores the memory resource in priv->resource_mem.
> misc_register() registers the misc device and, with devtmpfs, creates
> the node before it returns, so from that point on a process that can
> open the node (root by default, as no mode is set) can call mmap().
> The .mmap callback pxa3xx_gcu_mmap() dereferences priv->resource_mem
> with no NULL check: resource_size(priv->resource_mem) reads
> resource->end of a NULL pointer, which is a kernel oops (NULL pointer
> dereference at address 8 on a 64-bit resource_size_t kernel, as in the
> test below).  The pgoff=3D=3D0 branch of the same callback likewise
> dereferences priv->dev, which is also still NULL at that point.
>=20
> Move both assignments (priv->resource_mem =3D r; priv->dev =3D dev;) in
> front of misc_register().  Both values are already available there
> (r from devm_platform_get_and_ioremap_resource(), dev is the probe
> parameter) and neither assignment has a failure path, so the existing
> error handling is unchanged.  The priv->resource_mem ordering dates
> back to the initial commit; priv->dev =3D dev was added after
> misc_register() by commit 02c486f48343 ("pxa3xx-gcu: pass struct device =
to
> dma_mmap_coherent") and is moved for the same reason.
>=20
> Trace from a v7.3 KASAN test kernel with an unmodified pxa3xx_gcu
> module: a test module held the probe thread for 1 s right after
> misc_register() with a kretprobe, and a process that opened the node in
> that window called mmap() with the MMIO pgoff:
>=20
>   BUG: KASAN: null-ptr-deref in pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
>   Read of size 8 at addr 0000000000000008 by task trigger/83
>   Call Trace:
>    <TASK>
>    pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
>    __mmap_region+0xe43/0x1880
>    mmap_region+0x322/0x360
>    do_mmap+0x779/0xd30
>    ...
>    </TASK>
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
>   CR2: 0000000000000008
>=20
> 0x8 is the offset of end in struct resource on this 64-bit kernel.  On
> a kernel without KASAN the same load faults and the mmapping process
> dies on the Oops.
>=20
> Fixes: 364dbdf3b6c3 ("video: add driver for PXA3xx 2D graphics accelerat=
or")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/video/fbdev/pxa3xx-gcu.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
applied.

Thanks!
Helge
