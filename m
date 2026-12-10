Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F63606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MANZJoPD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60BAA10E0ED;
	Thu, 10 Dec 2026 16:22:40 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96E6710E0ED
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:22:33 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796919751; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:igi37rAl4EQnoAsDDdpLbZLXTSvf
 NqexOpGLoFUJaEfuSnOAlxh7zgrHCJYSWjCPKxTbK+nWzQ3gR0qAHZQdPuEoY8XNnn7M26OAsS4
 A576NBm4PcZ3q54WHFl7uXnulYwTYIcaj6EE+ZlYuZ/lqR+u9jPmt/s2TNXNQi6oxc/SXNQi8A8
 mqdDKedUEyx2cyxgyZahWclVA9+HW1FzVD85CtGT5XXRtirie343+FHUHSuCtd9/nUvXBYQidHw
 PbjLAnxI7N+c6HmcQsZrVtUn3ymv10Zq1drkYhZWgQPoGKToz70zRjgzOHAbhCRIarQq6a2rqRy
 wo37WajmGEG1cQ==;
Message-Instance: m=1; h=sha256: FChD22KveeLBWSRXgKOWj7WOG8/NmQLQIeKLe6XuZNo=:
 ZcRgGE7bB8VX2RC58AhiO6gkcfVGlCkcvCne0sWBn7c=, sha512:
 SaTjQ8GXcSEaKkX40hz6phXRJiJDMbL7gPmFXsM4Xdf7StuPpenUsq4l0WchWw0Ogwp4tKwoLMT3rRdAHfWIRA==:
 e7kpIcVxRJNw+fTmjPCFzS95AoLeML+TdR75pOfnMwyzZW+rhTzhhJ6/9KMBlv7pM0VUTLJ3kPuLVCVUgUiJMA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796919733; x=1797524533; i=deller@gmx.de;
 bh=V+vp+w1xJN3AkG8QrKmQAT+o7HbBwZ3o5+DGFrvZieU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=MANZJoPDpxxNcPaEMhjJPeqBop6/grRmGN35SdgDB3KAGCd5jYFKrq/K4Rt1jMS1
 U0E9gqLSAyBPfO+pIYvkYCD4mHA//wgvtnKXNQiEWUIpEdxTWlURgidUUqxcI2v0T
 TnBxvp0wRtemAsKRQqtYxYGuKifRe5JVdLPJm27Pehoi4l4/2d37RYBbPadgv+qvG
 3uPa40XYgXWIIZRKD+kuNEmiS5YPAsHK+WlLQ2xvh9BmuEmmJYKGoSCHWb2yxjMpz
 cxxc3hQ8czXZ8o6SZQHfDAc/0a+d3HDyw94qjZquqAIF4fYfMfoJN1gJvWMKfZHyw
 g14VxDfgDZVLY6Yz+g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MKsj7-1xsPNY1Dfp-00NWd2; Thu, 10
 Dec 2026 17:22:13 +0100
Message-ID: <0da7f8e6-0d9a-4c45-93ca-7e506273bb9e@gmx.de>
Date: Thu, 10 Dec 2026 17:22:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: aty128fb: Fix the pcim_request_region() checks
To: Stian Halseth <stian@itx.no>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209215507.988368-1-stian@itx.no>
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
In-Reply-To: <20261209215507.988368-1-stian@itx.no>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:BtfjdNmKLgWtBmg1xJLMiXoxqTDHjlJS2Bcq2ZiHnzRZLkQZh4I
 EqYSC8Ll59ULc41Gv5AHAsyCczKvx2ruHXVl5KrI8EAx7raIbpkEH1EdyOnDwVkgOtUmwcH
 +0rumxILNRSRU+aZvuUqzniLZDuYWBoKqYZCSqB/cvX8aKHEDX1mv6i01An5/oJ44JSaPdi
 67YUJ95JxbdWU0wuloLeQ==
UI-OutboundReport: notjunk:1;M01:P0:Tp943uOg5Q4=;vZRDmWF8jfFKKbkiPCvv+TKav0+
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

On 12/9/26 22:55, Stian Halseth wrote:
> pcim_request_region() returns 0 on success and a negative error code
> on failure. aty128_probe() tests both calls with "!". That was right
> for the request_mem_region() calls they replaced. Those returned a
> pointer. Now every probe that gets its regions fails:
>=20
>    aty128fb: cannot reserve frame buffer memory
>=20
> Test the return values for non-zero.
>=20
> Fixes: e36aa3669e0f ("fbdev: aty128fb: Convert to managed PCI and iorema=
p API")
> Cc: stable@vger.kernel.org # 7.3
> Signed-off-by: Stian Halseth <stian@itx.no>
> ---
> Compile-tested only. I have no Rage 128 to test it on.
>=20
>   drivers/video/fbdev/aty/aty128fb.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
applied.
Thanks!
Helge
