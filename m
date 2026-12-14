Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DBF606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=B3Vea32+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A555110FA38;
	Mon, 14 Dec 2026 21:13:38 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF58510FA38
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:13:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797282810; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:eTr7PZGt/DVHCesuPDciOVO5LvJP
 4+uBAcmC+RM+SSItisBJJIxqHRiurMG+cGdGIzfXca8bZbvRj/TyIhzDCo8cAT4TAX/Pg3TIUqP
 RFBOBKUXbSytIqjao6RuFRmkfwZhky1ClxA6CPZFv+V+3mJWwhAeqDKKX5qvJSbZ4jvgRKv2VIL
 dg91cQvSmRPPIT+0UUeiBly1o8w0xvus5OjVMEY7CHTUixlovJgvR7ijlV7GS+WeCAkvPUcheLk
 nRSx9pnJc7vnK2MnS7EzNoGuxFjdBRtlfA44WlidxF0uc53mWD845pLpa4xflEjr3yoGAjeZYhe
 QETGYkfTi8m6MQ==;
Message-Instance: m=1; h=sha256: hyqCneGZKOd7m6KJ+g1Es6op5IdYlZU5YCoPmj6kvvo=:
 9p+fFG5t806kDFajj6g12+c9yxrd1IrCkUM68sBeGIM=, sha512:
 Wiw6QVeKk6I7MDB94ncqoM9FU8EYVU3VHAXrErWA+TtCAKoD+1rAg/A5aq4zxsIJ/7ddWJYhsmtnTXP4S6gQ8A==:
 KcshUdVgdCYNjOR6OEUlXnf+bTnF73r0RyjvuoN4M2blcorzKkyf/VouuI20nLI2ibT3NtF2q6Sn8T/GrogfFw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797282800; x=1797887600; i=deller@gmx.de;
 bh=58lckT4xTiipjUaSrCrbhHw9dAtYhEFD6OUnuP57vxU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=B3Vea32+OH2Z0osGKD7/0VprCol7TAYazZfsm92cW0u8WXB40vw6wQWhJTa+Mw4+
 5i3zsbs5GIrqjc21qXh3U+DwSOV7Bi3wdwxsJrL71inP4G4rfNYaxIZFQ4aRDvSTm
 deVBg2mvi48ooyPkRBJmz15kRq0mzbqBDn4czDgLYouMc4Wl1wTLWxot6mpR/CTDC
 f/jNap8mjJ5JYj/iE5d7xQkWn1ATIlqgDKl8nBZwzWnHHFfcD2Gho48CeIDOC+RC3
 Qba44AWZWGUxe/gIGY1hmpVWCoGqrXWP/wXBh24OFB2LPGIqQYXfWUTO+/+wQcVnQ
 NtwANNOaFDG0K0/hew==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M6Udt-1xk3uj2f29-006taS; Mon, 14
 Dec 2026 22:13:20 +0100
Message-ID: <a0ce541c-b62a-47b2-9b5f-28026b4f9875@gmx.de>
Date: Mon, 14 Dec 2026 22:13:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fbdev: fbmon: prevent division by zero in EDID parsing
To: Linlin Yang <yanglinlin@kylinos.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261214024240.172973-1-yanglinlin@kylinos.cn>
 <20261214060119.433449-1-yanglinlin@kylinos.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214060119.433449-1-yanglinlin@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:WmArKMnlbmcG/bD9OQ7oSf5bmR4/H1Zg4gD3Di21RV9KyrQMYGb
 h5nkJwJMXQBcEb44aLcnz06C0RaZjZyUoLKqDZzu2tjCuqHexjRoDERMx2dqkTZprk35dP6
 42fz0chsKzzk/ssXHWEWxm3yMFBjqPqaMN2ivUhIXj3wL/WgiCbAzNFxGG2e5/odFslP3I3
 tWgdJ21z5VyQScsZTfpwQ==
UI-OutboundReport: notjunk:1;M01:P0:kOQn5bjt5Fc=;qXSFubv9Ejf8g7zjC1toZd+Iak8
 a81yXff2j/N9rlIdGg62dM+HsveYqMZeTfh6A2VYksXrx1BP1KXryzeSEg8iS3htJ9Jcm+abg
 NbjxqNxA17Xkmf1jkfGB9t/Fh/QHQxdqJY1Ke5fjmgyReJ/1olR0A8MNsaqSozxwqWSfHcG7B
 wNJSAod1CoNKYboPG4Bq0/Bt65pQ8DHF6kPxGGCiY5NMYptbr/r1bcECgIIGoDWNP1zQ+Lruy
 j6PJGdGbxnfFeeULhqjmga2bMxMXYH2To2CGmfZIGZ0f4kKhflFBfemwL+S+CKGXCcGVuMwD+
 r+KDKZ9aMQMRoY+62tAciCAi9JUybpv61MarLgemwwUKAVTPF7sm9cQNJSGVmav+kF9dVv+h9
 5xcHmALr0r6nJG2V2br1Y+q/fZ/5kSJTcgkZG5HCyvuZ0D+fS1lKong2oRCgP/AiNtgQRnJMR
 A38O8kuLG5A3aEhYe6PClVkj2xIFhiS/oBFKHM6YPdU5PAAkD2MKNK8bOmKoA4jD6EFGRw27n
 x+dW7wUAkY+Lwd98GX2BSvoo6WVFYczZ6qRGDXmvRwUJT9gWNF39Vm/tDlsKPjrKBYUAVmzY+
 EIPWtP1fhUF3egD+svg2k3FfwM0IDmyqjbZcawnf2Ck585CYskGU0UwKW+irbqTwU5q/q0kQ0
 ZyB0TEbwr1OfaMFoJXjMp+WDXaGKa3lklYPTk5OhS1tsmzHYlodUlk1wgmwot8i2LSIt43pZm
 OAFsM5rBKGnYHYB0qXpsEMa4+wGb71YuZBDm0VAwNzA06Zu/HwaNrc+LV77JcN7xJrtFsC26A
 AOfnl7KuzjCWgjvnNNMoF0AMzXxhz7bVa8gUI/g6c7vpHy6EGHXL7K7Fvw60Lqq/6Vv9GE/Ve
 hsJB7WXAdTn5uHt/yZtHiiKOIYfS/3gRgboJhuotDclQa0TqNR6EEwZ+TmAVTR7PRx06PCE5H
 GVojtT4Dt/PTCgN0GnkLSnfBJE5Ffx6CRmRevQBN9dKCdw0HxcHTtb+2UF/lWTNrJhV9AUUZl
 gmPiFrgrMac6M/ieq2FQiMRZeDO/ccWPXvOB2H8I418xWoTBHReNXAJs1m2dHC+4rI75bVX8g
 AKyaySCRr9zTkjdAI1VsqQCOt5QcOITWjp0r5Nyr5bVHqcf0jwGGal2DjyQoMz16nD8ni2DOn
 5skbdEP2bs+N+TwfSjqp57FF60iSSHy/pAhg6ejIV3fyyF5iN6A0O18IiwqSRUD1FRlYBxO+S
 BtI/XTsZQL09WJkYC+cAMvQHGLEuI7IfmsC52a5VoR53lBeOoVGO4uNdS7vDuG/DYs5nNerWf
 0FcKfPFC6stm+iAH6LQLe0bJ+rS/cpBLJsr6udy8nidP+V1DpY07gZzYaQlDIapAhcWGXdKs3
 ShoRjPOiUnC6zDrx/ndfpliyztH+atFJDx2IRMmAE4cEzm8U7+glY4hsodW/8ag1efp/R4ySj
 m1kxJkz75IjAJUWqwA/kFsVmy0J/IxlgLTvTXkdCzvhyKj4uPd/YlHd5XUkSbtfMksG6QZxt6
 OtnJ++tBJo3wlPrG5AMWzKdJy7cktClYG4lm/RAQf3h6ONgORtbRrcCk68zqwB/ZI0rAQ++uI
 uoQ45f9fQOEUEIP77/MhEOyNCtYfwGO4lARdcrhUE/k8yY3evxWYXzIc1bkMxgmtFmQHBOfUm
 aVLAQoBw7tMQPQvOeCdyw2mKdMx0pB4tz+48rZdc+DsWJs5Zxb5J0Y1H0Nk8bbnPzjk1TuQH2
 YH5P/8vYeOw9vR2VYSZ71j6AqIEIgxChak9DUIy4HH6+gLzOagOpVWg35+aG0DZPgFN4VbSqQ
 f3vI55fEQuybb6JcfNVRO66MUzozMBeJXmz2HNewisE1Yf0k9SZS5fRYxIWUf4lqJ2XkaCJBS
 bC04huObsQP6T4Ek6uSsUBMneJQGOZV5dyvswW6ldI3Uxn2NqWp0+uWHpFa+a7HbiIqWUTwz8
 RgM2iiIl439wnulFDQFUb6Np5SWzofdZNIbDRPQOxCDexzfdM04dAWRQzRANtBjS8xETTI2Xm
 uXGfJL2jTBklZJ49tkP8UXRBy05Xnm/L1RptfC+SmPE92vTNw00BKRG+LpXxxilwXTJIacUdK
 BNKn8AwkgPOmd3KcoRLxcYgRul1W5G3xvEQ2E3lzTosPN3LERF9E2LPnyg9wUUWmuTD+ICRy/
 bF3TK+UBk+Oka6fIo6XOyJ5Y8qI7xFB0imLHToUrOg3jVG+xIgOeGec4ul7r1CDGplRcCHK3f
 DV9hCxQD+qtk+/2FzobbZL5depKPxFIvQ7tfG6LSO0RiEqWYgzRcO6iGYqL0g+m2Rr26fVoCr
 6bfCP2uEX1eXm5N2mpvbASp5IdgQnSqQQ2mtpYG9u4O7ST151u2/0MUthQ0l6lYeB9JuUzhjp
 UrlbJ+JANTBcguX3Km5wKgMFsR+yp1lJTOz738lCIeXXeQ4mo5dATvfhM04FGVu773ASSAL5k
 9g9j2bAMP8QG5D0q4iXF0Wrwjc7e+dIW1DK1EkT7cFG1amvj/T61f3wdpJduGhraUJxaomtd1
 hHf9uCLMZi4XkBK9gls3tb4gWbTA2AcsoxTyzKDDsfSrCEAchiVsZTkb69jcD15duvN6F5STN
 flsoFXdKdKndybZwS7aT6F8RiqBgWVLFBTlLacuTKzuFSnGS+GABam2TyuCe5S9GaGgwZoKAQ
 UYTqX7XB3+iBAtmcOBwUOwPD5ydbMwlK4MBL/dsdQw8Y+TlzNq4YqwfXsQTvKMkXqq1jSozAQ
 JfoMtYknFHpsb8OS7wdMAVaXqqfK5JqFjqGBH6/aZhsnPM78HE+mZdjXCY4/MMk47mNNQ9+7M
 CdsVVV/Jkw1DpnaNc8Uu3OlYOq1LoFoHsgbpZOaeRCr8VT/w4MbMBtGN24wPzGZ7VBcTs/RFF
 fWkE73+kF0Khz8hDFO9M1AWOzkkDniChdooDl7vbOuPejuKPZqfeCg5+WjZChnCAJzAt9KBJw
 cd/tkEgeIabrt14Kx1rgV80kSCbUvGiGrdyFlEed8OY4CbhhVSZQsDra0415eZUVyza2qPsef
 /Mb0v7g+pFPJmh/3XXU3qx7wCQUZC2mZo1qsOEmrXPEGyeSB+DgQFjujj8gAHN0NEYv7JxOyO
 MF9V0CEOrDc5U+o43VZnrFqXGmv4wLnIvxXF2DwRPv+Eq/GyTLlkx0DRSRNuJEEqiJPVbCX9g
 pROWdiSTk/FyHU5sLmIdNAoCJh3rAx/ViojYqzpeB9v2ALZpO5ql/3JVqbVnpO2Nj85ztzZ5i
 Af3IA5DOKmkbWHyHGB/1qRPvAa3wdR9DBrr/9niW/LZkVRrIaBNeakDDPkpYTtaUNp2vTf+PV
 Y0epvCvys4IDiKbPvs8mxXZq0Sgx4BXZ5ULKEIKjMokq904DOS0HwJYtZJfPwlw9WnC5spikk
 gZ9HmV5CFtblA2FwfPEdLeSZKIeNFGImE4dbXKp5xOWk7T8J7iWwShLkdK0yqueqk9zIe9eA+
 mdkkyJSJQ1G4Jz0wTA6QS1VvKyZXr9OasWm1xjV9Ey735V71bkUrEl/yQDjhkWrs7OOGOgW4A
 8O0/tQfFpV5z1Gs3VumxbOvQLUwQr2BY81BpxirMFgGjqEHl8k1ssHxSbcihpxbkyQ4ZrxCwU
 exXaq46gJ2/zzx7Cykti64C32XB6ys5mxo/N8DJo93gZ/4cbYe0FM/7uGCyZaHyrQFkhgKmqx
 Gw1U6jXyq/6ecRmCi4v+AzpGxm5FVBYthsMBC/F6m1fn2Pb+B6JBfoIdyllmzHhIUZURlAQrX
 R/0IqfddiwbE0fwU/poZaQJRBFE4TP/7IW6R1QtxTBmOse218zOn5iMsDfi+cWz0tSN2WPgwy
 j1W2drW2CDlN8NURF5mZGuBiRz/jnanIRUN3DxZ3tQ6ai1+K5sQ8bmliOj7boTdTsn5GHoLou
 TuviS/dJLfyEEWamjl+VdWs1vCSiaSr/660tTSRhJ2ZyR3QehNinKMnh1+os+GntndwmupSVW
 DNfgFNTgfgKjI5udGbC6VFnRdQRK47EjrlZ9y6afGAoOwH2OZl/vfRxfGpck1WvpvSb6kuW7/
 xbZ1cbfPEolpO+wasnxUes3FJX1GWP8l8SBVXUYjCi675JQDG+GRYfjO4KuTnVTbdy81cljWo
 KSMxn+CJGm6I7J373h0vsJ+QcXNX4Ojv9cz9/cvTuauYmhDynAxnAxn2P16ZNRdbkHf/rZhIF
 KJDtuh7go8gjBpKbOz0eOfv9p4K8+eubs2a2qO/bKs29Avu3AlN4eNcbmyExorBDBUtZma7w3
 R5MVWFtktopvLzN4ZMciEp/Upn24hGmhJDaOtiuKVRudGOB31FZ9DMUirplpMKFTa3hEJ0wga
 5GZ71aiWIeJjvQztBTGk+oB9dh6u2OtIvnLV1CrAx1nT54jnWIvWmOcxB6ajo9+PZ83agoGmN
 jEZlU3o9a1rnogpKC6u0y202ZTXvJ5fsfda6lZCOSI4+bLYcuhHy+jFtpaAvnLX9EW11Ac2Cg
 SxYm0/IMXtAf2VJYAY3Qr2bdyuBJmHFUZgTev+26rEPbxl4FhSWWykEmgjAvFdua0xgHQifMO
 pOgMUDxjyPjY00wUasmrcfdsEtiG0hdBgppgvzFRJ65T+hh9Q1Nab4n7fLMtGO8i6wG01ECAr
 8PDCO0b12mGCMgqhkjj1nEUSf+QRQNtowSvuy9k/80yEWtHF/OhkFTh+vcSoo4VxTr/UwW6WD
 L8JVznoP/yVK6K7OCPyVFWuxAotigh8ldB2mxBMX6r0q4PX2tiD35hoEO3UKLa+wFbE/mqPXx
 l7kd/2pKsPE0JSW3oE9IPyVKE64DWv+SrQw1mA/QvrReZyrcOGej8hik2uAtdW0oHnzGywUpq
 fJaieMtwiG0btnUoywDi9C0APPSeThvKXrFp+ZQlEAqRLbjPJJWal02cyy7B9YBqe5ikbqltu
 IvJSf+j99T+15w2CKk9/FzQ3iyHYsQfFlmEoYEByvGLI0W8VkGk4RcX/UCbjEuc+6vv16TIh2
 3znyX7oC7aHude7rDGz6qtsddTuwaJW5FdunwCWZMffUdSdpo4X5fINyhRCe0DhHgHebdJGTy
 E9AKqMfs6ajDgNberO3jg1MlFFmH/xH/uotkibmufRWtfPta1LW50KQY160Nc09OzoyNeX+oj
 WTbCUwNNhjTCOqiZp7TUqtQK6b8IwPZ22B5SUupr+EkgfDfMas0bnw0Z+s42uKgOnMlCMLBka
 d9oY1rg8Kdfoh65TYl0ISTs8jtzTI8KdAaLjtBKlUfiZgd6LjwVcwSkJ+Lgb0JfTQ5uOnwjWp
 J3yS4pvmILA0x7PTnBiE35n1oOLJCR3ZmMLdba2s8bp+YxfpgBu/eDkdN+WyxoZ8HW5jRLcWk
 oPetcom7Iy+BmhIF2BXOfFrjQkdbv22ZcoUOtDItjWjIEFE+if2zk4o8RssE5H3tmgKvJ0Fsf
 Rpoz6RqSEokIO86TFFUT39XfldMNpcyhf08YdK99yfceoSDeR1E4MBfZ+g0yn6JQj4iHzvH9D
 ZH5kgftpLY3OjuZ1E6715fxbNJOtmAmqy0cNsGywUKx7A8V8fPML268I+BBFPtI93/DmkNEx/
 Lzn0bv/VNmtTQvfCzRFUST+DSesQ4PCbymGl2qUI9ztFwx5C9+Hzc5c+0tTybnWG0VIPNaKrC
 NDcxkGRWOR8pAinBleau6FxWdRao797X0AXgPo0mBf0+PfpywnnS77EpYkRRM/UlA7NRtxllL
 eTrHrh98zz+s96L0j47laQyS+mP+mphtj8lq2bMK1Dd0tl5x9KcT8TOMuK1KNynHMPweU+9UR
 8uPOXWVsdHeDbnyuT8dwzho3j14VAgoYbio8BdjW1gHjIUox5vG9RYjEGa24pfFRyuwnPGuPT
 w3ZniuHhUa5Y7IRp2htY2j8xuRPWMzAyIAq9k70TNv9u2e+5/tWPujX+7PVW1vxBriAmMVeQx
 db2emisoidlnLDyBwLonyzT/ODHnHplJQAqO2IPvmgozGVyFBNtWWV4Ygo4WkmIMArs7GreQk
 7aagZgRJWoutX4LR1h0nDlHCCNu44V2xFZX2cjsKiU/YsVSR8EgO/Gmo1cIk3BPxdnc1D+ILp
 81UcDo9TvlVWpX560MZKD2GnEKrRAmeysZQvS2LfM3I0O+/FPoIhPKadIN/RmjRJ/JGpS4fB8
 fG0AnJU8N8Lbw6RxubVHfMyWHI8wCPL4eDWhbm7xGTqLl+I61+6j5EmU7Pgj18XqvKbq2IECO
 NNmkr7HgG8VuZ66UAv1TlcxGwRsAqCTrqDpBDLRIzciAf+3c0NQWf8q7LwFQd9bwI5FbvcR3a
 d2ehoibYWI8hP22f4mfNjMl9aDMPdAJfOlqzI+edq2nErCrSKPseqO/cPk86h2tjjCfkMFkW4
 jY8a8QeCEay8bx7RqJ+K+e3rOiwjCaz9GWfuVaGSzojlGGl7oXyskYRV8FnHOk3yn/OJUJyL0
 XhA0CrDTBlKmGZq0HUbHqx/wBNddfrKhRn7jq145LPws700xqYXPtxluP46mecN35u8Tj2J5u
 3ZWpjJuBrVbmBr+66dCi7I0IX8qgZ+/m+kqUj9Qa4g5s9wxgm6KidZ21hSIjUIPBSKkmISw+C
 oCJlSGNSpzD3J+1VrOomfAS/QZ+eJNsmhGvPJJpuxUf06lEJ/BNLvTtrXJqlfxdZf0OyBqV33
 840va3DaMTbQBdkBk9WqHg2ughP2JYUcGA1nzf1Om95kIph7fMsYUsy+Crh1CdaXpmgRQSIgL
 G87BqKoEU+U4lPAMzQvyk+mDl6bjvr1e7FFNXALrMqleMVz8zp/6b0ar1LZ5T4jbrHcX0TXOt
 oNhls8AvCpM0m4KKr0OE/rxt+Z1BG8wXwUj/KujRKPsYQSq5py83v9vrRuruI+3NQZHp46eeE
 jmHIcCShDAdKMAjJ5Cdy28B7k7cMqRGSaejALk3jEXguAZUwqwfqB3iSiSGDcQ1jZJcc5qNzq
 2pOL0oj+gSNqsjupl2OnNhCP7r1VZDB3geImyS82CHkNxNpw5HjeOkfUH7hT6FCgP7T3chNT2
 0BfTP5eoufjJKQxlrXDgev2ME0fChMJ4eSYv61ua6iKsK+BQ+94WddkF6gGhmItzhySq0g0Ev
 4YwQcJQmOMrhmZBfb4U0WMnvWn7Rs4fn/U4t2fneeHFO63YKiRYpOo+BybQ0o2BK+dsG1SIoC
 FbhSmluq8pN7ypAejEaHccmsfKnp+aAiwQeLAPwRHrksmEAN0cJ46c/C5RuLptP+cXQkmIY3s
 N+KxLisqFGSt5LvNU/x8myRmwMNTuJtN5zPTzK/Izpl5jsHbJYg5zfjBPfdj1WgAJ+DoNSmdZ
 GqI=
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

On 12/14/26 07:01, Linlin Yang wrote:
> get_detailed_timing() divides the pixel clock from a detailed timing
> descriptor by the product of the horizontal and vertical totals.
> fb_get_monitor_limits() divides by htotal and vtotal computed from
> the same EDID fields, halved for interlaced modes. A malformed EDID
> can have all-zero horizontal or vertical fields (H_ACTIVE and
> H_BLANKING, or V_ACTIVE and V_BLANKING), so the totals can be zero
> and the kernel oopses while parsing the EDID data.
>=20
> Drop detailed timing descriptors with a zero total from the mode
> database, like fb_videomode_from_videomode() rejects invalid totals,
> and guard the estimation loop in fb_get_monitor_limits(). Degenerate
> modes would otherwise stay in specs->modedb, where later consumers
> divide by the same totals, e.g. uvesafb's use of fb_validate_mode().
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 3007683144b2 ("[PATCH] fbdev: More accurate sync range extrapolat=
ion")
> Link: https://lore.kernel.org/all/20261214024240.172973-1-yanglinlin@kyl=
inos.cn/
> Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
>=20
> ---
> Changes in v2:
> - Drop invalid detailed timings from the mode database instead of
>    keeping them with a refresh rate of zero, as suggested by review.
>    Degenerate modes left in specs->modedb could still trip divisions
>    by zero in later consumers, such as uvesafb's fb_validate_mode().
> ---
>   drivers/video/fbdev/core/fbmon.c | 26 ++++++++++++++++++++------
>   1 file changed, 20 insertions(+), 6 deletions(-)
Patch is now added to the fbdev git tree (I dropped some whitespace change=
s from the patch).

Please do not send v2 patches as reply to other patches, but always
as stand-alone mails.

Thanks!
Helge
