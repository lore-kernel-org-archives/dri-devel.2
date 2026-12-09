Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EA7606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IdgVrG6B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 363351123D5;
	Wed,  9 Dec 2026 15:53:20 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C3261123DF
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:53:13 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796831591; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:t4BF0+elcUceEuTh+Ca9LpsJDlvH
 oXK6x6z6FB56E5lTNT3oBmOBt+S36az0lPvLh3wS3nTz8/eZrjM4f9USqG3sZyPqpI23knYbir9
 5mYr4FbyGFnGEWO89dY/symrMQ5RRJGHO3STa5rILW1/adpZFCvhwwN4gfa1tgO0yOSs/kZGvzy
 Ju0qGcWySEiDNp2m9KL5LlVlMJrIKyHJJV7CqQGT74IzEJw70qomrxHq/iWD9oe/qgfANOEt5y6
 jLfSqU1v02ecXp/EmZX/TE9vv7SOFozssQ0djA/O9XoVaN4RcarvKSWrLKwWECiI7/VPx6Smbro
 TcGwX7zWrRbqXw==;
Message-Instance: m=1; h=sha256: NVnu+PCBtBgqQl6aezFX9yZtGo4ZSMrmlna5xkDyiBQ=:
 10/FmWeSiAB8JoCWLXDwTmZAATijIqaAQ3M4lad2DeY=, sha512:
 H9AdKPgvLubgoXFc1NcvVXOdlLudnQoyxrbLv9GIcEjJTjWbBsnoR7EqTwJ0mIfibIRbZQbpxdX2UGl3yIj/JA==:
 xPQVF66v6Q9+C8ZeJ1XbqCnzJhfowzx4MyJ8yNGkrleWSOafOybwOlXEEnKpz5ki5Ub3o/SNdNP7x1gJVX2A2Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796831589; x=1797436389; i=deller@gmx.de;
 bh=fYzNdyQaSEd5WlJ7jFK3mW0HkmghrA25K0VgAOb39no=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=IdgVrG6BlC3wvoQ8CWtHg1rgho429jQk4h2GjV/Afis/gndY2fiiJyKchrXmg0fW
 ZcTtxOGYTk4AGcet0pq1BNkKGeV8pfhUaHQ6GnJd1j2btwL+FwKVM/T89sMM4xvV5
 hCBZjSL+MSo4bxyDED1bjSujvlV7TaUoHd8y1Y5RWqhTB7bg6MZ04VoUE3W0VYLQU
 wnulpnRw+7HHw3v5oWM2CZFRudhX8Em/ZqW8TR3YZ7JNNNxyTMUDikpmKrxCB/ssl
 QlAhCUv/JkjkIMS9NwH3D3rSrK8tf0KW/nRfJbvibXyIgSdWX9KzOyegcSnMsRo9B
 mmanIvddrai7aJkrwA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M3DO3-1xZwOu1ybl-0098gJ; Wed, 09
 Dec 2026 16:53:09 +0100
Message-ID: <33d7e4f8-1eea-4df9-9fb8-f76ad7fc9e72@gmx.de>
Date: Wed, 9 Dec 2026 16:53:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: kyro: Fix division by zero in SetOverlayViewPort()
To: Danila Chernetsov <listdansp@mail.ru>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
References: <20261127233235.114388-1-listdansp@mail.ru>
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
In-Reply-To: <20261127233235.114388-1-listdansp@mail.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3zML8jLREal6CwuOglENLOBBh6/qijbKX+uVVGtlBEZk64fppNI
 HdcWXby616FUPo4kXCiOiQpXop5oLE1oRp3rpUsNhJH3qmR1JEXVyCNpdWdiwF0cAQFLmyG
 mBfRY19XjwOpegqfZJ1XqWstM6Kq8N7EpBBAnVfJLpGLhGw63S6TQDlIjBd3y2jrWVqlC4A
 uY/z3NolWKSlrT0Y3cZ1Q==
UI-OutboundReport: notjunk:1;M01:P0:D+JcSzquAjA=;frS5l9eAC/R1yyqSct0c7nL5S/8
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:32, Danila Chernetsov wrote:
> In SetOverlayViewPort(), the vertical scale factor is calculated as
> (ulDest << 11) / ulSrc and used as a divisor a few lines later. The
> quotient truncates to zero if the on-screen viewport is a single line
> high (ulDest =3D=3D 0), or if the overlay surface was created with zero
> height, in which case ulSrc wraps around to U32_MAX. The existing
> check "if (ulSrc <=3D 1)" does not prevent either case, and the
> division by ulFxScale causes a divide error in the kernel.
>=20
> Return -EINVAL when the scale factor is zero.
>=20
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Danila Chernetsov <listdansp@mail.ru>
> ---
>   drivers/video/fbdev/kyro/STG4000OverlayDevice.c | 3 +++
>   1 file changed, 3 insertions(+)
applied.

Thanks!
Helge
