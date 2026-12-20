Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF0B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZDoyc87h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 704A010EA81;
	Sun, 20 Dec 2026 14:00:52 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1489810EA81
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:00:44 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797775243; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:cmSlreesaClx+VngTTfpBCck/a8S
 mbUZdoZjCycuqRwt1hlXY+r7QMF1ZPptpdzIQAKQzxU+YHjYLXa3+RgkpKnRcDte2RKQ5jM1On9
 MkrXoiqyYJ8JduH5i9RNZ/aLtQ9BELOBJwBObgAhorxtn7NXOuGZkoOM6Gi8atZ70yD572xu2d/
 KvZtXrd4+VhxCwd2uxImDlqSXK3FeW7Dnwi/V2/3Nd/NCoQz5twcTIm9Bg2RrqMfC0m8Hv3kx14
 RrxRgd4auzNCSxMRDzXt18SRMEAXV91mejKngFsNYNPTRL7XbQi4NSKEAvc3bWCoUT+73lPnhIz
 y3chpO1caIn+Uw==;
Message-Instance: m=1; h=sha256: kbBKVajCiMkRcaMHMPgrr4pk6mUwGw9Ihg41/aCGk6s=:
 qrdPHcGRFvXik0XEnJS+jPipJqCgRpdu2sF8ane3qUs=, sha512:
 hhwH61sjwXykiH7OqtLVHYcQQA+faOaEJqidq2xpktw8ZRMbiGfxajze/VZ8Ol+Rq4KXEhdDyC3F2JzfyTxhCQ==:
 zslD0v30dKNbZ2m4y+DT34iTaBriFvHbDCiO8H59kXK7WVaJP3HBLKVdkDyuorsR5BvKVNLEtpp8sNEdF2o+mQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797775241; x=1798380041; i=deller@gmx.de;
 bh=xKDPdIUNnEJxJDXqzDdZHariajxC61pNm4e+ohOUmgY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=ZDoyc87hDugceAGRXxg/1McvA5bduw7PP8THt63xOIuY855oVluy+3nuwJL3XSH1
 zwrsNDIsjS9AhJ6rTPspZMkLkCot/253RdMs/AmhdqxiTqOrwdR7U89jC2/95VxxB
 BAFandi6Irqe2hzDozCYiNKiZJ7tksYr5TVCxyENOsO1eTTH9nazz8Ey5UwlDb/Gv
 Ep2WmnyHbGcSSRl1bhwcv/UDhgnKO3TQFrg9d1WvXwVZTCq2soU45V4rFT8fy5N5x
 PrTSO1hNt71ESqVvzjjmcJThVF4rbEaTTrYgfw2me4eCIci2916nLx/o4nKS/ldYz
 XkOWEW8LF8yR+WUESw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MmUHj-1y5Icq0ZXN-00krVi; Sun, 20
 Dec 2026 15:00:41 +0100
Message-ID: <9ecf9c23-5b27-4bb9-bf92-8b85666733e2@gmx.de>
Date: Sun, 20 Dec 2026 15:00:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] fbdev: pvr2fb: Parse boot options without copying
 them
To: Ilyas Mallah <github@ilyasm.dev>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
 <20261220130913.11454-1-github@ilyasm.dev>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220130913.11454-1-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TY3K+A0wTocCWjlX1c5jSYgFgkl0jOU/gftIrcFxYMDs7KQS9yM
 3smZ49hXbhdVCnWHDHADEBXHddPm3cnmMXnssJgSrzko5xkhkD/zrN86jGg7KhdPQ1g6FhJ
 vhCiglLM9Gxeyfr7+mFeD/qOEIXPTzttdS3L91QzD3U2x3YhfYgTdPEqI5FZpbgg0L1jdQ9
 49LdniD8VfZXeicjHNwzQ==
UI-OutboundReport: notjunk:1;M01:P0:HgFk7G7XnJI=;cNagGJs93VIvwP2D6vMcY9bP0QZ
 8+pwNEGyFhMqVkY909iTgcsM/FJKqLB/A4oEir00vLozL60Qehy1lk1hboeSVWFF4jXe45/Xx
 p7yi5btiezft5+CLZ72kPvTW2G82zKjcO1r3i/PaEJ4Vo/v8bYT6yJ1ta9wR3+3+CqWGQbtuI
 WMyCOyDWKe91LLeGvwopiNS9aBlCLArW0RRBZuI31V8tcVXTE/mR2zldkLmhbQqQ/KNunOTqe
 s88jl5dgCnWtBp82PWiZB8S6htlHHfna+idRUJgBxyyA+vCjqFzJxKcZJleE4ycGB/gj1Aw3S
 ybfYZwUsQPi7rib8H6jLeSNO2fg1+LVrjfGinjxDQt/AUN1wTvy0AwMtwweLNro12Ikwj/Y3/
 SrRhvCx7ZN04qGEQ/YLdl/Qh9JlydfOVqc6NJMNfoZR9Mb03xm1vfe/LwRjHGlDNN4ZolJONj
 o/Ego8K0Cg8VyinbM00Zqil0QOW7mc4z+N0LRKlHUN+rJVeLJyvBwAV+CPvvdQnd0i/CJvyhg
 0M83rXxk54TMjUBA0n5+wCTIQzxcSUxk/0fSn5bZRZrUW10J0CXpFPfffY6trxC+stNjL9vCx
 BU3FhcABWISwo1n6Xy+F1FQDyn61cbFUtlP8TaNpbXwLS7U5xVRrrc3mRriInI4o8MULgQjDf
 pHFe3+qOpibk+cjXrzOCJwcN4DgdTj12HWYKnWLKo+gCu3nzNHbmds7PcHZUvytlOH8tb42NC
 iDuLoDckenVhyxi3w/yYJFre3XDQmzme+UGE79Y7CIuOmAjHAIa0Nlj6Sd7/9hO332FmnP+hB
 478fjkpnb0y5DAKouWO1YE7Pp4DCpficWplcew750Lrxyb6zoXUvh4omH3DnuWpvZ+DRy8QQP
 gPV+wEO3oXiEo9/Dow5ghGpeYAP042TgP4DONPfY432+fmgyYHRBM/q75mgpVeNM9FZyJhawv
 wAAIIHFDPrLLCYrrmvtpo+K4K8nV/T9MjtqsRi22OvroWazP2Ji4Wbiw2gmnOzRRR2v6gMHD7
 XzRTjLq5Ja/E52BZEdDdW2ZsyYf/e0zo+eiO444FZ0m5rs24YNl+ct2znOJ754vvJdCy8WBV1
 QQUgCx729P1X3YuNTyDeQ4YG8coAjRW17jsDaF1JlTT+ZMA6mefSu5pgRmyJ8YM1Re4CiRMr4
 15EtxI0VVrvWBiLrcpnn3s99UnhKFaYqRXKEW85vh4wYZEjOreX0TPTj65TiqRIuJhNBxjPU2
 THYV4GGYUadmp4+qKN2OM45vKVoXZC1edDf/Up0SenmVNUlBixo/RMYuEPhn4dTMB99lMoIXE
 wORJTLXyVizhdUB+kswnQIlr2b/5eBgjxYkl+vO9xIdzTCH9L6hhFPyPgIz8fg49B2GRj3pcl
 L7Ulwfqc0Y5NqisxKTCs/vY3yj2hCBrYVrvF5w7nhfdn8DzdGnLtYpZE6WFdKZQZT+ujVRP6u
 mF73jd/5g7KxZ8szC6M+CReHLeNoDaSZy479/AKjAZoHfgQ48mD4cYd+KAaO2vaNgl3aE+EuL
 CTkXxryxo7e1S6KaYQ/5loYe6o/KgAp0qek69SdmsddTS6261txllBDqRFdo3pm+OkoVJynlZ
 qmTdDJSBQY0XHYH7gTti/NA1MO0lwUAf0lNhY48sIGNyN3jTnjoI6D6terXtEdQuhaw7Q30WH
 LWd/Z4SUZig7BEg3pXEyd9jtaXyZzbtF0chBzaI5kc7t62hlINl95EXC1gaK7XR4p/mWZZ4Mi
 qjmyIYoBF5DHgSsx1nimIHjjkgU/ERiEp+MagNYF5igqOxcSCW2qt0uzaIs6vPdJpS51R7CH0
 MavFxD2X4FpzHvx1Yz7+hMxl8MmKkSj4vSFVyrItmg8UkT7gxNpwdfK1ZXxuDx5eHwqXIEp9p
 Cfh5V667gAUx1Rxz0b5zIDhqH2WX6lR5VjrqfJ7EBbK5qZxXlObbWhimbdXggOyvDV2zwll1m
 2mS0I/kzJgP/UglZSXaipkK6Yy0NTf1hgcS3lhLJM6bbjSlc4QfuTqQ7FIeZND1dLGm08vaXQ
 wqIThZnCBXAvLb+4CCFdI8ZIowdkIs2isBdbTR3UVgCwajmTbNvG797OJVfhQ7y52HXL34YyQ
 2lMU6hVzAdEgv2vRSAgTqyINOg1ruaozz9m1kaTXikfY+ol7dn33kBFOeU5JAEIxym2qk/qcB
 mync4JDPiRGpQ9P6XhcTL7Nd6U/yKpL57bemzf/NonbSJxuAW4o76QuAr/gjFcaMKrkPHVUT4
 5GX50mFbk8l7ArQx0Q5ik8LKwo2WUZFJgrvZXbvAAW/gs/a/3fy8wrc+0rQV7kcKSSzYEW8nk
 K4x8Xz4057h6Dt0GrdyxzBY68GivJjyEphwH0hhL94nfD+M4FBuK0Bw6vPhpRdN5ucvnuR6N+
 HbcwK/ROmCZTBg/sAoJhp9xJW1LK1wi2R9zztz2+hnwMD+y0Db+TQlsLYMZ2AAVutCqQVEMq+
 Xa+/UH+aogXjX+j/17cBV93rgY/bS+z+eXGGcn6PoC4v5PiaaxhSgmy2LBsY7qfCHo4lnKMUv
 mgc3uZWlcDNy1sPK5eP+zcAR1YGIShurDV7hS2UoJeSMZCtmGaJ8bMMlbue+U+G0YNVnLxXCN
 2T2oA8WBnoTKkt6vfOYPB9p+jysRx44VEGYF2h07zH1xNlyWFoUmvuL5olXn29sCXvXFS1rpv
 vpV2q+cRcAVQFgeuulMWwjckmr7xKRDduH91NQqdu1YnIBp7M+4140dXAb2Ync9uNsLmiNMTr
 RLYEq9ORTfKMKULkE/zWEo5TlI7VZ0OiW07wGw+OR8vEEAAyqanFqlUW8l3D6lzzsBd2Si1Rw
 4mJfQWnWDR6DRakNZ6t6zMP79UuBo6YAK4MFneiCmdOeA+Vo8Xnw3ZRmIj6jo7mW49jVXp2eS
 u0L1VwSqkEOrwBuuw7NM5E0jWXA7LBL6DJvEmqMDk93E5Cg21gCht01NrQ3s4i7noQnfTBAXo
 pgcsIgOnS79/AIb2xJYO9ds2p40WdHrhjL2ND+cY7yfT4GzFKcUsm1mh5kFXjATRSHS9yDFoV
 fcoI9GpwjcTR0vsJ1EF9YhkGu2i2qg5g2wOQpR5UzCVKvG/kM13TGemWWZd1adsoc18RvrknL
 PU8QqPuEVikhdav7L8qkTuEU1FrxVtvETj08RpzauxQIldUc+vCGxw72l8Gs/2VnqUrLPS0kv
 t+c2ZFsDM+8sbd2myWMSQNFBUBNBAX1dyzO0VLKFjuqN3CJIKMCTKFruw3JbQ01SxOy5X/u0r
 cwN4/crs9RF3ADOOhWiEz6bQBQg79UxCs0QzUSpknZT7xdWdVaItzUOLzM3JTjvUshfG/GZX+
 NioyuIbqKBnoOfELclM9B9Y65KOFNue+zLXE3JR0rZF1MQ8aFJfMoBku270bjln1di3bo1ASs
 bqFtukfL88IwomAAPjjQna/9b6tEFUNgu72LvUK9HAFeaI0W7lwflW6OuKd6CzC61FW+HBzxZ
 BEwEBJ/Wnfwjxx8e8osjdIolZe/GtH0Ut0TQogS9iV18ZzKqIEIgUgaKZjWIIv/DvliSByU4c
 Ri9vZd0d4CnF8SBv0C6zTx1NwpmdIiyZUNch0n+x65UHmD/KY2+vinlIti/s4xka4PircrFrr
 LifU/tblImiwtThUl4W1tcnjXRT/pau5Y/pAaRL4UpgMiQbypzteHxxh+oJHLCv5qm8nmiPI5
 5hVvErmE78B8/HosyDXb0nuoeOTbca6ftQgCuc4uxgqVy4H5leZugL8INmU8kSvXZqc5Ye/O4
 NnHxxT+sDfw898ky0ctHBS+fBlt5HdTYcDN+Mun85TlhNLhFNYaSBX92b0uHexjKXerNfDFzF
 qB2mhQj4Lg5cKV1TE0cK5UJ409pTbftcScNJP+NyvIUflMGZC9naY7s8QA1HMSps4KxrDLHBn
 djII2QIO3mP4siLEYogQEur4/0GeHJCzjR5D9060oT6tb0Trd8PzhtAORddvTfFwsZ2IUxU9o
 T5M6R4gXgrcLcofyF75l8Cj2HRM0fOLypcC47PS5B4zNXPb/rl+d8eXd+8xO7t3YjL9YqZ5M1
 kw9EKKgvblhaSfz8s+UTmmNVvULHnvzdTlQfQNHCNf1l1V/g/HXSJFlJsWd9sumlOSu1W+Vsa
 MqM6fpDOlP0fvt0vJb2huQ1aPFdW2i9ueCEIGP8xd6kgC20uPKmzy+lb4pnAaqp0HbkFJW1B5
 pcIM8GrA06RBCHJRm3mwC/ArwVOlAaxz0BHa5rMkuz+cbMW5WcvEObEe6DOcPsL+afeFmTXNz
 uAktTGNX1/PRpiSS4W0eXfgTyzQZ/HYhnkON3aqbCyXU8bnP1cxpoXFjYZ46bhKSRCEcDgieB
 W5GJDD3xqxZ6uYWZcVaG0Dw5Q9+5n6SCnHxjF9C/pWgeEkY6Dwbr65rl1q7db851SazQb1H+A
 4WS9hNhzYsD+vnlkxbsK7OkA5sBNSTIoUO6xLQQ0PsLsRWNSZiLgX53RHDWbQUgcaUEjCmGBV
 t1/pNE/z4RqW8j+6S9LseE66jGyK6vvJgX/8CkDKB9MDqKQVGVuJGz3aYUFxxCKclrMdb7eWL
 7l0FX5Jvylv21qSMmrKLwQAc4X5DQ2/xHs5+dXTzWIm5jt8owUJN68TixOm4ZOls60O7DS5Bz
 YJxw/k7QgRUPvWnpAmcjY/EbtB7EetoIWQwqOE8nnyoHs/3igLduriLIgqzsNh3NpehEIIE0N
 FPCNfHFq/uKe0WVjoXhJeHukjGZylgANjQSsTl5kDel+1257vQPBZCkHwfBc9pqp9hhbMYU6w
 XT52SrCtsFWQK73sElLvSgysxMkZ2bmcqHIT0PjwCpK06S2qT/LKtUylxTau737rB/9AvQZjo
 DvtSuNYQwYHmYongTy4MMJcqLp+v1iZjKldbTD+Wz0TieBfyI38V8M8vQkE0qblZUC0K7yQCm
 GCcZf6mf0ddus5GgtBOWCQaYn4DdLV+dRUpPPgmjtY4o9W5D2PjjwQHOYdG3bELbdAVklxF+E
 ZvyJtbiLQ+VmDK+bNUwkVu495O/VoXCBdIDx+J0yOoOEDXw1P/5CNwgiVpBof5LKw1O3Q+xFa
 YZk2zGltlCQHtXSS3W6q+RWoyEDmOc8W4TmLxsuk7DGGYir+PXlw1QZzWs9mfw1bhJRzPb8f0
 eVM7ZPANPxNhmKkODJ0csX2AzlkdhVtlwpGw0zRasbCemFyqdp+OwWCWtAy+8kwdzNHgBU1YM
 im9WLeOoERohIz7+V5SHI7PODI/w0yTysv1hSwbAmqhB7A03uvFmJObyzJo3cPwEn+PdUu2rY
 HkDAX9u5bYLwrhTjWGS6cLCZC7tAzK/+cHfy9mw0DNVDHjWtYSD5liugBOBdmz4clIcX5NXQv
 34SHxGlXApprVH8JoWftJYMBx6iy0Oi4GSe0Yo8uPjaLwswQ1N+kvyMnQqfXRtCc4Aggab5Ws
 ODSMzwKGjWBVBMAbb8YolznEwShxgvlZNbv1/5ECmH47QwfrhxekuY+rphRRM8ZTlVaa5btpP
 DLUZ11XEFfcbtth3dsgKkmsL1hBarKXxMUtk54WSiIWC6SfdBl77cJs90OPziYRKYZ6oNPoe1
 pfCSPu6/vlRc54xayOVsih1tljKqw9kWrqpGYL7rAhbXtDj9kYfKudeN+rs49zD7/zfeovXb8
 wQ/acpJnr0d5IL1hvZX8uLy+mliH0utjRaJCTK2IQpRQisXFnNnUYDgHcoGlqzppOn8V2S8Pb
 sC/f0kC+d8wH6+FhlZ9VMTNJRiHK/iYFHh7nijOVzauymUubqfQTHCSzRq6bIxRvXikJqALs3
 uMtEZ5pmroNi2pbErKK1RUDzgiynuawu3SgMfrhPozmMI+rB3QxXuFsWDuCPJvV+MjJCXX04E
 80/uAAhZ4AY+DduFFpzmaYsL/DD7HnzG+bUrYUXEBHr03mqX9ykLdjfKlJRLQmn32HkOnu215
 e7EJlVOrszTGrrJOXezKAGUjwzh8G5rQpiZt87vFpEclb77BZJt3f6E2Gk3U30ZxP6OoJSQB+
 ZAAwGmag5bIg08kFWcHB9VebxoAad11BjYbVXoYkmifPwLsaHXawNrjL2sOWlrOzg7X3W7DR2
 LUeSV9jq4AAzwT7D0Y2i6CP9q3JTm8HNBy2WAtkHXJyeIcsQc01BGGELUOTPogRKHAbtjaRov
 DWFY7x4fKQxMbDjoAe4w2Mv4tuPM1jxVfBwpEg7/PTycuYGtNyiARoP+U+RBXOPLC9IPf+Vzu
 bV0IchBZCiVQX2Opais+QRqdwlbBifTvSsYN5Rm+qfdycnMMmFDw74k2rSwicYQ7OAlP15kIl
 wZsuR48zmYr9a0R+3GZj/fVkISiLLa543zulsbLcy/HZ5SjIsuK7FAsvwy2adDMufsIFRn3S2
 dir4IGGfku5DQPMKtI/hGIB38v5Vza+f25SDVoheCk24FBW5+UjoPcS4qJ2EQyH/de0w/yGAI
 aR/VSHJsF9oQ4UCuluPzGnKv1Zrv28XrlAhJ6d2QYrkEqTgPhhDk1W9O3HxohP6oFxGpyo44W
 /MvGXI7PbXVlXOLH+lDrPv8u/nO1agz1pNT4Qi38BuLvRQFwYA9quYG58K8v1tihqZbvfGinp
 vJXqJgJpr4fcwPzHaMo1pFE9Jm73Fhmgu/uv+OHmLXsKA2NSnBt0Q0D6gUcy71f3B/mXyuW3j
 uT5GnZxThTMMEn3ShvfRy9uxynMTmRABKlIBeS5T3rXPYdeAFtU5LIZJPblR6ypgD3M4Nj486
 QWxkllCITznePnWqUGyT47O4rM1Hzdq4Nf8NAcSd/3RoHpK6N6cU4aPxw+3IJba1yRavI0sqx
 9wgqC+QAQ90vFo6t+nZoDsgnSyt7c4mo9Ru2exX9VtLp2fHB7pqO8JSXwEK5w7UGoRCvRcdJv
 SceYMSDshW5opTJX/baRm0JzMGYV8wDR2LNebSkEvrhiL+GW0wt1aLyi3nlbTnzCl5MmXXu8G
 1IY4tcF2iWvHrJ+MiCoGyPNz3DWVopG1XciwvNo0HSr6tAr1k70IAIcz4GQmNoDbe5BZ3lERC
 /zLitucRlRGAOBHAJHAttUUJUEelEHsZEUkJJKbjyAmSk+TPoORlTxrTIZBk239FA+jKJN7DZ
 l7unWYSxJiQyRcXirVdv5FB+7+ROfThMxp7UjT9MQzqsHYZ5g68Fo7y2p2HeBg0RzFRmmg4FY
 JKv/x5u/XEgZfveVigM4UjIIlyI2ag1Ii/1wybQET/3Y3sOEOkVC0htHy/FUk4pqw0eaVNquO
 3tFHkR1uO3ZP6CDc+e6z0h4LKGGkeylUgeMwSGp9TCpbp900Z7uQ4w0C7axLhkzwZvUM4As/+
 F59zSK7S0CddEVbGuOwC5OJmg9uRFIc03SAo30ghfn17PQ==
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 14:09, Ilyas Mallah wrote:
> The cable and output arguments point into the option string tokenized
> by strsep(). Keep those pointers until the final lookups to remove the
> two strcpy() calls and their stack buffers. Preserve the last argument
> for each option and skip empty arguments as before.
>=20
> Link: https://docs.kernel.org/process/deprecated.html#strcpy
> Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
> ---
> Changes in v2:
> - Use NULL pointers as suggested by Helge. An empty "cable:" or "output:=
"
>    argument still leaves the pointer NULL, so it is skipped as before.
...

Whole series (patches 1-4) applied.
In patch #4 I changed the indenting to the one used in the file (although
yours was correct, it just looked ugly in the context).

Thank you!
Helge
