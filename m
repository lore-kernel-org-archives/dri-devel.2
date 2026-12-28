Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334D3606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JYjVcnOk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75C9810ED8C;
	Mon, 28 Dec 2026 10:13:40 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7C5610E2B9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 10:13:29 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798452808; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:YQKtfSANSmINTAwKlwzMLTdpsK1/
 bqfYD2IsrzwnOinMBKhzSy82uUxunj942ogr3qu3/UqyayXHUbq1qpHxGnQEnydCQ+juhZDRCSX
 xe79imggXHwW4Fh1aqx2tRdDwQtrTe4wdqfws/kqZQXCeVGP5Qd1sJnnyz/YGXGLCPaRmI8HyUk
 AVSg/ips2B0O8yOD62g2/Q6r6cQ5YP99I3Mb48dI62aT0T5oNbqBOBQjir19WgcDMOOiiH3HXbe
 dirIy5HO8zz48ybpFwRrBPUQOYjzH01zlVyWMwDco/Tsogw6D/5gLHWzFIJerlC9CmHu/gJQKRF
 NHUeBt90xQZ1fw==;
Message-Instance: m=1; h=sha256: /tIc5uWkoy9lh6HDlg0PM714hbv67+WievLcq1qFQSg=:
 sBEXzU3yqPGKqewJVVZXnAhBApYBTRPTVe6aacH/cpo=, sha512:
 l10zK6pZKe0+JRXp9nsRJFHMT2Rwmf5O7m2caTKdlRQdXl+gjv432NKlKpgQT2/StlqnwE9yXqFAaNarAW/4HA==:
 epDiikSTqIAgvakuPmIk9UTESOWFqcPOPiJDxAV7sC5nWAcVxdJ6gcLRODPdgAlFpWwASkheT1xo3inIqlETVQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798452808; x=1799057608; i=deller@gmx.de;
 bh=1W9sBYeDEer8EOIZkqQexpBcI6V4YB5BExN1uukNXdE=;
 h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=JYjVcnOk9kNLFV+C4fVRHoE9aHQiklqJKUZaJEzrkc1sIA1SopsBNm7zyP+CGsj6
 aGp/iJm+JKL+lklZnDZ7JIOBQMfmHOd7ung46y03aGmRzK6VKySE47Jifodi0S4aF
 uxuHOw+l41GOqpio8wF5RCO/OE23/E0Ae7gWiLjx8xy+Qb3b+IcNgros/1DcC+xS6
 TL5w6XEb6o0M48zErSNByDVzfmcLN7JBDoSHS7Laxcgp8CR/u7lsxMbK1V0PL84T8
 JHv9zWXQAQ+paFieB7eut4EGOCj0zotdf9Be1/oFUV0WHAcoPb0fUlU1NbrlnszyW
 OmkFU6cAubrZhD/vQg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mgeo8-1yGLYh2z2y-00pboy; Mon, 28
 Dec 2026 11:13:27 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Helge Deller <deller@gmx.de>, Weidong Wang <weidongw@illinois.edu>
Subject: Re: [PATCH 0/2] fbdev: au1100fb,
 au1200fb: Fix off-by-one in setcolreg palette check
Date: Mon, 28 Dec 2026 11:13:26 +0100
Message-ID: <179845276704.11071.17782381389891704818.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
References: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7FkmX39Ga373Dr+FGbCXglVQrw6OdCo7NH9ouQNFP70rsbbP+QS
 x+AjiMb0MYIxisPn4PkzZC62dZAZ6AAgGSJPhXxfommm/XhfiJ/L+L9t2aSU2+Ye/du1ZCF
 sqAfgYuJGt89yk/AuckD2O6XYsSBCzq2P37FXapfK0zkx9tyocl6Ks/s0pA1y4ufAi6Q/20
 Ji61KWo/lBfCF3eHDrGDA==
UI-OutboundReport: notjunk:1;M01:P0:mC54Gi+0/5w=;vEce2kxalHOjEiXKW78MPy6QfP+
 mkJcOe1r6vkCNgLIhVOm297Xt78mCQxzE14WtOZFkAsI2LjFHZXQeNtN7LBOHQwNNcjEBCCLd
 zZFiQEFY2vA1UCdWM0tnXvOmE+b5RFKSazR2dT+JOWCN9w9tI5CcGz9wpyLf03AXQO5RkZa2Z
 qkKMOlS0+wHEqOnHJlids8z/NXHGxChrY1lW+dCfc4PjwBMMuslBvwWl5spD7q+Liw6706Uwo
 IoN5z1cfcf/+iwWG4+zgxsjcEfX59LsXgZq0VkWIGl0Dn7et7ovhkqxa/0XTU46lUkBRMsqdu
 o/6xrX7KAsQGKsWuEVHhQTEB0wCM/Et33MF/Tfrm+i/QZj1B2UnobIa+yOdwKeXhLnF3IVrXX
 Eh2Ej6j7TDe7ajJ4FX9aeeYELXeovkXhqYRE8gerwrnkaTJUw/75Al6+PPRHjIl+dBGj6m4b9
 4tcm6PcOknqB4Hh2yNnvUJWuIuTUpbzRJ3PKofi1dN/RAkeMhcstejHQMRiRQsCLGaf+RHF0e
 iij2OZ1POmLNbdcKNR9Dv78RQuuyFWhZgk5epFRL2Dxkst5IdRTKgz6VadvSeHtWe3wSusgHT
 mUmuQTd2Z5UL4X8b+hvBOtPRg1BiBzKeOh/bhLRyARwToaXSGxew8Rs8ukWzL8qyt98HoKHNc
 kdjGyiXDBwEPWqyq7syXdpYNBWI2KlVSf6jQE+NlUI7kewNhkW9qUwt8x53hbowO1PtT7ysQm
 RTOqQcq53oHtT6CI2YDYV3elUdgNN174fga0zQh/gA8gmS4NxNR9EZ6TSmEyiO8gXx2edcRQD
 1W2TUWu6FJGEPnKb+fmOflYTZS48pikTg2lu+3o3OmwwLQLE/QZS9M+aCxt9RAcABDdNyN7xi
 Cn9pb1nzFSYz3xb5c8yYk1i2JL37l3igu8zTn5Ka9kRv2eU86QHYAJPINEJ+nzQ74DjSv93xY
 9J5E5jdw6nCWTn+RGoV3SvqD/QrNMo9jCb/LKjCLcnyDwfkQ6A4SCZFgTKma4b4WY6Vuh7n/d
 0NtyziCHY8M4nUzuhgB42T1lx7VXceoQvOiDqWtZertAhubuInCWxS+tW3y6fAqyxwLsA0l50
 S63Lk1Pf8hfyj6jqx3yPrhYIwDEGOfLSfnSkJ1s+OIJnfaby622U37G9eaq+d+NLBDsNrED06
 ep5GseB9R6d08x1P6DBlip4/RIhsTdHrNh4st7IAVKQuF8oHh9Ttgo8i1dGiXxzUUiXw5wy2G
 4x3mJc7zL3SsiyxDWVopoIUXkQ4GcvrqgGuD7cz4RkeFOJjvkfrXgUCb3tl59CBvssrF6MI5T
 QHail6WAbxNnSHYJWJMGss95wK5M/1Y/yjVuLTVZTMd7IGJUPXHd8CUIGS6S4uSQjjFZANXo4
 cw+d2S7aCd2DDK54UE1JuYSmw4GQ67SaqIT73r9xl2XSeAcyCumZefWL3OOoNSUhCVhMgMSWB
 wKa+DsjOJARqfRPOwtObDlGRBC6Cb6Q7HHZKT3lO4+c2xldDaPjruRkciPqpPMtU2/3Ej3MkS
 ncfWo7rSA07YrliHq+VmdqrUi4UVSZh/eKX+hLiSU657KjCIUjQUW44tmZEulWHcKMh1TIkQz
 CFV7RQIHtbqUi1nkTM6e92pEqjbe+i9ewiBH+4COLiCyxvcQfMtiX5W1aQbYfOn5EnifmelEe
 8x7oXmetxjj5pOO3Q1WDN3jZB56kVtxg12WtfT5U6ftk8wgyFq9/u3lVk0YASKpcx6oHDSt8o
 19YYaiY/3V97e7dFXMrViwSmSCk9Bo5fhMHBE904JsLZq61l6liLCk/h5fgQhzDvVpqIeRgNJ
 VJBy+63f9KvyCYbX6y9JwGHB/YR286gnQXc7c05b6sCyHaPSqTArj3s3J9LVyfG35sHFayvpB
 1t64uCH04MPUGFKlg6kqwIQK9s/ZBX9bF30PUN0c5c4aTZnI8zqVWNBw+cBcWcOc+brDaP0l9
 g774ZmQtEsXfGLcGrGU5HVBsWF2sY8ZscT8EqI7P5PIK1/eD0on1jiL9IegwdJ4Z3Plil9OR4
 hCYqtq3CCSAmqwaBQ9e6d1Qt5o9nT2XCODuAgAWA1Hsn5l8mTblwHXf+fU6P9QKhIn7VKtgWE
 P+7O64CgHiyU7xCykOsXEMdBJRT0rzXvMz0gMjbx6QfD5wi5uj76Usg5pbTTS4muZ/FGcjDb8
 CEnxpRRT66CKi4R5jvriP4bFc8G/rQtQoVlHA/eNxXfAGegfFdN0sdXfC6nPzqk6Is2DRZV3T
 ttGxYRfmbCXuy0uMYltNiqkI0gxFJUHWOiKYkXTC+xQBba6kq7gZfol63hX5FOsMhIIWFtGfq
 3g59qjs3Hrvb4DEMhG4RYnAlVVU+h0rEyuPnb04mcMWl6G6YqYEoBV3DmMwCPMnRkaoBphRSI
 GWcxwWhh6goegEz5hamBsYvk9RL/sYn3CDvlv3e9YhC7G6J1d5InMJ42cpUqiJiqYxJMyFKnL
 x35tkk7WpB3ZcWSh9WI3vs8PxJikCt8ZPmfYoV5+piOD/Nm5JhIkRU8t6NPK9IxZL4Kw6fQ3h
 zmqAheWrMd3hEFW0JroPbygpprgbKGlDN8MgFLfRPgMgKBSOGjwzGP2q076H7KK+lZOLVGLru
 F+RatWpqBV2cIloJod3fja7Ekm9ASx2kyVZKf29fDnagWi+U9gmyxEeDIz08ElVtFWJHTNx47
 KoeGjlG7Be7Homd/nLPlVzZrkpxPJ8V8I3dEUdUyVALarOTlqgJwFTVP3h2GPKMEWgbrmPySX
 4+oZ6Dn7u6Hf189n+bxl3cIw0wfE2I9lqwi6yDSkaa4RgM6u7M1sI64qyi9xytfpLlmAUApP3
 3y1HO/OrkLxgHCLWStJcYbzX7D/E30ar+Z2+rVCd34m3xZylDZVCkLyi15TbrrlF8Ow5zafp4
 iPBi/hUHw+2yHfckET69gkhd/IhwoWAESiCgBRjPpAqqe08YRDqkqmwdVDBSc20yT3hOZaDkO
 fLi9SnEKw7hS54gafk7LxyRGeYGrN58Yx27Sp+/L8ODfjQiveJiw3xZ2CODC+yHZDnvQ1bFja
 l5LW4aMf4SW9Q2niJZ8BqR36R5A7ywKHQsNfqS/qv/R8U5AJ6gWAsTlcJVcKxbho1fVqVtkgr
 rQnMWCUN9oW/49gG7CHDeEdm89tpCkKWgqELz2nxGFu7NETyXUH9RIvzfcUyq6LlWeWCyFIFt
 a2lP0lPSvaXWLj1RM6c7UCeI8zm1ZwxIE0gkeks/CTgYfdqt++iZOov2FRj/xxI7UU4VNYe7Z
 6PzqbvMK2tQ1NSlV+9XyQRCY1Ucf9Y7Q/iepIwwKRl5cMZPec4B4Nsi5J63bjoldbppL2Kkmt
 y135EuAiNgDmExEJFXKP6z6W14RR9K6HPcIdkb39KJgngIxespORZfpDIdKR4NY4TRNAzrXw1
 5hvlwkrbvKEkQC2gLMuXuyDVzt8M0ICXOfGeHpFTXtghgSiEcoiQSxjJPf4a27I/KxQpBn9Uz
 //xYsCy1Ue9MHGe19d6RRnLf+stP3AMW9DpRcp1MxmhZLkipjN5h0xpD4gZTpJQE0aR+HHy4O
 0AMxqQHZ3B0clgkE3hOZvLMCQ6S7UxJH4CPrxGnjxj4nWB4wxWxjeaUWhaX4Qr2gCN08OEnMB
 R4AYaD/EgluFP6Ai28T6F3shr8euHRx/gQAKz4STvwiHYZyk5xLLTasYMPEDy5WzvtHfgneY4
 bupEkAUX5kdZJJKhkH9bLpGvpGV1LW7cEgVX1SUuhtFdfIVJSpSSBZY9L1AMjHrPEC2dBaC2u
 xFZhgj5KO8qLqU1r/0+SzVQJG+uvaN1mcJW10/RPNRHl+IlJlalcVvNkO7NFNFdv4/Wkt+B7Y
 acXQjTQjHiz4rZe8JCOe6OWU3OwcueZMWm6AUdx1Pf1FOaRia8B9dI3aS6aO0CMTv8vkA5zdl
 biQrtO5Ao5SbbqY8yMvoiADmg4rSdtneS5OEnc4PLAzsKh9bfhXgW9CJ2J43H7j+Mf4BUG6FC
 luIXcgpUaBcXRYwWEk5puv+JqYDlJuiESQJ87ZByZWUN7/GSLCwGGuXljB/MWzTondEwxWmcD
 QYO9GWCrvudoGqHizGstGg+SJA665vtl0Ku3ISRwysXPIoP8yQfKn/jXXff+Y7TkIjSiWM/Ir
 OO0W41AXGEUbPBCmg9hm+Yixy0+dGM6iNb9IbOyJcCsKTCMN6os6ybiZayIEr5sAIFB6/PTka
 VtA0g37IN2G38GlAVj8xhCjxpVv+fGXOth3Hy0ihdheseJ08s5aXyGTs4hMdE3aNNy+voafHq
 jVmB0rv6e7uLli030tK7xRWbYDVB4MFV0ErO6HIz0R1IJ7vj61B6RU0P0R3p8dEXyqkWq9Sk8
 J/21qCWw/IuoAvlBTVwdDrNJ7bQjpJt3v90PrgKzezF41BZZMttbShQkzt4YwVHbLHmRC0qKZ
 38d9IkLeRGpnC0YzSEr6B7hEHiBTPqA2dz2IS712M7jeEvl8x96ZaGk7dDCSClUZwX6RHDxvM
 jc/pOiZh93fPl+Gt1iOHYBegFPB3TVoGrZEBwfzRgxywp1Qy6d59lynm8GIhl+9acGJa7i/Ug
 wxoT4LAAR6ldJRBTzx+UJGxZfuRHVD6y+vBPIYvy0NPuaeNVV9f2OL2Z0PPLB+pigeS9jl5av
 NxqP0c68ycydHbS+MDErpUlFU9Pe4Y6l8gMH8ckazIHZBKVK4vleYfKxnEEJN4h0T51H8XoNJ
 sYiCccetdbbOfiDp3bsvKTZFs6kEwlIyisAxzfKLt18Zq1Y3QGLy+nIEt+lKgEAzWHculUt1k
 7Mcg+F/6kn/QoZCPkoLsT7vuWxvOHIdRyeX7lY23JG8wCq/a1lVNESaE6Lvyl2X1TWwLfkwu3
 N9cwgGvximl/KCDEZQNUn+h7Hb5RAf+vgAetJd+kskggKxjALazgfJfTyQ9nB4+Q4DBT0gJW/
 f9AZd0m0sR4IJaoQupy5/w/5LAtaZQzD4LHtmkhY+R1QCh5uHxBcxS/TnM6Af8XD1yOLm6vGU
 BtXK5CMxX6ZGlB9YgNaWAIpbRk02j0t5c1lB4LcgddO3q/6FYxeG2jNpu+yKl9jREw74Aw3DV
 rQmDJwRyIDakh05hnA5iAQ2i8fUrodH/gd0wELZb0dfODYVsVFXsqvrqmMok7SNxzaH8yj0ol
 u76Eg0D52uKdtw3qJ/4fRVWG2AIAWS+Auhn1D0dVqcabKxAofX4D0JKXn2lb2oMcqFUTbeHWW
 RkIJk/LsK5xxFLknuRIxaNfNbeAWKel7+0KsSuTjrU5QRVu99z+24q1rCKP1p7twvDRYkM0JH
 phe8NhsLm9FbuxFHIPV54hwPDb78rQ0yW/KH3hZacHCltPTwk8bP/1kjgQ0urneR9IWGVZdrj
 AeyQD6zo3M+DngBdpXjLQtcjk6zBEQmUUBz5Kg/TUYGibjDKnBn2vQTi+AlKBeYigv73zxqZO
 cSQiRfXW/bDy4C3fN6H6rTqRPGvq1g8O04AaloLEjqUMNAFPWrCPu9fVXZFczGa3rsb7Gaj18
 2XFgmIZ1BTq/vFqsRhxj+jfN7tVGUjbgI1FFC2N+PIvxe801aIVulFEfjA5WABDTjvYzoNCR7
 JPDAZZTpIqTyzMyc7IxQUPf/UDp1qu00i0pAk2ivjjp44ZtWQJIJ7+SOz3IvMr/eu36yCtCRi
 nG+kK37tNu0mfZSTnvPqIlQ3pszoEALFYomGW7w9Yjfq6Hc19FGpDNSJAUNRAd0fuXnY9U/6m
 3JDDS2hibBduUJDBjKLnI840nuwx88N5FAhqpEtW9bTHV9vmylpJb/3oA/gYX4XaqItRn18G0
 yrg7XAUgf8QRaaoJzWwp8QnttR4GeioO15e1dfTHOh99BBlJFFxYL52hGsLltOPPB+LiYsjvV
 QWM7ts6hVRPtypxT2Vrz1qx66WMjbPCjg34LqqKsiZlKW5MRHSQ3GwEtj+Mq036ZsihLYEfuA
 ZmqFOr+yYoqNGo5LnMCbTwBpmbiZ29XUkQ0qw1PBk2nlh3QNQbnA5SP0z+IF2fuZjEgb/r4dw
 prM47KH9ArZAVPxVGMi9VKASoyzAjFofr0HWti+jD3BLh5uqO1evsLfa8ARl3TACziNlrUExO
 pRbj6Pvg7gBCeG88PCXrgmQLR4C9XWZ4Uan6g/yIjmBH8IH7aH8xNyzzBfajYV2wvwHA+Ww1C
 qIv/zYPiuv/jUyuZM7IbFGuOLkRnlnpHOk0t6laWW19DnaXDKe/p405GdSICNsJYnjM/U1acL
 GXLlxep+YJ1QT3xURdB+wzSrIEb+S2uolIxN9OmofIODsxPK+ZwaHDfVj9kGquIS47+NnkWZS
 yZNUzGgMmqdVLb29oa2ecvWi7U79QVIf62wZcpYD5CQfcpB8GxYfelXPRN+VAA5UjpupNDSES
 56IKKGtwIS3Y6reh3QEBogUNsnmTp76U7WvcGRuU62Aq4rBtsfA5CgONzTfBDAMqxXO+wo0X/
 oNAdIW71uQjmji/iE9GxoPsp8IgFNFO8ciQuYErxDKE69+o6DvGvrKnk6SXh0uwOcVUH914fz
 ZwmTsqAR09kbreBNSzVpYyLvCFSwvBzmvnFu3wDq+/qa4Wfj8UmsZ16Ehio7FbCtw1p2BBvWr
 jGKJIAgx+kKqrsAA2e5wViNcdO8DHJdCLi3roiE6CgZ1+ue1k9JzpzWqgSLuu0xqL3v+xOjzW
 PksLs9hgmssjcKv5E48g19ZvcIoxgFb7aqB4Ne0R0WzPsDaV0ZovDDjWi1SnEfagkjtpH0ovw
 zJT2bC2clwkGBsZmJOTlpIF+BYA+eNGwTYK2LHfwWnKodvZ0cjRZVCUOvPy+scsNPF1HrKZFj
 o45Z0hZz2fY8ecjRlCXHYUB7LCORPBwcin722ndXaRMFml98tcPDdweQIS11i3nRQd030up1L
 8EnZ0VnCeYZuN/BJlHqah6hHVbPjFWA/zII9PxAuYLKI8lx+G3XZyqvPzC9Pobm2WWIpkSRta
 z4VnIQFPzgTNAqiJZFiUxMu1GgxOewb2k+5+qoBQK8VYAkxqcp3aSuI/EEurdLOe0tsksI2gy
 5em3sd86/AF+9v0nBUvgUl+/cpAooMSQ/I5mJ0dBkg8CE7Y2wC6/V7hPOQLC9FFQM6YhsoX1s
 7e2gizeudcdmOb9Mt9sA9G8e1YXab+G/Cog2ttXfWHssPaln5gJmztrUgcgwYVG+RLS28BiQg
 b4RK3J258CON63kuAymuI7xelYW/UKptB6gyGFa32tmbRm+NTa+fuXlIaVBKTgUUH2ZmzX7EK
 smynC6G7G10O+ZMs+pFBJVGyx9T+scMPsIO5+WGAxPSaM1f9BHjBRNzQSifux3IM6Z+rP89ML
 gJ49reC2cRcWI6IS9jK4gwcT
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 23 Dec 2026 12:15:09 -0600, Weidong Wang wrote:
> au1100fb and au1200fb share the same truecolor setcolreg code: the
> pseudo palette has 16 entries, but color register 16 is accepted and
> written one entry past its end. One patch per driver.
>=20
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>=20
> [...]

Applied, thanks!

[1/2] fbdev: au1100fb: Fix off-by-one in setcolreg palette check
      commit: 9efe0dad1a2e38803207b9c362a045f63f4256df
[2/2] fbdev: au1200fb: Fix off-by-one in setcolreg palette check
      commit: 1b6ecc09f4bf77e784f1769dcb37796f06c0c6d2

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
