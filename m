Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAB7606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WQ/eod7q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 102D910E85A;
	Mon, 14 Dec 2026 21:17:44 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8372010E85A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:17:37 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797283055; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:IyXYtuIeadI+PuJuC+Uel/swxfZA
 XaaRtuA9J1uY3J/4+6hHxEiyRPMGyb/nps1u1V8NE6sB1ok3VCJiPcL6Cripifu090vME/1zpr0
 SWw+OB8Iu9dfCiIYU5TupCKkDFgF1kC9DIdpj50yef/brv5cVdXdaiDkOn0DRdvb4zg6MZR20ll
 TJmBVG1F8CBXGv8dtVQRDHrwfwKh2bodMLdvurKfpyCrDVZRI9pi6gnKdQppIu4y6UYNSusUH/a
 uFQgZnx25l9iqcutXeB38FB1qTAfb8huOYvGvnIYLCJfGVAyWgX6DrSSxNHWjfoXiThsQ512ZLK
 ElxJDGfMJFFzBQ==;
Message-Instance: m=1; h=sha256: I7bUOFShUtDVqsWhzpIEE3o0qqq3JpAVTM1DJXxfuiM=:
 M54Wt/LR8qx73UlbjaiFcgt6NIwcUjLnRSgmpUrN5Dc=, sha512:
 rvA238vAinGaLsgoruEtAXxmVI3QyKT6LWbfEugnWOrVSlDz8nzIXurYFHCm96tY5BEQ7wLZmmaiF5X9CmftbA==:
 MOH0obYfPzd2uN5JwHiRfz+ls4Se6JNtQB/B0E54s1pi6fhoDmMcKyrzPH08Yrx7Hdj4GaR1qQt+BO5ARsS09Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797283055; x=1797887855; i=deller@gmx.de;
 bh=jBkg799jc2uWHrk8BFCzyxNNcxT2rW3cppMHutM3rNs=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=WQ/eod7qs50Jnr0HOBvqy0sff7kAgyQnsOZIJZqIJJcIhopI1PxAeXWSm0uZsfZz
 8Z8Q1gH+f9VmSeoAB689LV8OyTOYA7KI4bRMzLnQaBYc/8twu10PIZY1pjdrF78YS
 hmvX686qutkTyKc842IdoQweg4GlDGW3nVFFbrNRcUuGse2IK3hkaTJ5ZSvOvdPKV
 tJ6c6dg3yXXolqYYLp0caxxtTo/wsl7vkhOmdCJxpaYfmst65vOzodTPasCoqcMqQ
 MvTh9TqYloNbJlxv9KHgkU+mygxRmZKbPMC1wazvy2515hxN16iuEfFWctIp4Owku
 2AbUNgnUEO8uHWDYVw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MF3DM-1xb1Yl06Cu-00FSIF; Mon, 14
 Dec 2026 22:17:35 +0100
Message-ID: <12b158ce-b4f6-4820-bbd8-995a688078b5@gmx.de>
Date: Mon, 14 Dec 2026 22:17:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: nvidia: Free the colormap on probe failure and
 removal
To: Shuo Qin <23159100078@stu.xidian.edu.cn>,
 Antonino Daplas <adaplas@gmail.com>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261214070122.51492-4-23159100078@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214070122.51492-4-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:KImZLmp7TVVo/eDTSczUAteThHAnY8y9VxzngylOTBSUzZJbdM4
 VG8HTOXP90FTdpDpA0TATkHe0n2SlZOsY7tEIx8b4BARiBefMjbmFBU4bb0tlbd8tUQc91z
 Jz4oqNWF3SLIBsl6sfiCtJ3GGDhrfSIBQoYWE9UYiz4bpNNG4OSn4kaEXNb9/w5RWqJbQ+f
 knmE6gIXVnfYsx4NWeVaQ==
UI-OutboundReport: notjunk:1;M01:P0:EMrtR1coOzQ=;aZH/jAw0KYaM1N9weu6sEutVuaa
 bVw69WnI87kCv69xpZJvFKxEO3s0wJbu/rE1hnWo4Y2grN9hUi6o4uV8b0SChAtNEyaXNkaqX
 eIghcwsEGeDye5LT7JJTV3g1Wzy2Sn8X0hxq0xN0MYmSe1bvGBcTJs0i4SS0wkpXZ3k/L0QdA
 lpAWLxq4j4/+8sg1dV+C5TLwF+RnPBYmAZIFO+46c3XpaKa8Awk0zLEtcZbASYckHu8T2xobT
 RKzb9rMZSg8fXolxFwckRVS67GKGwyvN7hQGcNoTFT8TpRbZU3Wsy7y7Mf0BnOc5erMPKH07F
 jOuAwlYYsTS4h79fwQUb5LgSnxGoRwVdVEaQtQRXgS/nnJzV6dFPL3Xhl9VIkQcER54rztfHX
 gnVefiCL7NF4XpxpFN96sIkmEe25HOBx0u2gqNOz1VEuPOJIRL0o9L7qPKTljXAjUkTtQ3UJ4
 oHjoPyAZgaTSxOxpxUqawBcUmqsFTqfrUYXZjy2PPG+4nvDYmB1YCbP9Nuq8012EZnoNJWPNV
 n0zGCNyjnBvTjosGUdLRl58jSSkPuUdWRH6pJ0OZbnszBZQc5Hk2qGuzBUsrfwbZYeXJTTLYY
 Aa7Kcs+IwRog+2+wb0H/a3BwMdiM/khr7bFwHOiAangF3s7j4cu3O5h2jXZlK9nX7S6aUFlHM
 rWaEMJfkfhwDb1PheHUmBtK0xdgmoOe2ok5pX8oo99NRW46caqijT+6tKfsx9Xv0ySHevSyvQ
 w6cbyzOlF/lqJovKhDGA2M1DKddgWtvNiOkHogilwI8uSmEsfayQieBwYixsZ8wTjoKGbgYdL
 W2wZVUBLO1r6FnKSV/Lk/WdMntMnwr/Zh04QKh9KZC1ZGK/vzyuWjCK7CNo2uhUBnXU52W70J
 KaxrgM4JmLW4Kh+kNU+e3MBYFVsO1lFzhuvWw10ewXLek4drSQDAjavL9EZV2Z64yNZBUckIV
 g1DkPKazKZvBEp4USmjfOkidaesA+6CgpPYR7/AqiST0u3s6eF6vmssPoORmjGoTTvCwesHau
 NlacuUgYQaE9IdFPdk+TYr6ak/IjymgnQ4eN2McgD/pRMqBqkHBJ7fs70F6ikHwMIn2tzJCG9
 boe9eTQAsGDNrXwMgNWSJNZoa5ft6TBFjMk+ZLRfH1tE6DhH65F9KIOanhU9RHNRrGvxN5GfA
 TPxcE3UykCpF5jYH1F42bb2eqeUeQ6ZCX8PipdcYlg0w34TGqxMUjj5Am1/KbnxvaHDoPgyM+
 JoJ64ILzHvbqyBIReceQkfLpGzyrLOkhFjTtzA3eg/c8EbVpyGgBSe9xJ0+v29njz1Wd2lSHa
 3av+qbh8AL+RtRi3TTVjCj8Yr4/URl0Jp3PM8jd1ru3MuFzLXP/aiGi7I7k0dZYOJ3cpG9Eeu
 SraBwJHrVWj7Q8uwbRU5ooZhnjBofAb8HghnyzN+S+fMdSjBxqw81HeQzgSpkvt2dWO+LI/Dn
 k1RAQN7Ibu5Pu+Vskj/ejtOAslEKtz8CQBUEnkcTu9siwNyZg6NiUxGGz7hA86DonbYuPDEx0
 jvX2wHM/hjKERkdJJ6nnuiX3+ci5OHvdAWSKACpToU5J+io0QiZUTfpGp+JuCL31MPd0nnKqZ
 saeHgL7RaQkiAqJoSNs4QfpAnW0zP1qxwjG2qkc01aW6gI25vFkCHzymnE0VN6OS3ivDtZLq6
 F6CErqNgU/YKE0YFRsygXZWBJTUAhFKNMbANyqYBM5k2iKjDwPntgCReg/kOkMq2d3/Rko4nx
 GuaDAp7QX5Q8V+cyOUUckvRYURzqVV+8IeUJtGxz07pyfx6ZmUIE88FzXnZ/C7KQZIffvj1ec
 J3jN1E+cUnDnSz/iBHmJN3vi9SwTQUeScoeFroaBv/h4rOhG81ydFMMml+eVvvPKTXVoAXDSg
 Zw6S858fTZOOBq+bsw6sbnxud7FMkJOFEZOUXS0kqIVDvJlLYlaR4n3y32lI61+x6mc0G7osM
 HqcMSymVXJNoxlFAbMUkMhcsXtLFD5O4CgKBCPIv11QPIQGk6l1eksIWWjPJB3EnWKAm00Tmp
 Ys37OxBPd4X5ZntKsoI/p+YHCKwHREwIva1nzHHkkCZbGq7iPCbVBpAvV75Kr94/RoD/zvDkB
 4RvmRo0m8Dd5aaOQ0GqdpzR7ZjJmbSrURSVT1tnt5VNmA7aGmhA5DJgBFQA8VfMfxC5J6n8FT
 wfijblV36nXUbUbAPEHlK/jWHVCTLJMHbbsVZQi04wq2ob900MZwftR1Ud/ussEStE7BdD9x4
 iE/KHTf7Fa+StuUmRO9HLcG5eWlQUdZck4BezQjdcCoOo15Xg5/9Ky8eTbrKtT/WZEyjsZk0U
 iwT2OIhNXKe950qsBckaGQMQiPW6ZWQXROLDBgk0r5L0ghavbOE7TnP5M1FdblgKwY79g1axa
 LX9aWAfFaT33lY//fKK3qecPgo0vel/Bq62NPPQK0HZ0R9UN5eUbjsTO9rk2tj6gDDDK+Enuh
 0i/Ja6Aug5urAfv5JpXU1/TH49W6NkyXIt5md/vdXAuphnFAXLIJeCm9cSm0QhGRmNz/0M5DR
 oBIcL/EvLr4tLCUX2k5a+Gb9b2HOXq5kKTc3agmWD0zgwihBgZ9CvYhkPVz2IPomfKnbnxe3o
 9gE4sVlDtVObhRQnBY5FSs2gPK/aTVL+jOsu5zIWvV3iVu0FXg4BkYs0OXvZB2VPj//fnE0kK
 JnQe7VN4xW0aLh2tUtYo7aHQDYtBJ1Sp9ccnQlNEPHDIbsnlc2tnkzERFvNyth2QN6qTDI9wU
 QufkS1OiyiAtbipHEnDphIYTezwiR3LbHYGEq/ELEfPnbhypHQR1JFOeDGLTqF2iFU2RFRVpA
 u8D3WR+S7uQRj+jQykkYGVzP8WP4V9x7sxWTjBL+wSjYNrqObTL+U1pGz86MJHJ0VWWkERdAC
 RcpC7SsTWPxpQBq1dTk4DMLE/e86oWGOBVT0x6H5seHhL99vcHnTO1lkYGhvgpld/jxTKusYi
 Zutn5AGNHlN/ROEcseE5t9lDjXOQjpQEaWhnfCSByldKmsf/S3VzIWIHCQgkAurHpphVBbGjN
 w7l7opZGvVTpXmaT3Ze5mm4l35ulRyY55dheY0n+kcZ6D9uJqwFUdgtJfdOtE2eVN9xw9gPk2
 tOK6RtPlxseksJtwoXKnxNpH/23CEYMD9P5GtGetUGomCl/czped2ZmV7jCbC1Q84Vb0heipD
 wpdetW6j5ETZyJHfJqe3aqbrQBvKCvljVZY8cRE3iGG+fZYSE9Ki4XBWUwDAyVp5FBn3/zGiU
 q9GNC6UGwlk/zyQQKLKgWK4s69bqW3Ci5MEfIMNm+JEhMl04CGfR5USxF22Ntv8wbXHUJpjiq
 e35HcS6i9iQTvebUzhg0ZKJTQ0uQj+13jCg8ei6fc+k6MmO8eucMkzk3zgBWLCxawBd0usle6
 fJfB5fep5Bc8gJhtb3FV3hqFsi2XMEQ+Eecf+yGkRXJXUumFz3Y5CFVHuuyCLDMfrCFpPjwXi
 kLI++OvtwgcNBgGgydMgIuGG1xqHSuoq+Z8ZnUZaMOVGuTGCffeJ6mD3O+gZioEJGxt1fo73z
 RJ5igiqz1A43nWWXgjBAlXzbwEyQalSFSdmzlF8+8C1/ylz6IUoMTHMAR9cVxxbk60NhUux7H
 BeDYQApmzhKnHFLSCVeuXXnvhFM0olsx6IXKlqbQzY1j6xzkt45EC8Y0uJk1TAGId5OsK1gpv
 zlYfuzjO14mJ1Ak+9NezOxES6HXBPOwxrdceiRc2QUQ93FwF0Lvnp70VVhaqt5vxXp7DQHw/K
 BQt+iZT8X4/PTlycm5HBmcQ3DxF6vPWq/C3IDfeaEW2Ih0mZOxIhZIqqGwzdiRKT8G44STq9v
 zqgQwAHWRYvgacbcC267k/CJECyUKCPEQBMEP4P+CXM58gog0fH4u53UNZBszuyl1qt3vEh6G
 DKnrH6rKHiMGFFM8jKghpeEmUnH4YjzKQ56hpI8DFo68AJHuTNv7PSIsmXXTJhKGPVuCy8YPp
 AmBhX/Uu/ULe0qS2gvmqmnqKfXE5Tu5Z8Fe46sZCgP2J7lRhfUh4NMbn/lX8RXE2CJQC0Fi1S
 NUsVTnUteoIJOVkUaoznnfc3V22HtN/HyXmDqgeYy19/mYzAOWsnH8xwk3uzA7qhqJCaezNK7
 LEqUUbXmm3+k2BoraIEF7I4bNJTv4LKbtMgWGL9EriYtxJoXrndZ2Azpk7G4NmiaV2aXVeJTo
 LK+HSNMmgWimGb6zfonGMa6SvHkDI1lJw+BArrffHd8xbT3tnjLV2LrqD5KykKFWjyTJ3oCR+
 D6XmHkhpWXkelS5hQkC7vlv014AcmwPZDiPlrtVpqdiw4cmGxf1JAQ0vZWGyNcs5zWNZC1Ryz
 Hu7l+Y/mhK4L9gwxNBK/1VHmJRKYNL2j6qtYnyYovlCky3PC/wETN/kiTmeRpwWUDml0eZV36
 +EWTGR0gsqFGrrgKz4NHDMdyEcVATkYg9aF094Md8UV7W7DaeyZnahbW9o9RWrGjvig/JE5rv
 nckFVxymYJcL4vypyO8V8bmf9f0sQxA+5WhE87GM2VfKcAKBVnNzMA3xB+0aU2l+LwPkkcIWo
 +SCgejiPaCITMsc+ubfsYcQpGkrWLborBoCefGfWgmm2gZrAksju9edVHNfX+zqt9mdLHxZ6c
 rYgkRTh2QY1tum7lAJDfaVgbPMfTKrxQq+AgM4i9P9jgCdQ+0JML6SzNoPpJhcH11Lc5Ir32H
 giw0Ug8zh7StdfNqYzZJz1JfYdjLo7UvK9cgE5lDffYUhbQwME/wjTqPmrvuzfdUEMusLdWmY
 NiXTB5YEwIKmlfrOh6mi4MgoYeYRCtzinx9F5HCPxda+j0bOgSCdCTURZJq1RcRvkIaoc6kFB
 QxZQhdkbaUerK534/8Mib5EnnkgQyFf5oNE2cY0hydJHkk94kBZSsw2KwJJ80HX5LkmsNiAuy
 hEhxhEhN0elGpUNjWdCYPFuzbsDoOCv1e4latVfHU0O5J5dj41XgK4hacmCUNOPbpXNwHth/a
 V6wMdiMzn7FcHkscj6iRFZ2wj8Rkrq+z4ENwsX9blbIxkSQdIE5sNvTAUjlcYKrN16NeJt517
 ZSlcbxEGuIWEG0ePhMJes+YawSE1ECgTbggGkIPe4D6S3bu48MfNZzJzda3yxeqw1iPaHzfSz
 +FAKsZNOm1EqU9j5wOYQ/HQk1+EyS8QgW8e/P/l40QH6rV1US46y+neVi0C5WIqM1C18Y66Q2
 +pdeX6S3qW197vr7Efm6z4aJ8elrkGzJztWG6OKSAO8wqnVcWMEygOrrsG5U1qXa4LEA1Kh8c
 pE7iJ/fFRE1wwJJEWK9SOvrlyhHrpHwfekCrptOqj7nzc9AGZpfbQe9U+zR0CdwlWkxKDr+/b
 ZN//Tiur+MrxN6aZaZPXSzxmd9AEQ6BQVgFECQJe+EDcIiVXgJhvg452/9eYu80ZxPZUoGYHK
 ktFpDbabfBtMFuLLRyEN+/SDwA0Z9Rud50QS52fS1Az6rgwOXcIJtOBP1JIv2/AZSfaT00IAe
 7fywCksq7hkZPJeNj7vEHjE7AQi0YFk3hWneD5moRB6XQ72XVZZ1Za6OHjiVh04Q49wqHEfvT
 vQoqjG2Vyzmlk9HNGWvCqGZFFpZ4i71yvM08cMgXFu0M03T5UvB0DwV2PW6Offbx6yg6kNzT/
 Dh+73gKAsEXOD3UF3UrK8W0/i9kUyIdRZf0ZgXUezxHiNl3kp92Ty1xd81jnkVO0u5iBf89cU
 c70FmvRAi8Yp+D4bjm398Xcwv7eRvAcQabvl48Y0NCYQsBZ0SD76sC3mmpCnkKfTigXMb+yll
 b4WbzHRmlcR3cgQc5IB6Nle1vTeFXsLCoJllwjt5OkQInWiqEOKFZrwLpnkYRaDtpd91zRvv/
 EsqaFXB6VC7GcnbK6/u5W4HRS8TLt2wua0BFI6epjlpyakfdKh4tOfqMRhqW26ys6037Frp7S
 EGlSacRRgIxoclWKCBR5QGuJkWutPiO6lO6LMYezMYr3ZRYRaKoqQFAnV/jWYJuK7z9RtOQfZ
 aHrFqgBqDE2P+23pjX1GnFSIw6PfPdTcaMl8Y/lRCGtTzFlHogy1IBCy1XDRF1Aky3QPM04Nu
 2wu9SqVVPoLitM2kWKx3Mv93Q+yHZxYquHJiv7Y0vPqDnzncEYgcR5d5ZUA05WlXbWagbOg30
 XC0ZZuIiDLlJUKJAFgAE0ubJyJ3rrxibZTXNq3v7MnPB+sJymF8KP/bdBF4v+j2Gqxn57xhu9
 vMRmSETNexXNxQoTmKa8jK2iWHh4xiZhxdihLD8S7jyrNmB9chmfQGHEz8mCnisKAquyz60rW
 FsAt74j6+jA6v/9gJk3ZZCrHSJYsJgc4wwaMvTyaH0cvhzJSEK1MxP7LDqx1BfKUXesjOsjVQ
 R1+YpjYsDXpkPIWv3aF0Y6dWu1l6Et7Byd+eF4iE7r0DYrYEi8TBiGgFZauk9X4b0SlpQ4XKG
 Po6whs9W8p7mPQF01hSrTpBep3XVOdL/OV0vHiGwtIonlMAx9qxxTiskKjQVLCCG8k4mqe7dk
 KT0ZgcogLUeAFQwWbmhL7Olj9/0Y+7MnsUMKiqkUYtkkjYKlL9WI3cgRlVWRHFxH/eW6oxoTa
 B10XRL1C66p6tapQw22MZWlxFGup6qq3rDqb6QvNfan1xcYIEcCqnd7Kg2J2C8s/j657Ns5bv
 TZ5+42TPPa14UCgpeqmVNrk83AdJstySB3//5jrdN5snXLrmaw3eQevSF52IDMUbUTkRIVXXb
 DV0JpA9Bc7VcxR7WNaRCXvSLtzjNmuOTgS98FmqTuWRrobrMYpaQC2EHZYxuUz8b7L8c1CLzw
 cz9faF/iOFPG/e8v+dHMObuFnQJoID9towBipNaXr4pxwSj52xzPRsuk+WO21WFeJqFutpVeW
 SOhTWugzuOOdrGAlhj/KX2G6ldiok9s/BVR95A2OyGP+v2eOUOgiUrl2oG3WldNXhCvnxAlRt
 QQM2uvwD5GSrznRF2QcbTSADoWD1K9qV6LlfiLt7/MSHKx7uuRCo07JFRPqRb76Usn6sC+S31
 sXkArb3d1fVRSZzS+LbzMQCShle1F1/xmL/ePO22E7xb383/FSFHn+5T8AhCK9anypoB8uVdt
 D6Q2B7QptArnhz3ixhRsHWhUsZQSPmZ40VJvExA8/YeG6jCyH0IoICRM0hjkLPbxB3pRy0r85
 APA8R5LTHnvkv53if4UcxONAvWfXi0uv7xh+NK9SHotCMqHfkzfsQ8Gni+qjT2//WzFa8Y0qc
 zce4CKIwVsQE=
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

On 12/14/26 08:01, Shuo Qin wrote:
> nvidia_set_fbinfo() allocates a colormap, but neither the probe error
> path nor nvidiafb_remove() releases it. Each probe and removal cycle
> leaks the color channel arrays.
>=20
> Free the colormap on failure after mode setup. For a registered
> framebuffer, release it with the framebuffer in fb_destroy so open
> files retain the colormap until the last reference is dropped. Finish
> device cleanup before unregister_framebuffer(), which can invoke
> fb_destroy synchronously.
>=20
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/nvidia/nvidia.c | 16 +++++++++++-----
>   1 file changed, 11 insertions(+), 5 deletions(-)
applied.
Thanks!
Helge
