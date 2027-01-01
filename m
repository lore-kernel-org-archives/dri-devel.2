Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D341606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpkCMQx1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37AE210EA7E;
	Sat,  2 Jan 2027 10:48:11 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68F8410E808
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 16:36:53 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so4793697f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 08:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798821412; x=1799426212; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
 b=lpkCMQx18MzYRJv+uTPOC0tu348+ZXyicUV3qARY87qflsZ9jsCmywIchsopXjXvkF
 eU33BCXWbQdSflAClOgSprNiL9XHGZ60RoOQVlj6k4tlE1eYXS1YZDC5HZF4qQiYiEqM
 rvQnuufuzMxHdVJpaM3TvBkiswXAolr1o7eE59wC5G1BzHdG5ztAKn8oLyzjx/WrK19l
 A41AoyQx02lmqC3Oz1xQegUzUhpBWaQQIyA7kRCX5W9OHv7mNBu+R/qMbjQGekARhdsX
 J5/adlnpDB0J2Bsfs4g8Qg/ug9Dugrn5geQwFDUAHLedkqPwkEJHJranUG6llYPNn/RH
 TcRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798821412; x=1799426212;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
 b=NSBd6XNXD6CI36FBWtnooy1xhp0e0lFRCL+0MyDcd5OF8pLRBSeTiNhdsVdXEiH5J6
 accvrWd5/i04ccIf6MD0HPprCniPf7neRfS9bZT6FcQvov+jAlf0nUE4cu7Toe/WKYlm
 1UFz4V913dQHeKFGUo2JLOx8yi9AZheY8kilbt2WNgpXjhtZCZVY/sYpu2M+bWirX1kD
 Zuncd1ZhTEdKySL0zNr9SsZmXMlqgunnTfGW+HrYwj2/MHWtWxAXi40a8THS3dM0uU0B
 X08SQWDReyRXn2IrFFC1P6cvT+0DBtdeppLhRIEwE+15hL8+tOLEtnePYV6/RGa1oB8K
 SfhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEH2I1olOViKh7PDIOUm10FkEjSzVp56rFQgxK9/CiLDN9IUnswZHLA5/rZC2AhVJ9ErGUTwWriFJg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJ9D9Q1bgqQRMJneV2fkpKKTKD2aIqEhsl5s3AfGCcAzT3e2VW
 qT+jZon6qlOAVpwjmlVkTlh2xkflU6qW6X22xi5EDosmSDnsYhr2rhpC
X-Gm-Gg: AZFdTZe/TI+KLQdSoJYYEMO3KEMS78GRo8OZt/GQ1toCNWmx25DXqS/Xs3SRrvqibvL
 L0S5nWXNf4qotkqeJIeZ9O58UWMfh85pnclNbzHUcRTbRTS5ud6V352V1P6xB1IuNAER8AQs7oI
 evD99hfMRxzBwanEv0IIB/tC5fQSLPzCUHF+OZcq+Vxj7LmQEbk+us2lLgYkfeDp7mi1RABfCK/
 4qgaLx6Cvk817sV0sZPYL4aSUGBI721aZGBEFJkvNjukMrb6PGt+cq79huQcn270tnWT2rOqs9q
 xuK45rpHO/5KPS+Srkio+qu2AYchLJHERRfmKCABFCiUKRNKstCahHEEjfhqa+WvHlAlvkR4wCF
 WRQMbQKkTHF5Gzt7ydboQFguw8ILajBuPQBTtYxMBrLqnk1Fa51CpDYZjf9aM7esfPOFD/eBPc6
 vaf5OVIDHo5+HzMjw7WcqhOE+akKdbdWyQrOq0+wNTwIATMgppDiLGtn3ap+VFD4SB0IxMUIdd5
 7xMjyRAiatbT6Db2isYDE7uzmxR9eyitjYbnF1lGFeINWbQ2y+VE9Hn3ZEpa6a85yCtM3gsfq/v
 lpRd0UPicnblqcKhGuZDzn80Mec+p8rYcgydoPEVhTPrB15ffDgX2+4FpCZVUWC/7NgRiRq9rXz
 4yfZdgr2ATPHYVR/jIGldXbvIlVjZwlqK6pGcbw==
X-Received: by 2002:a5d:5887:0:b0:4f1:5df5:4fa9 with SMTP id
 ffacd0b85a97d-4f15df55293mr35922039f8f.13.1798821411392; 
 Fri, 01 Jan 2027 08:36:51 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm58026461f8f.28.2027.01.01.08.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 08:36:50 -0800 (PST)
Message-ID: <d20d46776a750eb0e5361a7d346bd8a9f9aa980b.camel@gmail.com>
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3
 and S6E3FA5
From: Vladlen Grachev <webholt@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang	
 <jesszhan0024@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio	 <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Date: Fri, 01 Jan 2027 16:36:48 +0000
In-Reply-To: <20261231-conscious-quail-of-artistry-44f82d@quoll>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
 <20261231-conscious-quail-of-artistry-44f82d@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-31 at 11:36 +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 07:50:17PM +0000, Vladlen Grachev wrote:
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 enum:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa3
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa5
>=20
> Missing actual panel compatible.

The panel model names are not known. Would names based on the phones
be fine, like samsung,s6e3fa3-oneplus3 and samsung,s6e3fa5-oneplus3t?

> > +required:
> > +=C2=A0 - compatible
> > +=C2=A0 - reg
> > +=C2=A0 - vddio-supply
> > +=C2=A0 - vdda-supply
> > +=C2=A0 - enable-gpios
> > +=C2=A0 - reset-gpios
> > +=C2=A0 - port
>=20
> port should not be required, if this is DSI only.

Will drop it in v2.

Thanks,
Vladlen
