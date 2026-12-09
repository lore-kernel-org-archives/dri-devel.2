Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4350B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GBOFatNN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF46F10EBFE;
	Wed,  9 Dec 2026 16:00:33 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD2661123EB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:00:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796832025; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:E1Y0rZPjrH4gRYj5LJG35zXnzLqq
 dFKM3z9Hx5vpL1g6zGCReHBuksrO17QwQFq7J74dFDhnE41ZLEyiQ2b3b7y+6+abLlUmMBcH+15
 pACSFqqb8yIM1mXZC4NfJuPm6cyvJaitw78M1h2WlrhGLooUKc1SDK7qPcxlkeXjoaxnoXNBkog
 FS2A/xw423+dlBygFn6nncLL20BOL7dwsbazE4dm0t4Ny8QYlqlMiFr9XsFIV4VQsJjE0nZYpI/
 Mm8GauMQB4dmLMNt2qppN8OJObxHiUp21AyJfuWRhzLe5v9lajb0ftXnSRGO8pAiAN+Brp8SdDF
 I7wj4xrTQxK+EA==;
Message-Instance: m=1; h=sha256: FY9ZP36yN3lWtj83AJWwv1hfy+9IN76aJxBXD3U06hY=:
 jcuAmmImcpytXGt3xK6KOHjfkzzvxOjMvh8F3uKpTNM=, sha512:
 Xa7P7Rd9ysJm3Uk5iQZKO8tcs3S0Zi/Hwi2sHf7I+TS82StXskVP0qVeIv4uEwXY5eBTL4ggunZ6r6EmydGVLw==:
 UklclmbD6gfCBVx8UGl8j5QYTeLVM9h0FnZIKWIO9GFHG0fPJvYtNB7lTXZp2CUGlrmawREQKBRfn5wdI5F9rA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796832000; x=1797436800; i=deller@gmx.de;
 bh=RIN6KoM+MEFGvowdBBPUAn7xgn5PIRes09ICYlIOM6Y=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=GBOFatNNWiiNDb67oeCwevfsrIKCUcu7o941x1jIM+ppBNCCPuhIPgHNHcvLpmfg
 jTDi77k6GcYu3FDeLkQQUJmMndTKJZSImFQnC84NjJ6f5fJ6Iu0QpIIHvJfzXBfvY
 KFVCNDE9QWsxApZX8IJ8vdwKnakHg1u0px0edxVXg7yj1Qgh4bWw5kniyOQBzd4yt
 IVxJMEpj3FRIAB2USZ0s0FRxbong9lbL7DtseJiFIw6J1juq1hOJmGWCqh23J4BSA
 b5I0Kma7k+VOPvJKCUKD3IbrMlJoogat+B6bAxQ4oy2604aG27AscsoUCiY2xwhrL
 ZsoR7JjW0ELC9GH8cg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MC34h-1xii3u3guD-000HGs; Wed, 09
 Dec 2026 17:00:00 +0100
Message-ID: <0d2a0a92-41ba-4f71-a861-9a32db4433ea@gmx.de>
Date: Wed, 9 Dec 2026 16:59:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: atyfb: Fix the pcim_request_region() check
To: Stian Halseth <stian@itx.no>, Shixiong Ou <oushixiong@kylinos.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129222747.499487-1-stian@itx.no>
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
In-Reply-To: <20261129222747.499487-1-stian@itx.no>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:hylSELmAhLOL00c36ux/9tTd15YZigbc/N0p3gEwvgrryBAzIRr
 bMoV2OuZe9Peulfn0FRRLnexbBDZeQX8BT93Y1Jwn7y8Y/ulvbCJxOEYupM1zsJLyHVo8Bf
 KjtxT6nqUJRGdr96zeadYEtn9t3Juxf1o6kJoY9g7PCmQizM9CCUM9ErIGqJDiPvurx1vcz
 p8bFocB9A7j5B7fctl7pA==
UI-OutboundReport: notjunk:1;M01:P0:4Kw7HddPN9c=;Mm5La/GJE4ZBQxjnQK/lEse7amm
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 23:27, Stian Halseth wrote:
> pcim_request_region() returns 0 on success and a negative error code
> on failure. atyfb_pci_probe() tests it with "!". That was right for
> request_mem_region(), which it replaced and which returned a pointer.
> Now every probe that gets its region fails:
>=20
>    atyfb 0000:01:02.0: probe with driver atyfb failed with error -16
>=20
> On a Sun Ultra 5 (onboard Mach64) there is no framebuffer console.
> The screen stops at the early boot messages.
>=20
> Test the return value for non-zero.
>=20
> Tested on a Sun Ultra 5 with 7.3.6: atyfb binds the onboard Mach64
> and fbcon takes over the console.
>=20
> Fixes: 27c97be7f3c6 ("fbdev: atyfb: Convert to managed PCI and ioremap A=
PI")
> Closes: https://github.com/sparclinux/issues/issues/133
> Cc: stable@vger.kernel.org # 7.3
> Signed-off-by: Stian Halseth <stian@itx.no>
>   drivers/video/fbdev/aty/atyfb_base.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Thanks for the patch and testing!
Patch now applied to fbdev git tree.

> aty128fb has the same inverted check twice, from e36aa3669e0f
> ("fbdev: aty128fb: Convert to managed PCI and ioremap API"). I have no
> Rage 128 to test a fix on, so it is not part of this patch.
Do you (or Shixiong Ou) nevertheless mind sending a patch fixing this?

Thanks!
Helge
